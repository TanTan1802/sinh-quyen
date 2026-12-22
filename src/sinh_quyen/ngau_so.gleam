//// Bộ sinh số giả ngẫu nhiên có hạt giống: cùng hạt cho cùng kết quả,
//// nên mô phỏng ngẫu nhiên vẫn kiểm thử được.
////
//// Park–Miller "minimal standard" (Lehmer, a = 48271, m = 2³¹ − 1). Tích
//// a·s < 2⁴⁷ nên tính đúng với số nguyên 53 bit của JavaScript.

import gleam/float
import gleam/int
import gleam/result

pub opaque type Hat {
  Hat(Int)
}

const m = 2_147_483_647

pub fn tao(hat: Int) -> Hat {
  // Trộn hạt một lần để các hạt nhỏ liền nhau (1, 2, 3...) không cho dãy
  // đầu gần nhau.
  let s = int.absolute_value(hat) % { m - 1 } + 1
  let Hat(s) = buoc(Hat({ s * 16_807 } % m))
  Hat(s)
}

fn buoc(h: Hat) -> Hat {
  let Hat(s) = h
  Hat({ s * 48_271 } % m)
}

/// Số đều trong (0, 1).
pub fn deu(h: Hat) -> #(Float, Hat) {
  let h = buoc(h)
  let Hat(s) = h
  #(int.to_float(s) /. int.to_float(m), h)
}

/// Thời gian chờ phân phối mũ với tốc độ `toc_do`.
pub fn mu(h: Hat, toc_do: Float) -> #(Float, Hat) {
  let #(u, h) = deu(h)
  #(0.0 -. ln(u) /. toc_do, h)
}

/// N(0, 1) bằng Box–Muller.
pub fn chuan(h: Hat) -> #(Float, Hat) {
  let #(u1, h) = deu(h)
  let #(u2, h) = deu(h)
  let r = float.square_root(-2.0 *. ln(u1)) |> result.unwrap(0.0)
  #(r *. cos(6.283185307179586 *. u2), h)
}

/// Tách một hạt mới cho một luồng độc lập (vd. lần mô phỏng thứ i).
pub fn tach(h: Hat, i: Int) -> Hat {
  let Hat(s) = h
  tao(s + i * 7919)
}

fn ln(x: Float) -> Float {
  float.logarithm(x) |> result.unwrap(-700.0)
}

@external(javascript, "../sinh_quyen_ffi.mjs", "cos")
fn cos(x: Float) -> Float
