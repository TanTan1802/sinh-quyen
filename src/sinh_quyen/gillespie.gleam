//// Quần thể nhỏ với yếu tố ngẫu nhiên: thuật toán Gillespie (1977).
////
//// Mô hình tất định nói một quần thể 30 cá thể ở sức chứa K = 30 sẽ tồn
//// tại mãi. Thực tế mỗi lần sinh, mỗi cái chết là một sự kiện rời rạc, ngẫu
//// nhiên. Chuỗi xui có thể đưa quần thể về 0, và 0 là trạng thái không
//// quay lại được.
////
//// Chuỗi sinh – tử logistic, n cá thể:
////   tốc độ sinh  λₙ = b·n
////   tốc độ chết  μₙ = (d + (b − d)·n/K)·n
//// Trung bình: dn/dt = (b − d)·n·(1 − n/K): đúng phương trình logistic.
////
//// Gillespie mô phỏng CHÍNH XÁC chuỗi này: thời gian tới sự kiện kế tiếp
//// ~ Mũ(λₙ + μₙ), sự kiện là sinh với xác suất λₙ / (λₙ + μₙ).
////
//// Ngẫu nhiên môi trường (σ_mt > 0): mỗi năm có một hệ số sinh riêng
//// b_t = b·exp(σ·Z − σ²/2), Z ~ N(0, 1): năm được mùa, năm mất mùa. Vì quá
//// trình không có trí nhớ, cắt bước chờ tại ranh giới năm rồi rút lại vẫn
//// chính xác.

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import sinh_quyen/ngau_so.{type Hat}

pub type ThamSo {
  ThamSo(
    /// Tốc độ sinh mỗi cá thể mỗi năm.
    b: Float,
    /// Tốc độ chết khi quần thể rất thưa.
    d: Float,
    /// Sức chứa môi trường.
    k: Float,
    /// Độ lệch chuẩn của log hệ số sinh giữa các năm (0 = không có).
    moi_truong: Float,
    /// Xác suất mỗi năm xảy ra thảm họa (bão, dịch bệnh, cháy rừng).
    tham_hoa: Float,
    /// Khi có thảm họa, mỗi cá thể chết với xác suất này.
    muc_tham_hoa: Float,
  )
}

pub fn r(p: ThamSo) -> Float {
  p.b -. p.d
}

fn ty_le_sinh(b_nam: Float, n: Int) -> Float {
  b_nam *. int.to_float(n)
}

/// Tốc độ chết của cả quần thể khi có n cá thể: (d + (b − d)·n/K)·n.
pub fn ty_le_chet(p: ThamSo, n: Int) -> Float {
  let x = int.to_float(n)
  { p.d +. { p.b -. p.d } *. x /. p.k } *. x
}

pub fn tat_dinh(p: ThamSo) -> Bool {
  p.moi_truong <=. 0.0 && p.tham_hoa <=. 0.0
}

/// Hệ số sinh của một năm: b, hoặc b·exp(σZ − σ²/2) khi có môi trường.
pub fn he_so_nam(p: ThamSo, h: Hat) -> #(Float, Hat) {
  case p.moi_truong >. 0.0 {
    False -> #(p.b, h)
    True -> {
      let #(z, h) = ngau_so.chuan(h)
      let s = p.moi_truong
      #(p.b *. float.exponential(s *. z -. s *. s /. 2.0), h)
    }
  }
}

/// Sang năm mới: rút hệ số sinh của năm, và có thể có thảm họa.
pub fn sang_nam(p: ThamSo, n: Int, h: Hat) -> #(Float, Int, Hat) {
  let #(b, h) = he_so_nam(p, h)
  case p.tham_hoa >. 0.0 {
    False -> #(b, n, h)
    True -> {
      let #(u, h) = ngau_so.deu(h)
      case u <. p.tham_hoa {
        False -> #(b, n, h)
        True -> {
          let #(con, h) = nhi_thuc(n, 1.0 -. p.muc_tham_hoa, h, 0)
          #(b, con, h)
        }
      }
    }
  }
}

/// Số lần thành công trong n phép thử xác suất q.
fn nhi_thuc(n: Int, q: Float, h: Hat, dem: Int) -> #(Int, Hat) {
  case n {
    0 -> #(dem, h)
    _ -> {
      let #(u, h) = ngau_so.deu(h)
      case u <. q {
        True -> nhi_thuc(n - 1, q, h, dem + 1)
        False -> nhi_thuc(n - 1, q, h, dem)
      }
    }
  }
}

pub type QuyDao {
  QuyDao(
    /// (năm, số cá thể) lấy mẫu mỗi `buoc_mau` năm, cộng điểm tuyệt chủng.
    diem: List(#(Float, Int)),
    tuyet_chung: Option(Float),
  )
}

/// Một quỹ đạo, ghi lại để vẽ.
pub fn quy_dao(
  p: ThamSo,
  n0: Int,
  nam: Float,
  buoc_mau: Float,
  h: Hat,
) -> QuyDao {
  let #(b0, h) = he_so_nam(p, h)
  lap_ghi(p, n0, 0.0, b0, 1.0, nam, buoc_mau, buoc_mau, h, [#(0.0, n0)])
}

fn lap_ghi(
  p: ThamSo,
  n: Int,
  t: Float,
  b_nam: Float,
  het_nam: Float,
  nam: Float,
  buoc_mau: Float,
  mau_ke: Float,
  h: Hat,
  acc: List(#(Float, Int)),
) -> QuyDao {
  case n == 0 {
    True -> QuyDao(list.reverse([#(t, 0), ..acc]), Some(t))
    False -> {
      let lam = ty_le_sinh(b_nam, n)
      let tong = lam +. ty_le_chet(p, n)
      let #(cho, h) = ngau_so.mu(h, tong)
      let t_moi = t +. cho
      let gioi_han = float.min(het_nam, nam)
      // Ghi mọi mốc lấy mẫu nằm trước sự kiện kế tiếp (n không đổi tới đó).
      let #(acc, mau_ke) =
        ghi_mau(acc, n, mau_ke, float.min(t_moi, gioi_han), buoc_mau)
      case t_moi >=. gioi_han {
        True ->
          case gioi_han >=. nam {
            True -> QuyDao(list.reverse([#(nam, n), ..acc]), None)
            False -> {
              let #(b2, n2, h) = sang_nam(p, n, h)
              // Thảm họa làm số cá thể tụt đột ngột: ghi lại cú tụt đó.
              let acc = case n2 == n {
                True -> acc
                False -> [#(het_nam, n2), #(het_nam, n), ..acc]
              }
              lap_ghi(
                p,
                n2,
                het_nam,
                b2,
                het_nam +. 1.0,
                nam,
                buoc_mau,
                mau_ke,
                h,
                acc,
              )
            }
          }
        False -> {
          let #(u, h) = ngau_so.deu(h)
          let n2 = case u *. tong <. lam {
            True -> n + 1
            False -> n - 1
          }
          lap_ghi(p, n2, t_moi, b_nam, het_nam, nam, buoc_mau, mau_ke, h, acc)
        }
      }
    }
  }
}

fn ghi_mau(
  acc: List(#(Float, Int)),
  n: Int,
  mau_ke: Float,
  den: Float,
  buoc: Float,
) -> #(List(#(Float, Int)), Float) {
  case mau_ke <. den {
    True -> ghi_mau([#(mau_ke, n), ..acc], n, mau_ke +. buoc, den, buoc)
    False -> #(acc, mau_ke)
  }
}

/// Chỉ chạy tới khi tuyệt chủng hoặc hết `nam` năm (nhanh, không ghi).
pub fn tuyet_chung(p: ThamSo, n0: Int, nam: Float, h: Hat) -> Option(Float) {
  let #(b0, h) = he_so_nam(p, h)
  lap(p, n0, 0.0, b0, 1.0, nam, h)
}

fn lap(
  p: ThamSo,
  n: Int,
  t: Float,
  b_nam: Float,
  het_nam: Float,
  nam: Float,
  h: Hat,
) -> Option(Float) {
  case n == 0 {
    True -> Some(t)
    False -> {
      let lam = ty_le_sinh(b_nam, n)
      let tong = lam +. ty_le_chet(p, n)
      let #(cho, h) = ngau_so.mu(h, tong)
      let t_moi = t +. cho
      let gioi_han = float.min(het_nam, nam)
      case t_moi >=. gioi_han {
        True ->
          case gioi_han >=. nam {
            True -> None
            False -> {
              let #(b2, n, h) = sang_nam(p, n, h)
              lap(p, n, het_nam, b2, het_nam +. 1.0, nam, h)
            }
          }
        False -> {
          let #(u, h) = ngau_so.deu(h)
          case u *. tong <. lam {
            True -> lap(p, n + 1, t_moi, b_nam, het_nam, nam, h)
            False -> lap(p, n - 1, t_moi, b_nam, het_nam, nam, h)
          }
        }
      }
    }
  }
}

pub type ThongKe {
  ThongKe(
    so_lan: Int,
    so_tuyet_chung: Int,
    /// Năm tuyệt chủng của các lần đã tuyệt chủng.
    thoi_diem: List(Float),
  )
}

pub fn nhieu_lan(p: ThamSo, n0: Int, nam: Float, so_lan: Int, h: Hat) -> ThongKe {
  let tg =
    int.range(0, so_lan, [], fn(acc, i) {
      case tuyet_chung(p, n0, nam, ngau_so.tach(h, i)) {
        Some(t) -> [t, ..acc]
        None -> acc
      }
    })
  ThongKe(so_lan, list.length(tg), list.sort(tg, float.compare))
}

pub fn ty_le(t: ThongKe) -> Float {
  int.to_float(t.so_tuyet_chung) /. int.to_float(int.max(t.so_lan, 1))
}

/// Khoảng tin cậy 95% Wilson cho tỉ lệ tuyệt chủng.
pub fn wilson(t: ThongKe) -> #(Float, Float) {
  let n = int.to_float(int.max(t.so_lan, 1))
  let p = ty_le(t)
  let z = 1.96
  let mau = 1.0 +. z *. z /. n
  let tam = { p +. z *. z /. { 2.0 *. n } } /. mau
  let r = z *. can({ p *. { 1.0 -. p } +. z *. z /. { 4.0 *. n } } /. n) /. mau
  #(float.max(0.0, tam -. r), float.min(1.0, tam +. r))
}

fn can(x: Float) -> Float {
  case float.square_root(float.max(x, 0.0)) {
    Ok(v) -> v
    Error(Nil) -> 0.0
  }
}

/// Thời gian trung bình tới tuyệt chủng, CHÍNH XÁC, cho chuỗi sinh – tử
/// không có ngẫu nhiên môi trường.
///
/// Gọi Dₙ = Tₙ − Tₙ₋₁. Từ trạng thái n, phương trình lùi cho
/// μₙ·Dₙ = 1 + λₙ·Dₙ₊₁, nên Dₙ = 1/μₙ + (λₙ/μₙ)·Dₙ₊₁. Trên K vài lần thì
/// λ/μ < 1 rất xa, Dₙ ≈ 0: đặt D_M = 0 rồi tính lùi. T(n₀) = Σₙ≤n₀ Dₙ.
pub fn thoi_gian_trung_binh(p: ThamSo, n0: Int) -> Float {
  let tran = int.max(4 * float.round(p.k), n0 + 200)
  let ds =
    int.range(tran, 0, #([], 0.0), fn(acc, n) {
      let #(ds, d_sau) = acc
      let mu_n = ty_le_chet(p, n)
      let d = 1.0 /. mu_n +. ty_le_sinh(p.b, n) /. mu_n *. d_sau
      #([d, ..ds], d)
    }).0
  ds |> list.take(n0) |> float.sum
}

/// Đường logistic tất định n(t) = K / (1 + (K/n₀ − 1)·e^(−rt)).
pub fn logistic(p: ThamSo, n0: Int, t: Float) -> Float {
  let n0 = int.to_float(n0)
  p.k /. { 1.0 +. { p.k /. n0 -. 1.0 } *. float.exponential(0.0 -. r(p) *. t) }
}
