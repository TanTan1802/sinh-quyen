//// Hàm dựng ngắn gọn cho file dữ liệu, cùng các "bộ biến đổi" dùng với pipe:
////
////     dv(...) |> de_doa([SanBat]) |> bao_ton_tai(["VQG Cát Bà"])
////
//// Mỗi bộ biến đổi trả về một bản ghi MỚI nhờ cú pháp cập nhật bản ghi
//// `Loai(..l, truong: gia_tri)`. Bản cũ không bị sửa.

import gleam/option.{type Option, Some}
import sinh_quyen/loai.{
  type CheDoAn, type Loai, type MoiDeDoa, type NienDai, type TinhTrang, DongVat,
  Loai, Nam, PhanGiai, PhanLoai, ThucVat, TuDuong,
}

pub fn dv(
  ma: String,
  ten: String,
  nganh: String,
  lop: String,
  bo: String,
  ho: String,
  chi: String,
  loai_: String,
  tt: TinhTrang,
  an: CheDoAn,
  thuc_an: List(String),
  dac_huu: Bool,
  ghi: Option(String),
) -> Loai {
  loai.moi(
    ma:,
    ten:,
    phan_loai: PhanLoai(DongVat, nganh, lop, bo, ho, chi, loai_),
    tinh_trang: tt,
    che_do_an: an,
    thuc_an:,
    dac_huu_vn: dac_huu,
    ghi_chu: ghi,
  )
}

pub fn tv(
  ma: String,
  ten: String,
  nganh: String,
  lop: String,
  bo: String,
  ho: String,
  chi: String,
  loai_: String,
  tt: TinhTrang,
  dac_huu: Bool,
  ghi: Option(String),
) -> Loai {
  loai.moi(
    ma:,
    ten:,
    phan_loai: PhanLoai(ThucVat, nganh, lop, bo, ho, chi, loai_),
    tinh_trang: tt,
    che_do_an: TuDuong,
    thuc_an: [],
    dac_huu_vn: dac_huu,
    ghi_chu: ghi,
  )
}

/// Nấm: luôn là sinh vật phân giải, không có danh sách thức ăn.
pub fn nam(
  ma: String,
  ten: String,
  nganh: String,
  lop: String,
  bo: String,
  ho: String,
  chi: String,
  loai_: String,
  tt: TinhTrang,
  dac_huu: Bool,
  ghi: Option(String),
) -> Loai {
  loai.moi(
    ma:,
    ten:,
    phan_loai: PhanLoai(Nam, nganh, lop, bo, ho, chi, loai_),
    tinh_trang: tt,
    che_do_an: PhanGiai,
    thuc_an: [],
    dac_huu_vn: dac_huu,
    ghi_chu: ghi,
  )
}

pub fn de_doa(l: Loai, ds: List(MoiDeDoa)) -> Loai {
  Loai(..l, moi_de_doa: ds)
}

pub fn bao_ton_tai(l: Loai, noi: List(String)) -> Loai {
  Loai(..l, noi_bao_ton: noi)
}

pub fn nien_dai(l: Loai, n: NienDai) -> Loai {
  Loai(..l, nien_dai: n)
}

pub fn mat_tai_vn(l: Loai, nam: Int) -> Loai {
  Loai(..l, tuyet_chung_vn: Some(nam))
}
