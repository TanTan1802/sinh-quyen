import * as $option from "../../../gleam_stdlib/gleam/option.mjs";
import { Some } from "../../../gleam_stdlib/gleam/option.mjs";
import { toList } from "../../gleam.mjs";
import * as $loai from "../../sinh_quyen/loai.mjs";
import { DongVat, Loai, Nam, PhanGiai, PhanLoai, ThucVat, TuDuong } from "../../sinh_quyen/loai.mjs";

export function dv(
  ma,
  ten,
  nganh,
  lop,
  bo,
  ho,
  chi,
  loai_,
  tt,
  an,
  thuc_an,
  dac_huu,
  ghi
) {
  return $loai.moi(
    ma,
    ten,
    new PhanLoai(new DongVat(), nganh, lop, bo, ho, chi, loai_),
    tt,
    an,
    thuc_an,
    dac_huu,
    ghi,
  );
}

export function tv(ma, ten, nganh, lop, bo, ho, chi, loai_, tt, dac_huu, ghi) {
  return $loai.moi(
    ma,
    ten,
    new PhanLoai(new ThucVat(), nganh, lop, bo, ho, chi, loai_),
    tt,
    new TuDuong(),
    toList([]),
    dac_huu,
    ghi,
  );
}

/**
 * Nấm: luôn là sinh vật phân giải, không có danh sách thức ăn.
 */
export function nam(ma, ten, nganh, lop, bo, ho, chi, loai_, tt, dac_huu, ghi) {
  return $loai.moi(
    ma,
    ten,
    new PhanLoai(new Nam(), nganh, lop, bo, ho, chi, loai_),
    tt,
    new PhanGiai(),
    toList([]),
    dac_huu,
    ghi,
  );
}

export function de_doa(l, ds) {
  return new Loai(
    l.ma,
    l.ten,
    l.phan_loai,
    l.tinh_trang,
    l.che_do_an,
    l.thuc_an,
    l.dac_huu_vn,
    l.ghi_chu,
    l.nien_dai,
    ds,
    l.noi_bao_ton,
    l.tuyet_chung_vn,
  );
}

export function bao_ton_tai(l, noi) {
  return new Loai(
    l.ma,
    l.ten,
    l.phan_loai,
    l.tinh_trang,
    l.che_do_an,
    l.thuc_an,
    l.dac_huu_vn,
    l.ghi_chu,
    l.nien_dai,
    l.moi_de_doa,
    noi,
    l.tuyet_chung_vn,
  );
}

export function nien_dai(l, n) {
  return new Loai(
    l.ma,
    l.ten,
    l.phan_loai,
    l.tinh_trang,
    l.che_do_an,
    l.thuc_an,
    l.dac_huu_vn,
    l.ghi_chu,
    n,
    l.moi_de_doa,
    l.noi_bao_ton,
    l.tuyet_chung_vn,
  );
}

export function mat_tai_vn(l, nam) {
  return new Loai(
    l.ma,
    l.ten,
    l.phan_loai,
    l.tinh_trang,
    l.che_do_an,
    l.thuc_an,
    l.dac_huu_vn,
    l.ghi_chu,
    l.nien_dai,
    l.moi_de_doa,
    l.noi_bao_ton,
    new Some(nam),
  );
}
