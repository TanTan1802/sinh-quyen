//// Mảnh nguồn – hút (source – sink, Pulliam 1988): các mảnh sống có chất
//// lượng khác nhau, nối với nhau bằng di cư.
////
//// - Mảnh NGUỒN: mồi sinh nhiều hơn chết, tự đứng được, thừa thì đi.
//// - Mảnh HÚT: mồi chết nhiều hơn sinh (tốc độ tăng riêng âm). Không có
////   người đến thì trống; có người đến từ nguồn thì vẫn đông.
////
//// Hệ quả cho bảo tồn: đếm cá thể không cho biết mảnh nào giữ quần thể.
//// Mảnh hút có thể đông mà vô dụng, mảnh nguồn có thể thưa mà sống còn.
////
//// Mô hình tất định: M mảnh xếp thành vòng. Trong mảnh i, mồi tăng với tốc
//// độ riêng α·qᵢ (qᵢ = 1 ở nguồn, qᵢ < 0 ở mảnh hút), chen chúc α·x²/K như
//// nhau ở mọi mảnh, kẻ săn và phản ứng chức năng như `quan_the`. Mỗi năm
//// một phần m cá thể rời mảnh, chia đều sang hai mảnh bên cạnh. Mảnh bị
//// PHÁ thì ai vào cũng chết.

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import sinh_quyen/quan_the.{type ThamSo} as qt

pub type Manh {
  Nguon
  /// Hệ số chất lượng q < 1 (âm: mảnh hút thật sự).
  Hut(q: Float)
  Pha
}

pub type CauHinh {
  CauHinh(
    p: ThamSo,
    manh: List(Manh),
    di_cu_moi: Float,
    di_cu_san: Float,
    dt: Float,
  )
}

/// (mồi, kẻ săn) của từng mảnh.
pub type TrangThai =
  List(#(Float, Float))

/// Thiết kế mặc định: `so_nguon` mảnh nguồn liền nhau, còn lại là mảnh hút.
pub fn vong(so_manh: Int, so_nguon: Int, q_hut: Float) -> List(Manh) {
  int.range(0, so_manh, [], fn(acc, i) {
    [
      case i < so_nguon {
        True -> Nguon
        False -> Hut(q_hut)
      },
      ..acc
    ]
  })
  |> list.reverse
}

pub fn chat_luong(m: Manh) -> Float {
  case m {
    Nguon -> 1.0
    Hut(q) -> q
    Pha -> 0.0
  }
}

/// Tốc độ tăng riêng của mồi khi thưa và chưa có kẻ săn.
pub fn tang_rieng(p: ThamSo, m: Manh) -> Float {
  p.alpha *. chat_luong(m) -. p.khai_thac
}

fn dao_ham(p: ThamSo, q: Float, x: Float, y: Float) -> #(Float, Float) {
  let chen = case p.k {
    Some(k) -> p.alpha *. x *. x /. k
    None -> 0.0
  }
  let f = qt.phan_ung_bd(p, x, y)
  let dx = p.alpha *. q *. x -. chen -. p.beta *. f *. y -. p.khai_thac *. x
  let dy = p.delta *. f *. y -. p.gamma *. y -. p.khai_thac *. y
  #(dx, dy)
}

fn rk4(p: ThamSo, q: Float, x: Float, y: Float, h: Float) -> #(Float, Float) {
  let #(ax, ay) = dao_ham(p, q, x, y)
  let #(bx, by) = dao_ham(p, q, x +. h /. 2.0 *. ax, y +. h /. 2.0 *. ay)
  let #(cx, cy) = dao_ham(p, q, x +. h /. 2.0 *. bx, y +. h /. 2.0 *. by)
  let #(dx, dy) = dao_ham(p, q, x +. h *. cx, y +. h *. cy)
  #(
    float.max(0.0, x +. h /. 6.0 *. { ax +. 2.0 *. bx +. 2.0 *. cx +. dx }),
    float.max(0.0, y +. h /. 6.0 *. { ay +. 2.0 *. by +. 2.0 *. cy +. dy }),
  )
}

/// Mỗi mảnh bắt đầu ở cân bằng của mảnh nguồn (hoặc (K/2, 1) nếu không có).
pub fn ban_dau(c: CauHinh) -> TrangThai {
  let #(x, y) = case qt.can_bang(c.p) {
    Ok(cb) -> cb
    Error(Nil) -> #(
      case c.p.k {
        Some(k) -> k /. 2.0
        None -> 10.0
      },
      1.0,
    )
  }
  list.map(c.manh, fn(m) {
    case m {
      Pha -> #(0.0, 0.0)
      _ -> #(x, y)
    }
  })
}

fn quay(ds: List(a), k: Int) -> List(a) {
  let n = list.length(ds)
  let k = { k % n + n } % n
  list.append(list.drop(ds, k), list.take(ds, k))
}

/// Di cư một bước Euler: mỗi mảnh mất m·x·dt, nhận một nửa từ mỗi bên.
fn di_cu(c: CauHinh, s: TrangThai, h: Float) -> TrangThai {
  let trai = quay(s, -1)
  let phai = quay(s, 1)
  list.map2(list.zip(s, c.manh), list.zip(trai, phai), fn(a, b) {
    let #(#(x, y), m) = a
    let #(#(xt, yt), #(xp, yp)) = b
    case m {
      Pha -> #(0.0, 0.0)
      _ -> #(
        x +. h *. c.di_cu_moi *. { { xt +. xp } /. 2.0 -. x },
        y +. h *. c.di_cu_san *. { { yt +. yp } /. 2.0 -. y },
      )
    }
  })
}

/// Một bước: phản ứng RK4 trong từng mảnh, rồi di cư (chia nhỏ nếu cần).
pub fn buoc(c: CauHinh, s: TrangThai) -> TrangThai {
  let s =
    list.map2(s, c.manh, fn(o, m) {
      case m {
        Pha -> #(0.0, 0.0)
        _ -> rk4(c.p, chat_luong(m), o.0, o.1, c.dt)
      }
    })
  let mm = float.max(c.di_cu_moi, c.di_cu_san) *. c.dt
  let k = int.max(1, float.round(float.ceiling(mm /. 0.2)))
  let h = c.dt /. int.to_float(k)
  int.range(0, k, s, fn(s, _) { di_cu(c, s, h) })
}

pub fn tien(c: CauHinh, s: TrangThai, so_buoc: Int) -> TrangThai {
  int.range(0, so_buoc, s, fn(s, _) { buoc(c, s) })
}

/// Dòng di cư thuần RA khỏi từng mảnh (mồi, kẻ săn) mỗi năm: dương = xuất.
pub fn dong_ra(c: CauHinh, s: TrangThai) -> List(#(Float, Float)) {
  let trai = quay(s, -1)
  let phai = quay(s, 1)
  list.map2(list.zip(s, c.manh), list.zip(trai, phai), fn(a, b) {
    let #(#(x, y), _) = a
    let #(#(xt, yt), #(xp, yp)) = b
    #(
      c.di_cu_moi *. { x -. { xt +. xp } /. 2.0 },
      c.di_cu_san *. { y -. { yt +. yp } /. 2.0 },
    )
  })
}

pub type KetQua {
  KetQua(
    /// Trung bình theo thời gian (nửa sau) của từng mảnh.
    trung_binh: TrangThai,
    /// Dòng ra trung bình (nửa sau) của từng mảnh.
    dong: List(#(Float, Float)),
    /// (năm, tổng mồi, tổng kẻ săn) theo thời gian.
    chuoi: List(#(Float, Float, Float)),
    cuoi: TrangThai,
  )
}

fn cong(a: TrangThai, b: TrangThai) -> TrangThai {
  list.map2(a, b, fn(u, v) { #(u.0 +. v.0, u.1 +. v.1) })
}

fn chia(a: TrangThai, n: Float) -> TrangThai {
  list.map(a, fn(u) { #(u.0 /. n, u.1 /. n) })
}

pub fn tong(s: TrangThai) -> #(Float, Float) {
  list.fold(s, #(0.0, 0.0), fn(a, o) { #(a.0 +. o.0, a.1 +. o.1) })
}

/// Chạy `nam` năm, ghi tổng mỗi `buoc_mau` năm, lấy trung bình nửa sau.
pub fn chay(c: CauHinh, s0: TrangThai, nam: Float, buoc_mau: Float) -> KetQua {
  let so_buoc = float.round(nam /. c.dt)
  let moi = int.max(1, float.round(buoc_mau /. c.dt))
  let nua = so_buoc / 2
  let khong = list.map(s0, fn(_) { #(0.0, 0.0) })
  let #(s, tb, dg, chuoi) =
    int.range(0, so_buoc, #(s0, khong, khong, [#(0.0, tong(s0))]), fn(acc, i) {
      let #(s, tb, dg, chuoi) = acc
      let s = buoc(c, s)
      let #(tb, dg) = case i >= nua {
        True -> #(cong(tb, s), cong(dg, dong_ra(c, s)))
        False -> #(tb, dg)
      }
      let chuoi = case { i + 1 } % moi == 0 {
        True -> [#(int.to_float(i + 1) *. c.dt, tong(s)), ..chuoi]
        False -> chuoi
      }
      #(s, tb, dg, chuoi)
    })
  let n = int.to_float(so_buoc - nua)
  KetQua(
    chia(tb, n),
    chia(dg, n),
    list.reverse(chuoi) |> list.map(fn(d) { #(d.0, d.1.0, d.1.1) }),
    s,
  )
}
