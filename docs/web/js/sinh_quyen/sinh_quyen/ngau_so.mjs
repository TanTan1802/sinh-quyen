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

/**
 * Tách một hạt mới cho một luồng độc lập (vd. lần mô phỏng thứ i).
 */
export function tach(h, i) {
  let s;
  s = h[0];
  return tao(s + i * 7919);
}
