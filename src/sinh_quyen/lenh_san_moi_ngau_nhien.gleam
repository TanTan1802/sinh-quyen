//// `quan-the <mồi> <kẻ săn> ngau-nhien`: bản ngẫu nhiên (Gillespie) của
//// cặp mồi – kẻ săn. Chu kỳ tất định sống mãi; bản ngẫu nhiên sớm muộn cũng
//// mất một loài.

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/string
import sinh_quyen/bieu_do.{
  type Hinh, BieuDo, Chuoi, Cot, Dam, Duong, NetDut, Thanh, Truc,
}
import sinh_quyen/gillespie as g
import sinh_quyen/gillespie_san_moi.{
  type KetCuc, CaHaiCon, MoiBungNo, MoiMatTruoc, SanMatTruoc,
} as gsm
import sinh_quyen/hien_thi
import sinh_quyen/ngau_so
import sinh_quyen/quan_the.{type ThamSo, ThamSo} as qt

pub type CaiDat {
  CaiDat(
    ten_moi: String,
    ten_san: String,
    p: ThamSo,
    /// Mật độ ban đầu (như mô hình tất định).
    x0: Float,
    y0: Float,
    /// Số năm của mô hình tất định; mô phỏng ngẫu nhiên chạy gấp 10 lần.
    nam: Float,
    quy_mo: Float,
    lan: Int,
    hat: Int,
    svg: String,
  )
}

const luoi_quy_mo = [0.5, 1.0, 2.0, 5.0]

const lan_quet = 50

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

fn dem(c: CaiDat, v: Float) -> Int {
  int.max(1, float.round(v *. c.quy_mo))
}

fn chan_troi(c: CaiDat) -> Float {
  c.nam *. 10.0
}

/// Biến thể để so sánh: có K thì bỏ K; không có K thì thêm K = 4x*.
fn bien_the(p: ThamSo) -> Result(#(ThamSo, String), Nil) {
  case p.k {
    Some(_) -> Ok(#(ThamSo(..p, k: None), "không có sức chứa (cổ điển)"))
    None ->
      case qt.can_bang(p) {
        Ok(#(x, _)) ->
          Ok(#(
            ThamSo(..p, k: Some(4.0 *. x)),
            "có sức chứa K = 4x* = " <> so_nguyen(4.0 *. x),
          ))
        Error(Nil) -> Error(Nil)
      }
  }
}

fn mo_ta_k(p: ThamSo) -> String {
  case p.k {
    Some(k) -> "có sức chứa K = " <> so_nguyen(k)
    None -> "không có sức chứa (cổ điển)"
  }
}

fn ket_cuc_chu(kc: KetCuc, c: CaiDat) -> String {
  case kc {
    CaHaiCon -> "cả hai loài còn sống sau " <> so_nguyen(chan_troi(c)) <> " năm"
    MoiMatTruoc(t) ->
      c.ten_moi
      <> " mất ở năm "
      <> so(t)
      <> ", "
      <> c.ten_san
      <> " sẽ chết đói theo"
    SanMatTruoc(t) ->
      c.ten_san
      <> " mất ở năm "
      <> so(t)
      <> ", "
      <> c.ten_moi
      <> case c.p.k {
        Some(_) -> " tăng lên tới sức chứa"
        None -> " tăng không giới hạn"
      }
    MoiBungNo(t) ->
      c.ten_moi
      <> " bùng nổ ở năm "
      <> so(t)
      <> ": "
      <> c.ten_san
      <> " đã no, không còn kìm được mồi"
  }
}

pub fn bao_cao(c: CaiDat, mau: Bool) -> String {
  let h = ngau_so.tao(c.hat)
  let x0 = dem(c, c.x0)
  let y0 = dem(c, c.y0)
  let han = chan_troi(c)
  // 1. Một quỹ đạo, vẽ trọn đời (tới lúc mất loài hoặc hết han năm).
  let hq = ngau_so.tach(h, 1000)
  let kc = gsm.ket_cuc(c.p, c.quy_mo, x0, y0, han, hq)
  let het = case kc {
    CaHaiCon -> han
    MoiMatTruoc(t) | SanMatTruoc(t) | MoiBungNo(t) -> float.max(t, 1.0)
  }
  let qd = gsm.quy_dao(c.p, c.quy_mo, x0, y0, het, het /. 300.0, hq)
  let hinh_tg = hinh_thoi_gian(c, qd, het)
  let hinh_pha = hinh_pha(c, qd)
  // 2. Nhiều lần.
  let st = gsm.nhieu_lan(c.p, c.quy_mo, x0, y0, han, c.lan, ngau_so.tach(h, 1))
  let mat = gsm.so_mat(st)
  let #(thap, cao) = g.wilson(g.ThongKe(c.lan, mat, []))
  let moi_n = list.length(st.moi_truoc)
  let san_n = list.length(st.san_truoc)
  let tg = gsm.thoi_diem(st)
  let hinh_cot = case mat >= 5 {
    True ->
      Ok(Cot(
        tieu_de: "Năm mất loài đầu tiên ("
          <> int.to_string(mat)
          <> "/"
          <> int.to_string(c.lan)
          <> " lần)",
        ghi_chu: "Mô phỏng ngẫu nhiên Gillespie · Ω = " <> so(c.quy_mo),
        nhan_x: "năm",
        nhan_y: "số lần",
        khoang: bieu_do.chia_khoang(
          tg,
          0.0,
          bieu_do.tran_dep(list.last(tg) |> result.unwrap(han)),
          10,
        ),
        mau: 1,
      ))
    False -> Error(Nil)
  }
  // 3. Quét quy mô Ω.
  let #(hinh_quet, bang_quet) = quet(c, h)
  let hinh =
    list.flatten([
      [Duong(hinh_tg), Duong(hinh_pha)],
      result.map(hinh_cot, fn(x) { [Thanh(x)] }) |> result.unwrap([]),
      [Duong(hinh_quet)],
    ])
  list.flatten([
    [
      tieu_de(
        "🎲 MỒI – KẺ SĂN NGẪU NHIÊN: " <> c.ten_moi <> " ← " <> c.ten_san,
        mau,
      ),
      "   Quy mô Ω = "
        <> so(c.quy_mo)
        <> " cá thể / đơn vị mật độ · bắt đầu "
        <> int.to_string(x0)
        <> " con mồi, "
        <> int.to_string(y0)
        <> " kẻ săn · "
        <> mo_ta_k(c.p),
      "",
    ],
    bieu_do.ve_terminal(hinh_tg, 60, 12, mau),
    ["", "   Quỹ đạo này: " <> ket_cuc_chu(kc, c) <> ".", ""],
    bieu_do.ve_terminal(hinh_pha, 60, 14, mau),
    [
      "",
      tieu_de("☠ " <> int.to_string(c.lan) <> " LẦN MÔ PHỎNG", mau),
      "   Mất ít nhất một loài trong "
        <> so_nguyen(han)
        <> " năm: "
        <> int.to_string(mat)
        <> "/"
        <> int.to_string(c.lan)
        <> " lần = "
        <> phan_tram(int.to_float(mat) /. int.to_float(c.lan))
        <> "  (khoảng tin cậy 95%: "
        <> phan_tram(thap)
        <> " – "
        <> phan_tram(cao)
        <> ")",
      "   Con mồi mất trước: "
        <> int.to_string(moi_n)
        <> " lần · kẻ săn mất trước: "
        <> int.to_string(san_n)
        <> " lần",
    ],
    case st.bung_no {
      0 -> []
      n -> [
        "   Con mồi bùng nổ (vượt "
        <> so_nguyen(gsm.gioi_han)
        <> " / đơn vị mật độ khi kẻ săn vẫn còn): "
        <> int.to_string(n)
        <> " lần",
      ]
    },
    case trung_vi(tg), tg {
      Ok(m), [dau, ..] -> [
        "   Năm mất loài đầu tiên: sớm nhất "
        <> so_nguyen(dau)
        <> ", trung vị "
        <> so_nguyen(m)
        <> ".",
      ]
      _, _ -> []
    },
    case hinh_cot {
      Ok(cot) -> ["", ..bieu_do.cot_terminal(cot, 40, mau)]
      Error(Nil) -> []
    },
    ["", tieu_de("📏 CÀNG ĐÔNG CÀNG LÂU, NHƯNG NHANH CỠ NÀO?", mau)],
    bang_quet,
    [""],
    bieu_do.ve_terminal(hinh_quet, 60, 12, mau),
    giai_thich(moi_n, san_n),
    luu_svg(c, hinh),
  ])
  |> string.join("\n")
}

fn hinh_thoi_gian(c: CaiDat, qd: gsm.QuyDao, het: Float) -> bieu_do.BieuDo {
  let xs = list.map(qd.diem, fn(d) { #(d.0, int.to_float(d.1)) })
  let ys = list.map(qd.diem, fn(d) { #(d.0, int.to_float(d.2)) })
  let lon =
    list.fold(qd.diem, 1.0, fn(m, d) {
      float.max(m, int.to_float(int.max(d.1, d.2)))
    })
  BieuDo(
    tieu_de: "Một quỹ đạo ngẫu nhiên, trọn đời",
    ghi_chu: "Mô phỏng ngẫu nhiên Gillespie · Ω = "
      <> so(c.quy_mo)
      <> " · hạt "
      <> int.to_string(c.hat),
    x: Truc("năm", 0.0, bieu_do.tran_dep(het), False),
    y: Truc("số cá thể", 0.0, bieu_do.tran_dep(lon *. 1.05), False),
    chuoi: [
      Chuoi(c.ten_moi <> " (con mồi)", 0, Dam, False, xs),
      Chuoi(c.ten_san <> " (kẻ săn)", 1, Dam, False, ys),
    ],
    moc: [],
  )
}

fn hinh_pha(c: CaiDat, qd: gsm.QuyDao) -> bieu_do.BieuDo {
  let kq = qt.mo_phong(c.p, c.x0, c.y0, c.nam, 0.01, 600)
  let td = list.map(kq.diem, fn(d) { #(d.x *. c.quy_mo, d.y *. c.quy_mo) })
  let nn = list.map(qd.diem, fn(d) { #(int.to_float(d.1), int.to_float(d.2)) })
  let lon_x =
    list.fold(list.append(td, nn), 1.0, fn(m, d) { float.max(m, d.0) })
  let lon_y =
    list.fold(list.append(td, nn), 1.0, fn(m, d) { float.max(m, d.1) })
  BieuDo(
    tieu_de: "Mặt phẳng pha: chu kỳ tất định và quỹ đạo ngẫu nhiên",
    ghi_chu: "Tất định: Runge–Kutta 4, "
      <> so_nguyen(c.nam)
      <> " năm · ngẫu nhiên: cùng quỹ đạo ở trên",
    x: Truc(
      c.ten_moi <> " (con mồi)",
      0.0,
      bieu_do.tran_dep(lon_x *. 1.05),
      False,
    ),
    y: Truc(
      c.ten_san <> " (kẻ săn)",
      0.0,
      bieu_do.tran_dep(lon_y *. 1.05),
      False,
    ),
    chuoi: [
      Chuoi("Ngẫu nhiên (Gillespie)", 0, Dam, False, nn),
      Chuoi("Tất định (Lotka–Volterra)", 0, NetDut, False, td),
    ],
    moc: [],
  )
}

type DiemQuet {
  DiemQuet(
    quy_mo: Float,
    /// Trung vị năm mất loài; `Error` nếu quá nửa số lần còn đủ hai loài.
    trung_vi: Result(Float, Nil),
    /// Quá nửa số lần con mồi bùng nổ.
    bung_no: Bool,
  )
}

/// Trung vị năm mất loài đầu tiên theo Ω, cho thiết lập hiện tại và biến thể.
fn quet(c: CaiDat, h: ngau_so.Hat) -> #(bieu_do.BieuDo, List(String)) {
  let han = chan_troi(c)
  let chay = fn(p: ThamSo, j: Int) {
    list.map(luoi_quy_mo, fn(om) {
      let st =
        gsm.nhieu_lan(
          p,
          om,
          int.max(1, float.round(c.x0 *. om)),
          int.max(1, float.round(c.y0 *. om)),
          han,
          lan_quet,
          ngau_so.tach(h, 77 + j * 31 + float.round(om *. 8.0)),
        )
      let tv = case gsm.so_mat(st) * 2 > lan_quet {
        True -> trung_vi(gsm.thoi_diem(st))
        False -> Error(Nil)
      }
      DiemQuet(om, tv, st.bung_no * 2 > lan_quet)
    })
  }
  let hien = chay(c.p, 0)
  let khac = result.map(bien_the(c.p), fn(b) { #(b.1, chay(b.0, 1)) })
  // Quá nửa số lần còn đủ hai loài thì trung vị vượt quá thời gian mô
  // phỏng: vẽ ở mức `han` (đường tham chiếu). Bùng nổ thì không vẽ.
  let diem = fn(ds: List(DiemQuet)) {
    list.filter_map(ds, fn(d) {
      case d.bung_no, d.trung_vi {
        True, _ -> Error(Nil)
        False, Ok(m) -> Ok(#(d.quy_mo, m))
        False, Error(Nil) -> Ok(#(d.quy_mo, han))
      }
    })
  }
  let tat_ca =
    list.flatten([
      diem(hien),
      khac |> result.map(fn(k) { diem(k.1) }) |> result.unwrap([]),
    ])
  let nho = list.fold(tat_ca, han, fn(m, d) { float.min(m, d.1) })
  let #(y_tu, y_den) = bieu_do.khoang_log(nho, han)
  let chuoi =
    [
      Chuoi("Thiết lập hiện tại: " <> mo_ta_k(c.p), 0, Dam, True, diem(hien)),
      ..case khac {
        Ok(#(ten, ds)) -> [Chuoi(ten, 2, Dam, True, diem(ds))]
        Error(Nil) -> []
      }
    ]
    |> list.filter(fn(ch) { ch.diem != [] })
  let o = fn(d: DiemQuet) {
    string.pad_start(
      case d.bung_no, d.trung_vi {
        True, _ -> "bùng nổ"
        False, Ok(m) -> so_nguyen(m)
        False, Error(Nil) -> "> " <> so_nguyen(han)
      },
      8,
      " ",
    )
  }
  let bang = [
    "   Ω      N₀ (mồi, săn)   trung vị năm mất loài: hiện tại"
      <> case khac {
      Ok(#(ten, _)) -> " · " <> ten
      Error(Nil) -> ""
    },
    ..list.index_map(hien, fn(d, i) {
      string.pad_end("   " <> so(d.quy_mo), 10, " ")
      <> string.pad_end(
        "("
          <> int.to_string(int.max(1, float.round(c.x0 *. d.quy_mo)))
          <> ", "
          <> int.to_string(int.max(1, float.round(c.y0 *. d.quy_mo)))
          <> ")",
        16,
        " ",
      )
      <> o(d)
      <> case khac {
        Ok(#(_, ds)) ->
          case list.drop(ds, i) |> list.first {
            Ok(d2) -> "  ·  " <> o(d2)
            Error(Nil) -> ""
          }
        Error(Nil) -> ""
      }
    })
  ]
  let bd =
    BieuDo(
      tieu_de: "Trung vị năm mất loài đầu tiên theo quy mô",
      ghi_chu: "Mô phỏng ngẫu nhiên, "
        <> int.to_string(lan_quet)
        <> " lần mỗi điểm · Ω nhân cả số cá thể ban đầu",
      x: Truc("quy mô Ω (thang log)", 0.5, 5.0, True),
      y: Truc("năm (thang log)", y_tu, y_den, True),
      chuoi: chuoi,
      moc: [#(han, "hết " <> so_nguyen(han) <> " năm mô phỏng")],
    )
  #(bd, bang)
}

fn giai_thich(moi_n: Int, san_n: Int) -> List(String) {
  [
    "",
    tieu_de("💡 VÌ SAO CHU KỲ SỐNG MÃI LẠI KHÔNG SỐNG MÃI", False),
    "   • Mô hình tất định cổ điển có vô số chu kỳ khép kín lồng nhau, mỗi chu",
    "     kỳ ứng với một giá trị của đại lượng bảo toàn V. Không chu kỳ nào hút",
    "     các chu kỳ khác (chúng \"trung tính\").",
    "   • Mỗi lần sinh, mỗi lần bị ăn đẩy quỹ đạo sang chu kỳ bên cạnh. Không",
    "     có lực kéo về, nên V đi lang thang như bước ngẫu nhiên, và chu kỳ",
    "     rộng dần cho tới khi đáy chạm 0. Thời gian chờ tăng gần tỉ lệ thuận",
    "     với quy mô quần thể (Parker & Kamenev 2009).",
    "   • Sức chứa K biến các chu kỳ thành một điểm cân bằng hút: mỗi lần bị",
    "     đẩy ra, quỹ đạo lại xoắn về. Thời gian chờ tăng theo hàm mũ của quy",
    "     mô: đông gấp đôi có thể sống lâu gấp nhiều lần.",
    ..case moi_n > san_n {
      True -> [
        "   • Ở đây con mồi thường mất trước ("
          <> int.to_string(moi_n)
          <> " so với "
          <> int.to_string(san_n)
          <> " lần): ở đáy chu kỳ chỉ còn vài con",
        "     mồi giữa nhiều kẻ săn vừa ăn no. Thí nghiệm ve của Huffaker (1958) chỉ",
        "     duy trì được dao động khi chia môi trường thành nhiều mảnh cho mồi trốn.",
      ]
      False -> [
        "   • Ở đây kẻ săn thường mất trước ("
          <> int.to_string(san_n)
          <> " so với "
          <> int.to_string(moi_n)
          <> " lần): kẻ săn thường ít cá thể hơn",
        "     mồi, nên cùng một dao động thì kẻ săn chạm 0 trước. Các đảo nhỏ của hồ",
        "     Guri (Terborgh và cộng sự 2001) mất kẻ săn trước tiên, rồi con mồi tràn lan.",
      ]
    }
  ]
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
            "Mồi – kẻ săn ngẫu nhiên · " <> c.ten_moi <> " ← " <> c.ten_san,
            hinh,
          ),
        )
      {
        Ok(Nil) -> ["", "🖼  Đã lưu ảnh: " <> tep]
        Error(e) -> ["", "❌ Không lưu được ảnh: " <> e]
      }
  }
}
