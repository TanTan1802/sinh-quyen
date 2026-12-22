import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import { toList } from "../gleam.mjs";
import * as $cong_sinh from "../sinh_quyen/cong_sinh.mjs";
import * as $dong_vat from "../sinh_quyen/du_lieu/dong_vat.mjs";
import * as $he_sinh_thai from "../sinh_quyen/du_lieu/he_sinh_thai.mjs";
import * as $nam from "../sinh_quyen/du_lieu/nam.mjs";
import * as $quan_he from "../sinh_quyen/du_lieu/quan_he.mjs";
import * as $thu_phan from "../sinh_quyen/du_lieu/thu_phan.mjs";
import * as $thuc_vat from "../sinh_quyen/du_lieu/thuc_vat.mjs";
import * as $tien_su from "../sinh_quyen/du_lieu/tien_su.mjs";
import * as $loai from "../sinh_quyen/loai.mjs";

export function tat_ca() {
  return $list.flatten(
    toList([
      $dong_vat.tat_ca(),
      $he_sinh_thai.tat_ca(),
      $thuc_vat.tat_ca(),
      $nam.tat_ca(),
      $thu_phan.tat_ca(),
      $tien_su.tat_ca(),
    ]),
  );
}

/**
 * Chỉ các loài đang sống (bỏ hóa thạch).
 */
export function dang_song() {
  return $list.filter(tat_ca(), $loai.dang_song);
}

/**
 * Quan hệ hỗ trợ giữa các loài: thụ phấn, phát tán hạt, nấm rễ...
 */
export function quan_he() {
  return $quan_he.tat_ca();
}
