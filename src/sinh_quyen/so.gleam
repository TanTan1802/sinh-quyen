//// Ghi số thực giống hệt nhau trên cả hai nền: BEAM viết 1.0e6 và 1.0e-5 ở
//// chỗ JavaScript viết 1000000.0 và 0.00001.

import gleam/float
import gleam/int
import gleam/result
import gleam/string

/// Như `float.to_string`, nhưng viết đủ chữ số khi 10⁻⁶ ≤ |x| < 10²¹.
pub fn viet(x: Float) -> String {
  let s = float.to_string(x)
  let khai_trien = {
    use #(dinh_tri, mu) <- result.try(string.split_once(s, "e"))
    use mu <- result.try(int.parse(string.replace(mu, "+", "")))
    case mu >= -6 && mu < 21 {
      True -> Ok(bo_mu(dinh_tri, mu))
      False -> Error(Nil)
    }
  }
  result.unwrap(khai_trien, s)
}

fn bo_mu(dinh_tri: String, mu: Int) -> String {
  let #(dau, d) = case dinh_tri {
    "-" <> d -> #("-", d)
    d -> #("", d)
  }
  let #(nguyen, le) = string.split_once(d, ".") |> result.unwrap(#(d, ""))
  let le = case le {
    "0" -> ""
    _ -> le
  }
  let chu_so = nguyen <> le
  let vi_tri = string.length(nguyen) + mu
  dau
  <> case vi_tri <= 0, vi_tri >= string.length(chu_so) {
    True, _ -> "0." <> string.repeat("0", 0 - vi_tri) <> chu_so
    _, True ->
      chu_so <> string.repeat("0", vi_tri - string.length(chu_so)) <> ".0"
    _, _ ->
      string.slice(chu_so, 0, vi_tri)
      <> "."
      <> string.drop_start(chu_so, vi_tri)
  }
}
