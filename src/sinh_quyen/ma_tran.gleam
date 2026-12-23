//// Đại số tuyến tính nhỏ cho ma trận đặc: nhân, giải hệ, và tìm trị riêng
//// có phần thực lớn nhất (quyết định ổn định).
////
//// Ma trận là `List(List(Float))` theo hàng. Lưới chỉ có vài chục loài nên
//// cách lưu đơn giản này đủ nhanh.

import gleam/float
import gleam/int
import gleam/list
import gleam/order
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

// ── Phổ trị riêng đầy đủ: Hessenberg + QR có dịch chuyển ──────────────
//
// 1. Đưa J về dạng Hessenberg trên (mọi phần tử dưới đường chéo phụ bằng
//    0) bằng phép biến đổi đồng dạng sơ cấp có chọn trụ (như `elmhes`
//    của EISPACK). Trị riêng không đổi.
// 2. Lặp QR trên số phức: H − μI = QR rồi H ← RQ + μI. Mỗi bước giữ dạng
//    Hessenberg và chỉ tốn O(n²) phép tính (n − 1 phép quay Givens).
//    Dịch chuyển Wilkinson μ: trị riêng của khối 2×2 góc dưới gần với
//    H[n−1][n−1] hơn. Hội tụ bậc hai, thường 2–3 bước cho mỗi trị riêng.
// 3. Khi một phần tử đường chéo phụ đủ nhỏ, ma trận tách thành hai khối
//    độc lập: giải từng khối, khối 1×1 và 2×2 thì giải trực tiếp.
//
// Ma trận thực cho các cặp liên hợp a ± bi; ở đây lặp trên số phức nên hai
// trị riêng của một cặp có thể lệch nhau cỡ 1e−12.

/// Số phức (phần thực, phần ảo).
pub type Phuc =
  #(Float, Float)

fn p_cong(a: Phuc, b: Phuc) -> Phuc {
  #(a.0 +. b.0, a.1 +. b.1)
}

fn p_tru(a: Phuc, b: Phuc) -> Phuc {
  #(a.0 -. b.0, a.1 -. b.1)
}

fn p_nhan(a: Phuc, b: Phuc) -> Phuc {
  #(a.0 *. b.0 -. a.1 *. b.1, a.0 *. b.1 +. a.1 *. b.0)
}

fn p_lien_hop(a: Phuc) -> Phuc {
  #(a.0, 0.0 -. a.1)
}

fn p_am(a: Phuc) -> Phuc {
  #(0.0 -. a.0, 0.0 -. a.1)
}

fn p_mo_dun(a: Phuc) -> Float {
  can_bac_hai(a.0 *. a.0 +. a.1 *. a.1)
}

fn p_chia_thuc(a: Phuc, r: Float) -> Phuc {
  #(a.0 /. r, a.1 /. r)
}

fn can_bac_hai(x: Float) -> Float {
  float.square_root(float.max(x, 0.0)) |> result.unwrap(0.0)
}

/// Căn bậc hai chính của số phức.
fn p_can(z: Phuc) -> Phuc {
  let r = p_mo_dun(z)
  let a = can_bac_hai({ r +. z.0 } /. 2.0)
  let b = can_bac_hai({ r -. z.0 } /. 2.0)
  case z.1 <. 0.0 {
    True -> #(a, 0.0 -. b)
    False -> #(a, b)
  }
}

/// Mọi trị riêng của J (n trị riêng, kể cả bội), sắp theo phần thực giảm
/// dần.
pub fn pho(j: MaTran) -> List(Phuc) {
  let h = hessenberg(j)
  let hp = list.map(h, fn(hang) { list.map(hang, fn(x) { #(x, 0.0) }) })
  let chuan_h = float.max(chuan_vo_cung(j), 1.0e-300)
  giai_khoi(hp, chuan_h, 0)
  |> list.sort(fn(a, b) {
    case float.compare(b.0, a.0) {
      order.Eq -> float.compare(b.1, a.1)
      khac -> khac
    }
  })
}

/// Đưa về dạng Hessenberg trên bằng biến đổi đồng dạng sơ cấp có chọn trụ.
pub fn hessenberg(a: MaTran) -> MaTran {
  let n = list.length(a)
  day(1, n - 1) |> list.fold(a, fn(a, m) { buoc_hessenberg(a, m) })
}

fn buoc_hessenberg(a: MaTran, m: Int) -> MaTran {
  // Trụ: phần tử lớn nhất của cột m − 1 từ hàng m trở xuống.
  let cot = list.map(a, fn(hang) { lay_tai(hang, m - 1) })
  let #(i_tru, tru) =
    list.index_fold(cot, #(m, 0.0), fn(acc, v, i) {
      case i >= m && float.absolute_value(v) >. float.absolute_value(acc.1) {
        True -> #(i, v)
        False -> acc
      }
    })
  // Đổi hàng i_tru ↔ m và cột i_tru ↔ m (một phép đồng dạng).
  let a = case i_tru == m {
    True -> a
    False -> a |> doi_hang(i_tru, m) |> list.map(fn(h) { doi_cho(h, i_tru, m) })
  }
  case tru == 0.0 {
    True -> a
    False -> {
      let hang_m = lay_hang(a, m)
      // y_i = a[i][m−1] / a[m][m−1] cho i > m.
      let ys =
        list.index_map(a, fn(hang, i) {
          case i > m {
            True -> lay_tai(hang, m - 1) /. tru
            False -> 0.0
          }
        })
      // Hàng i ← hàng i − y_i · hàng m.
      let a =
        list.map2(a, ys, fn(hang, y) {
          case y == 0.0 {
            True -> hang
            False -> list.map2(hang, hang_m, fn(x, xm) { x -. y *. xm })
          }
        })
      // Cột m ← cột m + Σ y_i · cột i (nghịch đảo của phép trên, bên phải).
      list.map(a, fn(hang) {
        let them = tich_vo_huong(hang, ys)
        list.index_map(hang, fn(x, k) {
          case k == m {
            True -> x +. them
            False -> x
          }
        })
      })
      |> lam_sach_duoi(m - 1, m + 1)
    }
  }
}

/// Đặt đúng 0 cho các phần tử cột `cot` từ hàng `tu` trở xuống (đã khử).
fn lam_sach_duoi(a: MaTran, cot: Int, tu: Int) -> MaTran {
  list.index_map(a, fn(hang, i) {
    case i >= tu {
      True ->
        list.index_map(hang, fn(x, k) {
          case k == cot {
            True -> 0.0
            False -> x
          }
        })
      False -> hang
    }
  })
}

fn lay_tai(xs: List(a), i: Int) -> a {
  let assert [x, ..] = list.drop(xs, i)
  x
}

fn lay_hang(a: List(List(Float)), i: Int) -> List(Float) {
  lay_tai(a, i)
}

fn doi_hang(a: List(b), i: Int, k: Int) -> List(b) {
  let hi = lay_tai(a, i)
  let hk = lay_tai(a, k)
  list.index_map(a, fn(h, t) {
    case t == i, t == k {
      True, _ -> hk
      _, True -> hi
      _, _ -> h
    }
  })
}

fn doi_cho(xs: List(Float), i: Int, k: Int) -> List(Float) {
  doi_hang(xs, i, k)
}

const so_buoc_toi_da = 60

fn giai_khoi(h: List(List(Phuc)), chuan_h: Float, lan: Int) -> List(Phuc) {
  case h {
    [] -> []
    [[a]] -> [a]
    [[a, b], [c, d]] -> tri_rieng_2x2(a, b, c, d)
    _ -> {
      let n = list.length(h)
      case cho_tach(h, chuan_h) {
        Ok(k) -> {
          // Khối trên: hàng/cột 0..k; khối dưới: k+1..n−1.
          let tren = h |> list.take(k + 1) |> list.map(list.take(_, k + 1))
          let duoi = h |> list.drop(k + 1) |> list.map(list.drop(_, k + 1))
          list.append(giai_khoi(tren, chuan_h, 0), giai_khoi(duoi, chuan_h, 0))
        }
        Error(Nil) ->
          case lan >= so_buoc_toi_da * n {
            // Không hội tụ (hiếm): trả đường chéo như ước lượng.
            True -> list.index_map(h, fn(hang, i) { lay_tai(hang, i) })
            False -> giai_khoi(buoc_qr(h, dich(h, n, lan)), chuan_h, lan + 1)
          }
      }
    }
  }
}

/// Vị trí k đầu tiên (tính từ dưới) mà H[k+1][k] coi như bằng 0.
fn cho_tach(h: List(List(Phuc)), chuan_h: Float) -> Result(Int, Nil) {
  let cheo = list.index_map(h, fn(hang, i) { lay_tai(hang, i) })
  let phu = list.index_map(list.drop(h, 1), fn(hang, i) { lay_tai(hang, i) })
  list.zip(list.zip(cheo, list.drop(cheo, 1)), phu)
  |> list.index_map(fn(c, k) { #(k, c) })
  |> list.reverse
  |> list.find(fn(c) {
    let #(_, #(#(a, b), s)) = c
    let thang = p_mo_dun(a) +. p_mo_dun(b)
    let thang = case thang == 0.0 {
      True -> chuan_h
      False -> thang
    }
    p_mo_dun(s) <=. 1.0e-15 *. thang
  })
  |> result.map(fn(c) { c.0 })
}

fn tri_rieng_2x2(a: Phuc, b: Phuc, c: Phuc, d: Phuc) -> List(Phuc) {
  let nua_vet = p_chia_thuc(p_cong(a, d), 2.0)
  let lech = p_chia_thuc(p_tru(a, d), 2.0)
  let can = p_can(p_cong(p_nhan(lech, lech), p_nhan(b, c)))
  [p_cong(nua_vet, can), p_tru(nua_vet, can)]
}

/// Dịch chuyển Wilkinson; cứ 11 bước không tách được thì dùng dịch chuyển
/// "ngoại lệ" để phá chu trình.
fn dich(h: List(List(Phuc)), n: Int, lan: Int) -> Phuc {
  let assert [h1, h2] = list.drop(h, n - 2)
  let a = lay_tai(h1, n - 2)
  let b = lay_tai(h1, n - 1)
  let c = lay_tai(h2, n - 2)
  let d = lay_tai(h2, n - 1)
  case lan > 0 && lan % 11 == 0 {
    True -> p_cong(d, #(0.75 *. p_mo_dun(c), 0.5 *. p_mo_dun(c)))
    False -> {
      let assert [l1, l2] = tri_rieng_2x2(a, b, c, d)
      case p_mo_dun(p_tru(l1, d)) <=. p_mo_dun(p_tru(l2, d)) {
        True -> l1
        False -> l2
      }
    }
  }
}

/// Một bước QR: H − μI = QR (n − 1 phép quay Givens), H ← RQ + μI.
fn buoc_qr(h: List(List(Phuc)), mu: Phuc) -> List(List(Phuc)) {
  let b =
    list.index_map(h, fn(hang, i) {
      list.index_map(hang, fn(x, k) {
        case i == k {
          True -> p_tru(x, mu)
          False -> x
        }
      })
    })
  // Quét hàng: phép quay k trộn hàng k và k+1, khử B[k+1][k].
  let assert [dau, ..con] = b
  let #(r_nguoc, quay_nguoc, cuoi) =
    list.index_fold(con, #([], [], dau), fn(acc, hang, k) {
      let #(r, qs, tren) = acc
      let x = lay_tai(tren, k)
      let y = lay_tai(hang, k)
      let rr =
        can_bac_hai(p_mo_dun(x) *. p_mo_dun(x) +. p_mo_dun(y) *. p_mo_dun(y))
      let #(c, s) = case rr == 0.0 {
        True -> #(#(1.0, 0.0), #(0.0, 0.0))
        False -> #(p_chia_thuc(x, rr), p_chia_thuc(y, rr))
      }
      let cl = p_lien_hop(c)
      let sl = p_lien_hop(s)
      let moi =
        list.map2(tren, hang, fn(u, v) { p_cong(p_nhan(cl, u), p_nhan(sl, v)) })
      let duoi =
        list.map2(tren, hang, fn(u, v) {
          p_cong(p_nhan(p_am(s), u), p_nhan(c, v))
        })
      #([moi, ..r], [#(c, s), ..qs], duoi)
    })
  let r = list.reverse([cuoi, ..r_nguoc])
  let quay = list.reverse(quay_nguoc)
  // Quét cột trên từng hàng của R: nhân phải với các phép quay theo thứ tự.
  list.index_map(r, fn(hang, i) {
    let assert [e0, ..phan_con] = hang
    let #(ra_nguoc, mang) =
      list.zip(phan_con, quay)
      |> list.fold(#([], e0), fn(acc, c) {
        let #(ra, x) = acc
        let #(y, #(cq, sq)) = c
        let moi = p_cong(p_nhan(x, cq), p_nhan(y, sq))
        let mang =
          p_cong(p_nhan(x, p_am(p_lien_hop(sq))), p_nhan(y, p_lien_hop(cq)))
        #([moi, ..ra], mang)
      })
    list.reverse([mang, ..ra_nguoc])
    |> list.index_map(fn(x, k) {
      case i == k {
        True -> p_cong(x, mu)
        False -> x
      }
    })
  })
}

/// Trị riêng phải nhất lấy từ phổ đầy đủ (chính xác cả khi hai trị riêng
/// sát nhau, nơi lặp lũy thừa hội tụ rất chậm). Véc-tơ riêng: nếu λ₁ thực,
/// lặp nghịch đảo (J − λ₁I)x = v vài lần; nếu λ₁ phức, dùng véc-tơ của
/// `phai_nhat`.
pub fn phai_nhat_qr(j: MaTran) -> TriRieng {
  let assert [dau, ..] = pho(j)
  let chuan_j = float.max(chuan_vo_cung(j), 1.0e-12)
  let thuc = float.absolute_value(dau.1) <=. 1.0e-9 *. chuan_j
  let vec = case thuc {
    False -> Error(Nil)
    True -> {
      let n = list.length(j)
      let dich_j =
        cong(j, nhan_so(don_vi(n), 0.0 -. dau.0 -. 1.0e-10 *. chuan_j))
      let v0 =
        day(0, n) |> list.map(fn(i) { 1.0 +. int.to_float(i % 7) *. 0.1 })
      lap_nghich_dao(dich_j, chuan_hoa(v0), 4)
    }
  }
  case vec {
    Ok(v) -> TriRieng(dau.0, list.map(v, float.absolute_value))
    Error(Nil) -> TriRieng(..phai_nhat(j), phan_thuc: dau.0)
  }
}

fn lap_nghich_dao(
  a: MaTran,
  v: List(Float),
  con: Int,
) -> Result(List(Float), Nil) {
  case con {
    0 -> Ok(v)
    _ -> {
      use x <- result.try(giai(a, v))
      lap_nghich_dao(a, chuan_hoa(x), con - 1)
    }
  }
}
