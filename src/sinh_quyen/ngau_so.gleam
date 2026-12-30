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

/// Số Poisson với trung bình `l`. Dưới 10: cách nhân của Knuth (chính xác);
/// từ 10 trở lên: xấp xỉ chuẩn làm tròn (độ lệch phân phối cỡ 1/√l, đủ
/// cho tau-leap; Knuth cần tới l số ngẫu nhiên nên chậm khi l lớn).
pub fn poisson(h: Hat, l: Float) -> #(Int, Hat) {
  case l <=. 0.0, l <. 10.0 {
    True, _ -> #(0, h)
    _, True -> knuth(h, float.exponential(0.0 -. l), 1.0, 0)
    _, False -> {
      let #(z, h) = chuan(h)
      let can = float.square_root(l) |> result.unwrap(0.0)
      #(int.max(0, float.round(l +. can *. z)), h)
    }
  }
}

fn knuth(h: Hat, nguong: Float, p: Float, k: Int) -> #(Int, Hat) {
  let #(u, h) = deu(h)
  let p = p *. u
  case p <=. nguong {
    True -> #(k, h)
    False -> knuth(h, nguong, p, k + 1)
  }
}

/// Tách một hạt mới cho một luồng độc lập (vd. lần mô phỏng thứ i).
pub fn tach(h: Hat, i: Int) -> Hat {
  let Hat(s) = h
  tao(s + i * 7919)
}

fn ln(x: Float) -> Float {
  float.logarithm(x) |> result.unwrap(-700.0)
}

@external(erlang, "math", "cos")
@external(javascript, "../sinh_quyen_ffi.mjs", "cos")
fn cos(x: Float) -> Float
