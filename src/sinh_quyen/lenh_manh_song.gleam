//// `quan-the <mồi> <kẻ săn> manh-song`: cặp mồi – kẻ săn trên nhiều mảnh
//// sống nối với nhau bằng di cư (thí nghiệm Huffaker 1958).

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/string
import sinh_quyen/bieu_do.{
  type Hinh, BanNhiet, BieuDo, Chuoi, Dam, Duong, Nhiet, Truc,
}
import sinh_quyen/gillespie as g
import sinh_quyen/gillespie_san_moi.{
  type KetCuc, CaHaiCon, MoiBungNo, MoiMatTruoc, SanMatTruoc,
} as gsm
import sinh_quyen/hien_thi
import sinh_quyen/manh_song.{type CauHinh, CauHinh} as ms
import sinh_quyen/ngau_so
import sinh_quyen/quan_the.{type ThamSo} as qt

pub type CaiDat {
  CaiDat(
    ten_moi: String,
    ten_san: String,
    p: ThamSo,
    /// Đã thay K, h bằng giá trị mặc định của thí nghiệm này.
    mac_dinh_kh: Bool,
    x0: Float,
    y0: Float,
    /// Số năm mô phỏng.
    nam: Float,
    quy_mo: Float,
    so_manh: Int,
    di_cu: Float,
    lan: Int,
    hat: Int,
    quet: Bool,
    svg: String,
  )
}

/// K và h mặc định khi người dùng không đặt: mỗi mảnh dao động mạnh
/// (nghịch lý làm giàu), giống ve trên một quả cam của Huffaker.
pub const k_mac_dinh = 300.0

pub const h_mac_dinh = 0.2

const luoi_di_cu = [0.003, 0.01, 0.03, 0.1, 0.3, 1.0, 3.0]

fn so(x: Float) -> String {
  bieu_do.so_gon(x)
}

fn so_nguyen(x: Float) -> String {
  bieu_do.so_gon(int.to_float(float.round(x)))
}

fn phan_tram(x: Float) -> String {
  bieu_do.so_gon(int.to_float(float.round(x *. 1000.0)) /. 10.0) <> "%"
}

fn tieu_de(s: String, mau: Bool) -> String {
  case mau {
    True -> "\u{1b}[1m" <> s <> "\u{1b}[0m"
    False -> s
  }
}

fn trung_vi(ds: List(Float)) -> Result(Float, Nil) {
  list.drop(ds, list.length(ds) / 2) |> list.first
}

fn cau_hinh(c: CaiDat, di_cu: Float) -> CauHinh {
  CauHinh(c.p, c.quy_mo, c.so_manh, di_cu, di_cu)
}

/// Kết quả của một thiết kế (một dòng trong bảng so sánh).
type DongSoSanh {
  DongSoSanh(
    ten: String,
    mo_ta: String,
    so_lan: Int,
    thoi_diem: List(Float),
    moi_truoc: Int,
    san_truoc: Int,
    bung_no: Int,
  )
}

fn mot_manh(c: CaiDat, om: Float, h: ngau_so.Hat) -> gsm.ThongKe {
  gsm.nhieu_lan(
    c.p,
    om,
    int.max(1, float.round(c.x0 *. om)),
    int.max(1, float.round(c.y0 *. om)),
    c.nam,
    c.lan,
    h,
  )
}

fn tu_gsm(ten: String, mo_ta: String, st: gsm.ThongKe) -> DongSoSanh {
  DongSoSanh(
    ten,
    mo_ta,
    st.so_lan,
    gsm.thoi_diem(st),
    list.length(st.moi_truoc),
    list.length(st.san_truoc),
    st.bung_no,
  )
}

fn tu_ms(ten: String, mo_ta: String, st: ms.ThongKe) -> DongSoSanh {
  DongSoSanh(
    ten,
    mo_ta,
    st.so_lan,
    st.thoi_diem,
    st.moi_truoc,
    st.san_truoc,
    st.bung_no,
  )
}

fn so_song(d: DongSoSanh) -> Int {
  d.so_lan - list.length(d.thoi_diem) - d.bung_no
}

fn trang_thai_mot_manh(p: ThamSo) -> String {
  case qt.on_dinh(p) {
    qt.TrungTinh -> "chu kỳ trung tính (Lotka–Volterra cổ điển)"
    qt.HoiTu -> "hội tụ về cân bằng: ít khi mất loài, khó thấy hiệu ứng"
    qt.KhongOnDinh -> "dao động mạnh (chu kỳ giới hạn): mỗi mảnh dễ sụp"
    qt.KhongCanBang -> "kẻ săn không thể tồn tại"
  }
}

pub fn bao_cao(c: CaiDat, mau: Bool) -> String {
  let h = ngau_so.tao(c.hat)
  let ch = cau_hinh(c, c.di_cu)
  let s0 = ms.ban_dau(ch, c.x0, c.y0, True)
  // 1. Một quỹ đạo của cả hệ.
  let qd = ms.quy_dao(ch, s0, c.nam, c.nam /. 200.0, ngau_so.tach(h, 1000))
  let hinh_tong = hinh_tong(c, qd)
  let hinh_nhiet = hinh_nhiet(c, qd)
  // 2. So sánh bốn thiết kế cùng số năm, cùng số lần.
  let m = int.to_float(c.so_manh)
  let dong = [
    tu_gsm(
      "Một mảnh",
      so_nguyen(c.x0 *. c.quy_mo)
        <> " mồi, "
        <> so_nguyen(c.y0 *. c.quy_mo)
        <> " kẻ săn",
      mot_manh(c, c.quy_mo, ngau_so.tach(h, 1)),
    ),
    tu_gsm(
      "Một mảnh lớn",
      "cùng tổng số: "
        <> so_nguyen(c.x0 *. c.quy_mo *. m)
        <> " mồi, "
        <> so_nguyen(c.y0 *. c.quy_mo *. m)
        <> " kẻ săn",
      mot_manh(c, c.quy_mo *. m, ngau_so.tach(h, 2)),
    ),
    tu_ms(
      int.to_string(c.so_manh) <> " mảnh tách biệt",
      "không di cư",
      ms.nhieu_lan(
        cau_hinh(c, 0.0),
        ms.ban_dau(cau_hinh(c, 0.0), c.x0, c.y0, True),
        c.nam,
        c.lan,
        ngau_so.tach(h, 3),
      ),
    ),
    tu_ms(
      int.to_string(c.so_manh) <> " mảnh nối nhau",
      "di cư " <> so(c.di_cu) <> " / cá thể / năm",
      ms.nhieu_lan(ch, s0, c.nam, c.lan, ngau_so.tach(h, 4)),
    ),
  ]
  let quet = case c.quet {
    True -> Ok(quet_di_cu(c, h, dong))
    False -> Error(Nil)
  }
  let hinh =
    list.flatten([
      [Duong(hinh_tong), Nhiet(hinh_nhiet)],
      result.map(quet, fn(q) { [Duong(q.0)] }) |> result.unwrap([]),
    ])
  list.flatten([
    [
      tieu_de("🍊 NHIỀU MẢNH SỐNG: " <> c.ten_moi <> " ← " <> c.ten_san, mau),
      "   "
        <> int.to_string(c.so_manh)
        <> " mảnh xếp thành vòng · mỗi mảnh bắt đầu quanh "
        <> so_nguyen(c.x0 *. c.quy_mo)
        <> " mồi, "
        <> so_nguyen(c.y0 *. c.quy_mo)
        <> " kẻ săn (lệch pha nhau) · di cư "
        <> so(c.di_cu)
        <> " / cá thể / năm sang mảnh bên cạnh",
      "   Mỗi mảnh: "
        <> case c.p.k {
        Some(k) -> "K = " <> so_nguyen(k)
        None -> "không có K"
      }
        <> ", h = "
        <> so(c.p.h)
        <> case c.mac_dinh_kh {
        True -> " (mặc định của thí nghiệm này; đặt k=, h= để đổi)"
        False -> ""
      }
        <> " · tất định: "
        <> trang_thai_mot_manh(c.p),
      "",
    ],
    bieu_do.ve_terminal(hinh_tong, 60, 10, mau),
    ["", "   Quỹ đạo này: " <> ket_cuc_chu(qd.ket_cuc, c) <> ".", ""],
    bieu_do.nhiet_terminal(hinh_nhiet, 60, mau),
    [
      "",
      tieu_de(
        "⚖ CÙNG SỐ CÁ THỂ, KHÁC CÁCH CHIA ("
          <> int.to_string(c.lan)
          <> " lần, "
          <> so_nguyen(c.nam)
          <> " năm)",
        mau,
      ),
    ],
    bang(dong, c),
    case quet {
      Ok(#(bd, dong_quet)) ->
        list.flatten([
          ["", tieu_de("📈 DI CƯ BAO NHIÊU LÀ VỪA?", mau)],
          dong_quet,
          [""],
          bieu_do.ve_terminal(bd, 60, 12, mau),
        ])
      Error(Nil) -> [
        "",
        "   Thêm `quet` để quét tốc độ di cư từ 0,003 tới 3 (chậm hơn, khoảng nửa phút).",
      ]
    },
    giai_thich(c, dong),
    luu_svg(c, hinh),
  ])
  |> string.join("\n")
}

fn ket_cuc_chu(kc: KetCuc, c: CaiDat) -> String {
  case kc {
    CaHaiCon ->
      "cả hai loài còn ở ít nhất một mảnh sau " <> so_nguyen(c.nam) <> " năm"
    MoiMatTruoc(t) -> c.ten_moi <> " mất khỏi mọi mảnh ở năm " <> so(t)
    SanMatTruoc(t) -> c.ten_san <> " mất khỏi mọi mảnh ở năm " <> so(t)
    MoiBungNo(t) -> c.ten_moi <> " bùng nổ ở năm " <> so(t)
  }
}

fn hinh_tong(c: CaiDat, qd: ms.QuyDao) -> bieu_do.BieuDo {
  let tong = fn(s: ms.TrangThai, chon: fn(#(Int, Int)) -> Int) {
    int.to_float(list.fold(s, 0, fn(a, m) { a + chon(m) }))
  }
  let xs = list.map(qd.diem, fn(d) { #(d.0, tong(d.1, fn(m) { m.0 })) })
  let ys = list.map(qd.diem, fn(d) { #(d.0, tong(d.1, fn(m) { m.1 })) })
  let lon = list.fold(list.append(xs, ys), 1.0, fn(m, d) { float.max(m, d.1) })
  let het =
    list.last(qd.diem) |> result.map(fn(d) { d.0 }) |> result.unwrap(c.nam)
  BieuDo(
    tieu_de: "Tổng số cá thể trên " <> int.to_string(c.so_manh) <> " mảnh",
    ghi_chu: "Mô phỏng ngẫu nhiên Gillespie · di cư "
      <> so(c.di_cu)
      <> " · hạt "
      <> int.to_string(c.hat),
    x: Truc("năm", 0.0, bieu_do.tran_dep(float.max(het, 1.0)), False),
    // Thang log: kẻ săn ít hơn mồi hàng chục lần, thang thường sẽ dẹp nó.
    y: {
      let #(tu, den) = bieu_do.khoang_log(1.0, lon)
      Truc("số cá thể (thang log)", tu, den, True)
    },
    chuoi: [
      Chuoi(c.ten_moi <> " (con mồi)", 0, Dam, False, xs),
      Chuoi(c.ten_san <> " (kẻ săn)", 1, Dam, False, ys),
    ],
    moc: [],
  )
}

fn hinh_nhiet(c: CaiDat, qd: ms.QuyDao) -> bieu_do.BanNhiet {
  let so_cot = 120
  let het =
    list.last(qd.diem) |> result.map(fn(d) { d.0 }) |> result.unwrap(c.nam)
  let het = float.max(het, 1.0)
  // Lấy trạng thái tại các mốc cách đều (trạng thái gần nhất trước mốc).
  let mau =
    int.range(0, so_cot, [], fn(acc, j) {
      let t = het *. { int.to_float(j) +. 0.5 } /. int.to_float(so_cot)
      [t, ..acc]
    })
    |> list.reverse
  let tai = fn(t: Float) {
    list.fold_until(qd.diem, [], fn(acc, d) {
      case d.0 >. t {
        True -> list.Stop(acc)
        False -> list.Continue(d.1)
      }
    })
  }
  let cot = list.map(mau, tai)
  let o =
    int.range(0, c.so_manh, [], fn(acc, i) {
      [
        list.map(cot, fn(s) {
          list.drop(s, i)
          |> list.first
          |> result.map(fn(m) { int.to_float(m.0) })
          |> result.unwrap(0.0)
        }),
        ..acc
      ]
    })
    |> list.reverse
  BanNhiet(
    tieu_de: "Con mồi trên từng mảnh",
    ghi_chu: "Cùng quỹ đạo ở trên · ô trống: mảnh đã mất hết mồi",
    x: Truc("năm", 0.0, het, False),
    nhan_y: "mảnh",
    hang: int.range(1, c.so_manh + 1, [], fn(acc, i) {
      ["mảnh " <> int.to_string(i), ..acc]
    })
      |> list.reverse,
    o: o,
    tran: case c.p.k {
      Some(k) -> k *. c.quy_mo /. 2.0
      None -> c.x0 *. c.quy_mo *. 2.0
    },
    mau: 0,
    ten: c.ten_moi,
  )
}

fn bang(dong: List(DongSoSanh), c: CaiDat) -> List(String) {
  [
    "   "
      <> string.pad_end("Thiết kế", 22, " ")
      <> string.pad_end("Mất một loài", 15, " ")
      <> string.pad_end("Trung vị năm", 14, " ")
      <> "Mồi / săn mất trước",
    ..list.map(dong, fn(d) {
      let mat = list.length(d.thoi_diem)
      "   "
      <> string.pad_end(d.ten, 22, " ")
      <> string.pad_end(
        int.to_string(mat) <> "/" <> int.to_string(d.so_lan),
        15,
        " ",
      )
      <> string.pad_end(
        case mat * 2 > d.so_lan, trung_vi(d.thoi_diem) {
          True, Ok(t) -> so_nguyen(t)
          _, _ -> "> " <> so_nguyen(c.nam)
        },
        14,
        " ",
      )
      <> int.to_string(d.moi_truoc)
      <> " / "
      <> int.to_string(d.san_truoc)
      <> case d.bung_no {
        0 -> ""
        n -> " · mồi bùng nổ " <> int.to_string(n)
      }
      <> "\n     "
      <> d.mo_ta
    })
  ]
}

/// P(cả hai còn) theo tốc độ di cư, so với một mảnh lớn cùng tổng số.
fn quet_di_cu(
  c: CaiDat,
  h: ngau_so.Hat,
  dong: List(DongSoSanh),
) -> #(bieu_do.BieuDo, List(String)) {
  let diem =
    list.index_map(luoi_di_cu, fn(m, i) {
      let ch = cau_hinh(c, m)
      let st =
        ms.nhieu_lan(
          ch,
          ms.ban_dau(ch, c.x0, c.y0, True),
          c.nam,
          c.lan,
          ngau_so.tach(h, 500 + i),
        )
      let song = st.so_lan - list.length(st.thoi_diem) - st.bung_no
      #(m, int.to_float(song) /. int.to_float(st.so_lan), st)
    })
  let p_lon = case list.drop(dong, 1) |> list.first {
    Ok(d) -> int.to_float(so_song(d)) /. int.to_float(d.so_lan)
    Error(Nil) -> 0.0
  }
  let dong_quet = [
    "   Di cư     P(cả hai còn sau " <> so_nguyen(c.nam) <> " năm)",
    ..list.map(diem, fn(d) {
      let #(lo, cao) =
        g.wilson(
          g.ThongKe(
            { d.2 }.so_lan,
            { d.2 }.so_lan - list.length({ d.2 }.thoi_diem) - { d.2 }.bung_no,
            [],
          ),
        )
      "   "
      <> string.pad_end(so(d.0), 10, " ")
      <> string.pad_end(phan_tram(d.1), 8, " ")
      <> "("
      <> phan_tram(lo)
      <> " – "
      <> phan_tram(cao)
      <> ")"
    })
  ]
  let bd =
    BieuDo(
      tieu_de: "Cả hai loài còn sau "
        <> so_nguyen(c.nam)
        <> " năm, theo tốc độ di cư",
      ghi_chu: "Mô phỏng ngẫu nhiên, "
        <> int.to_string(c.lan)
        <> " lần mỗi điểm · "
        <> int.to_string(c.so_manh)
        <> " mảnh",
      x: Truc("tốc độ di cư / cá thể / năm (thang log)", 0.003, 3.0, True),
      y: Truc("P(cả hai còn)", 0.0, 1.0, False),
      chuoi: [
        Chuoi(
          int.to_string(c.so_manh) <> " mảnh nối nhau",
          0,
          Dam,
          True,
          list.map(diem, fn(d) { #(d.0, d.1) }),
        ),
      ],
      moc: [#(p_lon, "một mảnh lớn cùng tổng số: " <> phan_tram(p_lon))],
    )
  #(bd, dong_quet)
}

fn giai_thich(c: CaiDat, dong: List(DongSoSanh)) -> List(String) {
  let lay = fn(i) { list.drop(dong, i) |> list.first }
  let ket_luan = case lay(1), lay(3) {
    Ok(lon), Ok(noi) ->
      case so_song(noi) > so_song(lon) {
        True -> [
          "   • Ở đây: "
            <> int.to_string(c.so_manh)
            <> " mảnh nối nhau còn đủ hai loài "
            <> int.to_string(so_song(noi))
            <> "/"
            <> int.to_string(noi.so_lan)
            <> " lần, một mảnh lớn cùng tổng số chỉ "
            <> int.to_string(so_song(lon))
            <> "/"
            <> int.to_string(lon.so_lan)
            <> " lần.",
          "     Chia nhỏ và nối lại tốt hơn gộp chung: đây là kết quả của Huffaker.",
        ]
        False -> [
          "   • Ở đây chia nhỏ KHÔNG giúp được ("
          <> int.to_string(so_song(noi))
          <> " so với "
          <> int.to_string(so_song(lon))
          <> " lần còn đủ hai loài). Thử đổi tốc độ di cư (di-cu=), hoặc thêm `quet`.",
        ]
      }
    _, _ -> []
  }
  list.flatten([
    [
      "",
      tieu_de("💡 VÌ SAO NHIỀU MẢNH NHỎ SỐNG LÂU HƠN MỘT MẢNH LỚN", False),
      "   • Trên một mảnh, dao động mạnh đưa mồi (hoặc kẻ săn) về 0 sau vài chu kỳ.",
      "     Gộp thành một mảnh lớn không đổi hình dạng chu kỳ, nên vẫn sụp như vậy.",
      "   • Nhiều mảnh lệch pha: khi một mảnh mất mồi, mảnh bên cạnh vẫn còn, và",
      "     mồi di cư sang tái định cư mảnh trống trước khi kẻ săn tìm tới (bản đồ",
      "     nhiệt: các vệt chéo là \"sóng\" mồi lan quanh vòng).",
      "   • Di cư quá ít: mỗi mảnh tự mất, không ai tái định cư. Di cư quá nhiều:",
      "     các mảnh đồng bộ, cả hệ thành một mảnh lớn. Tốt nhất là ở giữa.",
      "   • Huffaker (1958): ve ăn cam và ve săn mồi trên vài quả cam thì kẻ săn",
      "     xóa sạch mồi rồi chết theo; trên 120 quả cam ngăn bằng rào vaseline",
      "     (làm chậm kẻ săn) và que gỗ (cho mồi thả tơ bay đi), hai loài dao động",
      "     ba đợt trong khoảng 70 tuần. Đây là cơ sở của lý thuyết quần thể nhiều",
      "     mảnh (Levins 1969) và của hành lang sinh thái trong bảo tồn.",
    ],
    ket_luan,
  ])
}

fn luu_svg(c: CaiDat, hinh: List(Hinh)) -> List(String) {
  case c.svg {
    "" -> [
      "",
      "🖼  Thêm svg=<tệp>.svg để lưu các biểu đồ này thành ảnh (tự đổi màu sáng / tối).",
    ]
    tep ->
      case
        hien_thi.ghi_tep(
          tep,
          bieu_do.svg(
            "Nhiều mảnh sống · " <> c.ten_moi <> " ← " <> c.ten_san,
            hinh,
          ),
        )
      {
        Ok(Nil) -> ["", "🖼  Đã lưu ảnh: " <> tep]
        Error(e) -> ["", "❌ Không lưu được ảnh: " <> e]
      }
  }
}
