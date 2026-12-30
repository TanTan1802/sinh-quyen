//// Mồi – kẻ săn trên lưới 2 chiều: N × N mảnh, cá thể di cư sang bốn mảnh
//// kề (trên, dưới, trái, phải). Bản tất định (giới hạn quy mô lớn) của
//// `manh_song`: trong mỗi mảnh là phương trình của `quan_the`, cộng
////     dxᵢ/dt += (m/4)·Σⱼ (xⱼ − xᵢ)   (j là các mảnh kề, biên kín)
//// tức mỗi cá thể rời mảnh với tốc độ m, sang một trong bốn mảnh kề.
////
//// Khi mỗi mảnh tự dao động (chu kỳ giới hạn), lưới tự tổ chức thành SÓNG:
//// sóng tròn lan ra từ chỗ kẻ săn xâm nhập, sóng xoắn ốc quay quanh những
//// "lõi" nơi mọi pha của chu kỳ gặp nhau. Lõi xoáy là điểm kỳ dị của pha:
//// đi một vòng quanh nó, pha quay đúng một vòng (±2π).
////
//// Bước tính: tách toán tử. Phản ứng tại chỗ bằng RK4 (`qt.buoc_rk4`),
//// rồi di cư bằng Euler hiện, chia nhỏ khi m·dt lớn để giữ ổn định.

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import sinh_quyen/ngau_so
import sinh_quyen/quan_the.{type ThamSo} as qt

/// Mật độ (mồi, kẻ săn) của từng mảnh, theo hàng từ trên xuống.
pub type Luoi =
  List(List(#(Float, Float)))

pub type KhoiDau {
  /// Một mặt sóng bị cắt đứt: hai đầu đứt cuộn thành cặp xoắn ốc
  /// (Sherratt và cộng sự 1997).
  GaySong
  /// Mỗi mảnh một pha ngẫu nhiên: nhiều xoắn ốc nhỏ va nhau.
  NgauNhien(hat: Int)
  /// Mồi phủ kín, kẻ săn xâm nhập ở giữa: sóng tròn lan ra.
  MotDiem
  /// Mọi mảnh giống hệt nhau: bản tất định dao động đồng bộ mãi mãi.
  DongBo
}

pub type CauHinh {
  CauHinh(
    p: ThamSo,
    /// Số mảnh mỗi cạnh.
    n: Int,
    /// Tốc độ di cư mỗi cá thể mỗi năm (mồi, kẻ săn).
    di_cu_moi: Float,
    di_cu_san: Float,
    /// Bước thời gian (năm).
    dt: Float,
  )
}

pub type Diem {
  Diem(
    nam: Float,
    /// Trung bình cả lưới.
    moi: Float,
    san: Float,
    /// Mảnh ở chính giữa.
    moi_giua: Float,
    san_giua: Float,
  )
}

pub type KetQua {
  KetQua(
    /// Mật độ cân bằng của một mảnh (gốc để đo pha).
    can_bang: #(Float, Float),
    /// (năm, lưới) tại các mốc đã hỏi.
    khung: List(#(Float, Luoi)),
    chuoi: List(Diem),
  )
}

@external(erlang, "math", "atan2")
@external(javascript, "../sinh_quyen_ffi.mjs", "atan2")
fn atan2(y: Float, x: Float) -> Float

// ── Khởi đầu ─────────────────────────────────────────────────────────

pub fn ban_dau(c: CauHinh, kd: KhoiDau) -> Result(Luoi, Nil) {
  case qt.can_bang(c.p) {
    Error(Nil) -> Error(Nil)
    Ok(#(xs, ys)) -> {
      let n = c.n
      let nf = int.to_float(n)
      let giua = int.to_float(n - 1) /. 2.0
      let ban_kinh = float.max(2.0, nf /. 20.0)
      let moi_day = case c.p.k {
        Some(k) -> float.min(3.0 *. xs, 0.9 *. k)
        None -> 3.0 *. xs
      }
      let duong = fn(v: Float) { float.max(v, 0.0) }
      let #(hang, _) =
        int.range(0, n, #([], ngau_so.tao(hat_cua(kd))), fn(acc, i) {
          let #(hang, h) = acc
          let #(o, h) =
            int.range(0, n, #([], h), fn(acc2, j) {
              let #(o, h) = acc2
              let a = int.to_float(j) /. nf
              let b = int.to_float(i) /. nf
              let #(cap, h) = case kd {
                GaySong -> {
                  let s = a -. 0.1 *. b
                  #(
                    #(
                      duong(
                        xs *. { 1.0 -. 3.2 *. { s -. 0.25 } *. { s -. 0.75 } },
                      ),
                      duong(
                        ys
                        *. {
                          1.0 +. 0.6 *. { a -. 0.45 } +. 0.6 *. { b -. 0.5 }
                        },
                      ),
                    ),
                    h,
                  )
                }
                NgauNhien(_) -> {
                  let #(u, h) = ngau_so.deu(h)
                  let #(v, h) = ngau_so.deu(h)
                  #(#(xs *. { 0.5 +. u }, ys *. { 0.5 +. v }), h)
                }
                DongBo -> #(#(2.0 *. xs, 0.5 *. ys), h)
                MotDiem -> {
                  let di = int.to_float(i) -. giua
                  let dj = int.to_float(j) -. giua
                  let trong = di *. di +. dj *. dj <=. ban_kinh *. ban_kinh
                  #(
                    #(moi_day, case trong {
                      True -> ys
                      False -> 0.0
                    }),
                    h,
                  )
                }
              }
              #([cap, ..o], h)
            })
          #([list.reverse(o), ..hang], h)
        })
      Ok(list.reverse(hang))
    }
  }
}

fn hat_cua(kd: KhoiDau) -> Int {
  case kd {
    NgauNhien(h) -> h
    _ -> 1
  }
}

// ── Một bước ─────────────────────────────────────────────────────────

fn phan_ung(c: CauHinh, l: Luoi) -> Luoi {
  list.map(l, fn(hang) {
    list.map(hang, fn(o) {
      let #(x, y) = qt.buoc_rk4(c.p, o.0, o.1, c.dt)
      #(float.max(x, 0.0), float.max(y, 0.0))
    })
  })
}

/// Một bước di cư Euler: mỗi mảnh nhận dm·(tổng chênh lệch với mảnh kề).
fn di_cu(l: Luoi, dm: Float, ds: Float) -> Luoi {
  case l {
    [] -> []
    [dau, ..] -> {
      let tren = [dau, ..l] |> list.take(list.length(l))
      let duoi = list.append(list.drop(l, 1), [cuoi(l, dau)])
      di_cu_hang(l, tren, duoi, dm, ds, [])
    }
  }
}

fn cuoi(l: List(a), mac_dinh: a) -> a {
  case list.last(l) {
    Ok(v) -> v
    Error(Nil) -> mac_dinh
  }
}

fn di_cu_hang(
  l: Luoi,
  tren: Luoi,
  duoi: Luoi,
  dm: Float,
  ds: Float,
  acc: Luoi,
) -> Luoi {
  case l, tren, duoi {
    [r, ..l], [u, ..tren], [d, ..duoi] ->
      di_cu_hang(l, tren, duoi, dm, ds, [
        mot_hang(r, u, d, None, dm, ds, []),
        ..acc
      ])
    _, _, _ -> list.reverse(acc)
  }
}

fn mot_hang(
  r: List(#(Float, Float)),
  u: List(#(Float, Float)),
  d: List(#(Float, Float)),
  trai: option.Option(#(Float, Float)),
  dm: Float,
  ds: Float,
  acc: List(#(Float, Float)),
) -> List(#(Float, Float)) {
  case r, u, d {
    [o, ..con], [ou, ..u], [od, ..d] -> {
      let ot = case trai {
        Some(t) -> t
        None -> o
      }
      let op = case con {
        [p, ..] -> p
        [] -> o
      }
      let lx = ou.0 +. od.0 +. ot.0 +. op.0 -. 4.0 *. o.0
      let ly = ou.1 +. od.1 +. ot.1 +. op.1 -. 4.0 *. o.1
      let moi = #(
        float.max(o.0 +. dm *. lx, 0.0),
        float.max(o.1 +. ds *. ly, 0.0),
      )
      mot_hang(con, u, d, Some(o), dm, ds, [moi, ..acc])
    }
    _, _, _ -> list.reverse(acc)
  }
}

fn buoc(c: CauHinh, l: Luoi) -> Luoi {
  let l = phan_ung(c, l)
  // Euler hiện ổn định khi (m/4)·dt·4 ≤ 1/2; chia nhỏ cho chắc.
  let lon = float.max(c.di_cu_moi, c.di_cu_san) *. c.dt
  let so_buoc = int.max(1, float.round(float.ceiling(lon /. 0.2)))
  let k = c.dt /. int.to_float(so_buoc) /. 4.0
  int.range(0, so_buoc, l, fn(l, _) {
    di_cu(l, c.di_cu_moi *. k, c.di_cu_san *. k)
  })
}

// ── Chạy ─────────────────────────────────────────────────────────────

/// Chạy `nam` năm. Ghi chuỗi trung bình mỗi `buoc_mau` năm và lưới đầy đủ
/// tại các năm trong `moc` (làm tròn về bước gần nhất).
pub fn chay(
  c: CauHinh,
  l0: Luoi,
  nam: Float,
  buoc_mau: Float,
  moc: List(Float),
) -> KetQua {
  let cb = case qt.can_bang(c.p) {
    Ok(v) -> v
    Error(Nil) -> #(0.0, 0.0)
  }
  let so_buoc = float.round(nam /. c.dt)
  let moi_mau = int.max(1, float.round(buoc_mau /. c.dt))
  let buoc_moc =
    list.map(moc, fn(t) { int.clamp(float.round(t /. c.dt), 0, so_buoc) })
  let #(l, khung, chuoi) =
    int.range(0, so_buoc + 1, #(l0, [], []), fn(acc, k) {
      let #(l, khung, chuoi) = acc
      let t = int.to_float(k) *. c.dt
      let khung = case list.contains(buoc_moc, k) {
        True -> [#(t, l), ..khung]
        False -> khung
      }
      let chuoi = case k % moi_mau == 0 {
        True -> [do_diem(c, l, t), ..chuoi]
        False -> chuoi
      }
      case k == so_buoc {
        True -> #(l, khung, chuoi)
        False -> #(buoc(c, l), khung, chuoi)
      }
    })
  let _ = l
  KetQua(cb, list.reverse(khung), list.reverse(chuoi))
}

fn do_diem(c: CauHinh, l: Luoi, t: Float) -> Diem {
  let #(sx, sy) =
    list.fold(l, #(0.0, 0.0), fn(a, hang) {
      list.fold(hang, a, fn(a, o) { #(a.0 +. o.0, a.1 +. o.1) })
    })
  let so_o = int.to_float(c.n * c.n)
  let g = o_tai(l, c.n / 2, c.n / 2)
  Diem(t, sx /. so_o, sy /. so_o, g.0, g.1)
}

pub fn o_tai(l: Luoi, i: Int, j: Int) -> #(Float, Float) {
  case list.drop(l, i) |> list.first {
    Ok(hang) ->
      case list.drop(hang, j) |> list.first {
        Ok(o) -> o
        Error(Nil) -> #(0.0, 0.0)
      }
    Error(Nil) -> #(0.0, 0.0)
  }
}

// ── Lõi xoáy ─────────────────────────────────────────────────────────

/// Trung bình 3 × 3 quanh mỗi mảnh (ở biên chỉ lấy các mảnh có thật).
/// Dùng trước khi đếm lõi xoáy trên lưới ngẫu nhiên: số cá thể nhỏ làm pha
/// của từng mảnh nhảy lung tung, sinh ra lõi giả.
pub fn lam_min(l: Luoi) -> Luoi {
  let ngang =
    list.map(l, fn(hang) { cong3(list.map(hang, fn(o) { #(o.0, o.1, 1.0) })) })
  // Cộng dọc: hàng trên + hàng này + hàng dưới.
  let rong = case ngang {
    [d, ..] -> list.map(d, fn(_) { #(0.0, 0.0, 0.0) })
    [] -> []
  }
  let tren = [rong, ..ngang] |> list.take(list.length(ngang))
  let duoi = list.append(list.drop(ngang, 1), [rong])
  list.zip(ngang, list.zip(tren, duoi))
  |> list.map(fn(b) {
    let #(giua, #(t, d)) = b
    list.zip(giua, list.zip(t, d))
    |> list.map(fn(o) {
      let #(a, #(b, c)) = o
      let n = a.2 +. b.2 +. c.2
      #({ a.0 +. b.0 +. c.0 } /. n, { a.1 +. b.1 +. c.1 } /. n)
    })
  })
}

fn cong3(hang: List(#(Float, Float, Float))) -> List(#(Float, Float, Float)) {
  let rong = #(0.0, 0.0, 0.0)
  let trai = [rong, ..hang] |> list.take(list.length(hang))
  let phai = list.append(list.drop(hang, 1), [rong])
  list.zip(hang, list.zip(trai, phai))
  |> list.map(fn(o) {
    let #(a, #(b, c)) = o
    #(a.0 +. b.0 +. c.0, a.1 +. b.1 +. c.1, a.2 +. b.2 +. c.2)
  })
}

/// Số lõi xoáy: những ô 2 × 2 mà pha (góc quanh điểm cân bằng trong mặt
/// phẳng mồi – kẻ săn) quay trọn một vòng khi đi quanh bốn góc.
/// Trả về (số lõi quay thuận, số lõi quay nghịch).
pub fn loi_xoay(l: Luoi, can_bang: #(Float, Float)) -> #(Int, Int) {
  let #(xs, ys) = can_bang
  // Chuẩn hóa theo cân bằng để hai trục cùng tầm.
  let pha =
    list.map(l, fn(hang) {
      list.map(hang, fn(o) {
        atan2(
          o.1 /. float.max(ys, 1.0e-9) -. 1.0,
          o.0 /. float.max(xs, 1.0e-9) -. 1.0,
        )
      })
    })
  list.window_by_2(pha)
  |> list.fold(#(0, 0), fn(acc, cap) {
    let #(tren, duoi) = cap
    list.zip(list.window_by_2(tren), list.window_by_2(duoi))
    |> list.fold(acc, fn(acc, o) {
      let #(#(a, b), #(d, cc)) = o
      let vong = lech(a, b) +. lech(b, cc) +. lech(cc, d) +. lech(d, a)
      case vong >. 3.14159, vong <. -3.14159 {
        True, _ -> #(acc.0 + 1, acc.1)
        _, True -> #(acc.0, acc.1 + 1)
        _, _ -> acc
      }
    })
  })
}

/// Hiệu góc b − a đưa về (−π, π].
fn lech(a: Float, b: Float) -> Float {
  let pi = 3.141592653589793
  let d = b -. a
  case d >. pi, d <=. 0.0 -. pi {
    True, _ -> d -. 2.0 *. pi
    _, True -> d +. 2.0 *. pi
    _, _ -> d
  }
}

// ── Cho trang web: chạy từng đoạn để làm hoạt hình ───────────────────

/// Tiến `so_buoc` bước (mỗi bước `c.dt` năm). Giống hệt các bước của `chay`.
pub fn tien(c: CauHinh, l: Luoi, so_buoc: Int) -> Luoi {
  int.range(0, so_buoc, l, fn(l, _) { buoc(c, l) })
}

/// Trung bình cả lưới và mảnh giữa tại năm `t`.
pub fn do_tai(c: CauHinh, l: Luoi, t: Float) -> Diem {
  do_diem(c, l, t)
}
