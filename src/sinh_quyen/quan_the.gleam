//// Mô phỏng quần thể con mồi – kẻ săn mồi theo mô hình Lotka–Volterra,
//// mở rộng thành mô hình Rosenzweig–MacArthur khi có thời gian xử lý h.
////
////     s(x)  = x / (x + xₙ)                     (hiệu quả tìm kiếm, ∈ [0, 1])
////     f(x)  = s·x / (1 + β·h·s·x)              (phản ứng chức năng)
////     dx/dt = α·x·(1 − x/K) − β·f(x)·y − e·x   (con mồi)
////     dy/dt = δ·f(x)·y − γ·y − e·y             (kẻ săn)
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
////
//// - α: tốc độ sinh sản của con mồi
//// - β: hiệu quả săn mồi (mỗi lần gặp)
//// - δ: hiệu suất chuyển con mồi thành kẻ săn mới
//// - γ: tỷ lệ chết tự nhiên của kẻ săn
//// - K: sức chứa môi trường của con mồi (tùy chọn; bỏ qua = mô hình cổ điển)
//// - e: cường độ khai thác/săn bắt của con người, tác động lên CẢ HAI loài
//// - h: thời gian xử lý một con mồi (0 = Holling loại I, Lotka–Volterra gốc)
//// - xₙ: mật độ mồi mà kẻ săn đạt nửa hiệu quả tìm kiếm (0 = không phải loại III)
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

/// f(x) = s·x / (1 + β·h·s·x). Với h = 0, xₙ = 0 thì f(x) = x.
pub fn phan_ung(p: ThamSo, x: Float) -> Float {
  let u = hieu_qua_tim(p, x) *. x
  u /. { 1.0 +. p.beta *. p.h *. u }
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

fn dao_ham(p: ThamSo, x: Float, y: Float) -> #(Float, Float) {
  let logistic = case p.k {
    Some(k) -> 1.0 -. x /. k
    None -> 1.0
  }
  let f = phan_ung(p, x)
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
pub fn can_bang(p: ThamSo) -> Result(#(Float, Float), Nil) {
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
  case p.k, loai_phan_ung(p) {
    Some(k), LoaiII ->
      Ok(
        k
        *. { p.alpha -. p.khai_thac }
        /. { 2.0 *. p.alpha }
        -. 1.0
        /. { 2.0 *. p.beta *. p.h },
      )
    _, _ -> Error(Nil)
  }
}

pub fn on_dinh(p: ThamSo) -> OnDinh {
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
pub fn k_toi_han(p: ThamSo) -> Result(Float, Nil) {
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
