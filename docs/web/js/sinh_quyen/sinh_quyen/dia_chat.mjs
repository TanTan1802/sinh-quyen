import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import * as $string from "../../gleam_stdlib/gleam/string.mjs";
import { toList, CustomType as $CustomType, divideFloat } from "../gleam.mjs";
import * as $loai from "../sinh_quyen/loai.mjs";
import { DaTuyetChung, HienDai, HoaThachSong } from "../sinh_quyen/loai.mjs";
import * as $so from "../sinh_quyen/so.mjs";

export class Ky extends $CustomType {
  constructor(ma, ten, dai, bat_dau, ket_thuc) {
    super();
    this.ma = ma;
    this.ten = ten;
    this.dai = dai;
    this.bat_dau = bat_dau;
    this.ket_thuc = ket_thuc;
  }
}
export const Ky$Ky = (ma, ten, dai, bat_dau, ket_thuc) =>
  new Ky(ma, ten, dai, bat_dau, ket_thuc);
export const Ky$isKy = (value) => value instanceof Ky;
export const Ky$Ky$ma = (value) => value.ma;
export const Ky$Ky$0 = (value) => value.ma;
export const Ky$Ky$ten = (value) => value.ten;
export const Ky$Ky$1 = (value) => value.ten;
export const Ky$Ky$dai = (value) => value.dai;
export const Ky$Ky$2 = (value) => value.dai;
export const Ky$Ky$bat_dau = (value) => value.bat_dau;
export const Ky$Ky$3 = (value) => value.bat_dau;
export const Ky$Ky$ket_thuc = (value) => value.ket_thuc;
export const Ky$Ky$4 = (value) => value.ket_thuc;

export class DaiTuyetChung extends $CustomType {
  constructor(ten, thoi_diem, mo_ta) {
    super();
    this.ten = ten;
    this.thoi_diem = thoi_diem;
    this.mo_ta = mo_ta;
  }
}
export const DaiTuyetChung$DaiTuyetChung = (ten, thoi_diem, mo_ta) =>
  new DaiTuyetChung(ten, thoi_diem, mo_ta);
export const DaiTuyetChung$isDaiTuyetChung = (value) =>
  value instanceof DaiTuyetChung;
export const DaiTuyetChung$DaiTuyetChung$ten = (value) => value.ten;
export const DaiTuyetChung$DaiTuyetChung$0 = (value) => value.ten;
export const DaiTuyetChung$DaiTuyetChung$thoi_diem = (value) => value.thoi_diem;
export const DaiTuyetChung$DaiTuyetChung$1 = (value) => value.thoi_diem;
export const DaiTuyetChung$DaiTuyetChung$mo_ta = (value) => value.mo_ta;
export const DaiTuyetChung$DaiTuyetChung$2 = (value) => value.mo_ta;

/**
 * Hai loài cùng tồn tại trong khoảng `tu` → `den` triệu năm trước.
 */
export class CungThoi extends $CustomType {
  constructor(tu, den) {
    super();
    this.tu = tu;
    this.den = den;
  }
}
export const CungThoi$CungThoi = (tu, den) => new CungThoi(tu, den);
export const CungThoi$isCungThoi = (value) => value instanceof CungThoi;
export const CungThoi$CungThoi$tu = (value) => value.tu;
export const CungThoi$CungThoi$0 = (value) => value.tu;
export const CungThoi$CungThoi$den = (value) => value.den;
export const CungThoi$CungThoi$1 = (value) => value.den;

/**
 * Hai loài cách nhau `trieu_nam` triệu năm, không bao giờ gặp nhau.
 */
export class CachNhau extends $CustomType {
  constructor(trieu_nam) {
    super();
    this.trieu_nam = trieu_nam;
  }
}
export const CungThoi$CachNhau = (trieu_nam) => new CachNhau(trieu_nam);
export const CungThoi$isCachNhau = (value) => value instanceof CachNhau;
export const CungThoi$CachNhau$trieu_nam = (value) => value.trieu_nam;
export const CungThoi$CachNhau$0 = (value) => value.trieu_nam;

export function cac_ky() {
  return toList([
    new Ky("cambri", "Cambri", "Cổ sinh", 538.8, 485.4),
    new Ky("ordovic", "Ordovic", "Cổ sinh", 485.4, 443.8),
    new Ky("silur", "Silur", "Cổ sinh", 443.8, 419.2),
    new Ky("devon", "Devon", "Cổ sinh", 419.2, 358.9),
    new Ky("than-da", "Than Đá (Carbon)", "Cổ sinh", 358.9, 298.9),
    new Ky("permi", "Permi", "Cổ sinh", 298.9, 251.9),
    new Ky("trias", "Trias", "Trung sinh", 251.9, 201.4),
    new Ky("jura", "Jura", "Trung sinh", 201.4, 145.0),
    new Ky("phan-trang", "Phấn Trắng (Creta)", "Trung sinh", 145.0, 66.0),
    new Ky("paleogen", "Paleogen", "Tân sinh", 66.0, 23.03),
    new Ky("neogen", "Neogen", "Tân sinh", 23.03, 2.58),
    new Ky("de-tu", "Đệ Tứ", "Tân sinh", 2.58, 0.0),
  ]);
}

/**
 * "Big Five": năm lần đại tuyệt chủng lớn nhất. Tỷ lệ loài biến mất là
 * ước tính phổ biến trong tài liệu cổ sinh vật học.
 */
export function dai_tuyet_chung() {
  return toList([
    new DaiTuyetChung(
      "Cuối Ordovic",
      443.8,
      "Băng hà và nước biển rút. Khoảng 85% loài biến mất.",
    ),
    new DaiTuyetChung(
      "Cuối Devon",
      372.0,
      "Biển thiếu oxy kéo dài. Khoảng 75% loài biến mất, rạn san hô sụp đổ.",
    ),
    new DaiTuyetChung(
      "Cuối Permi ('Đại diệt vong')",
      251.9,
      "Núi lửa Siberia phun trào. Khoảng 90% loài biến mất, là lần tồi tệ nhất trong lịch sử.",
    ),
    new DaiTuyetChung(
      "Cuối Trias",
      201.4,
      "Núi lửa ở vùng Trung Đại Tây Dương phun trào. Khoảng 75% loài biến mất, mở đường cho khủng long thống trị.",
    ),
    new DaiTuyetChung(
      "Cuối Phấn Trắng",
      66.0,
      "Thiên thạch rơi ở Chicxulub (Mexico). Khoảng 75% loài biến mất, trong đó có toàn bộ khủng long không phải chim.",
    ),
  ]);
}

export function tim_ky(ma) {
  return $list.find(cac_ky(), (k) => { return k.ma === ma; });
}

/**
 * Khoảng thời gian tồn tại của một loài (hoặc dòng dõi của nó).
 */
export function khoang(l) {
  let $ = l.nien_dai;
  if ($ instanceof HienDai) {
    return [0.0, 0.0];
  } else if ($ instanceof HoaThachSong) {
    let tu = $.tu;
    return [tu, 0.0];
  } else {
    let tu = $.tu;
    let den = $.den;
    return [tu, den];
  }
}

/**
 * Loài có sống (một phần) trong kỷ `k` không?
 */
export function song_trong_ky(l, k) {
  let $ = khoang(l);
  let tu;
  let den;
  tu = $[0];
  den = $[1];
  let $1 = l.nien_dai;
  if ($1 instanceof HienDai) {
    return k.ket_thuc === 0.0;
  } else {
    return (den < k.bat_dau) && (tu > k.ket_thuc);
  }
}

/**
 * Dòng dõi "hóa thạch sống" xuất hiện trong kỷ `k`?
 */
export function xuat_hien_trong_ky(l, k) {
  let $ = l.nien_dai;
  if ($ instanceof HienDai) {
    return false;
  } else if ($ instanceof HoaThachSong) {
    let tu = $.tu;
    return (tu <= k.bat_dau) && (tu > k.ket_thuc);
  } else {
    let tu = $.tu;
    return (tu <= k.bat_dau) && (tu > k.ket_thuc);
  }
}

export function cung_thoi(a, b) {
  let $ = khoang(a);
  let tu_a;
  let den_a;
  tu_a = $[0];
  den_a = $[1];
  let $1 = khoang(b);
  let tu_b;
  let den_b;
  tu_b = $1[0];
  den_b = $1[1];
  let muon = $float.max(den_a, den_b);
  let som = $float.min(tu_a, tu_b);
  let $2 = muon <= som;
  if ($2) {
    return new CungThoi(som, muon);
  } else {
    return new CachNhau(muon - som);
  }
}

/**
 * Nén toàn bộ lịch sử từ đầu kỷ Cambri tới nay vào một ngày 24 giờ.
 * Trả về giờ:phút:giây mà một mốc thời gian rơi vào.
 */
export function dong_ho_24h(trieu_nam_truoc) {
  let tong = 538.8;
  let giay = (divideFloat((tong - trieu_nam_truoc), tong)) * 86400.0;
  let giay$1 = $float.round($float.clamp(giay, 0.0, 86399.0));
  let hai_so = (n) => { return $string.pad_start($int.to_string(n), 2, "0"); };
  return (((hai_so(globalThis.Math.trunc(giay$1 / 3600)) + ":") + hai_so(
    globalThis.Math.trunc(((giay$1 % 3600)) / 60),
  )) + ":") + hai_so(giay$1 % 60);
}

/**
 * Định dạng số triệu năm kiểu Việt: 0,25 · 66 · 538,8
 */
export function dinh_dang(trieu_nam) {
  let s = $so.viet($float.to_precision(trieu_nam, 3));
  let _block;
  let $ = $string.ends_with(s, ".0");
  if ($) {
    _block = $string.drop_end(s, 2);
  } else {
    _block = s;
  }
  let s$1 = _block;
  return $string.replace(s$1, ".", ",");
}
