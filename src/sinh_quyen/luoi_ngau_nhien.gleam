//// Lưới 2 chiều NGẪU NHIÊN: như `luoi_2d`, nhưng mỗi ô giữ số cá thể
//// nguyên và mỗi lần sinh, chết, di cư là một sự kiện may rủi.
////
//// Gillespie chính xác trên hàng nghìn ô quá chậm (mỗi sự kiện phải dò
//// cả lưới). Ở đây dùng tau-leap (Gillespie 2001): trong mỗi bước dt, số
//// sự kiện mỗi loại ở mỗi ô là một số Poisson với trung bình (tốc độ × dt).
//// Tốc độ giống hệt `gillespie_san_moi` và `manh_song`:
//// - mồi sinh  Ω·α·x;  mồi chết  Ω·(α·x²/K + e·x + β·f·y)
//// - săn sinh  Ω·δ·f·y; săn chết  Ω·(γ + e)·y
//// - di cư: mỗi cá thể với tốc độ m, sang một trong bốn ô kề (m/4 mỗi
////   hướng); hướng ra ngoài biên thì ở lại.
//// x = X/Ω là mật độ, Ω là quy mô của MỘT ô. Ω lớn thì nhiễu nhỏ và kết
//// quả tiến về `luoi_2d`.

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import sinh_quyen/gillespie_san_moi.{
  type KetCuc, CaHaiCon, MoiBungNo, MoiMatTruoc, SanMatTruoc,
}
import sinh_quyen/luoi_2d.{type KhoiDau} as l2
import sinh_quyen/ngau_so.{type Hat}
import sinh_quyen/quan_the.{type ThamSo} as qt

pub type CauHinh {
  CauHinh(
    p: ThamSo,
    n: Int,
    /// Quy mô Ω của mỗi ô.
    quy_mo: Float,
    di_cu_moi: Float,
    di_cu_san: Float,
    dt: Float,
  )
}

/// Số (mồi, kẻ săn) của từng ô, theo hàng từ trên xuống.
pub type Luoi =
  List(List(#(Int, Int)))

pub type KetQua {
  KetQua(
    can_bang: #(Float, Float),
    /// (năm, lưới) tại các mốc đã hỏi (mốc sau kết cục thì không có).
    khung: List(#(Float, Luoi)),
    /// Mật độ (đã chia Ω) mỗi `buoc_mau` năm.
    chuoi: List(l2.Diem),
    ket_cuc: KetCuc,
  )
}

/// Khởi đầu: mật độ của `luoi_2d.ban_dau` nhân Ω, làm tròn.
pub fn ban_dau(c: CauHinh, kd: KhoiDau) -> Result(Luoi, Nil) {
  case l2.ban_dau(l2.CauHinh(c.p, c.n, 0.0, 0.0, c.dt), kd) {
    Error(Nil) -> Error(Nil)
    Ok(l) ->
      Ok(
        list.map(l, fn(hang) {
          list.map(hang, fn(o) {
            #(float.round(o.0 *. c.quy_mo), float.round(o.1 *. c.quy_mo))
          })
        }),
      )
  }
}

/// Mật độ (chia Ω), để vẽ và đếm lõi xoáy.
pub fn mat_do(c: CauHinh, l: Luoi) -> l2.Luoi {
  list.map(l, fn(hang) {
    list.map(hang, fn(o) {
      #(int.to_float(o.0) /. c.quy_mo, int.to_float(o.1) /. c.quy_mo)
    })
  })
}

/// Lõi xoáy sau khi làm mịn 3 × 3 (xem `luoi_2d.lam_min`).
pub fn loi_xoay(c: CauHinh, l: Luoi) -> #(Int, Int) {
  case qt.can_bang(c.p) {
    Ok(cb) -> l2.loi_xoay(l2.lam_min(mat_do(c, l)), cb)
    Error(Nil) -> #(0, 0)
  }
}

// ── Một bước tau-leap ────────────────────────────────────────────────

/// Một ô sau phần sinh – chết: số ở lại và số đi theo bốn hướng.
type O {
  O(
    x: Int,
    y: Int,
    x_len: Int,
    x_xuong: Int,
    x_trai: Int,
    x_phai: Int,
    y_len: Int,
    y_xuong: Int,
    y_trai: Int,
    y_phai: Int,
  )
}

const o_rong = O(0, 0, 0, 0, 0, 0, 0, 0, 0, 0)

/// Chia k con di cư cho bốn hướng (lên, xuống, trái, phải), mỗi con một
/// hướng đều nhau; hướng ra ngoài biên thì con đó ở lại.
fn chia_huong(
  k: Int,
  i: Int,
  j: Int,
  cuoi: Int,
  h: Hat,
) -> #(#(Int, Int, Int, Int), Hat) {
  chia_lap(k, i, j, cuoi, h, #(0, 0, 0, 0))
}

fn chia_lap(
  k: Int,
  i: Int,
  j: Int,
  cuoi: Int,
  h: Hat,
  acc: #(Int, Int, Int, Int),
) -> #(#(Int, Int, Int, Int), Hat) {
  case k <= 0 {
    True -> #(acc, h)
    False -> {
      let #(u, h) = ngau_so.deu(h)
      let #(a, b, cc, d) = acc
      let acc = case float.truncate(u *. 4.0) {
        0 if i > 0 -> #(a + 1, b, cc, d)
        1 if i < cuoi -> #(a, b + 1, cc, d)
        2 if j > 0 -> #(a, b, cc + 1, d)
        3 if j < cuoi -> #(a, b, cc, d + 1)
        _ -> acc
      }
      chia_lap(k - 1, i, j, cuoi, h, acc)
    }
  }
}

fn mot_o(c: CauHinh, xn: Int, yn: Int, i: Int, j: Int, h: Hat) -> #(O, Hat) {
  let p = c.p
  let om = c.quy_mo
  let x = int.to_float(xn) /. om
  let y = int.to_float(yn) /. om
  let f = case xn > 0 && yn > 0 {
    True -> qt.phan_ung_bd(p, x, y)
    False -> 0.0
  }
  let chat = case p.k {
    Some(k) -> p.alpha *. x *. x /. k
    None -> 0.0
  }
  let dt = c.dt
  let #(sx, h) = ngau_so.poisson(h, om *. p.alpha *. x *. dt)
  let #(dx, h) =
    ngau_so.poisson(
      h,
      om *. { chat +. p.khai_thac *. x +. p.beta *. f *. y } *. dt,
    )
  let #(sy, h) = ngau_so.poisson(h, om *. p.delta *. f *. y *. dt)
  let #(dy, h) = ngau_so.poisson(h, om *. { p.gamma +. p.khai_thac } *. y *. dt)
  let x2 = xn + sx - int.min(dx, xn)
  let y2 = yn + sy - int.min(dy, yn)
  // Di cư: số con rời đi ~ Poisson(m·X·dt) (theo số đầu bước, không quá số
  // còn lại); mỗi con chọn một trong bốn hướng, hướng ra biên thì ở lại.
  let cuoi = c.n - 1
  let #(kx, h) = ngau_so.poisson(h, c.di_cu_moi *. int.to_float(xn) *. dt)
  let #(ky, h) = ngau_so.poisson(h, c.di_cu_san *. int.to_float(yn) *. dt)
  let #(#(xu, xd, xl, xr), h) = chia_huong(int.min(kx, x2), i, j, cuoi, h)
  let #(#(yu, yd, yl, yr), h) = chia_huong(int.min(ky, y2), i, j, cuoi, h)
  let x2 = x2 - xu - xd - xl - xr
  let y2 = y2 - yu - yd - yl - yr
  #(O(x2, y2, xu, xd, xl, xr, yu, yd, yl, yr), h)
}

fn buoc(c: CauHinh, l: Luoi, h: Hat) -> #(Luoi, Hat) {
  // 1. Sinh – chết và chọn ai đi, ô nào cũng dùng chung một dòng số ngẫu nhiên.
  let #(o_rev, h) =
    list.index_fold(l, #([], h), fn(acc, hang, i) {
      let #(ds, h) = acc
      let #(r, h) =
        list.index_fold(hang, #([], h), fn(acc2, o, j) {
          let #(r, h) = acc2
          let #(m, h) = mot_o(c, o.0, o.1, i, j, h)
          #([m, ..r], h)
        })
      #([list.reverse(r), ..ds], h)
    })
  let o = list.reverse(o_rev)
  // 2. Ghép: ở lại + nhận từ bốn ô kề.
  let rong = list.repeat(o_rong, c.n)
  let tren = [rong, ..o] |> list.take(c.n)
  let duoi = list.append(list.drop(o, 1), [rong])
  let moi =
    list.zip(o, list.zip(tren, duoi))
    |> list.map(fn(b) {
      let #(giua, #(t, d)) = b
      ghep_hang(giua, t, d, o_rong, [])
    })
  #(moi, h)
}

fn ghep_hang(
  r: List(O),
  t: List(O),
  d: List(O),
  trai: O,
  acc: List(#(Int, Int)),
) -> List(#(Int, Int)) {
  case r, t, d {
    [o, ..con], [ot, ..t], [od, ..d] -> {
      let op = case con {
        [p, ..] -> p
        [] -> o_rong
      }
      let x = o.x + ot.x_xuong + od.x_len + trai.x_phai + op.x_trai
      let y = o.y + ot.y_xuong + od.y_len + trai.y_phai + op.y_trai
      ghep_hang(con, t, d, o, [#(x, y), ..acc])
    }
    _, _, _ -> list.reverse(acc)
  }
}

// ── Chạy ─────────────────────────────────────────────────────────────

fn tong(l: Luoi) -> #(Int, Int) {
  list.fold(l, #(0, 0), fn(a, hang) {
    list.fold(hang, a, fn(a, o) { #(a.0 + o.0, a.1 + o.1) })
  })
}

fn ket_cuc_tai(c: CauHinh, l: Luoi, t: Float) -> Result(KetCuc, Nil) {
  let #(x, y) = tong(l)
  let gioi_han =
    gillespie_san_moi.gioi_han *. c.quy_mo *. int.to_float(c.n * c.n)
  case x, y {
    0, _ -> Ok(MoiMatTruoc(t))
    _, 0 -> Ok(SanMatTruoc(t))
    _, _ ->
      case int.to_float(x) >. gioi_han {
        True -> Ok(MoiBungNo(t))
        False -> Error(Nil)
      }
  }
}

pub fn do_tai(c: CauHinh, l: Luoi, t: Float) -> l2.Diem {
  let #(x, y) = tong(l)
  let chia = c.quy_mo *. int.to_float(c.n * c.n)
  let g = case list.drop(l, c.n / 2) |> list.first {
    Ok(hang) ->
      case list.drop(hang, c.n / 2) |> list.first {
        Ok(o) -> o
        Error(Nil) -> #(0, 0)
      }
    Error(Nil) -> #(0, 0)
  }
  l2.Diem(
    t,
    int.to_float(x) /. chia,
    int.to_float(y) /. chia,
    int.to_float(g.0) /. c.quy_mo,
    int.to_float(g.1) /. c.quy_mo,
  )
}

/// Tiến `so_buoc` bước (không tự dừng khi mất loài; `chay` thì có).
pub fn tien(c: CauHinh, l: Luoi, so_buoc: Int, h: Hat) -> #(Luoi, Hat) {
  case so_buoc <= 0 {
    True -> #(l, h)
    False -> {
      let #(l, h) = buoc(c, l, h)
      tien(c, l, so_buoc - 1, h)
    }
  }
}

/// Chạy `nam` năm (hoặc tới khi một loài mất khỏi mọi ô).
pub fn chay(
  c: CauHinh,
  l0: Luoi,
  nam: Float,
  buoc_mau: Float,
  moc: List(Float),
  h: Hat,
) -> KetQua {
  let cb = case qt.can_bang(c.p) {
    Ok(v) -> v
    Error(Nil) -> #(0.0, 0.0)
  }
  let so_buoc = float.round(nam /. c.dt)
  let moi_mau = int.max(1, float.round(buoc_mau /. c.dt))
  let buoc_moc =
    list.map(moc, fn(t) { int.clamp(float.round(t /. c.dt), 0, so_buoc) })
  lap(c, l0, 0, so_buoc, moi_mau, buoc_moc, h, [], [], cb)
}

fn lap(
  c: CauHinh,
  l: Luoi,
  k: Int,
  so_buoc: Int,
  moi_mau: Int,
  buoc_moc: List(Int),
  h: Hat,
  khung: List(#(Float, Luoi)),
  chuoi: List(l2.Diem),
  cb: #(Float, Float),
) -> KetQua {
  let t = int.to_float(k) *. c.dt
  let khung = case list.contains(buoc_moc, k) {
    True -> [#(t, l), ..khung]
    False -> khung
  }
  let chuoi = case k % moi_mau == 0 {
    True -> [do_tai(c, l, t), ..chuoi]
    False -> chuoi
  }
  let xong = fn(kc) { KetQua(cb, list.reverse(khung), list.reverse(chuoi), kc) }
  case ket_cuc_tai(c, l, t) {
    Ok(kc) -> xong(kc)
    Error(Nil) ->
      case k >= so_buoc {
        True -> xong(CaHaiCon)
        False -> {
          let #(l, h) = buoc(c, l, h)
          lap(c, l, k + 1, so_buoc, moi_mau, buoc_moc, h, khung, chuoi, cb)
        }
      }
  }
}
