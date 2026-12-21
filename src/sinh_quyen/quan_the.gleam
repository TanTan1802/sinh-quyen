//// Mô phỏng quần thể con mồi – kẻ săn mồi theo mô hình Lotka–Volterra,
//// mở rộng thành mô hình Rosenzweig–MacArthur khi có thời gian xử lý h.
////
////     s(x)  = x / (x + xₙ)                     (hiệu quả tìm kiếm, ∈ [0, 1])
////     f(x,y) = s·x / (1 + β·h·s·x + c·y)       (phản ứng chức năng)
////     dx/dt  = α·x·(1 − x/K) − β·f·y − e·x     (con mồi)
////     dy/dt  = δ·f·y − γ·y − e·y               (kẻ săn)
////
//// Phản ứng chức năng (Holling, 1959): một kẻ săn ăn được bao nhiêu mồi
//// trong một đơn vị thời gian, tùy theo lượng mồi có sẵn.
//// - Loại I  (h = 0): ăn tỷ lệ thuận với lượng mồi, không bao giờ no.
//// - Loại II (h > 0): mỗi con mồi tốn thời gian h để đuổi, bắt, ăn, tiêu
////   hóa, nên lượng ăn tăng chậm dần rồi bão hòa ở mức tối đa 1/h.
//// - Loại III (xₙ > 0): khi mồi hiếm, kẻ săn ít gặp, chưa "học" cách săn
////   hoặc chuyển sang mồi khác, mồi còn trốn được vào nơi trú ẩn. Tốc độ
////   tấn công β·s(x) tăng theo mật độ mồi (Hassell, Lawton & Beddington
////   1977), nên đường phản ứng có dạng chữ S: lúc đầu tăng nhanh dần
////   (≈ βx²/xₙ), sau đó bão hòa như loại II.
//// - Beddington–DeAngelis (c > 0; Beddington 1975, DeAngelis và cộng sự
////   1975): kẻ săn đông thì mất thời gian đụng độ, tranh giành, xua đuổi
////   nhau, nên mỗi con ăn ít hơn. Phản ứng phụ thuộc CẢ mồi lẫn kẻ săn.
////   Đây là cách tự giới hạn của kẻ săn, làm hệ ổn định hơn.
//// - Arditi–Ginzburg (`ty_le`, 1989): bỏ số hạng 1 trong mẫu số,
////       f(x,y) = s·x / (c·y + β·h·s·x) = (s·x/y) / (c + β·h·s·x/y),
////   nên lượng ăn chỉ phụ thuộc TỈ LỆ mồi trên kẻ săn x/y. Đây là giới hạn
////   của Beddington–DeAngelis khi sự cản trở lấn át mọi thứ khác.
////
//// - α: tốc độ sinh sản của con mồi
//// - β: hiệu quả săn mồi (mỗi lần gặp)
//// - δ: hiệu suất chuyển con mồi thành kẻ săn mới
//// - γ: tỷ lệ chết tự nhiên của kẻ săn
//// - K: sức chứa môi trường của con mồi (tùy chọn; bỏ qua = mô hình cổ điển)
//// - e: cường độ khai thác/săn bắt của con người, tác động lên CẢ HAI loài
//// - h: thời gian xử lý một con mồi (0 = Holling loại I, Lotka–Volterra gốc)
//// - xₙ: mật độ mồi mà kẻ săn đạt nửa hiệu quả tìm kiếm (0 = không phải loại III)
//// - c: mức cản trở lẫn nhau giữa các kẻ săn (0 = chỉ phụ thuộc con mồi)
////
//// Giải bằng Runge–Kutta bậc 4 (RK4), thuần hàm, đệ quy đuôi.

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/result

pub type ThamSo {
  ThamSo(
    alpha: Float,
    beta: Float,
    delta: Float,
    gamma: Float,
    k: Option(Float),
    khai_thac: Float,
    h: Float,
    /// Mật độ mồi mà kẻ săn đạt nửa hiệu quả tìm kiếm (Holling III).
    x_n: Float,
    /// Mức cản trở lẫn nhau giữa kẻ săn (Beddington–DeAngelis).
    c: Float,
    /// Phản ứng phụ thuộc tỉ lệ x/y (Arditi–Ginzburg). Cần c > 0, h > 0.
    ty_le: Bool,
  )
}

pub type LoaiPhanUng {
  LoaiI
  LoaiII
  LoaiIII
}

pub fn loai_phan_ung(p: ThamSo) -> LoaiPhanUng {
  case p.x_n >. 0.0, p.h >. 0.0 {
    True, _ -> LoaiIII
    False, True -> LoaiII
    False, False -> LoaiI
  }
}

pub type Diem {
  Diem(t: Float, x: Float, y: Float)
}

pub type KetQua {
  KetQua(
    diem: List(Diem),
    /// Thời điểm (năm) con mồi / kẻ săn giảm dưới 1 cá thể, nếu có.
    moi_mat: Option(Float),
    san_mat: Option(Float),
  )
}

/// Dưới ngưỡng này coi như quần thể đã biến mất. Mô hình liên tục cho phép
/// "0,001 con hổ", còn thực tế thì không.
pub const nguong_tuyet_chung = 1.0

/// Hiệu quả tìm kiếm s(x) = x / (x + xₙ). Bằng 1 khi xₙ = 0.
pub fn hieu_qua_tim(p: ThamSo, x: Float) -> Float {
  case p.x_n >. 0.0 {
    False -> 1.0
    True -> x /. { x +. p.x_n }
  }
}

/// f(x) = s·x / (1 + β·h·s·x), khi chưa tính cản trở giữa kẻ săn (y = 0).
/// Với h = 0, xₙ = 0 thì f(x) = x.
pub fn phan_ung(p: ThamSo, x: Float) -> Float {
  phan_ung_bd(p, x, 0.0)
}

/// f(x, y) = s·x / (1 + β·h·s·x + c·y): Beddington–DeAngelis.
/// Với Arditi–Ginzburg, số hạng 1 biến mất: f = s·x / (β·h·s·x + c·y).
pub fn phan_ung_bd(p: ThamSo, x: Float, y: Float) -> Float {
  let u = hieu_qua_tim(p, x) *. x
  let mot = case p.ty_le {
    True -> 0.0
    False -> 1.0
  }
  u /. { mot +. p.beta *. p.h *. u +. p.c *. y }
}

/// Độ đàn hồi η = x·f′(x)/f(x): tăng 1% mồi thì lượng ăn tăng η%.
/// Loại I: η = 1. Loại II: η < 1 (bão hòa). Loại III: η > 1 khi mồi hiếm.
/// η > 1 nghĩa là kẻ săn ăn TỈ LỆ nhiều hơn khi mồi đông, tỉ lệ ít hơn
/// khi mồi hiếm: đây là cơ chế ổn định của loại III.
pub fn do_dan_hoi(p: ThamSo, x: Float) -> Float {
  let u = hieu_qua_tim(p, x) *. x
  { x +. 2.0 *. p.x_n } /. { x +. p.x_n } /. { 1.0 +. p.beta *. p.h *. u }
}

/// Số con mồi MỘT kẻ săn ăn được trong một đơn vị thời gian: β·f(x).
/// Với Holling loại II, đại lượng này luôn nhỏ hơn 1/h.
pub fn luong_an(p: ThamSo, x: Float) -> Float {
  p.beta *. phan_ung(p, x)
}

/// Lượng ăn của một kẻ săn khi có y kẻ săn cùng tranh mồi.
pub fn luong_an_bd(p: ThamSo, x: Float, y: Float) -> Float {
  p.beta *. phan_ung_bd(p, x, y)
}

fn dao_ham(p: ThamSo, x: Float, y: Float) -> #(Float, Float) {
  let logistic = case p.k {
    Some(k) -> 1.0 -. x /. k
    None -> 1.0
  }
  let f = phan_ung_bd(p, x, y)
  let dx = p.alpha *. x *. logistic -. p.beta *. f *. y -. p.khai_thac *. x
  let dy = p.delta *. f *. y -. p.gamma *. y -. p.khai_thac *. y
  #(dx, dy)
}

/// Một bước RK4.
pub fn buoc_rk4(p: ThamSo, x: Float, y: Float, h: Float) -> #(Float, Float) {
  let #(k1x, k1y) = dao_ham(p, x, y)
  let #(k2x, k2y) = dao_ham(p, x +. h /. 2.0 *. k1x, y +. h /. 2.0 *. k1y)
  let #(k3x, k3y) = dao_ham(p, x +. h /. 2.0 *. k2x, y +. h /. 2.0 *. k2y)
  let #(k4x, k4y) = dao_ham(p, x +. h *. k3x, y +. h *. k3y)
  #(
    x +. h /. 6.0 *. { k1x +. 2.0 *. k2x +. 2.0 *. k3x +. k4x },
    y +. h /. 6.0 *. { k1y +. 2.0 *. k2y +. 2.0 *. k3y +. k4y },
  )
}

/// Mô phỏng `nam` năm với bước `dt`, lưu lại `so_mau` điểm cách đều.
pub fn mo_phong(
  p: ThamSo,
  x0: Float,
  y0: Float,
  nam: Float,
  dt: Float,
  so_mau: Int,
) -> KetQua {
  let so_buoc = float.round(nam /. dt)
  let moi_n = int.max(1, so_buoc / int.max(so_mau, 1))
  lap(p, dt, so_buoc, moi_n, 0, x0, y0, [Diem(0.0, x0, y0)], None, None)
}

fn lap(
  p: ThamSo,
  dt: Float,
  so_buoc: Int,
  moi_n: Int,
  i: Int,
  x: Float,
  y: Float,
  acc: List(Diem),
  moi_mat: Option(Float),
  san_mat: Option(Float),
) -> KetQua {
  case i >= so_buoc {
    True -> KetQua(list.reverse(acc), moi_mat, san_mat)
    False -> {
      let #(x2, y2) = buoc_rk4(p, x, y, dt)
      let i = i + 1
      let t = int.to_float(i) *. dt
      // Áp ngưỡng tuyệt chủng: dưới 1 cá thể thì về 0 và ở luôn 0.
      let #(x2, moi_mat) = cat_nguong(x2, moi_mat, t)
      let #(y2, san_mat) = cat_nguong(y2, san_mat, t)
      let acc = case i % moi_n == 0 {
        True -> [Diem(t, x2, y2), ..acc]
        False -> acc
      }
      lap(p, dt, so_buoc, moi_n, i, x2, y2, acc, moi_mat, san_mat)
    }
  }
}

fn cat_nguong(
  v: Float,
  da_mat: Option(Float),
  t: Float,
) -> #(Float, Option(Float)) {
  case da_mat, v <. nguong_tuyet_chung {
    Some(_), _ -> #(0.0, da_mat)
    None, True -> #(0.0, Some(t))
    None, False -> #(v, None)
  }
}

/// Điểm cân bằng (x*, y*) nơi cả hai quần thể đứng yên.
/// Trả `Error` nếu kẻ săn không thể tồn tại lâu dài.
///
/// Kẻ săn đứng yên khi δ·f(x*) = γ + e = m. Đặt u = s(x)·x, giải được
/// u* = m / (δ − m·β·h). Nếu δ ≤ m·β·h thì dù mồi nhiều tới đâu, kẻ săn
/// (đã "no") cũng không bù được tỷ lệ chết, nên không có cân bằng.
/// Với loại III, x²/(x + xₙ) = u*, nên x* = (u* + √(u*² + 4u*·xₙ)) / 2.
///
/// Với Beddington–DeAngelis (c > 0), x* phụ thuộc cả y*, nên giải bằng
/// chia đôi (xem `can_bang_bd`).
pub fn can_bang(p: ThamSo) -> Result(#(Float, Float), Nil) {
  case p.ty_le, p.c >. 0.0 {
    True, _ -> can_bang_ag(p)
    False, True -> can_bang_bd(p)
    False, False -> can_bang_mot(p)
  }
}

/// Arditi–Ginzburg. Từ dy/dt = 0: u(x)·(1 − c₀b) = c₀·c·y. Từ dx/dt = 0:
/// y = r(x)·x/(β·c₀). Thế vào:
///     s(x)·(1 − c₀b)·β/c = r(x) = α(1 − x/K) − e.
/// Vế trái tăng, vế phải giảm, nên có nhiều nhất một nghiệm. Với xₙ = 0
/// giải được trực tiếp: x* = K·(1 − e/α − β(1 − c₀b)/(c·α)).
/// x* và y* đều TỈ LỆ THUẬN với K. Không có K thì không có cân bằng hữu hạn.
fn can_bang_ag(p: ThamSo) -> Result(#(Float, Float), Nil) {
  let m = p.gamma +. p.khai_thac
  let c0 = m /. p.delta
  let a = 1.0 -. c0 *. p.beta *. p.h
  let ve_trai = fn(x) { hieu_qua_tim(p, x) *. a *. p.beta /. p.c }
  case p.k, a >. 0.0 && p.c >. 0.0 && p.alpha >. p.khai_thac {
    Some(k), True -> {
      let hi = k *. { 1.0 -. p.khai_thac /. p.alpha }
      let g = fn(x) { ve_trai(x) -. tang_truong_rieng(p, x) }
      let x = case p.x_n >. 0.0 {
        False ->
          k
          *. {
            1.0 -. p.khai_thac /. p.alpha -. a *. p.beta /. { p.c *. p.alpha }
          }
        True ->
          case g(hi) >. 0.0 {
            True -> chia_doi(g, 0.0, hi, 0)
            False -> -1.0
          }
      }
      let y = tang_truong_rieng(p, x) *. x /. { p.beta *. c0 }
      case x >. 0.0 && y >. 0.0 {
        True -> Ok(#(x, y))
        False -> Error(Nil)
      }
    }
    _, _ -> Error(Nil)
  }
}

fn tang_truong_rieng(p: ThamSo, x: Float) -> Float {
  case p.k {
    Some(k) -> p.alpha *. { 1.0 -. x /. k }
    None -> p.alpha
  }
  -. p.khai_thac
}

/// Đặt c₀ = m/δ, b = βh, r(x) = α(1 − x/K) − e. Từ dy/dt = 0:
///     u(x)·(1 − c₀b) = c₀·(1 + c·y),
/// từ dx/dt = 0: y = r(x)·x / (β·c₀). Thế vào được một phương trình một ẩn
///     g(x) = u(x)·(1 − c₀b) − c₀ − (c/β)·r(x)·x = 0.
/// g lồi và g(0) = −c₀ < 0, nên có nhiều nhất một nghiệm dương.
fn can_bang_bd(p: ThamSo) -> Result(#(Float, Float), Nil) {
  let m = p.gamma +. p.khai_thac
  let c0 = m /. p.delta
  let a = 1.0 -. c0 *. p.beta *. p.h
  let g = fn(x) {
    hieu_qua_tim(p, x)
    *. x
    *. a
    -. c0
    -. p.c
    /. p.beta
    *. tang_truong_rieng(p, x)
    *. x
  }
  let tren = case p.k {
    // r(x) = 0 tại x = K(1 − e/α): xa hơn thì con mồi tự giảm.
    Some(k) -> Ok(k *. { 1.0 -. p.khai_thac /. p.alpha })
    None -> tim_can_tren(g, 1.0, 0)
  }
  case a >. 0.0, p.alpha >. p.khai_thac, tren {
    True, True, Ok(hi) ->
      case g(hi) >. 0.0 {
        False -> Error(Nil)
        True -> {
          let x = chia_doi(g, 0.0, hi, 0)
          let y = tang_truong_rieng(p, x) *. x /. { p.beta *. c0 }
          case y >. 0.0 {
            True -> Ok(#(x, y))
            False -> Error(Nil)
          }
        }
      }
    _, _, _ -> Error(Nil)
  }
}

fn tim_can_tren(g: fn(Float) -> Float, x: Float, lan: Int) -> Result(Float, Nil) {
  case g(x) >. 0.0, lan > 60 {
    True, _ -> Ok(x)
    False, True -> Error(Nil)
    False, False -> tim_can_tren(g, x *. 2.0, lan + 1)
  }
}

/// Chia đôi trên [lo, hi] với g(lo) < 0 < g(hi).
fn chia_doi(g: fn(Float) -> Float, lo: Float, hi: Float, lan: Int) -> Float {
  let giua = { lo +. hi } /. 2.0
  case lan >= 200 || hi -. lo <=. 1.0e-13 *. float.max(hi, 1.0) {
    True -> giua
    False ->
      case g(giua) >. 0.0 {
        True -> chia_doi(g, lo, giua, lan + 1)
        False -> chia_doi(g, giua, hi, lan + 1)
      }
  }
}

fn can_bang_mot(p: ThamSo) -> Result(#(Float, Float), Nil) {
  let m = p.gamma +. p.khai_thac
  let mau = p.delta -. m *. p.beta *. p.h
  case mau >. 0.0 {
    False -> Error(Nil)
    True -> {
      let u = m /. mau
      let x = case p.x_n >. 0.0 {
        False -> u
        True -> {
          let assert Ok(can) = float.square_root(u *. u +. 4.0 *. u *. p.x_n)
          { u +. can } /. 2.0
        }
      }
      let tang_truong = case p.k {
        Some(k) -> p.alpha *. { 1.0 -. x /. k }
        None -> p.alpha
      }
      // Con mồi đứng yên: α(1 − x/K) − e = β·f(x)·y / x, với f(x*) = m/δ.
      let y = { tang_truong -. p.khai_thac } *. x *. p.delta /. { p.beta *. m }
      case y >. 0.0 {
        True -> Ok(#(x, y))
        False -> Error(Nil)
      }
    }
  }
}

/// Tính chất của điểm cân bằng.
pub type OnDinh {
  /// Lotka–Volterra gốc (loại I, K = ∞): quỹ đạo khép kín, không hội tụ
  /// cũng không phân kỳ ("ổn định trung tính").
  TrungTinh
  /// Hai quần thể hội tụ về điểm cân bằng.
  HoiTu
  /// Điểm cân bằng không ổn định: hệ rơi vào chu kỳ giới hạn (dao động
  /// tự duy trì với biên độ cố định), hoặc dao động ngày càng lớn.
  KhongOnDinh
  KhongCanBang
}

/// Phần tử J₁₁ = ∂(dx/dt)/∂x của ma trận Jacobi tại điểm cân bằng.
///
/// Đường đẳng tăng của kẻ săn thẳng đứng (x = x*), nên định thức Jacobi
/// luôn dương và ổn định chỉ phụ thuộc dấu của J₁₁ (cũng là vết):
/// J₁₁ < 0 thì hội tụ, J₁₁ > 0 thì mất ổn định (rẽ nhánh Hopf khi đổi dấu).
/// Rút gọn với η là độ đàn hồi tại x*:
///     J₁₁ = A − B/K,  A = (α − e)(1 − η),  B = α·x*·(2 − η)
fn j11_he_so(p: ThamSo) -> Result(#(Float, Float), Nil) {
  use #(x, _) <- result.map(can_bang(ThamSo(..p, k: None)))
  let eta = do_dan_hoi(p, x)
  #(
    { p.alpha -. p.khai_thac } *. { 1.0 -. eta },
    p.alpha *. x *. { 2.0 -. eta },
  )
}

pub fn j11(p: ThamSo) -> Result(Float, Nil) {
  use _ <- result.try(can_bang(p))
  use #(a, b) <- result.map(j11_he_so(p))
  case p.k {
    Some(k) -> a -. b /. k
    None -> a
  }
}

/// Đỉnh "bướu" của đường đẳng tăng con mồi trong mô hình loại II:
///     x_bướu = K·(α − e)/(2α) − 1/(2βh).
/// Cân bằng ổn định khi x* nằm BÊN PHẢI đỉnh bướu.
pub fn dinh_buou(p: ThamSo) -> Result(Float, Nil) {
  case p.k, loai_phan_ung(p), p.c == 0.0 {
    Some(k), LoaiII, True ->
      Ok(
        k
        *. { p.alpha -. p.khai_thac }
        /. { 2.0 *. p.alpha }
        -. 1.0
        /. { 2.0 *. p.beta *. p.h },
      )
    _, _, _ -> Error(Nil)
  }
}

/// Ma trận Jacobi tại điểm cân bằng, tính bằng sai phân trung tâm:
/// #(vết, định thức). Ổn định khi vết < 0 và định thức > 0.
pub fn jacobi(p: ThamSo) -> Result(#(Float, Float), Nil) {
  use #(x, y) <- result.map(can_bang(p))
  let dx = 1.0e-6 *. float.max(x, 1.0)
  let dy = 1.0e-6 *. float.max(y, 1.0)
  let #(fx1, gx1) = dao_ham(p, x +. dx, y)
  let #(fx0, gx0) = dao_ham(p, x -. dx, y)
  let #(fy1, gy1) = dao_ham(p, x, y +. dy)
  let #(fy0, gy0) = dao_ham(p, x, y -. dy)
  let a = { fx1 -. fx0 } /. { 2.0 *. dx }
  let b = { fy1 -. fy0 } /. { 2.0 *. dy }
  let c = { gx1 -. gx0 } /. { 2.0 *. dx }
  let d = { gy1 -. gy0 } /. { 2.0 *. dy }
  #(a +. d, a *. d -. b *. c)
}

pub fn on_dinh(p: ThamSo) -> OnDinh {
  case p.c >. 0.0 {
    True ->
      case jacobi(p) {
        Error(Nil) -> KhongCanBang
        Ok(#(vet, dinh_thuc)) -> {
          // Sai phân có sai số cỡ 1e-10: vết gần 0 hơn thế là điểm Hopf.
          let sai_so =
            1.0e-7
            *. float.max(
              1.0,
              result.unwrap(
                float.square_root(float.absolute_value(dinh_thuc)),
                1.0,
              ),
            )
          case dinh_thuc >. 0.0, float.absolute_value(vet) <. sai_so {
            True, True -> TrungTinh
            True, False if vet <. 0.0 -> HoiTu
            _, _ -> KhongOnDinh
          }
        }
      }
    False -> on_dinh_mot(p)
  }
}

/// Khi kẻ săn không cản trở nhau (c = 0), đường đẳng tăng của kẻ săn
/// thẳng đứng nên chỉ cần xét dấu J₁₁.
fn on_dinh_mot(p: ThamSo) -> OnDinh {
  case j11(p), loai_phan_ung(p), p.k {
    Error(Nil), _, _ -> KhongCanBang
    Ok(_), LoaiI, None -> TrungTinh
    Ok(j), _, _ ->
      case j <. 0.0 {
        True -> HoiTu
        False -> KhongOnDinh
      }
  }
}

/// Sức chứa K tới hạn K_c = B/A: vượt quá mức này thì hệ mất ổn định.
/// Đây là "nghịch lý làm giàu" (Rosenzweig, 1971). Chỉ tồn tại khi A > 0,
/// tức η < 1 (phản ứng đang bão hòa tại x*). Với loại III mà η ≥ 1, hệ
/// ổn định với MỌI K: phản ứng chữ S đã xóa nghịch lý làm giàu.
/// Với loại II, K_c = 2α(x* + 1/(2βh))/(α − e).
///
/// Với Beddington–DeAngelis, K_c tìm bằng chia đôi trên K. Nếu hệ vẫn ổn
/// định ở K rất lớn thì không có K_c: sự cản trở giữa kẻ săn đã xóa nghịch
/// lý làm giàu.
///
/// Với Arditi–Ginzburg, đổi biến x = K·X, y = K·Y thì K biến mất khỏi
/// phương trình: ổn định KHÔNG phụ thuộc K, nên không có K_c.
pub fn k_toi_han(p: ThamSo) -> Result(Float, Nil) {
  case p.ty_le, p.c >. 0.0 {
    True, _ -> Error(Nil)
    False, True -> k_toi_han_bd(p)
    False, False -> k_toi_han_mot(p)
  }
}

const k_rat_lon = 1.0e6

fn k_toi_han_bd(p: ThamSo) -> Result(Float, Nil) {
  let trang_thai = fn(k) { on_dinh(ThamSo(..p, k: Some(k))) }
  case trang_thai(k_rat_lon) {
    KhongOnDinh -> {
      // Đi xuống từ K rất lớn tới khi gặp vùng ổn định.
      use lo <- result.map(tim_vung_on_dinh(trang_thai, k_rat_lon /. 2.0))
      chia_doi_k(trang_thai, lo, lo *. 2.0, 0)
    }
    _ -> Error(Nil)
  }
}

fn tim_vung_on_dinh(
  trang_thai: fn(Float) -> OnDinh,
  k: Float,
) -> Result(Float, Nil) {
  case trang_thai(k), k <. 1.0e-3 {
    HoiTu, _ -> Ok(k)
    KhongCanBang, _ | _, True -> Error(Nil)
    _, False -> tim_vung_on_dinh(trang_thai, k /. 2.0)
  }
}

/// lo ổn định, hi không ổn định.
fn chia_doi_k(
  trang_thai: fn(Float) -> OnDinh,
  lo: Float,
  hi: Float,
  lan: Int,
) -> Float {
  let giua = { lo +. hi } /. 2.0
  case lan >= 60 {
    True -> giua
    False ->
      case trang_thai(giua) {
        HoiTu -> chia_doi_k(trang_thai, giua, hi, lan + 1)
        _ -> chia_doi_k(trang_thai, lo, giua, lan + 1)
      }
  }
}

fn k_toi_han_mot(p: ThamSo) -> Result(Float, Nil) {
  use #(a, b) <- result.try(j11_he_so(p))
  case a >. 0.0 && b >. 0.0 {
    True -> Ok(b /. a)
    False -> Error(Nil)
  }
}

/// Chu kỳ lý thuyết khi dao động nhỏ quanh điểm cân bằng (mô hình cổ điển,
/// không khai thác): T = 2π / √(α·γ).
pub fn chu_ky_ly_thuyet(p: ThamSo) -> Float {
  let assert Ok(can) = float.square_root(p.alpha *. p.gamma)
  2.0 *. 3.141592653589793 /. can
}

/// Ước lượng chu kỳ từ dữ liệu: khoảng cách trung bình giữa các đỉnh con mồi.
pub fn chu_ky_do_duoc(diem: List(Diem)) -> Result(Float, Nil) {
  let dinh =
    diem
    |> list.window(3)
    |> list.filter_map(fn(w) {
      case w {
        [a, b, c] if b.x >. a.x && b.x >=. c.x && b.x >. 0.0 -> Ok(b.t)
        _ -> Error(Nil)
      }
    })
  case dinh {
    [] | [_] -> Error(Nil)
    [dau, ..] -> {
      use cuoi <- result.map(list.last(dinh))
      { cuoi -. dau } /. int.to_float(list.length(dinh) - 1)
    }
  }
}

/// Đại lượng bảo toàn của mô hình cổ điển (không K, không khai thác):
///     V = δx − γ·ln x + βy − α·ln y
/// V gần như không đổi trên quỹ đạo, nên dùng để kiểm tra độ chính xác
/// của bộ giải số.
pub fn dai_luong_bao_toan(p: ThamSo, x: Float, y: Float) -> Float {
  let assert Ok(lnx) = float.logarithm(x)
  let assert Ok(lny) = float.logarithm(y)
  p.delta *. x -. p.gamma *. lnx +. p.beta *. y -. p.alpha *. lny
}

pub type ThongKe {
  ThongKe(nho_nhat: Float, lon_nhat: Float, trung_binh: Float, cuoi: Float)
}

pub fn thong_ke(gia_tri: List(Float)) -> ThongKe {
  let n = int.to_float(int.max(list.length(gia_tri), 1))
  ThongKe(
    nho_nhat: list.fold(gia_tri, 1.0e308, float.min),
    lon_nhat: list.fold(gia_tri, 0.0, float.max),
    trung_binh: float.sum(gia_tri) /. n,
    cuoi: list.last(gia_tri) |> result.unwrap(0.0),
  )
}
