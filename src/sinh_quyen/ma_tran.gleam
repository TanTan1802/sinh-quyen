//// Đại số tuyến tính nhỏ cho ma trận đặc: nhân, giải hệ, và tìm trị riêng
//// có phần thực lớn nhất (quyết định ổn định).
////
//// Ma trận là `List(List(Float))` theo hàng. Lưới chỉ có vài chục loài nên
//// cách lưu đơn giản này đủ nhanh.

import gleam/float
import gleam/int
import gleam/list
import gleam/result

pub type MaTran =
  List(List(Float))

pub fn don_vi(n: Int) -> MaTran {
  day(0, n)
  |> list.map(fn(i) {
    day(0, n)
    |> list.map(fn(j) {
      case i == j {
        True -> 1.0
        False -> 0.0
      }
    })
  })
}

/// [tu, den)
pub fn day(tu: Int, den: Int) -> List(Int) {
  case tu >= den {
    True -> []
    False -> int.range(tu, den, [], fn(acc, i) { [i, ..acc] }) |> list.reverse
  }
}

pub fn chuyen_vi(a: MaTran) -> MaTran {
  list.transpose(a)
}

pub fn tich_vo_huong(a: List(Float), b: List(Float)) -> Float {
  list.fold(list.zip(a, b), 0.0, fn(s, c) { s +. c.0 *. c.1 })
}

pub fn nhan_vec(a: MaTran, v: List(Float)) -> List(Float) {
  list.map(a, tich_vo_huong(_, v))
}

pub fn nhan(a: MaTran, b: MaTran) -> MaTran {
  let bt = chuyen_vi(b)
  list.map(a, fn(hang) { list.map(bt, tich_vo_huong(hang, _)) })
}

pub fn cong(a: MaTran, b: MaTran) -> MaTran {
  list.map2(a, b, fn(x, y) { list.map2(x, y, fn(p, q) { p +. q }) })
}

pub fn nhan_so(a: MaTran, k: Float) -> MaTran {
  list.map(a, list.map(_, fn(x) { x *. k }))
}

/// Chuẩn vô cùng: tổng trị tuyệt đối lớn nhất của một hàng.
pub fn chuan_vo_cung(a: MaTran) -> Float {
  list.fold(a, 0.0, fn(m, hang) {
    float.max(
      m,
      list.fold(hang, 0.0, fn(s, x) { s +. float.absolute_value(x) }),
    )
  })
}

pub fn chuan(v: List(Float)) -> Float {
  let assert Ok(c) = float.square_root(tich_vo_huong(v, v))
  c
}

pub fn phan_tu(a: MaTran, i: Int, j: Int) -> Float {
  a
  |> list.drop(i)
  |> list.first
  |> result.unwrap([])
  |> list.drop(j)
  |> list.first
  |> result.unwrap(0.0)
}

pub fn duong_cheo(a: MaTran) -> List(Float) {
  list.index_map(a, fn(hang, i) {
    list.drop(hang, i) |> list.first |> result.unwrap(0.0)
  })
}

/// Giải A·x = b bằng khử Gauss có chọn phần tử trụ. Error nếu suy biến.
pub fn giai(a: MaTran, b: List(Float)) -> Result(List(Float), Nil) {
  let mo_rong = list.map2(a, b, fn(hang, bi) { list.append(hang, [bi]) })
  use tam_giac <- result.try(khu(mo_rong, []))
  Ok(the_nguoc(tam_giac))
}

/// Khử xuôi. Trả về các hàng đã chuẩn hóa (phần tử trụ = 1), theo thứ tự.
fn khu(hang: MaTran, xong: MaTran) -> Result(MaTran, Nil) {
  case hang {
    [] -> Ok(list.reverse(xong))
    _ -> {
      // Chọn hàng có |phần tử đầu| lớn nhất làm trụ.
      let assert Ok(tru) =
        list.reduce(hang, fn(a, b) {
          case float.absolute_value(dau(b)) >. float.absolute_value(dau(a)) {
            True -> b
            False -> a
          }
        })
      let p = dau(tru)
      case float.absolute_value(p) <. 1.0e-14 {
        True -> Error(Nil)
        False -> {
          let tru_chuan = list.map(tru, fn(x) { x /. p })
          let con =
            bo_mot(hang, tru)
            |> list.map(fn(h) {
              let f = dau(h)
              list.map2(h, tru_chuan, fn(x, y) { x -. f *. y })
              |> list.drop(1)
            })
          khu(con, [tru_chuan, ..xong])
        }
      }
    }
  }
}

fn dau(h: List(Float)) -> Float {
  list.first(h) |> result.unwrap(0.0)
}

/// Bỏ đúng MỘT lần xuất hiện của `x` (so sánh theo giá trị).
fn bo_mot(ds: List(a), x: a) -> List(a) {
  case ds {
    [] -> []
    [d, ..duoi] if d == x -> duoi
    [d, ..duoi] -> [d, ..bo_mot(duoi, x)]
  }
}

/// Thế ngược. Hàng thứ k (từ 0) có dạng [1, a_{k,k+1}, …, a_{k,n-1}, b_k]
/// nhưng mỗi hàng đã bị cắt bớt k phần tử đầu khi khử.
fn the_nguoc(hang: MaTran) -> List(Float) {
  list.fold(list.reverse(hang), [], fn(nghiem, h) {
    // h = [1, hệ số với các ẩn đã biết..., b]
    let assert Ok(b) = list.last(h)
    let he_so = h |> list.drop(1) |> list.take(list.length(nghiem))
    [b -. tich_vo_huong(he_so, nghiem), ..nghiem]
  })
}

// ── Trị riêng phải nhất ─────────────────────────────────────────────

pub type TriRieng {
  TriRieng(
    /// max Re(λ): âm là ổn định cục bộ.
    phan_thuc: Float,
    /// |vᵢ| của véc-tơ riêng tương ứng (chuẩn hóa, tổng bình phương = 1).
    vec: List(Float),
  )
}

/// Phần thực lớn nhất của các trị riêng của J.
///
/// Lặp lũy thừa trên E = exp(J·T): trị riêng của E là e^{λT}, nên trị
/// riêng có |·| lớn nhất của E ứng với λ có PHẦN THỰC lớn nhất của J
/// (lặp lũy thừa thẳng trên J chỉ tìm được λ có |λ| lớn nhất).
///
/// exp(J·T) tính bằng chia nhỏ rồi bình phương: exp(JΔ) bằng chuỗi Taylor
/// với ‖JΔ‖ ≤ 1/2, rồi bình phương k lần. Sau mỗi lần bình phương chia cho
/// phần tử lớn nhất và cộng log vào `thang` để tránh tràn số. Với cặp trị
/// riêng phức, véc-tơ quay vòng nên lấy trung bình tốc độ tăng qua nhiều lần.
pub fn phai_nhat(j: MaTran) -> TriRieng {
  let n = list.length(j)
  let chuan_j = float.max(chuan_vo_cung(j), 1.0e-12)
  let delta = 0.5 /. chuan_j
  // T = Δ·2^k ≈ 40 / ‖J‖ (đủ để tách các trị riêng gần nhau).
  let k = 7
  let t = delta *. int.to_float(int.bitwise_shift_left(1, k))
  let #(e, thang) = binh_phuong(mu_taylor(nhan_so(j, delta), n), k, 0.0)
  let v0 = day(0, n) |> list.map(fn(i) { 1.0 +. int.to_float(i % 7) *. 0.1 })
  let #(toc_do, v) = lap_luy_thua(e, chuan_hoa(v0), 0, 400, [])
  TriRieng(
    phan_thuc: { toc_do +. thang } /. t,
    vec: list.map(v, float.absolute_value),
  )
}

fn mu_taylor(a: MaTran, n: Int) -> MaTran {
  // I + A + A²/2! + … + A⁸/8!
  let #(tong, _) =
    day(1, 9)
    |> list.fold(#(don_vi(n), don_vi(n)), fn(acc, k) {
      let #(tong, so_hang) = acc
      let so_hang = nhan_so(nhan(so_hang, a), 1.0 /. int.to_float(k))
      #(cong(tong, so_hang), so_hang)
    })
  tong
}

fn binh_phuong(e: MaTran, con: Int, thang: Float) -> #(MaTran, Float) {
  case con {
    0 -> #(e, thang)
    _ -> {
      let e2 = nhan(e, e)
      let m = float.max(max_abs(e2), 1.0e-300)
      binh_phuong(nhan_so(e2, 1.0 /. m), con - 1, 2.0 *. thang +. ln(m))
    }
  }
}

fn max_abs(a: MaTran) -> Float {
  list.fold(a, 0.0, fn(m, h) {
    list.fold(h, m, fn(m2, x) { float.max(m2, float.absolute_value(x)) })
  })
}

fn chuan_hoa(v: List(Float)) -> List(Float) {
  let c = float.max(chuan(v), 1.0e-300)
  list.map(v, fn(x) { x /. c })
}

/// Trả về (log tốc độ tăng trung bình mỗi lần nhân, véc-tơ cuối).
/// Bỏ nửa đầu số lần lặp (giai đoạn hội tụ).
fn lap_luy_thua(
  e: MaTran,
  v: List(Float),
  i: Int,
  so_lan: Int,
  logs: List(Float),
) -> #(Float, List(Float)) {
  case i >= so_lan {
    True -> {
      let giu = list.take(logs, so_lan / 2)
      #(float.sum(giu) /. int.to_float(list.length(giu)), v)
    }
    False -> {
      let w = nhan_vec(e, v)
      let c = float.max(chuan(w), 1.0e-300)
      lap_luy_thua(e, list.map(w, fn(x) { x /. c }), i + 1, so_lan, [
        ln(c),
        ..logs
      ])
    }
  }
}

pub fn ln(x: Float) -> Float {
  let assert Ok(v) = float.logarithm(x)
  v
}
