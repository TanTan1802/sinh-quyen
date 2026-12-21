//// Động lực học của hai loài hỗ trợ nhau (mutualism).
////
////   dx/dt = x · (r₁ − a₁·x + b₁·y / (1 + h·b₁·y))
////   dy/dt = y · (r₂ − a₂·y + b₂·x / (1 + h·b₂·x))
////
//// - rᵢ > 0: loài sống được một mình (hợp tác, không bắt buộc), sức chứa
////   Kᵢ = rᵢ/aᵢ. rᵢ < 0: loài suy giảm nếu thiếu đối tác (bắt buộc).
//// - bᵢ: lợi ích nhận được trên mỗi cá thể đối tác (bᵢ < 0: bị hại).
//// - h: "thời gian xử lý" của lợi ích, giống Holling II. Lợi ích tối đa
////   là 1/h dù đối tác nhiều tới đâu.
////
//// Hai kết quả kinh điển:
//// 1. Khi h = 0 (lợi ích tuyến tính) và b₁·b₂ > a₁·a₂, hai quần thể kéo
////    nhau tăng vô hạn. May (1981) gọi đó là "cuộc truy hoan của lợi ích
////    qua lại". Lợi ích phải bão hòa thì mô hình mới hợp lý.
//// 2. Khi cả hai bắt buộc (r₁, r₂ < 0), có hai điểm cân bằng nội: điểm
////    thấp là điểm yên ngựa (ngưỡng), điểm cao ổn định. Dưới ngưỡng thì
////    cả hai cùng sụp: một hiệu ứng Allee sinh ra từ quan hệ cộng sinh.

import gleam/float
import gleam/int
import gleam/list
import gleam/result

pub type ThamSo {
  ThamSo(
    r1: Float,
    a1: Float,
    b1: Float,
    r2: Float,
    a2: Float,
    b2: Float,
    h: Float,
  )
}

/// Dưới 0.01 thì coi như đã mất.
pub const nguong_mat = 0.01

/// Lợi ích (b > 0) hoặc thiệt hại (b < 0) do đối tác, bão hòa ở ±1/h.
/// Dùng |b| ở mẫu số để mẫu số luôn dương.
fn loi_ich(b: Float, h: Float, doi_tac: Float) -> Float {
  b *. doi_tac /. { 1.0 +. h *. float.absolute_value(b) *. doi_tac }
}

/// Tốc độ tăng trưởng bình quân đầu người của từng loài.
pub fn tang_truong(p: ThamSo, x: Float, y: Float) -> #(Float, Float) {
  #(
    p.r1 -. p.a1 *. x +. loi_ich(p.b1, p.h, y),
    p.r2 -. p.a2 *. y +. loi_ich(p.b2, p.h, x),
  )
}

pub fn dao_ham(p: ThamSo, x: Float, y: Float) -> #(Float, Float) {
  let #(gx, gy) = tang_truong(p, x, y)
  #(x *. gx, y *. gy)
}

fn buoc(p: ThamSo, x: Float, y: Float, dt: Float) -> #(Float, Float) {
  let #(k1x, k1y) = dao_ham(p, x, y)
  let #(k2x, k2y) = dao_ham(p, x +. dt /. 2.0 *. k1x, y +. dt /. 2.0 *. k1y)
  let #(k3x, k3y) = dao_ham(p, x +. dt /. 2.0 *. k2x, y +. dt /. 2.0 *. k2y)
  let #(k4x, k4y) = dao_ham(p, x +. dt *. k3x, y +. dt *. k3y)
  #(
    float.max(0.0, x +. dt /. 6.0 *. { k1x +. 2.0 *. k2x +. 2.0 *. k3x +. k4x }),
    float.max(0.0, y +. dt /. 6.0 *. { k1y +. 2.0 *. k2y +. 2.0 *. k3y +. k4y }),
  )
}

pub type KetQua {
  /// Các điểm #(t, x, y) lấy mẫu cách đều.
  KetQua(diem: List(#(Float, Float, Float)), bung_no: Bool)
}

/// Mô phỏng RK4. Dừng sớm nếu một quần thể vượt 1e6 (bùng nổ).
pub fn mo_phong(
  p: ThamSo,
  x0: Float,
  y0: Float,
  nam: Float,
  dt: Float,
  so_mau: Int,
) -> KetQua {
  let so_buoc = float.round(nam /. dt)
  let moi_n = int.max(1, so_buoc / int.max(1, so_mau))
  lap(p, dt, so_buoc, moi_n, 0, x0, y0, [#(0.0, x0, y0)])
}

fn lap(
  p: ThamSo,
  dt: Float,
  so_buoc: Int,
  moi_n: Int,
  i: Int,
  x: Float,
  y: Float,
  acc: List(#(Float, Float, Float)),
) -> KetQua {
  case i >= so_buoc, x >. 1.0e6 || y >. 1.0e6 {
    _, True -> KetQua(list.reverse(acc), True)
    True, False -> KetQua(list.reverse(acc), False)
    False, False -> {
      let #(x2, y2) = buoc(p, x, y, dt)
      let x2 = cat(x2)
      let y2 = cat(y2)
      let i = i + 1
      let acc = case i % moi_n == 0 {
        True -> [#(int.to_float(i) *. dt, x2, y2), ..acc]
        False -> acc
      }
      lap(p, dt, so_buoc, moi_n, i, x2, y2, acc)
    }
  }
}

fn cat(v: Float) -> Float {
  case v <. nguong_mat {
    True -> 0.0
    False -> v
  }
}

pub fn cuoi(kq: KetQua) -> #(Float, Float) {
  case list.last(kq.diem) {
    Ok(#(_, x, y)) -> #(x, y)
    Error(Nil) -> #(0.0, 0.0)
  }
}

/// Lợi ích tuyến tính (h = 0) và b₁·b₂ > a₁·a₂: hai đường đẳng tăng
/// không cắt nhau ở góc phần tư dương, quần thể tăng vô hạn.
pub fn bung_no_ly_thuyet(p: ThamSo) -> Bool {
  p.h <=. 0.0 && p.b1 *. p.b2 >. p.a1 *. p.a2
}

pub type LoaiDiem {
  OnDinh
  YenNgua
  KhongOnDinh
}

pub type DiemCanBang {
  DiemCanBang(x: Float, y: Float, loai: LoaiDiem)
}

/// Mọi điểm cân bằng có x, y ≥ 0, kể cả điểm biên.
///
/// Điểm nội: trên đường đẳng tăng của y, y(x) = (r₂ + B₂(x)) / a₂. Thay vào
/// tăng trưởng của x được hàm một biến g(x). Quét x trên lưới, chỗ g đổi
/// dấu thì chia đôi để tìm nghiệm.
pub fn can_bang(p: ThamSo) -> List(DiemCanBang) {
  let bien =
    [
      Ok(#(0.0, 0.0)),
      case p.r1 >. 0.0 {
        True -> Ok(#(p.r1 /. p.a1, 0.0))
        False -> Error(Nil)
      },
      case p.r2 >. 0.0 {
        True -> Ok(#(0.0, p.r2 /. p.a2))
        False -> Error(Nil)
      },
    ]
    |> result.values()
  let noi = case bung_no_ly_thuyet(p) {
    True -> []
    False -> diem_noi(p)
  }
  list.append(bien, noi)
  |> list.map(fn(d) { DiemCanBang(d.0, d.1, phan_loai(p, d.0, d.1)) })
}

fn y_cua(p: ThamSo, x: Float) -> Float {
  { p.r2 +. loi_ich(p.b2, p.h, x) } /. p.a2
}

fn g(p: ThamSo, x: Float) -> Float {
  { tang_truong(p, x, y_cua(p, x)) }.0
}

fn diem_noi(p: ThamSo) -> List(#(Float, Float)) {
  // x không thể vượt (r₁ + lợi ích tối đa) / a₁.
  let tran = case p.h >. 0.0 {
    True -> { p.r1 +. 1.0 /. p.h } /. p.a1
    False -> 1.0e4
  }
  let n = 4000
  let xs =
    int.range(1, n + 1, [], fn(acc, i) {
      [int.to_float(i) /. int.to_float(n) *. tran, ..acc]
    })
    |> list.reverse()
  list.window_by_2(xs)
  |> list.filter(fn(c) { y_cua(p, c.0) >. 0.0 && y_cua(p, c.1) >. 0.0 })
  |> list.filter(fn(c) { g(p, c.0) *. g(p, c.1) <=. 0.0 && g(p, c.0) != 0.0 })
  |> list.map(fn(c) {
    let x = chia_doi(p, c.0, c.1, 60)
    #(x, y_cua(p, x))
  })
}

fn chia_doi(p: ThamSo, lo: Float, hi: Float, con: Int) -> Float {
  let giua = { lo +. hi } /. 2.0
  case con {
    0 -> giua
    _ ->
      case g(p, lo) *. g(p, giua) <=. 0.0 {
        True -> chia_doi(p, lo, giua, con - 1)
        False -> chia_doi(p, giua, hi, con - 1)
      }
  }
}

/// Ma trận Jacobi số, xếp loại qua vết và định thức.
pub fn phan_loai(p: ThamSo, x: Float, y: Float) -> LoaiDiem {
  let e = 1.0e-5
  let f = fn(x, y) { dao_ham(p, x, y) }
  let #(fx1, gx1) = f(x +. e, y)
  let #(fx0, gx0) = f(float.max(0.0, x -. e), y)
  let #(fy1, gy1) = f(x, y +. e)
  let #(fy0, gy0) = f(x, float.max(0.0, y -. e))
  let dx = x +. e -. float.max(0.0, x -. e)
  let dy = y +. e -. float.max(0.0, y -. e)
  let j11 = { fx1 -. fx0 } /. dx
  let j21 = { gx1 -. gx0 } /. dx
  let j12 = { fy1 -. fy0 } /. dy
  let j22 = { gy1 -. gy0 } /. dy
  let det = j11 *. j22 -. j12 *. j21
  let vet = j11 +. j22
  case det <. 0.0, vet <. 0.0 {
    True, _ -> YenNgua
    False, True -> OnDinh
    False, False -> KhongOnDinh
  }
}

/// Ngưỡng sụp đổ: số cá thể ban đầu nhỏ nhất (cùng cho cả hai loài) để
/// cả hai còn tồn tại sau `nam` năm. Error nếu không có ngưỡng trong
/// khoảng (0, tran] (cả hai luôn sống hoặc luôn chết).
pub fn nguong(p: ThamSo, tran: Float, nam: Float) -> Result(Float, Nil) {
  let song = fn(s) {
    let #(x, y) = cuoi(mo_phong(p, s, s, nam, 0.05, 10))
    x >. 0.0 && y >. 0.0
  }
  case song(nguong_mat *. 1.01), song(tran) {
    False, True -> Ok(tim_nguong(song, nguong_mat, tran, 40))
    _, _ -> Error(Nil)
  }
}

fn tim_nguong(song: fn(Float) -> Bool, lo: Float, hi: Float, con: Int) -> Float {
  let giua = { lo +. hi } /. 2.0
  case con {
    0 -> hi
    _ ->
      case song(giua) {
        True -> tim_nguong(song, lo, giua, con - 1)
        False -> tim_nguong(song, giua, hi, con - 1)
      }
  }
}
