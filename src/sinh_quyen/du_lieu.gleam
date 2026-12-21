//// Toàn bộ dữ liệu: động vật, thực vật, nấm đang sống, các hệ sinh thái
//// đặc trưng và sinh vật tiền sử.
////
//// Dữ liệu dùng để học. Tình trạng IUCN có thể đã đổi; số nào chưa chắc
//// thì để `ChuaXacMinh`. Kiểm tra lại trên iucnredlist.org trước khi trích dẫn.

import gleam/list
import sinh_quyen/du_lieu/dong_vat
import sinh_quyen/du_lieu/he_sinh_thai
import sinh_quyen/du_lieu/nam
import sinh_quyen/du_lieu/thuc_vat
import sinh_quyen/du_lieu/tien_su
import sinh_quyen/loai.{type Loai}

pub fn tat_ca() -> List(Loai) {
  list.flatten([
    dong_vat.tat_ca(),
    he_sinh_thai.tat_ca(),
    thuc_vat.tat_ca(),
    nam.tat_ca(),
    tien_su.tat_ca(),
  ])
}

/// Chỉ các loài đang sống (bỏ hóa thạch).
pub fn dang_song() -> List(Loai) {
  list.filter(tat_ca(), loai.dang_song)
}
