//// Ước lượng phản ứng chức năng từ thí nghiệm cho ăn và chọn mô hình bằng AIC.
////
//// Thí nghiệm: một kẻ săn với N₀ con mồi trong thời gian T, mồi KHÔNG được
//// thay. Vì mồi cạn dần, không thể dùng thẳng Holling f(N) = aN/(1 + ahN):
//// phải tích phân dN/dt = −f(N) trên [0, T]. Với loại II, nghiệm là phương
//// trình "kẻ săn ngẫu nhiên" Royama (1971) – Rogers (1972):
////
////   Nₑ = N₀·(1 − exp(a·(Nₑ·h − T)))
////   ⇒ Nₑ = N₀ − W(a·h·N₀·e^(−a(T − h·N₀))) / (a·h)       (W: hàm Lambert)
////
//// Bốn mô hình (Pritchard và cộng sự 2017, gói R frair):
////   I        Nₑ = N₀(1 − e^(−aT))                   tham số a
////   II       Rogers, a hằng                          a, h
////   III      Rogers, a = b·N₀ (Hassell 1978)         b, h
////   lũy thừa Rogers, a = b·N₀^q (Real 1977)          b, q, h
////
//// Khớp bằng hợp lý cực đại: số bị ăn ~ Nhị thức(N₀, Nₑ/N₀). Tối ưu bằng
//// Nelder–Mead trên log a, log h (luôn dương), từ nhiều điểm xuất phát.
//// Khoảng tin cậy 95% từ ma trận Hessian (xấp xỉ Wald trên thang log).
//// Chọn mô hình bằng AICc = −2 ln L + 2k + 2k(k + 1)/(n − k − 1).

import gleam/bool
import gleam/float
import gleam/int
import gleam/list
import gleam/result
import sinh_quyen/ma_tran as mt
import sinh_quyen/song_song

// ── Hàm toán học ─────────────────────────────────────────────────────

@external(erlang, "sinh_quyen_ffi", "mu")
@external(javascript, "../sinh_quyen_ffi.mjs", "exp")
fn exp(x: Float) -> Float

fn ln(x: Float) -> Float {
  mt.ln(x)
}

/// W₀(e^L): nhánh chính của hàm Lambert tại e^L, tính trên thang log để
/// không tràn số khi L lớn. Newton–Halley trên w·eʷ = x (L nhỏ) hoặc
/// w + ln w = L (L lớn).
pub fn lambert_w_mu(l: Float) -> Float {
  case l <. 1.0 {
    True -> {
      let x = exp(l)
      let w0 = ln(1.0 +. x)
      halley(x, w0, 0)
    }
    False -> newton_log(l, l -. ln(l), 0)
  }
}

fn halley(x: Float, w: Float, lan: Int) -> Float {
  let ew = exp(w)
  let f = w *. ew -. x
  let moi =
    w -. f /. { ew *. { w +. 1.0 } -. { w +. 2.0 } *. f /. { 2.0 *. w +. 2.0 } }
  case
    lan >= 40
    || float.absolute_value(moi -. w)
    <=. 1.0e-15 *. float.max(1.0, float.absolute_value(moi))
  {
    True -> moi
    False -> halley(x, moi, lan + 1)
  }
}

fn newton_log(l: Float, w: Float, lan: Int) -> Float {
  // f(w) = w + ln w − L, f'(w) = 1 + 1/w.
  let moi = w -. { w +. ln(w) -. l } /. { 1.0 +. 1.0 /. w }
  let moi = float.max(moi, 1.0e-300)
  case lan >= 60 || float.absolute_value(moi -. w) <=. 1.0e-15 *. moi {
    True -> moi
    False -> newton_log(l, moi, lan + 1)
  }
}

/// Số mồi bị ăn kỳ vọng theo Rogers (loại II, mồi không thay).
pub fn rogers(a: Float, h: Float, n0: Float, t: Float) -> Float {
  case a *. h *. n0 <. 1.0e-12 {
    // h → 0: loại I có cạn mồi.
    True -> n0 *. { 1.0 -. exp(0.0 -. a *. t) }
    False -> {
      let l = ln(a *. h *. n0) -. a *. { t -. h *. n0 }
      n0 -. lambert_w_mu(l) /. { a *. h }
    }
  }
}

// ── Mô hình ──────────────────────────────────────────────────────────

pub type MoHinh {
  LoaiI
  LoaiII
  LoaiIII
  LuyThua
}

pub fn cac_mo_hinh() -> List(MoHinh) {
  [LoaiI, LoaiII, LoaiIII, LuyThua]
}

pub fn ten(m: MoHinh) -> String {
  case m {
    LoaiI -> "Loại I"
    LoaiII -> "Loại II (Rogers)"
    LoaiIII -> "Loại III (a = b·N₀)"
    LuyThua -> "Lũy thừa (a = b·N₀^q)"
  }
}

/// Số tham số tự do.
pub fn so_tham_so(m: MoHinh) -> Int {
  case m {
    LoaiI -> 1
    LoaiII -> 2
    LoaiIII -> 2
    LuyThua -> 3
  }
}

/// Số mồi bị ăn kỳ vọng. θ trên thang tối ưu: log a, log b, log h; q giữ nguyên.
pub fn du_doan(m: MoHinh, theta: List(Float), n0: Float, t: Float) -> Float {
  case m, theta {
    LoaiI, [la, ..] -> n0 *. { 1.0 -. exp(0.0 -. exp(la) *. t) }
    LoaiII, [la, lh, ..] -> rogers(exp(la), exp(lh), n0, t)
    LoaiIII, [lb, lh, ..] -> rogers(exp(lb) *. n0, exp(lh), n0, t)
    LuyThua, [lb, q, lh, ..] -> rogers(exp(lb) *. mu(n0, q), exp(lh), n0, t)
    _, _ -> 0.0
  }
}

fn mu(x: Float, q: Float) -> Float {
  exp(q *. ln(x))
}

/// ln n!. Chú ý: int.range đếm NGƯỢC khi điểm đầu > điểm cuối, nên phải
/// chặn n < 2 (0! = 1! = 1).
fn ln_giai_thua(n: Int) -> Float {
  case n < 2 {
    True -> 0.0
    False -> int.range(2, n + 1, 0.0, fn(s, k) { s +. ln(int.to_float(k)) })
  }
}

/// −ln L nhị thức, kể cả hằng số ln C(N₀, y) như dbinom(log = TRUE) của R.
pub fn nll(
  m: MoHinh,
  theta: List(Float),
  du_lieu: List(#(Int, Int)),
  t: Float,
) -> Float {
  list.fold(du_lieu, 0.0, fn(s, d) {
    let #(n, y) = d
    let nf = int.to_float(n)
    let p = float.clamp(du_doan(m, theta, nf, t) /. nf, 1.0e-12, 1.0 -. 1.0e-12)
    let c = ln_giai_thua(n) -. ln_giai_thua(y) -. ln_giai_thua(n - y)
    s
    -. { c +. int.to_float(y) *. ln(p) +. int.to_float(n - y) *. ln(1.0 -. p) }
  })
}

// ── Nelder–Mead ──────────────────────────────────────────────────────

/// Cực tiểu hóa f bằng phương pháp đơn hình Nelder–Mead (hệ số chuẩn 1, 2,
/// ½, ½). Dừng khi độ chênh f trên đơn hình < tol hoặc hết `so_vong`.
pub fn nelder_mead(
  f: fn(List(Float)) -> Float,
  x0: List(Float),
  buoc: Float,
  so_vong: Int,
  tol: Float,
) -> #(List(Float), Float) {
  let n = list.length(x0)
  let dinh =
    [
      x0,
      ..list.map(mt.day(0, n), fn(i) {
        list.index_map(x0, fn(v, k) {
          case k == i {
            True -> v +. buoc
            False -> v
          }
        })
      })
    ]
    |> list.map(fn(x) { #(x, f(x)) })
  lap_nm(f, dinh, so_vong, tol)
}

fn lap_nm(
  f: fn(List(Float)) -> Float,
  dinh: List(#(List(Float), Float)),
  con: Int,
  tol: Float,
) -> #(List(Float), Float) {
  let dinh = list.sort(dinh, fn(a, b) { float.compare(a.1, b.1) })
  let assert [tot, ..] = dinh
  let assert Ok(te) = list.last(dinh)
  case con <= 0 || te.1 -. tot.1 <. tol {
    True -> tot
    False -> {
      let n = list.length(dinh) - 1
      let tru_te = list.take(dinh, n)
      let tam =
        list.fold(tru_te, list.repeat(0.0, n), fn(s, d) {
          list.map2(s, d.0, fn(a, b) { a +. b })
        })
        |> list.map(fn(v) { v /. int.to_float(n) })
      let diem = fn(he_so: Float) {
        let x = list.map2(tam, te.0, fn(c, w) { c +. he_so *. { c -. w } })
        #(x, f(x))
      }
      let assert Ok(nhi) = list.last(tru_te)
      let phan_xa = diem(1.0)
      let moi = case phan_xa.1 <. tot.1 {
        True -> {
          let gian = diem(2.0)
          case gian.1 <. phan_xa.1 {
            True -> Ok(gian)
            False -> Ok(phan_xa)
          }
        }
        False ->
          case phan_xa.1 <. nhi.1 {
            True -> Ok(phan_xa)
            False -> {
              let co = case phan_xa.1 <. te.1 {
                True -> diem(0.5)
                False -> diem(-0.5)
              }
              case co.1 <. float.min(phan_xa.1, te.1) {
                True -> Ok(co)
                False -> Error(Nil)
              }
            }
          }
      }
      case moi {
        Ok(d) -> lap_nm(f, list.append(tru_te, [d]), con - 1, tol)
        // Co cả đơn hình về đỉnh tốt nhất.
        Error(Nil) -> {
          let co_lai =
            list.map(dinh, fn(d) {
              let x = list.map2(tot.0, d.0, fn(a, b) { a +. 0.5 *. { b -. a } })
              #(x, f(x))
            })
          lap_nm(f, co_lai, con - 1, tol)
        }
      }
    }
  }
}

// ── Khớp một mô hình ─────────────────────────────────────────────────

pub type Khop {
  Khop(
    mo_hinh: MoHinh,
    /// Tham số trên thang tối ưu (log a / log b, [q], log h).
    theta: List(Float),
    nll: Float,
    k: Int,
    n: Int,
    aic: Float,
    aicc: Float,
    /// Sai số chuẩn của θ (từ Hessian); Error nếu Hessian suy biến.
    sai_so: Result(List(Float), Nil),
  )
}

fn diem_xuat_phat(
  m: MoHinh,
  du_lieu: List(#(Int, Int)),
  t: Float,
) -> List(List(Float)) {
  let n_lon =
    list.fold(du_lieu, 1, fn(m, d) { int.max(m, d.0) }) |> int.to_float
  let an_lon =
    list.fold(du_lieu, 1, fn(m, d) { int.max(m, d.1) }) |> int.to_float
  let cac_a = [0.1 /. t, 1.0 /. t, 10.0 /. t] |> list.map(ln)
  let cac_h = [0.1 *. t /. an_lon, t /. an_lon] |> list.map(ln)
  case m {
    LoaiI -> list.map(cac_a, fn(a) { [a] })
    LoaiII -> list.flat_map(cac_a, fn(a) { list.map(cac_h, fn(h) { [a, h] }) })
    LoaiIII ->
      list.flat_map(cac_a, fn(a) {
        list.map(cac_h, fn(h) { [a -. ln(n_lon /. 2.0), h] })
      })
    LuyThua ->
      list.flat_map(cac_a, fn(a) {
        list.flat_map(cac_h, fn(h) {
          list.map([0.0, 1.0], fn(q) { [a -. q *. ln(n_lon /. 2.0), q, h] })
        })
      })
  }
}

pub fn khop(m: MoHinh, du_lieu: List(#(Int, Int)), t: Float) -> Khop {
  let f = fn(theta) {
    // Giữ q trong [−2, 4] để Nelder–Mead không chạy ra vùng vô nghĩa.
    case m, theta {
      LuyThua, [_, q, ..] if q <. -2.0 || q >. 4.0 -> 1.0e30
      _, _ -> nll(m, theta, du_lieu, t)
    }
  }
  let #(tot, _) =
    diem_xuat_phat(m, du_lieu, t)
    |> list.map(fn(x0) { nelder_mead(f, x0, 0.5, 600, 1.0e-10) })
    |> list.fold(#([], 1.0e300), fn(m, c) {
      case c.1 <. m.1 {
        True -> c
        False -> m
      }
    })
  // Khởi động lại một lần từ điểm tốt nhất để thoát đơn hình bị dẹt.
  let #(theta, gia_tri) = nelder_mead(f, tot, 0.1, 800, 1.0e-12)
  let k = so_tham_so(m)
  let n = list.length(du_lieu)
  let aic = 2.0 *. gia_tri +. 2.0 *. int.to_float(k)
  Khop(
    mo_hinh: m,
    theta:,
    nll: gia_tri,
    k:,
    n:,
    aic:,
    aicc: aic
      +. 2.0
      *. int.to_float(k * { k + 1 })
      /. int.to_float(int.max(n - k - 1, 1)),
    sai_so: sai_so_hessian(f, theta),
  )
}

/// √diag(H⁻¹) với H là Hessian của −ln L (sai phân trung tâm).
fn sai_so_hessian(
  f: fn(List(Float)) -> Float,
  x: List(Float),
) -> Result(List(Float), Nil) {
  let n = list.length(x)
  let e = 1.0e-4
  let doi = fn(v: List(Float), i: Int, d: Float) {
    list.index_map(v, fn(a, k) {
      case k == i {
        True -> a +. d
        False -> a
      }
    })
  }
  let h =
    mt.day(0, n)
    |> list.map(fn(i) {
      mt.day(0, n)
      |> list.map(fn(j) {
        let pp = f(doi(doi(x, i, e), j, e))
        let pm = f(doi(doi(x, i, e), j, 0.0 -. e))
        let mp = f(doi(doi(x, i, 0.0 -. e), j, e))
        let mm = f(doi(doi(x, i, 0.0 -. e), j, 0.0 -. e))
        { pp -. pm -. mp +. mm } /. { 4.0 *. e *. e }
      })
    })
  // Đạo hàm bậc hai không vượt nổi sai số làm tròn của sai phân (cỡ
  // 10⁻¹⁶·|f|/e²) nghĩa là dữ liệu không xác định được tham số đó, như h khi
  // chạm biên 0: coi là suy biến thay vì đảo một ma trận toàn nhiễu.
  let nhieu = 1.0e-7 *. { 1.0 +. float.absolute_value(f(x)) }
  use <- bool.guard(
    list.any(mt.day(0, n), fn(i) {
      float.absolute_value(mt.phan_tu(h, i, i)) <. nhieu
    }),
    Error(Nil),
  )
  mt.day(0, n)
  |> list.try_map(fn(i) {
    let ei =
      list.index_map(x, fn(_, k) {
        case k == i {
          True -> 1.0
          False -> 0.0
        }
      })
    use cot <- result.try(mt.giai(h, ei))
    let v = mt.phan_tu([cot], 0, i)
    case v >. 0.0 {
      True -> Ok(float.square_root(v) |> result.unwrap(0.0))
      False -> Error(Nil)
    }
  })
}

// ── Tham số dễ đọc ───────────────────────────────────────────────────

/// Một tham số với khoảng tin cậy 95%.
pub type ThamSo {
  ThamSo(
    ten: String,
    gia_tri: Float,
    duoi: Result(Float, Nil),
    tren: Result(Float, Nil),
  )
}

pub fn tham_so(k: Khop) -> List(ThamSo) {
  let ss = fn(i) {
    k.sai_so
    |> result.try(fn(s) { list.drop(s, i) |> list.first })
  }
  let log_ts = fn(ten, i) {
    let assert [v, ..] = list.drop(k.theta, i)
    ThamSo(
      ten,
      exp(v),
      ss(i) |> result.map(fn(s) { exp(v -. 1.96 *. s) }),
      ss(i) |> result.map(fn(s) { exp(v +. 1.96 *. s) }),
    )
  }
  let thang_ts = fn(ten, i) {
    let assert [v, ..] = list.drop(k.theta, i)
    ThamSo(
      ten,
      v,
      ss(i) |> result.map(fn(s) { v -. 1.96 *. s }),
      ss(i) |> result.map(fn(s) { v +. 1.96 *. s }),
    )
  }
  case k.mo_hinh {
    LoaiI -> [log_ts("a", 0)]
    LoaiII -> [log_ts("a", 0), log_ts("h", 1)]
    LoaiIII -> [log_ts("b", 0), log_ts("h", 1)]
    LuyThua -> [log_ts("b", 0), thang_ts("q", 1), log_ts("h", 2)]
  }
}

/// Thời gian xử lý h (nếu mô hình có).
pub fn thoi_gian_xu_ly(k: Khop) -> Result(Float, Nil) {
  case k.mo_hinh, k.theta {
    LoaiII, [_, lh] | LoaiIII, [_, lh] | LuyThua, [_, _, lh] -> Ok(exp(lh))
    _, _ -> Error(Nil)
  }
}

// ── So sánh mô hình ──────────────────────────────────────────────────

pub type XepHang {
  XepHang(khop: Khop, delta: Float, trong_so: Float)
}

/// Khớp cả bốn mô hình, xếp theo AICc tăng dần, kèm ΔAICc và trọng số
/// Akaike wᵢ = e^(−Δᵢ/2) / Σ e^(−Δⱼ/2).
pub fn so_sanh(du_lieu: List(#(Int, Int)), t: Float) -> List(XepHang) {
  let ds =
    cac_mo_hinh()
    |> song_song.anh_xa(fn(m) { khop(m, du_lieu, t) })
    |> list.sort(fn(a, b) { float.compare(a.aicc, b.aicc) })
  let assert [tot, ..] = ds
  let tong =
    list.fold(ds, 0.0, fn(s, k) {
      s +. exp(0.0 -. { k.aicc -. tot.aicc } /. 2.0)
    })
  list.map(ds, fn(k) {
    let d = k.aicc -. tot.aicc
    XepHang(k, d, exp(0.0 -. d /. 2.0) /. tong)
  })
}

// ── Phép thử Juliano (2001) ──────────────────────────────────────────

pub type Juliano {
  Juliano(
    /// Hệ số hồi quy logistic bậc ba của tỉ lệ bị ăn theo x = N₀ / N₀max:
    /// [chặn, x, x², x³].
    he_so: List(Float),
    sai_so: List(Float),
    /// Hệ số bậc một của hồi quy CHỈ bậc một (dấu cho biết xu hướng chung).
    doc_bac_mot: Float,
    doc_bac_mot_ss: Float,
  )
}

/// Hồi quy logistic nhị thức bằng IRLS (Newton). x đã chia cho N₀ lớn nhất
/// để ma trận không suy biến; dấu hệ số không đổi.
pub fn hoi_quy_logistic(
  du_lieu: List(#(Int, Int)),
  bac: Int,
) -> Result(#(List(Float), List(Float)), Nil) {
  let n_lon =
    list.fold(du_lieu, 1, fn(m, d) { int.max(m, d.0) }) |> int.to_float
  let hang = fn(n: Int) {
    let x = int.to_float(n) /. n_lon
    int.range(0, bac + 1, [], fn(acc, k) { [mu_nguyen(x, k), ..acc] })
    |> list.reverse
  }
  irls(du_lieu, hang, list.repeat(0.0, bac + 1), 0)
}

fn mu_nguyen(x: Float, k: Int) -> Float {
  int.range(0, k, 1.0, fn(s, _) { s *. x })
}

fn irls(
  du_lieu: List(#(Int, Int)),
  hang: fn(Int) -> List(Float),
  beta: List(Float),
  lan: Int,
) -> Result(#(List(Float), List(Float)), Nil) {
  let p = list.length(beta)
  let #(xtwx, xtz) =
    list.fold(
      du_lieu,
      #(list.repeat(list.repeat(0.0, p), p), list.repeat(0.0, p)),
      fn(acc, d) {
        let #(a, b) = acc
        let #(n, y) = d
        let x = hang(n)
        let eta = mt.tich_vo_huong(x, beta)
        let mu = 1.0 /. { 1.0 +. exp(0.0 -. eta) }
        let w = int.to_float(n) *. mu *. { 1.0 -. mu }
        // Gradient Σ xᵢ(yᵢ − nᵢμᵢ); Hessian Σ wᵢ xᵢxᵢᵀ.
        let g = int.to_float(y) -. int.to_float(n) *. mu
        #(
          list.map2(a, x, fn(hang_a, xi) {
            list.map2(hang_a, x, fn(v, xj) { v +. w *. xi *. xj })
          }),
          list.map2(b, x, fn(v, xi) { v +. g *. xi }),
        )
      },
    )
  use buoc <- result.try(mt.giai(xtwx, xtz))
  let moi = list.map2(beta, buoc, fn(a, b) { a +. b })
  let doi =
    list.fold(buoc, 0.0, fn(m, v) { float.max(m, float.absolute_value(v)) })
  case doi <. 1.0e-10 || lan >= 50 {
    False -> irls(du_lieu, hang, moi, lan + 1)
    True -> {
      use ss <- result.map(
        mt.day(0, p)
        |> list.try_map(fn(i) {
          let ei =
            list.map(mt.day(0, p), fn(k) {
              case k == i {
                True -> 1.0
                False -> 0.0
              }
            })
          use cot <- result.map(mt.giai(xtwx, ei))
          mt.phan_tu([cot], 0, i)
          |> float.max(0.0)
          |> float.square_root
          |> result.unwrap(0.0)
        }),
      )
      #(moi, ss)
    }
  }
}

pub fn juliano(du_lieu: List(#(Int, Int))) -> Result(Juliano, Nil) {
  use #(b3, s3) <- result.try(hoi_quy_logistic(du_lieu, 3))
  use #(b1, s1) <- result.map(hoi_quy_logistic(du_lieu, 1))
  let assert [_, d1] = b1
  let assert [_, e1] = s1
  Juliano(he_so: b3, sai_so: s3, doc_bac_mot: d1, doc_bac_mot_ss: e1)
}

/// Trung bình số bị ăn theo từng N₀ (để vẽ).
pub fn trung_binh_theo_mat_do(
  du_lieu: List(#(Int, Int)),
) -> List(#(Int, Float, Int)) {
  du_lieu
  |> list.map(fn(d) { d.0 })
  |> list.unique
  |> list.sort(int.compare)
  |> list.map(fn(n) {
    let ys =
      list.filter_map(du_lieu, fn(d) {
        case d.0 == n {
          True -> Ok(int.to_float(d.1))
          False -> Error(Nil)
        }
      })
    #(n, float.sum(ys) /. int.to_float(list.length(ys)), list.length(ys))
  })
}
