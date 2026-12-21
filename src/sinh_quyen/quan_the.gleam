//// Mô phỏng quần thể con mồi – kẻ săn mồi theo mô hình Lotka–Volterra.
////
////     dx/dt = α·x·(1 − x/K) − β·x·y − e·x      (con mồi)
////     dy/dt = δ·x·y − γ·y − e·y                (kẻ săn)
////
//// - α: tốc độ sinh sản của con mồi
//// - β: hiệu quả săn mồi (mỗi lần gặp)
//// - δ: hiệu suất chuyển con mồi thành kẻ săn mới
//// - γ: tỷ lệ chết tự nhiên của kẻ săn
//// - K: sức chứa môi trường của con mồi (tùy chọn; bỏ qua = mô hình cổ điển)
//// - e: cường độ khai thác/săn bắt của con người, tác động lên CẢ HAI loài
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
  )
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

fn dao_ham(p: ThamSo, x: Float, y: Float) -> #(Float, Float) {
  let logistic = case p.k {
    Some(k) -> 1.0 -. x /. k
    None -> 1.0
  }
  let dx = p.alpha *. x *. logistic -. p.beta *. x *. y -. p.khai_thac *. x
  let dy = p.delta *. x *. y -. p.gamma *. y -. p.khai_thac *. y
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
pub fn can_bang(p: ThamSo) -> Result(#(Float, Float), Nil) {
  let x = { p.gamma +. p.khai_thac } /. p.delta
  let tang_truong = case p.k {
    Some(k) -> p.alpha *. { 1.0 -. x /. k }
    None -> p.alpha
  }
  let y = { tang_truong -. p.khai_thac } /. p.beta
  case y >. 0.0 {
    True -> Ok(#(x, y))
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
