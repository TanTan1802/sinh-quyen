//// `quan-the <mồi> <kẻ săn> luoi`: cặp mồi – kẻ săn trên lưới N × N mảnh,
//// nơi dao động tại chỗ tự tổ chức thành sóng tròn và sóng xoắn ốc.

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/string
import sinh_quyen/bieu_do.{
  type Hinh, BanLuoi, BieuDo, Chuoi, Dam, Duong, Mo, Truc,
}
import sinh_quyen/hien_thi
import sinh_quyen/luoi_2d.{type KhoiDau, DongBo, GaySong, MotDiem, NgauNhien} as l2
import sinh_quyen/quan_the.{type ThamSo} as qt

pub type CaiDat {
  CaiDat(
    ten_moi: String,
    ten_san: String,
    p: ThamSo,
    mac_dinh_kh: Bool,
    n: Int,
    di_cu: Float,
    khoi_dau: KhoiDau,
    nam: Float,
    svg: String,
  )
}

pub const n_mac_dinh = 60

/// Đọc `dau=`.
pub fn doc_khoi_dau(s: String, hat: Int) -> Result(KhoiDau, String) {
  case s {
    "xoay" | "gay-song" -> Ok(GaySong)
    "ngau-nhien" -> Ok(NgauNhien(hat))
    "diem" -> Ok(MotDiem)
    "dong" | "dong-bo" -> Ok(DongBo)
    _ ->
      Error(
        "'dau' phải là xoay (mặt sóng gãy), ngau-nhien, diem (kẻ săn xâm nhập ở giữa) hoặc dong (mọi mảnh đồng bộ).",
      )
  }
}

fn so(x: Float) -> String {
  bieu_do.so_gon(x)
}

fn so_nguyen(x: Float) -> String {
  bieu_do.so_gon(int.to_float(float.round(x)))
}

fn tieu_de(s: String, mau: Bool) -> String {
  case mau {
    True -> "\u{1b}[1m" <> s <> "\u{1b}[0m"
    False -> s
  }
}

fn ten_khoi_dau(kd: KhoiDau) -> String {
  case kd {
    GaySong -> "một mặt sóng bị cắt đứt"
    NgauNhien(h) ->
      "mỗi mảnh một pha ngẫu nhiên (hạt " <> int.to_string(h) <> ")"
    MotDiem -> "mồi phủ kín, kẻ săn xâm nhập ở giữa"
    DongBo -> "mọi mảnh giống hệt nhau (đồng bộ)"
  }
}

pub fn bao_cao(c: CaiDat, mau: Bool) -> String {
  let ch = l2.CauHinh(c.p, c.n, c.di_cu, c.di_cu, 0.1)
  case l2.ban_dau(ch, c.khoi_dau) {
    Error(Nil) ->
      "❌ Cặp này không có điểm cân bằng chung (kẻ săn không thể tồn tại), nên không có sóng."
    Ok(l0) -> {
      let moc = [0.0, c.nam /. 3.0, c.nam *. 2.0 /. 3.0, c.nam]
      let kq = l2.chay(ch, l0, c.nam, c.nam /. 200.0, moc)
      bao_cao_kq(c, kq, mau)
    }
  }
}

fn bao_cao_kq(c: CaiDat, kq: l2.KetQua, mau: Bool) -> String {
  let #(xs, ys) = kq.can_bang
  let tran = case c.p.k {
    Some(k) -> k *. 0.8
    None -> xs *. 3.0
  }
  let anh = fn(ds: List(#(Float, l2.Luoi))) {
    list.map(ds, fn(k) {
      #(
        "năm " <> so_nguyen(k.0),
        list.map(k.1, fn(hang) { list.map(hang, fn(o) { o.0 }) }),
      )
    })
  }
  let ban_luoi = fn(ds) {
    BanLuoi(
      tieu_de: c.ten_moi
        <> " trên lưới "
        <> int.to_string(c.n)
        <> " × "
        <> int.to_string(c.n)
        <> " mảnh",
      ghi_chu: "Khởi đầu: "
        <> ten_khoi_dau(c.khoi_dau)
        <> " · di cư "
        <> so(c.di_cu)
        <> " / cá thể / năm",
      khung: anh(ds),
      tran: tran,
      mau: 0,
      ten: c.ten_moi,
    )
  }
  let hai_cuoi = list.drop(kq.khung, int.max(list.length(kq.khung) - 2, 0))
  let loi = list.map(kq.khung, fn(k) { #(k.0, l2.loi_xoay(k.1, kq.can_bang)) })
  let bd = hinh_chuoi(c, kq)
  // Biên độ ở nửa sau (bỏ giai đoạn chuyển tiếp).
  let nua = list.drop(kq.chuoi, list.length(kq.chuoi) / 2)
  let tam = fn(chon: fn(l2.Diem) -> Float) {
    list.fold(nua, #(1.0e300, 0.0), fn(a, d) {
      #(float.min(a.0, chon(d)), float.max(a.1, chon(d)))
    })
  }
  let mot = tam(fn(d) { d.moi_giua })
  let ca = tam(fn(d) { d.moi })
  let hinh: List(Hinh) = [bieu_do.Luoi(ban_luoi(kq.khung)), Duong(bd)]
  list.flatten([
    [
      tieu_de("🌀 LƯỚI 2 CHIỀU: " <> c.ten_moi <> " ← " <> c.ten_san, mau),
      "   "
        <> int.to_string(c.n)
        <> " × "
        <> int.to_string(c.n)
        <> " mảnh · di cư "
        <> so(c.di_cu)
        <> " / cá thể / năm sang bốn mảnh kề · "
        <> so_nguyen(c.nam)
        <> " năm · tất định (quy mô lớn)",
      "   Mỗi mảnh: "
        <> case c.p.k {
        Some(k) -> "K = " <> so_nguyen(k)
        None -> "không có K"
      }
        <> ", h = "
        <> so(c.p.h)
        <> case c.mac_dinh_kh {
        True -> " (mặc định; đặt k=, h= để đổi)"
        False -> ""
      }
        <> " · cân bằng "
        <> so_nguyen(xs)
        <> " mồi, "
        <> so(int.to_float(float.round(ys *. 10.0)) /. 10.0)
        <> " kẻ săn · "
        <> trang_thai(c.p),
      "",
    ],
    bieu_do.luoi_terminal(ban_luoi(hai_cuoi), 36, mau),
    ["", tieu_de("🧭 LÕI XOÁY (điểm mà mọi pha của chu kỳ gặp nhau)", mau)],
    list.map(loi, fn(d) {
      let #(t, #(thuan, nghich)) = d
      "   năm "
      <> string.pad_end(so_nguyen(t), 6, " ")
      <> string.pad_start(int.to_string(thuan + nghich), 5, " ")
      <> " lõi  ("
      <> int.to_string(thuan)
      <> " quay thuận, "
      <> int.to_string(nghich)
      <> " quay nghịch)"
    }),
    [""],
    bieu_do.ve_terminal(bd, 60, 10, mau),
    [
      "",
      tieu_de("📏 MỘT MẢNH SO VỚI CẢ VÙNG (nửa sau của mô phỏng)", mau),
      "   Mảnh ở giữa:      "
        <> c.ten_moi
        <> " từ "
        <> so(lam_tron(mot.0))
        <> " đến "
        <> so(lam_tron(mot.1))
        <> ti_so(mot),
      "   Trung bình vùng:  "
        <> c.ten_moi
        <> " từ "
        <> so(lam_tron(ca.0))
        <> " đến "
        <> so(lam_tron(ca.1))
        <> ti_so(ca),
    ],
    giai_thich(c, loi),
    luu_svg(c, hinh),
  ])
  |> string.join("\n")
}

fn lam_tron(x: Float) -> Float {
  case x <. 10.0 {
    True -> int.to_float(float.round(x *. 10.0)) /. 10.0
    False -> int.to_float(float.round(x))
  }
}

fn ti_so(t: #(Float, Float)) -> String {
  case t.0 >. 0.0 {
    True -> " (gấp " <> so(lam_tron(t.1 /. t.0)) <> " lần)"
    False -> " (chạm 0)"
  }
}

fn trang_thai(p: ThamSo) -> String {
  case qt.on_dinh(p) {
    qt.KhongOnDinh -> "mỗi mảnh tự dao động (chu kỳ giới hạn)"
    qt.TrungTinh -> "chu kỳ trung tính: sóng yếu, không có chu kỳ giới hạn"
    qt.HoiTu -> "mỗi mảnh hội tụ về cân bằng: sóng sẽ tắt dần"
    qt.KhongCanBang -> "kẻ săn không thể tồn tại"
  }
}

fn hinh_chuoi(c: CaiDat, kq: l2.KetQua) -> bieu_do.BieuDo {
  let lay = fn(chon: fn(l2.Diem) -> Float) {
    list.map(kq.chuoi, fn(d) { #(d.nam, float.max(chon(d), 0.01)) })
  }
  let lon =
    list.fold(kq.chuoi, 1.0, fn(m, d) {
      float.max(m, float.max(d.moi_giua, d.moi))
    })
  let #(tu, den) = bieu_do.khoang_log(0.1, lon)
  BieuDo(
    tieu_de: "Một mảnh dao động mạnh, cả vùng thì êm hơn",
    ghi_chu: "Mật độ theo thời gian · trục đứng thang log",
    x: Truc("năm", 0.0, c.nam, False),
    y: Truc("mật độ (thang log)", tu, den, True),
    chuoi: [
      Chuoi(
        c.ten_moi <> " ở mảnh giữa",
        0,
        Mo,
        False,
        lay(fn(d) { d.moi_giua }),
      ),
      Chuoi(
        c.ten_moi <> ", trung bình vùng",
        0,
        Dam,
        False,
        lay(fn(d) { d.moi }),
      ),
      Chuoi(
        c.ten_san <> ", trung bình vùng",
        1,
        Dam,
        False,
        lay(fn(d) { d.san }),
      ),
    ],
    moc: [],
  )
}

fn giai_thich(c: CaiDat, loi: List(#(Float, #(Int, Int)))) -> List(String) {
  let cuoi = case list.last(loi) {
    Ok(#(_, #(a, b))) -> a + b
    Error(Nil) -> 0
  }
  let theo_dau = case c.khoi_dau {
    GaySong -> [
      "   • Ở đây: hai đầu của mặt sóng bị cắt cuộn lại thành "
        <> int.to_string(cuoi)
        <> " lõi xoáy,",
      "     một quay thuận, một quay nghịch, và từ đó phát ra sóng xoắn ốc.",
    ]
    NgauNhien(_) -> [
      "   • Ở đây: pha ngẫu nhiên tạo hàng trăm lõi xoáy lúc đầu; các cặp lõi ngược",
      "     chiều gặp nhau thì triệt tiêu, nên còn "
        <> int.to_string(cuoi)
        <> " lõi ở năm "
        <> so_nguyen(c.nam)
        <> ".",
    ]
    MotDiem -> [
      "   • Ở đây: kẻ săn lan ra thành vòng tròn (sóng xâm lấn). Phía sau mặt",
      "     sóng, dao động có thể vỡ thành xoắn ốc nhỏ: còn "
        <> int.to_string(cuoi)
        <> " lõi ở năm "
        <> so_nguyen(c.nam)
        <> ".",
    ]
    DongBo -> [
      "   • Ở đây: mọi mảnh giống hệt nhau nên dao động cùng nhịp mãi mãi, không có",
      "     sóng ("
        <> int.to_string(cuoi)
        <> " lõi). Thêm `ngau-nhien` để xem nhiễu phá vỡ sự đồng bộ này.",
    ]
  }
  list.flatten([
    [
      "",
      tieu_de("💡 VÌ SAO CÓ SÓNG", False),
      "   • Mỗi mảnh tự dao động. Di cư kéo mảnh bên cạnh theo sau, chậm hơn một",
      "     chút, nên pha lệch dần theo khoảng cách: đó là sóng. Nơi mọi pha gặp",
      "     nhau là lõi xoáy, sóng quay quanh nó như cánh quạt.",
    ],
    theo_dau,
    [
      "   • Từng mảnh vẫn suýt mất mồi mỗi chu kỳ, nhưng ở cùng lúc luôn có mảnh",
      "     đang đông: cả vùng êm hơn nhiều (như thí nghiệm Huffaker, `manh-song`).",
      "   • Ngoài thực địa: sóng bùng phát sâu cuốn lá thông rụng lá lan qua dãy Alps",
      "     (Bjørnstad và cộng sự, 2002); sóng chu kỳ chuột đồng ở Kielder, Anh",
      "     (Lambin và cộng sự, 1998). Mô hình vật chủ – ký sinh trên lưới: Hassell,",
      "     Comins và May (1991).",
      "   • Đổi di-cu= để đổi bề rộng sóng (tăng theo căn bậc hai của di cư);",
      "     dau=ngau-nhien hoặc dau=diem để đổi cách khởi đầu.",
    ],
  ])
}

fn luu_svg(c: CaiDat, hinh: List(Hinh)) -> List(String) {
  case c.svg {
    "" -> [
      "",
      "🖼  Thêm svg=<tệp>.svg để lưu bốn ảnh lưới và biểu đồ (tự đổi màu sáng / tối).",
    ]
    tep ->
      case
        hien_thi.ghi_tep(
          tep,
          bieu_do.svg(
            "Lưới 2 chiều · " <> c.ten_moi <> " ← " <> c.ten_san,
            hinh,
          ),
        )
      {
        Ok(Nil) -> ["", "🖼  Đã lưu ảnh: " <> tep]
        Error(e) -> ["", "❌ Không lưu được ảnh: " <> e]
      }
  }
}
