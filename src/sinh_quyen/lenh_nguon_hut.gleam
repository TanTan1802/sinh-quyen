//// `quan-the <mồi> <kẻ săn> nguon-hut`: mảnh nguồn và mảnh hút (Pulliam
//// 1988). Mảnh nào thật sự giữ quần thể, và phá mảnh nào thì mất nhiều nhất?

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/string
import sinh_quyen/bieu_do.{type Hinh, BieuDo, Chuoi, Dam, Duong, NetDut, Truc}
import sinh_quyen/hien_thi
import sinh_quyen/nguon_hut.{type Manh, CauHinh, Hut, Nguon, Pha} as nh
import sinh_quyen/quan_the.{type ThamSo}
import sinh_quyen/song_song

pub type CaiDat {
  CaiDat(
    ten_moi: String,
    ten_san: String,
    p: ThamSo,
    /// Đã thay K bằng giá trị mặc định của thí nghiệm này.
    mac_dinh_k: Bool,
    so_manh: Int,
    so_nguon: Int,
    /// Mảnh hút làm mồi giảm với tốc độ hut·α mỗi năm khi thưa.
    hut: Float,
    di_cu: Float,
    nam: Float,
    svg: String,
  )
}

pub const so_manh_mac_dinh = 10

pub const so_nguon_mac_dinh = 3

pub const hut_mac_dinh = 0.5

pub const di_cu_mac_dinh = 1.0

pub const k_mac_dinh = 300.0

pub const dt = 0.05

const luoi_di_cu = [0.01, 0.03, 0.1, 0.3, 1.0, 3.0, 10.0, 30.0, 100.0]

fn so(x: Float) -> String {
  bieu_do.so_gon(x)
}

fn lam_tron(x: Float) -> Float {
  case float.absolute_value(x) <. 10.0 {
    True -> int.to_float(float.round(x *. 10.0)) /. 10.0
    False -> int.to_float(float.round(x))
  }
}

fn so_t(x: Float) -> String {
  so(lam_tron(x))
}

fn phan_tram(x: Float) -> String {
  int.to_string(float.round(x *. 100.0)) <> "%"
}

fn tieu_de(s: String, mau: Bool) -> String {
  case mau {
    True -> "\u{1b}[1m" <> s <> "\u{1b}[0m"
    False -> s
  }
}

fn cau_hinh(c: CaiDat, manh: List(Manh), m: Float) -> nh.CauHinh {
  CauHinh(c.p, manh, m, m, dt)
}

fn chay(c: CaiDat, manh: List(Manh), m: Float) -> nh.KetQua {
  let ch = cau_hinh(c, manh, m)
  nh.chay(ch, nh.ban_dau(ch), c.nam, 1.0)
}

fn thiet_ke(c: CaiDat) -> List(Manh) {
  nh.vong(c.so_manh, c.so_nguon, 0.0 -. c.hut)
}

/// Thay mảnh ở các vị trí `chi_so` bằng `moi`.
fn thay(ds: List(Manh), chi_so: List(Int), moi: Manh) -> List(Manh) {
  list.index_map(ds, fn(m, i) {
    case list.contains(chi_so, i) {
      True -> moi
      False -> m
    }
  })
}

/// Phần mồi sống ở mảnh hút.
fn phan_hut(manh: List(Manh), tb: nh.TrangThai) -> Float {
  let #(o_hut, ca) =
    list.fold(list.zip(manh, tb), #(0.0, 0.0), fn(a, d) {
      case d.0 {
        Hut(_) -> #(a.0 +. d.1.0, a.1 +. d.1.0)
        _ -> #(a.0, a.1 +. d.1.0)
      }
    })
  case ca >. 0.0 {
    True -> o_hut /. ca
    False -> 0.0
  }
}

fn ten_manh(m: Manh) -> String {
  case m {
    Nguon -> "nguồn"
    Hut(_) -> "hút"
    Pha -> "bị phá"
  }
}

const mat = 0.01

pub fn bao_cao(c: CaiDat, mau: Bool) -> String {
  let manh = thiet_ke(c)
  let kq = chay(c, manh, c.di_cu)
  let kq0 = chay(c, manh, 0.0)
  let #(tx, ty) = nh.tong(kq.trung_binh)
  let #(tx0, ty0) = nh.tong(kq0.trung_binh)
  let ph = phan_hut(manh, kq.trung_binh)
  let so_hut = c.so_manh - c.so_nguon
  // Thí nghiệm phá / phục hồi, cùng tốc độ di cư.
  let chi_hut = int.range(c.so_nguon, c.so_manh, [], fn(a, i) { [i, ..a] })
  let thi_nghiem = [
    #("Như hiện tại", manh),
    #(
      "Phá hết " <> int.to_string(so_hut) <> " mảnh hút",
      thay(manh, chi_hut, Pha),
    ),
    #("Phá 1 mảnh nguồn (ở rìa)", thay(manh, [0], Pha)),
    #("Phục hồi 1 mảnh hút sát nguồn", thay(manh, [c.so_nguon], Nguon)),
  ]
  let kq_tn =
    song_song.anh_xa(thi_nghiem, fn(t) {
      #(t.0, nh.tong({ chay(c, t.1, c.di_cu) }.trung_binh))
    })
  // Quét tốc độ di cư.
  let quet =
    song_song.anh_xa(luoi_di_cu, fn(m) {
      let k = chay(c, manh, m)
      #(m, nh.tong(k.trung_binh), phan_hut(manh, k.trung_binh))
    })
  let hinh = [
    Duong(hinh_manh(c, manh, kq, kq0)),
    Duong(hinh_quet(c, quet, tx0)),
  ]
  let thuan = nh.tang_rieng(c.p, Nguon)
  let am = nh.tang_rieng(c.p, Hut(0.0 -. c.hut))
  list.flatten([
    [
      tieu_de(
        "🏞  MẢNH NGUỒN – MẢNH HÚT: " <> c.ten_moi <> " ← " <> c.ten_san,
        mau,
      ),
      "   "
        <> int.to_string(c.so_manh)
        <> " mảnh xếp thành vòng: "
        <> int.to_string(c.so_nguon)
        <> " mảnh nguồn liền nhau, "
        <> int.to_string(so_hut)
        <> " mảnh hút · di cư "
        <> so(c.di_cu)
        <> " / cá thể / năm",
      "   "
        <> c.ten_moi
        <> " tự tăng khi thưa: "
        <> so_dau(thuan)
        <> " / năm ở nguồn, "
        <> so_dau(am)
        <> " / năm ở mảnh hút · K = "
        <> case c.p.k {
        Some(k) -> so(k)
        None -> "∞"
      }
        <> case c.mac_dinh_k {
        True -> " (mặc định)"
        False -> ""
      }
        <> ", h = "
        <> so(c.p.h)
        <> " · trung bình "
        <> so(c.nam /. 2.0)
        <> " năm cuối",
      "",
      tieu_de("📍 TỪNG MẢNH (trung bình theo thời gian)", mau),
      "   Mảnh  Loại     "
        <> string.pad_end(c.ten_moi, 12, " ")
        <> string.pad_end(c.ten_san, 12, " ")
        <> "Mồi xuất (+) / nhập (−) mỗi năm",
    ],
    list.index_map(list.zip(manh, list.zip(kq.trung_binh, kq.dong)), fn(d, i) {
      let #(m, #(#(x, y), #(dx, _))) = d
      "   "
      <> string.pad_end(int.to_string(i + 1), 6, " ")
      <> string.pad_end(ten_manh(m), 9, " ")
      <> string.pad_end(so_t(x), 12, " ")
      <> string.pad_end(so_t(y), 12, " ")
      <> so_dau(lam_tron(dx))
    }),
    [
      "   Cả vùng        "
        <> string.pad_end(so_t(tx), 12, " ")
        <> string.pad_end(so_t(ty), 12, " "),
      "",
      "   Không di cư: mảnh hút trống, cả vùng có "
        <> so_t(tx0)
        <> " "
        <> string.lowercase(c.ten_moi)
        <> ", "
        <> so_t(ty0)
        <> " "
        <> string.lowercase(c.ten_san)
        <> ".",
      "   Có di cư: mảnh hút giữ "
        <> phan_tram(ph)
        <> " số "
        <> string.lowercase(c.ten_moi)
        <> ", dù tự chúng không nuôi nổi một con.",
      "",
    ],
    bieu_do.ve_terminal(hinh_manh(c, manh, kq, kq0), 60, 10, mau),
    [
      "",
      tieu_de(
        "🪓 PHÁ MẢNH NÀO THÌ MẤT NHIỀU NHẤT? (cùng di cư " <> so(c.di_cu) <> ")",
        mau,
      ),
      "   Thiết kế                         "
        <> string.pad_end(c.ten_moi, 16, " ")
        <> c.ten_san,
    ],
    list.map(kq_tn, fn(t) {
      let #(ten, #(x, y)) = t
      "   "
      <> string.pad_end(ten, 33, " ")
      <> string.pad_end(so_t(x) <> " " <> doi(x, tx), 16, " ")
      <> so_t(y)
      <> " "
      <> doi(y, ty)
    }),
    [
      "",
      tieu_de("🧭 DI CƯ BAO NHIÊU THÌ TỐT? (quét tốc độ di cư)", mau),
      "   Di cư    "
        <> string.pad_end(c.ten_moi, 12, " ")
        <> string.pad_end(c.ten_san, 12, " ")
        <> "Ở mảnh hút   Kết cục",
      "   0        "
        <> string.pad_end(so_t(tx0), 12, " ")
        <> string.pad_end(so_t(ty0), 12, " ")
        <> "0%           cả hai loài còn",
    ],
    list.map(quet, fn(d) {
      let #(m, #(x, y), p) = d
      "   "
      <> string.pad_end(so(m), 9, " ")
      <> string.pad_end(so_t(x), 12, " ")
      <> string.pad_end(so_t(y), 12, " ")
      <> string.pad_end(
        case x <. mat {
          True -> "—"
          False -> phan_tram(p)
        },
        13,
        " ",
      )
      <> ket_cuc(c, x, y)
    }),
    [""],
    bieu_do.ve_terminal(hinh_quet(c, quet, tx0), 60, 10, mau),
    giai_thich(c, tx, tx0, ph, kq_tn, quet),
    luu_svg(c, hinh),
  ])
  |> string.join("\n")
}

fn so_dau(x: Float) -> String {
  case x >. 0.0 {
    True -> "+" <> so(x)
    False ->
      case x <. 0.0 {
        True -> "−" <> so(0.0 -. x)
        False -> "0"
      }
  }
}

/// "mất 32%" / "thêm 15%" so với giá trị gốc.
fn doi_chu(x: Float, goc: Float) -> String {
  let r = float.round({ x /. goc -. 1.0 } *. 100.0)
  case r {
    0 -> "gần như không đổi"
    _ if r > 0 -> "thêm " <> int.to_string(r) <> "%"
    _ -> "mất " <> int.to_string(0 - r) <> "%"
  }
}

/// "(−32%)" so với giá trị gốc.
fn doi(x: Float, goc: Float) -> String {
  case goc >. 0.0 {
    False -> ""
    True -> {
      let r = float.round({ x /. goc -. 1.0 } *. 100.0)
      case r {
        0 -> "(như cũ)"
        _ if r > 0 -> "(+" <> int.to_string(r) <> "%)"
        _ -> "(−" <> int.to_string(0 - r) <> "%)"
      }
    }
  }
}

fn ket_cuc(c: CaiDat, x: Float, y: Float) -> String {
  case x <. mat, y <. mat {
    True, _ -> "cả hai mất (nguồn bị hút cạn)"
    _, True -> c.ten_san <> " mất"
    _, _ -> "cả hai loài còn"
  }
}

fn hinh_manh(
  c: CaiDat,
  manh: List(Manh),
  kq: nh.KetQua,
  kq0: nh.KetQua,
) -> bieu_do.BieuDo {
  let diem = fn(tb: nh.TrangThai, chon: fn(#(Float, Float)) -> Float) {
    list.index_map(tb, fn(o, i) { #(int.to_float(i + 1), chon(o)) })
  }
  let lon =
    list.fold(list.append(kq.trung_binh, kq0.trung_binh), 1.0, fn(a, o) {
      float.max(a, float.max(o.0, o.1))
    })
  let nguon = list.length(list.filter(manh, fn(m) { m == Nguon }))
  BieuDo(
    tieu_de: "Mảnh hút chỉ có mồi khi có người từ nguồn sang",
    ghi_chu: "Mảnh 1–"
      <> int.to_string(nguon)
      <> " là nguồn, còn lại là mảnh hút (xếp vòng: mảnh "
      <> int.to_string(c.so_manh)
      <> " sát mảnh 1) · trung bình theo thời gian",
    x: Truc("mảnh", 1.0, int.to_float(c.so_manh), False),
    y: Truc("mật độ", 0.0, bieu_do.tran_dep(lon), False),
    chuoi: [
      Chuoi(
        c.ten_moi <> ", không di cư",
        0,
        NetDut,
        False,
        diem(kq0.trung_binh, fn(o) { o.0 }),
      ),
      Chuoi(
        c.ten_moi <> ", di cư " <> so(c.di_cu),
        0,
        Dam,
        True,
        diem(kq.trung_binh, fn(o) { o.0 }),
      ),
      Chuoi(
        c.ten_san <> ", di cư " <> so(c.di_cu),
        1,
        Dam,
        True,
        diem(kq.trung_binh, fn(o) { o.1 }),
      ),
    ],
    moc: [],
  )
}

fn hinh_quet(
  c: CaiDat,
  quet: List(#(Float, #(Float, Float), Float)),
  tx0: Float,
) -> bieu_do.BieuDo {
  let lon = list.fold(quet, tx0, fn(a, d) { float.max(a, d.1.0) })
  BieuDo(
    tieu_de: "Di cư vừa phải nuôi được nhiều nhất; quá nhiều thì nguồn cạn",
    ghi_chu: "Tổng cả vùng (trung bình theo thời gian) · trục ngang thang log",
    x: Truc("tốc độ di cư (mỗi cá thể / năm, thang log)", 0.01, 100.0, True),
    y: Truc("tổng cả vùng", 0.0, bieu_do.tran_dep(lon), False),
    chuoi: [
      Chuoi(c.ten_moi, 0, Dam, True, list.map(quet, fn(d) { #(d.0, d.1.0) })),
      Chuoi(c.ten_san, 1, Dam, True, list.map(quet, fn(d) { #(d.0, d.1.1) })),
    ],
    moc: [#(tx0, c.ten_moi <> " khi không di cư: " <> so_t(tx0))],
  )
}

fn giai_thich(
  c: CaiDat,
  tx: Float,
  tx0: Float,
  ph: Float,
  kq_tn: List(#(String, #(Float, Float))),
  quet: List(#(Float, #(Float, Float), Float)),
) -> List(String) {
  let lay = fn(i) {
    case list.drop(kq_tn, i) |> list.first {
      Ok(#(_, #(x, _))) -> x
      Error(Nil) -> tx
    }
  }
  let pha_hut = lay(1)
  let pha_nguon = lay(2)
  let tot_nhat =
    list.fold(quet, #(0.0, tx0), fn(a, d) {
      case d.1.0 >. a.1 {
        True -> #(d.0, d.1.0)
        False -> a
      }
    })
  let san_mat = list.find(quet, fn(d) { d.1.1 <. mat })
  let moi_mat = list.find(quet, fn(d) { d.1.0 <. mat })
  let moi = string.lowercase(c.ten_moi)
  let manh = thiet_ke(c)
  let tb_r =
    list.fold(manh, 0.0, fn(a, m) { a +. nh.tang_rieng(c.p, m) })
    /. int.to_float(c.so_manh)
  list.flatten([
    [
      "",
      tieu_de("💡 NGUỒN VÀ HÚT", False),
      "   • Mảnh nguồn sinh nhiều hơn chết, phần thừa đi nơi khác. Mảnh hút chết",
      "     nhiều hơn sinh: không có người đến thì trống (Pulliam 1988).",
      "   • Ở đây mảnh hút giữ "
        <> phan_tram(ph)
        <> " số "
        <> moi
        <> " dù ở đó chết nhiều",
      "     hơn sinh: số đó chỉ còn nhờ dòng từ nguồn sang. Phá cả "
        <> int.to_string(c.so_manh - c.so_nguon)
        <> " mảnh hút thì cả vùng",
      "     "
        <> doi_chu(pha_hut, tx)
        <> ", còn phá chỉ MỘT mảnh nguồn thì "
        <> doi_chu(pha_nguon, tx)
        <> ".",
      "     Bảo tồn: đừng chỉ đếm cá thể, hãy tìm xem mảnh nào sinh ra chúng.",
      "   • Kẻ săn theo di cư vào mảnh hút, nơi ít mồi, rồi chết đói; vì thế di cư",
      "     làm tổng "
        <> moi
        <> " tăng: "
        <> so_t(tx0)
        <> " khi không di cư, nhiều nhất "
        <> so_t(tot_nhat.1)
        <> " ở di cư "
        <> so(tot_nhat.0)
        <> ".",
    ],
    case san_mat, moi_mat {
      Ok(s), Ok(m) -> [
        "   • Di cư quá nhiều: cả vùng hòa thành một mảnh trung bình, nơi "
          <> moi
          <> " tự tăng",
        "     "
          <> so_dau(lam_tron(tb_r *. 100.0) /. 100.0)
          <> " / năm. Kẻ săn mất ở di cư "
          <> so(s.0)
          <> ", rồi ở di cư "
          <> so(m.0)
          <> " cả "
          <> moi
          <> " cũng mất:",
        "     mảnh hút đã hút cạn nguồn.",
      ]
      Ok(s), Error(Nil) -> [
        "   • Di cư quá nhiều: kẻ săn mất từ di cư "
        <> so(s.0)
        <> " (mảnh hút giết chúng nhanh hơn nguồn nuôi).",
      ]
      Error(Nil), Ok(m) -> [
        "   • Di cư quá nhiều: " <> moi <> " mất từ di cư " <> so(m.0) <> ".",
      ]
      Error(Nil), Error(Nil) -> []
    },
    [
      "   • Cách tính: tất định, RK4 bước "
        <> so(dt)
        <> " năm trong mỗi mảnh, di cư chia đều sang hai",
      "     mảnh bên cạnh. Mảnh bị phá: ai vào cũng chết.",
    ],
  ])
}

fn luu_svg(c: CaiDat, hinh: List(Hinh)) -> List(String) {
  case c.svg {
    "" -> [
      "",
      "🖼  Thêm svg=<tệp>.svg để lưu biểu đồ thành ảnh (tự đổi màu sáng / tối).",
    ]
    tep ->
      case
        hien_thi.ghi_tep(
          tep,
          bieu_do.svg(
            "Mảnh nguồn – mảnh hút · " <> c.ten_moi <> " ← " <> c.ten_san,
            hinh,
          ),
        )
      {
        Ok(Nil) -> ["", "🖼  Đã lưu ảnh: " <> tep]
        Error(e) -> ["", "❌ Không lưu được ảnh: " <> e]
      }
  }
}

pub fn mac_dinh_k(p: ThamSo) -> #(ThamSo, Bool) {
  case p.k {
    None -> #(quan_the.ThamSo(..p, k: Some(k_mac_dinh)), True)
    Some(_) -> #(p, False)
  }
}
