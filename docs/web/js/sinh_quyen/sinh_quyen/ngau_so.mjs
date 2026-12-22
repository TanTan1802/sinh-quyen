import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $result from "../../gleam_stdlib/gleam/result.mjs";
import { CustomType as $CustomType, remainderInt, divideFloat } from "../gleam.mjs";
import { cos } from "../sinh_quyen_ffi.mjs";

class Hat extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}

const m = 2_147_483_647;

function ln(x) {
  let _pipe = $float.logarithm(x);
  return $result.unwrap(_pipe, -700.0);
}

function buoc(h) {
  let s;
  s = h[0];
  return new Hat(remainderInt(s * 48_271, m));
}

export function tao(hat) {
  let s = (remainderInt($int.absolute_value(hat), (m - 1))) + 1;
  let $ = buoc(new Hat(remainderInt(s * 16_807, m)));
  let s$1;
  s$1 = $[0];
  return new Hat(s$1);
}

/**
 * Số đều trong (0, 1).
 */
export function deu(h) {
  let h$1 = buoc(h);
  let s;
  s = h$1[0];
  return [divideFloat($int.to_float(s), $int.to_float(m)), h$1];
}

/**
 * Thời gian chờ phân phối mũ với tốc độ `toc_do`.
 */
export function mu(h, toc_do) {
  let $ = deu(h);
  let u;
  let h$1;
  u = $[0];
  h$1 = $[1];
  return [0.0 - (divideFloat(ln(u), toc_do)), h$1];
}

/**
 * N(0, 1) bằng Box–Muller.
 */
export function chuan(h) {
  let $ = deu(h);
  let u1;
  let h$1;
  u1 = $[0];
  h$1 = $[1];
  let $1 = deu(h$1);
  let u2;
  let h$2;
  u2 = $1[0];
  h$2 = $1[1];
  let _block;
  let _pipe = $float.square_root(-2.0 * ln(u1));
  _block = $result.unwrap(_pipe, 0.0);
  let r = _block;
  return [r * cos(6.283185307179586 * u2), h$2];
}

function knuth(loop$h, loop$nguong, loop$p, loop$k) {
  while (true) {
    let h = loop$h;
    let nguong = loop$nguong;
    let p = loop$p;
    let k = loop$k;
    let $ = deu(h);
    let u;
    let h$1;
    u = $[0];
    h$1 = $[1];
    let p$1 = p * u;
    let $1 = p$1 <= nguong;
    if ($1) {
      return [k, h$1];
    } else {
      loop$h = h$1;
      loop$nguong = nguong;
      loop$p = p$1;
      loop$k = k + 1;
    }
  }
}

/**
 * Số Poisson với trung bình `l`. Dưới 10: cách nhân của Knuth (chính xác);
 * từ 10 trở lên: xấp xỉ chuẩn làm tròn (độ lệch phân phối cỡ 1/√l, đủ
 * cho tau-leap; Knuth cần tới l số ngẫu nhiên nên chậm khi l lớn).
 */
export function poisson(h, l) {
  let $ = l <= 0.0;
  let $1 = l < 10.0;
  if ($) {
    return [0, h];
  } else if ($1) {
    return knuth(h, $float.exponential(0.0 - l), 1.0, 0);
  } else {
    let $2 = chuan(h);
    let z;
    let h$1;
    z = $2[0];
    h$1 = $2[1];
    let _block;
    let _pipe = $float.square_root(l);
    _block = $result.unwrap(_pipe, 0.0);
    let can = _block;
    return [$int.max(0, $float.round(l + (can * z))), h$1];
  }
}

/**
 * Tách một hạt mới cho một luồng độc lập (vd. lần mô phỏng thứ i).
 */
export function tach(h, i) {
  let s;
  s = h[0];
  return tao(s + i * 7919);
}
