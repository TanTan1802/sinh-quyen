//// Thời gian địa chất: các kỷ, các lần đại tuyệt chủng, và câu hỏi
//// "hai loài này có từng sống cùng thời không?".
////
//// Mốc thời gian theo Bảng niên đại địa tầng quốc tế (ICS), đơn vị
//// triệu năm trước (Ma).

import gleam/float
import gleam/int
import gleam/list
import gleam/string
import sinh_quyen/loai.{type Loai, DaTuyetChung, HienDai, HoaThachSong}
import sinh_quyen/so

pub type Ky {
  Ky(ma: String, ten: String, dai: String, bat_dau: Float, ket_thuc: Float)
}

pub type DaiTuyetChung {
  DaiTuyetChung(ten: String, thoi_diem: Float, mo_ta: String)
}

pub type CungThoi {
  /// Hai loài cùng tồn tại trong khoảng `tu` → `den` triệu năm trước.
  CungThoi(tu: Float, den: Float)
  /// Hai loài cách nhau `trieu_nam` triệu năm, không bao giờ gặp nhau.
  CachNhau(trieu_nam: Float)
}

pub fn cac_ky() -> List(Ky) {
  [
    Ky("cambri", "Cambri", "Cổ sinh", 538.8, 485.4),
    Ky("ordovic", "Ordovic", "Cổ sinh", 485.4, 443.8),
    Ky("silur", "Silur", "Cổ sinh", 443.8, 419.2),
    Ky("devon", "Devon", "Cổ sinh", 419.2, 358.9),
    Ky("than-da", "Than Đá (Carbon)", "Cổ sinh", 358.9, 298.9),
    Ky("permi", "Permi", "Cổ sinh", 298.9, 251.9),
    Ky("trias", "Trias", "Trung sinh", 251.9, 201.4),
    Ky("jura", "Jura", "Trung sinh", 201.4, 145.0),
    Ky("phan-trang", "Phấn Trắng (Creta)", "Trung sinh", 145.0, 66.0),
    Ky("paleogen", "Paleogen", "Tân sinh", 66.0, 23.03),
    Ky("neogen", "Neogen", "Tân sinh", 23.03, 2.58),
    Ky("de-tu", "Đệ Tứ", "Tân sinh", 2.58, 0.0),
  ]
}

/// "Big Five": năm lần đại tuyệt chủng lớn nhất. Tỷ lệ loài biến mất là
/// ước tính phổ biến trong tài liệu cổ sinh vật học.
pub fn dai_tuyet_chung() -> List(DaiTuyetChung) {
  [
    DaiTuyetChung(
      "Cuối Ordovic",
      443.8,
      "Băng hà và nước biển rút. Khoảng 85% loài biến mất.",
    ),
    DaiTuyetChung(
      "Cuối Devon",
      372.0,
      "Biển thiếu oxy kéo dài. Khoảng 75% loài biến mất, rạn san hô sụp đổ.",
    ),
    DaiTuyetChung(
      "Cuối Permi ('Đại diệt vong')",
      251.9,
      "Núi lửa Siberia phun trào. Khoảng 90% loài biến mất, là lần tồi tệ nhất trong lịch sử.",
    ),
    DaiTuyetChung(
      "Cuối Trias",
      201.4,
      "Núi lửa ở vùng Trung Đại Tây Dương phun trào. Khoảng 75% loài biến mất, mở đường cho khủng long thống trị.",
    ),
    DaiTuyetChung(
      "Cuối Phấn Trắng",
      66.0,
      "Thiên thạch rơi ở Chicxulub (Mexico). Khoảng 75% loài biến mất, trong đó có toàn bộ khủng long không phải chim.",
    ),
  ]
}

pub fn tim_ky(ma: String) -> Result(Ky, Nil) {
  list.find(cac_ky(), fn(k) { k.ma == ma })
}

/// Khoảng thời gian tồn tại của một loài (hoặc dòng dõi của nó).
pub fn khoang(l: Loai) -> #(Float, Float) {
  case l.nien_dai {
    HienDai -> #(0.0, 0.0)
    HoaThachSong(tu:, ..) -> #(tu, 0.0)
    DaTuyetChung(tu:, den:) -> #(tu, den)
  }
}

/// Loài có sống (một phần) trong kỷ `k` không?
pub fn song_trong_ky(l: Loai, k: Ky) -> Bool {
  let #(tu, den) = khoang(l)
  case l.nien_dai {
    // Loài hiện đại: chỉ thuộc kỷ đang diễn ra.
    HienDai -> k.ket_thuc == 0.0
    _ -> den <. k.bat_dau && tu >. k.ket_thuc
  }
}

/// Dòng dõi "hóa thạch sống" xuất hiện trong kỷ `k`?
pub fn xuat_hien_trong_ky(l: Loai, k: Ky) -> Bool {
  case l.nien_dai {
    HoaThachSong(tu:, ..) -> tu <=. k.bat_dau && tu >. k.ket_thuc
    DaTuyetChung(tu:, ..) -> tu <=. k.bat_dau && tu >. k.ket_thuc
    HienDai -> False
  }
}

pub fn cung_thoi(a: Loai, b: Loai) -> CungThoi {
  let #(tu_a, den_a) = khoang(a)
  let #(tu_b, den_b) = khoang(b)
  // Hai khoảng [den, tu] giao nhau nếu đầu muộn nhất ≤ cuối sớm nhất.
  let muon = float.max(den_a, den_b)
  let som = float.min(tu_a, tu_b)
  case muon <=. som {
    True -> CungThoi(tu: som, den: muon)
    False -> CachNhau(muon -. som)
  }
}

/// Nén toàn bộ lịch sử từ đầu kỷ Cambri tới nay vào một ngày 24 giờ.
/// Trả về giờ:phút:giây mà một mốc thời gian rơi vào.
pub fn dong_ho_24h(trieu_nam_truoc: Float) -> String {
  let tong = 538.8
  let giay = { tong -. trieu_nam_truoc } /. tong *. 86_400.0
  let giay = float.round(float.clamp(giay, 0.0, 86_399.0))
  let hai_so = fn(n) { string.pad_start(int.to_string(n), 2, "0") }
  hai_so(giay / 3600)
  <> ":"
  <> hai_so(giay % 3600 / 60)
  <> ":"
  <> hai_so(giay % 60)
}

/// Định dạng số triệu năm kiểu Việt: 0,25 · 66 · 538,8
pub fn dinh_dang(trieu_nam: Float) -> String {
  let s = so.viet(float.to_precision(trieu_nam, 3))
  let s = case string.ends_with(s, ".0") {
    True -> string.drop_end(s, 2)
    False -> s
  }
  string.replace(s, ".", ",")
}
