//// Lệnh CLI `ngau-nhien`: quần thể nhỏ tuyệt chủng vì may rủi (Gillespie),
//// và quần thể tối thiểu để tồn tại (MVP).

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/string
import sinh_quyen/bieu_do.{
  type Hinh, BieuDo, Chuoi, Cot, Dam, Duong, Mo, NetDut, Thanh, Truc,
}
import sinh_quyen/gillespie.{type ThamSo, ThamSo} as g
import sinh_quyen/hien_thi
import sinh_quyen/loai.{type Loai}
import sinh_quyen/ngau_so

pub type TuyChon {
  TuyChon(
    ten: String,
    n: Int,
    nguon_n: String,
    k: Float,
    p: ThamSo,
    nam: Float,
    lan: Int,
    hat: Int,
    svg: String,
  )
}

const luoi_n = [10, 20, 50, 100, 200, 500]

const lan_mvp = 100

pub fn huong_dan() -> String {
  "🎲 ngau-nhien: quần thể nhỏ và may rủi (thuật toán Gillespie)

Mỗi lần sinh, mỗi cái chết là một sự kiện ngẫu nhiên. Mô hình tất định
nói quần thể ở sức chứa K sống mãi; mô hình ngẫu nhiên cho biết bao lâu thì
một chuỗi xui đưa nó về 0, và cần bao nhiêu cá thể để an toàn (MVP).

  gleam run -- ngau-nhien [mã loài] [tùy chọn]

Không có mã loài, hoặc loài không có số liệu: N₀ = 50. Với loài CR/EN/VU,
N₀ lấy bằng ngưỡng tiêu chí D của IUCN (50 / 250 / 1000 cá thể trưởng
thành): quần thể vừa chạm ngưỡng đó thì sao?

Tùy chọn:
  n=<số>      Số cá thể ban đầu (1–2000)
  k=<số>      Sức chứa (mặc định = n)
  b=<số>      Tốc độ sinh / cá thể / năm (mặc định 0.2)
  d=<số>      Tốc độ chết khi thưa (mặc định 0.12; cần d < b)
  mt=<σ>      Ngẫu nhiên môi trường: độ lệch log hệ số sinh mỗi năm (0–2)
  th=<q>      Xác suất thảm họa mỗi năm (bão, dịch, cháy rừng; 0–1)
  thm=<f>     Tỉ lệ chết khi có thảm họa (mặc định 0.5)
  nam=<số>    Số năm (mặc định 100)
  lan=<số>    Số lần mô phỏng để ước lượng xác suất (mặc định 500)
  hat=<số>    Hạt giống ngẫu nhiên (cùng hạt, cùng kết quả)
  svg=<tệp>   Lưu biểu đồ thành ảnh SVG

Ví dụ:
  gleam run -- ngau-nhien voc-cat-ba
  gleam run -- ngau-nhien n=20 th=0.05
  gleam run -- ngau-nhien sao-la svg=hinh/sao-la.svg"
}

fn doc_so(s: String) -> Result(Float, Nil) {
  case float.parse(s) {
    Ok(f) -> Ok(f)
    Error(Nil) -> int.parse(s) |> result.map(int.to_float)
  }
}

fn khoang(
  ten: String,
  v: String,
  tu: Float,
  den: Float,
) -> Result(Float, String) {
  case doc_so(v) {
    Ok(x) if x >=. tu && x <=. den -> Ok(x)
    _ ->
      Error(
        "'"
        <> ten
        <> "' phải là số trong khoảng ["
        <> bieu_do.so_gon(tu)
        <> ", "
        <> bieu_do.so_gon(den)
        <> "].",
      )
  }
}

fn n_mac_dinh(l: Loai) -> #(Int, String) {
  case l.tinh_trang {
    loai.CucKyNguyCap -> #(50, "ngưỡng IUCN D cho CR: < 50 cá thể trưởng thành")
    loai.NguyCap -> #(250, "ngưỡng IUCN D cho EN: < 250 cá thể trưởng thành")
    loai.SapNguyCap -> #(
      1000,
      "ngưỡng IUCN D cho VU: < 1000 cá thể trưởng thành",
    )
    _ -> #(50, "giả định minh họa")
  }
}

pub fn doc(ds: List(Loai), args: List(String)) -> Result(TuyChon, String) {
  let #(loai_chon, args) = case args {
    [a, ..con] ->
      case string.contains(a, "=") {
        True -> #(Ok(None), args)
        False ->
          case list.find(ds, fn(l) { l.ma == a }) {
            Ok(l) ->
              case loai.dang_song(l) {
                True -> #(Ok(Some(l)), con)
                False -> #(
                  Error(
                    "'"
                    <> l.ten
                    <> "' đã tuyệt chủng: không còn quần thể để mô phỏng.",
                  ),
                  con,
                )
              }
            Error(Nil) -> #(Error("Không có loài mã '" <> a <> "'."), con)
          }
      }
    [] -> #(Ok(None), [])
  }
  use l <- result.try(loai_chon)
  let #(ten, n, nguon) = case l {
    Some(l) -> {
      let #(n, nguon) = n_mac_dinh(l)
      #(l.ten, n, nguon)
    }
    None -> #("Quần thể giả định", 50, "giả định minh họa")
  }
  let goc =
    TuyChon(
      ten:,
      n:,
      nguon_n: nguon,
      k: -1.0,
      p: ThamSo(0.2, 0.12, 1.0, 0.0, 0.0, 0.5),
      nam: 100.0,
      lan: 500,
      hat: 1,
      svg: "",
    )
  use tc <- result.try(
    list.try_fold(args, goc, fn(tc, a) {
      case string.split_once(a, "=") {
        Ok(#("n", v)) -> {
          use x <- result.map(khoang("n", v, 1.0, 2000.0))
          TuyChon(..tc, n: float.round(x), nguon_n: "do bạn chọn")
        }
        Ok(#("k", v)) -> {
          use x <- result.map(khoang("k", v, 1.0, 2000.0))
          TuyChon(..tc, k: x)
        }
        Ok(#("b", v)) -> {
          use x <- result.map(khoang("b", v, 0.001, 5.0))
          TuyChon(..tc, p: ThamSo(..tc.p, b: x))
        }
        Ok(#("d", v)) -> {
          use x <- result.map(khoang("d", v, 0.0, 5.0))
          TuyChon(..tc, p: ThamSo(..tc.p, d: x))
        }
        Ok(#("mt", v)) -> {
          use x <- result.map(khoang("mt", v, 0.0, 2.0))
          TuyChon(..tc, p: ThamSo(..tc.p, moi_truong: x))
        }
        Ok(#("th", v)) -> {
          use x <- result.map(khoang("th", v, 0.0, 1.0))
          TuyChon(..tc, p: ThamSo(..tc.p, tham_hoa: x))
        }
        Ok(#("thm", v)) -> {
          use x <- result.map(khoang("thm", v, 0.0, 1.0))
          TuyChon(..tc, p: ThamSo(..tc.p, muc_tham_hoa: x))
        }
        Ok(#("nam", v)) -> {
          use x <- result.map(khoang("nam", v, 1.0, 1000.0))
          TuyChon(..tc, nam: x)
        }
        Ok(#("lan", v)) -> {
          use x <- result.map(khoang("lan", v, 10.0, 5000.0))
          TuyChon(..tc, lan: float.round(x))
        }
        Ok(#("hat", v)) -> {
          use x <- result.map(khoang("hat", v, 0.0, 1.0e9))
          TuyChon(..tc, hat: float.round(x))
        }
        Ok(#("svg", v)) ->
          case string.ends_with(v, ".svg") {
            True -> Ok(TuyChon(..tc, svg: v))
            False -> Error("Tên tệp ảnh phải kết thúc bằng .svg")
          }
        _ -> Error("Không hiểu tùy chọn '" <> a <> "'.")
      }
    }),
  )
  let k = case tc.k <. 0.0 {
    True -> int.to_float(tc.n)
    False -> tc.k
  }
  case tc.p.d <. tc.p.b {
    False ->
      Error(
        "Cần d < b: nếu chết nhanh hơn sinh thì quần thể chắc chắn suy giảm, không cần may rủi.",
      )
    True -> Ok(TuyChon(..tc, k: k, p: ThamSo(..tc.p, k: k)))
  }
}

pub fn chay(ds: List(Loai), args: List(String)) -> String {
  case doc(ds, args) {
    Error(e) -> "❌ " <> e <> "\nXem hướng dẫn: gleam run -- ngau-nhien tro-giup"
    Ok(tc) -> bao_cao(tc, hien_thi.co_mau())
  }
}

fn phan_tram(x: Float) -> String {
  bieu_do.so_gon(int.to_float(float.round(x *. 1000.0)) /. 10.0) <> "%"
}

fn nam_chu(x: Float) -> String {
  case x >=. 1.0e5 {
    True -> bieu_do.so_gon(x) <> " năm"
    False -> bieu_do.so_gon(int.to_float(float.round(x))) <> " năm"
  }
}

fn mo_ta(p: ThamSo) -> String {
  "b = "
  <> bieu_do.so_gon(p.b)
  <> " · d = "
  <> bieu_do.so_gon(p.d)
  <> " · r = "
  <> bieu_do.so_gon(g.r(p))
  <> " · K = "
  <> bieu_do.so_gon(p.k)
  <> case p.moi_truong >. 0.0 {
    True -> " · σ môi trường = " <> bieu_do.so_gon(p.moi_truong)
    False -> ""
  }
  <> case p.tham_hoa >. 0.0 {
    True ->
      " · thảm họa "
      <> phan_tram(p.tham_hoa)
      <> "/năm, chết "
      <> phan_tram(p.muc_tham_hoa)
    False -> ""
  }
}

pub fn bao_cao(tc: TuyChon, mau: Bool) -> String {
  let h = ngau_so.tao(tc.hat)
  let hinh_qd = hinh_quy_dao(tc, h)
  let st = g.nhieu_lan(tc.p, tc.n, tc.nam, tc.lan, ngau_so.tach(h, 1))
  let #(thap, cao) = g.wilson(st)
  let hinh_tg = case st.so_tuyet_chung >= 5 {
    True -> {
      let so_khoang = 10
      Ok(Cot(
        tieu_de: "Năm tuyệt chủng của "
          <> int.to_string(st.so_tuyet_chung)
          <> " lần (trong "
          <> int.to_string(tc.lan)
          <> ")",
        ghi_chu: "Mô phỏng ngẫu nhiên Gillespie · " <> mo_ta(tc.p),
        nhan_x: "năm",
        nhan_y: "số lần tuyệt chủng",
        khoang: bieu_do.chia_khoang(st.thoi_diem, 0.0, tc.nam, so_khoang),
        mau: 1,
      ))
    }
    False -> Error(Nil)
  }
  let #(hinh_mvp, bang_mvp) = mvp(tc, h)
  let hinh =
    list.flatten([
      [Duong(hinh_qd)],
      result.map(hinh_tg, fn(c) { [Thanh(c)] }) |> result.unwrap([]),
      [Duong(hinh_mvp)],
    ])
  let luu = luu_svg(tc, hinh)
  list.flatten([
    [
      tieu_de("🎲 QUẦN THỂ NHỎ VÀ MAY RỦI · " <> tc.ten, mau),
      "   N₀ = "
        <> int.to_string(tc.n)
        <> " ("
        <> tc.nguon_n
        <> ") · "
        <> mo_ta(tc.p),
      "",
    ],
    bieu_do.ve_terminal(hinh_qd, 60, 14, mau),
    [
      "",
      tieu_de("☠ NGUY CƠ TUYỆT CHỦNG", mau),
      "   Trong "
        <> nam_chu(tc.nam)
        <> ": "
        <> int.to_string(st.so_tuyet_chung)
        <> "/"
        <> int.to_string(tc.lan)
        <> " lần = "
        <> phan_tram(g.ty_le(st))
        <> "  (khoảng tin cậy 95%: "
        <> phan_tram(thap)
        <> " – "
        <> phan_tram(cao)
        <> ")",
    ],
    case st.thoi_diem {
      [] -> []
      ds -> [
        "   Năm tuyệt chủng: sớm nhất "
        <> bieu_do.so_gon(
          int.to_float(float.round(list.first(ds) |> result.unwrap(0.0))),
        )
        <> ", trung vị "
        <> bieu_do.so_gon(int.to_float(float.round(trung_vi(ds))))
        <> ".",
      ]
    },
    case g.tat_dinh(tc.p) {
      True -> [
        "   Thời gian trung bình tới tuyệt chủng (tính CHÍNH XÁC từ chuỗi sinh – tử): "
          <> nam_chu(g.thoi_gian_trung_binh(tc.p, tc.n)),
        "   Mô hình tất định (logistic) nói: không bao giờ.",
      ]
      False -> [
        "   (Có ngẫu nhiên môi trường / thảm họa: không có công thức đóng, chỉ mô phỏng.)",
      ]
    },
    case hinh_tg {
      Ok(c) -> ["", ..bieu_do.cot_terminal(c, 40, mau)]
      Error(Nil) -> []
    },
    ["", tieu_de("📏 QUẦN THỂ TỐI THIỂU ĐỂ TỒN TẠI (MVP)", mau)],
    bang_mvp,
    ["", ..bieu_do.ve_terminal(hinh_mvp, 60, 12, mau)],
    giai_thich(),
    luu,
    [
      "",
      "⚠ Tham số sinh – tử chung, chỉ để minh họa, không phải số đo của loài thật.",
    ],
  ])
  |> string.join("\n")
}

fn tieu_de(s: String, mau: Bool) -> String {
  case mau {
    True -> "\u{1b}[1m" <> s <> "\u{1b}[0m"
    False -> s
  }
}

fn trung_vi(ds: List(Float)) -> Float {
  let n = list.length(ds)
  list.drop(ds, n / 2) |> list.first |> result.unwrap(0.0)
}

fn hinh_quy_dao(tc: TuyChon, h: ngau_so.Hat) -> bieu_do.BieuDo {
  let so = 12
  let buoc = tc.nam /. 100.0
  let qd =
    int.range(0, so, [], fn(acc, i) {
      [g.quy_dao(tc.p, tc.n, tc.nam, buoc, ngau_so.tach(h, 1000 + i)), ..acc]
    })
    |> list.reverse
  let so_mat = list.count(qd, fn(q) { q.tuyet_chung != None })
  let thap_nhat = fn(q: g.QuyDao) {
    list.fold(q.diem, 1.0e9, fn(m, p) { float.min(m, int.to_float(p.1)) })
  }
  // Quỹ đạo "xui nhất": tuyệt chủng sớm nhất, hoặc xuống thấp nhất.
  let xui =
    list.index_map(qd, fn(q, i) {
      let diem = case q.tuyet_chung {
        Some(t) -> t -. 1.0e6
        None -> thap_nhat(q)
      }
      #(i, diem)
    })
    |> list.sort(fn(a, b) { float.compare(a.1, b.1) })
    |> list.first
    |> result.map(fn(c) { c.0 })
    |> result.unwrap(0)
  let lon =
    list.fold(qd, int.to_float(tc.n), fn(m, q) {
      list.fold(q.diem, m, fn(m2, p) { float.max(m2, int.to_float(p.1)) })
    })
  let duong_td =
    int.range(0, 51, [], fn(acc, i) {
      let t = tc.nam *. int.to_float(i) /. 50.0
      [#(t, g.logistic(tc.p, tc.n, t)), ..acc]
    })
    |> list.reverse
  let diem = fn(q: g.QuyDao) {
    list.map(q.diem, fn(p) { #(p.0, int.to_float(p.1)) })
  }
  BieuDo(
    tieu_de: int.to_string(so)
      <> " quỹ đạo Gillespie · "
      <> int.to_string(so_mat)
      <> " lần chạm 0",
    ghi_chu: "Mô phỏng ngẫu nhiên (hạt "
      <> int.to_string(tc.hat)
      <> ") · "
      <> mo_ta(tc.p),
    x: Truc("năm", 0.0, tc.nam, False),
    y: Truc("số cá thể", 0.0, bieu_do.tran_dep(float.max(lon, tc.p.k)), False),
    chuoi: list.flatten([
      qd
        |> list.index_map(fn(q, i) { #(q, i) })
        |> list.filter(fn(c) { c.1 != xui })
        |> list.index_map(fn(c, j) {
          Chuoi(
            case j {
              0 -> "Các quỹ đạo khác"
              _ -> ""
            },
            0,
            Mo,
            False,
            diem(c.0),
          )
        }),
      [
        Chuoi("Tất định (logistic)", -1, NetDut, False, duong_td),
        Chuoi(
          case so_mat > 0 {
            True -> "Quỹ đạo tuyệt chủng sớm nhất"
            False -> "Quỹ đạo xuống thấp nhất"
          },
          1,
          Dam,
          False,
          list.drop(qd, xui)
            |> list.first
            |> result.map(diem)
            |> result.unwrap([]),
        ),
      ],
    ]),
    moc: [],
  )
}

fn mvp(tc: TuyChon, h: ngau_so.Hat) -> #(bieu_do.BieuDo, List(String)) {
  let p = tc.p
  let sigma = case p.moi_truong >. 0.0 {
    True -> p.moi_truong
    False -> 0.5
  }
  let q = case p.tham_hoa >. 0.0 {
    True -> p.tham_hoa
    False -> 0.05
  }
  let kich_ban = [
    #("Chỉ nhân khẩu", ThamSo(..p, moi_truong: 0.0, tham_hoa: 0.0)),
    #(
      "+ môi trường σ=" <> bieu_do.so_gon(sigma),
      ThamSo(..p, moi_truong: sigma, tham_hoa: 0.0),
    ),
    #(
      "+ thảm họa " <> phan_tram(q) <> "/năm",
      ThamSo(..p, moi_truong: sigma, tham_hoa: q),
    ),
  ]
  let ket_qua =
    list.index_map(kich_ban, fn(kb, j) {
      let ds =
        list.map(luoi_n, fn(n) {
          let pn = ThamSo(..kb.1, k: int.to_float(n))
          let st =
            g.nhieu_lan(
              pn,
              n,
              tc.nam,
              lan_mvp,
              ngau_so.tach(h, 50 + j * 97 + n),
            )
          #(n, 1.0 -. g.ty_le(st))
        })
      #(kb.0, ds)
    })
  let bieu =
    BieuDo(
      tieu_de: "Xác suất còn sống sau " <> nam_chu(tc.nam) <> " theo N₀ = K",
      ghi_chu: "Mô phỏng ngẫu nhiên, "
        <> int.to_string(lan_mvp)
        <> " lần mỗi điểm · b = "
        <> bieu_do.so_gon(p.b)
        <> " · d = "
        <> bieu_do.so_gon(p.d)
        <> " · thảm họa giết "
        <> phan_tram(p.muc_tham_hoa),
      x: Truc("số cá thể ban đầu N₀ = K (thang log)", 10.0, 500.0, True),
      y: Truc("P(còn sống)", 0.0, 1.0, False),
      chuoi: list.index_map(ket_qua, fn(kq, j) {
        Chuoi(
          kq.0,
          j,
          Dam,
          True,
          list.map(kq.1, fn(c) { #(int.to_float(c.0), c.1) }),
        )
      }),
      moc: [#(0.95, "95%: ngưỡng MVP")],
    )
  let dau =
    "   "
    <> string.pad_end("Kịch bản", 24, " ")
    <> string.concat(
      list.map(luoi_n, fn(n) { string.pad_start(int.to_string(n), 7, " ") }),
    )
    <> "    MVP"
  let hang =
    list.map(ket_qua, fn(kq) {
      let mvp = case list.find(kq.1, fn(c) { c.1 >=. 0.95 }) {
        Ok(#(n, _)) -> "≈ " <> int.to_string(n)
        Error(Nil) -> "> 500"
      }
      "   "
      <> string.pad_end(kq.0, 24, " ")
      <> string.concat(
        list.map(kq.1, fn(c) { string.pad_start(phan_tram(c.1), 7, " ") }),
      )
      <> "    "
      <> mvp
    })
  #(bieu, [
    "   P(còn sống sau "
      <> nam_chu(tc.nam)
      <> "), N₀ = K, mỗi ô "
      <> int.to_string(lan_mvp)
      <> " lần:",
    dau,
    ..hang
  ])
}

fn giai_thich() -> List(String) {
  [
    "",
    "💡 Ba loại may rủi, theo thứ tự nguy hiểm tăng dần:",
    "   • Nhân khẩu: ai sinh, ai chết là ngẫu nhiên. Chỉ đáng sợ dưới vài chục",
    "     cá thể; thời gian tới tuyệt chủng tăng theo HÀM MŨ của K.",
    "   • Môi trường: năm tốt, năm xấu đến với CẢ quần thể cùng lúc, nên không",
    "     \"trung bình hóa\" được khi quần thể lớn (Lande 1993).",
    "   • Thảm họa: một trận bão, một đợt dịch xóa nửa quần thể. Mangel & Tier",
    "     (1994): đây thường là yếu tố quyết định MVP.",
    "   Quy tắc 50/500 cũ (Franklin 1980) dựa trên di truyền; tổng hợp 141 nghiên",
    "   cứu của Traill và cộng sự (2007) cho MVP trung vị cỡ vài nghìn cá thể.",
  ]
}

fn luu_svg(tc: TuyChon, hinh: List(Hinh)) -> List(String) {
  case tc.svg {
    "" -> [
      "",
      "🖼  Thêm svg=<tệp>.svg để lưu ba biểu đồ này thành ảnh (tự đổi màu sáng / tối).",
    ]
    tep ->
      case
        hien_thi.ghi_tep(
          tep,
          bieu_do.svg("Quần thể nhỏ và may rủi · " <> tc.ten, hinh),
        )
      {
        Ok(Nil) -> ["", "🖼  Đã lưu ảnh: " <> tep]
        Error(e) -> ["", "❌ Không lưu được ảnh: " <> e]
      }
  }
}
