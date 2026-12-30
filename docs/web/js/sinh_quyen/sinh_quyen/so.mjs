import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $result from "../../gleam_stdlib/gleam/result.mjs";
import * as $string from "../../gleam_stdlib/gleam/string.mjs";
import { Ok, Error } from "../gleam.mjs";

function bo_mu(dinh_tri, mu) {
  let _block;
  if (dinh_tri.startsWith("-")) {
    let d = dinh_tri.slice(1);
    _block = ["-", d];
  } else {
    let d = dinh_tri;
    _block = ["", d];
  }
  let $ = _block;
  let dau;
  let d;
  dau = $[0];
  d = $[1];
  let _block$1;
  let _pipe = $string.split_once(d, ".");
  _block$1 = $result.unwrap(_pipe, [d, ""]);
  let $1 = _block$1;
  let nguyen;
  let le;
  nguyen = $1[0];
  le = $1[1];
  let _block$2;
  if (le === "0") {
    _block$2 = "";
  } else {
    _block$2 = le;
  }
  let le$1 = _block$2;
  let chu_so = nguyen + le$1;
  let vi_tri = $string.length(nguyen) + mu;
  return dau + (() => {
    let $2 = vi_tri <= 0;
    let $3 = vi_tri >= $string.length(chu_so);
    if ($2) {
      return ("0." + $string.repeat("0", 0 - vi_tri)) + chu_so;
    } else if ($3) {
      return (chu_so + $string.repeat("0", vi_tri - $string.length(chu_so))) + ".0";
    } else {
      return ($string.slice(chu_so, 0, vi_tri) + ".") + $string.drop_start(
        chu_so,
        vi_tri,
      );
    }
  })();
}

/**
 * Như `float.to_string`, nhưng viết đủ chữ số khi 10⁻⁶ ≤ |x| < 10²¹.
 */
export function viet(x) {
  let s = $float.to_string(x);
  let khai_trien = $result.try$(
    $string.split_once(s, "e"),
    (_use0) => {
      let dinh_tri;
      let mu;
      dinh_tri = _use0[0];
      mu = _use0[1];
      return $result.try$(
        $int.parse($string.replace(mu, "+", "")),
        (mu) => {
          let $ = (mu >= -6) && (mu < 21);
          if ($) {
            return new Ok(bo_mu(dinh_tri, mu));
          } else {
            return new Error(undefined);
          }
        },
      );
    },
  );
  return $result.unwrap(khai_trien, s);
}
