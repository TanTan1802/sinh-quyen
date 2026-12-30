//// Cận huyết và vòng xoáy tuyệt chủng (Gilpin & Soulé 1986).
////
//// Quần thể nhỏ mất dần độ dị hợp. Mỗi thế hệ, hệ số cận huyết F tăng:
////   F' = 1/(2Nₑ) + (1 − 1/(2Nₑ))·F
//// Cá thể cận huyết sinh ít hơn: sức sinh nhân exp(−B·F), B là số đương
//// lượng gây chết (lethal equivalents) cho sức sinh sản. O'Grady và cộng sự
//// (2006) ước tính khoảng 12 đương lượng gây chết lưỡng bội trên toàn bộ
//// vòng đời ở quần thể hoang dã.
////
//// Vòng xoáy: ít cá thể → F tăng nhanh → sinh ít → càng ít cá thể. Sinh
//// giảm thì điểm cân bằng cũng tụt: với tốc độ chết logistic
//// μₙ = (d + (b − d)·n/K)·n, quần thể chỉ còn giữ được quanh
//// K·(b·e^(−BF) − d)/(b − d), và khi b·e^(−BF) < d thì không giữ nổi nữa.
////
//// Nhập cư (mô hình đảo của Wright): m cá thể mỗi thế hệ mang gen từ một
//// quần thể lớn không cận huyết. Tỉ lệ gen mới m/N kéo F về 0:
////   F' = [1/(2Nₑ) + (1 − 1/(2Nₑ))·F]·(1 − m/N)²
//// Ở đây nhập cư là thay thế: chỉ đổi gen, không đổi số cá thể, để tách
//// riêng tác dụng di truyền ("cứu hộ di truyền").
////
//// Thế hệ dài g năm thì mỗi năm F đi 1/g quãng đường của một thế hệ.

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import sinh_quyen/gillespie.{type ThamSo, type ThongKe, ThongKe} as g
import sinh_quyen/ngau_so.{type Hat}
import sinh_quyen/song_song

pub type DiTruyen {
  DiTruyen(
    /// Số đương lượng gây chết B: sức sinh nhân exp(−B·F). 0 = tắt.
    gay_chet: Float,
    /// Tỉ lệ Nₑ/N. Frankham (1995): trung bình khoảng 0,1 ở loài hoang dã.
    ne_n: Float,
    /// Độ dài một thế hệ (năm).
    the_he: Float,
    /// Số cá thể nhập cư mỗi thế hệ (gen từ quần thể lớn, F = 0).
    nhap_cu: Float,
  )
}

/// Mặc định: B = 3 (Ralls, Ballou & Templeton 1988: trung vị khoảng 3,14
/// đương lượng gây chết cho sức sống con non ở 40 quần thể thú nuôi nhốt),
/// Nₑ/N = 0,5, thế hệ 5 năm, không nhập cư.
pub fn mac_dinh() -> DiTruyen {
  DiTruyen(gay_chet: 3.0, ne_n: 0.5, the_he: 5.0, nhap_cu: 0.0)
}

/// Kích thước hiệu dụng ứng với n cá thể (ít nhất 1).
pub fn ne(dt: DiTruyen, n: Int) -> Float {
  float.max(1.0, dt.ne_n *. int.to_float(n))
}

/// Một thế hệ trôi qua với n cá thể.
pub fn f_the_he(dt: DiTruyen, n: Int, f: Float) -> Float {
  let mot = 1.0 /. { 2.0 *. ne(dt, n) }
  let m = float.min(1.0, dt.nhap_cu /. float.max(1.0, int.to_float(n)))
  { mot +. { 1.0 -. mot } *. f } *. { 1.0 -. m } *. { 1.0 -. m }
}

/// Một năm trôi qua: 1/g quãng đường của một thế hệ.
pub fn f_sau_nam(dt: DiTruyen, n: Int, f: Float) -> Float {
  f +. { f_the_he(dt, n, f) -. f } /. float.max(1.0, dt.the_he)
}

/// Hệ số nhân sức sinh khi cận huyết F.
pub fn suc_sinh(dt: DiTruyen, f: Float) -> Float {
  float.exponential(0.0 -. dt.gay_chet *. f)
}

/// F kỳ vọng sau t năm nếu quần thể đứng yên ở n cá thể (tính lặp).
pub fn f_on_dinh(dt: DiTruyen, n: Int, t: Float) -> Float {
  int.range(0, float.round(float.floor(t)), 0.0, fn(f, _) {
    f_sau_nam(dt, n, f)
  })
}

/// F cân bằng khi có nhập cư, quần thể đứng yên ở n: điểm bất động của
/// f_the_he. Không nhập cư thì F → 1.
pub fn f_can_bang(dt: DiTruyen, n: Int) -> Float {
  let mot = 1.0 /. { 2.0 *. ne(dt, n) }
  let m = float.min(1.0, dt.nhap_cu /. float.max(1.0, int.to_float(n)))
  let q = { 1.0 -. m } *. { 1.0 -. m }
  // F = q·(mot + (1 − mot)·F)  ⇒  F = q·mot / (1 − q·(1 − mot))
  let mau = 1.0 -. q *. { 1.0 -. mot }
  case mau <=. 0.0 {
    True -> 1.0
    False -> q *. mot /. mau
  }
}

/// Ngưỡng F mà từ đó sức sinh b·e^(−BF) nhỏ hơn d: ln(b/d)/B.
/// Error khi không có ngưỡng (B = 0 hoặc d = 0).
pub fn nguong_f(p: ThamSo, dt: DiTruyen) -> Result(Float, Nil) {
  case dt.gay_chet >. 0.0 && p.d >. 0.0 {
    False -> Error(Nil)
    True ->
      case float.logarithm(p.b /. p.d) {
        Ok(x) -> Ok(float.max(0.0, x /. dt.gay_chet))
        Error(Nil) -> Error(Nil)
      }
  }
}

/// Số cá thể quần thể còn giữ được khi cận huyết F (logistic, tất định).
pub fn can_bang_n(p: ThamSo, dt: DiTruyen, f: Float) -> Float {
  let b = p.b *. suc_sinh(dt, f)
  float.max(0.0, p.k *. { b -. p.d } /. { p.b -. p.d })
}

pub type QuyDao {
  QuyDao(
    /// (năm, số cá thể) cuối mỗi năm, cộng điểm tuyệt chủng.
    diem: List(#(Float, Int)),
    /// (năm, F) cuối mỗi năm.
    can_huyet: List(#(Float, Float)),
    /// F lúc kết thúc (tuyệt chủng hoặc hết hạn).
    f_cuoi: Float,
    tuyet_chung: Option(Float),
  )
}

/// Một quỹ đạo, ghi lại mỗi năm để vẽ.
pub fn quy_dao(p: ThamSo, dt: DiTruyen, n0: Int, nam: Float, h: Hat) -> QuyDao {
  let #(b0, h) = g.he_so_nam(p, h)
  lap(p, dt, n0, 0.0, 0.0, b0, 1.0, nam, True, h, [#(0.0, n0)], [#(0.0, 0.0)])
}

/// Chỉ chạy tới khi tuyệt chủng hoặc hết hạn, không ghi quỹ đạo.
pub fn chay(p: ThamSo, dt: DiTruyen, n0: Int, nam: Float, h: Hat) -> QuyDao {
  let #(b0, h) = g.he_so_nam(p, h)
  lap(p, dt, n0, 0.0, 0.0, b0, 1.0, nam, False, h, [], [])
}

fn lap(
  p: ThamSo,
  dt: DiTruyen,
  n: Int,
  f: Float,
  t: Float,
  b_nam: Float,
  het_nam: Float,
  nam: Float,
  ghi: Bool,
  h: Hat,
  acc_n: List(#(Float, Int)),
  acc_f: List(#(Float, Float)),
) -> QuyDao {
  case n == 0 {
    True ->
      QuyDao(
        list.reverse(them(ghi, #(t, 0), acc_n)),
        list.reverse(acc_f),
        f,
        Some(t),
      )
    False -> {
      let lam = b_nam *. suc_sinh(dt, f) *. int.to_float(n)
      let tong = lam +. g.ty_le_chet(p, n)
      let #(cho, h) = ngau_so.mu(h, tong)
      let t_moi = t +. cho
      let gioi_han = float.min(het_nam, nam)
      case t_moi >=. gioi_han {
        True -> {
          let f2 = f_sau_nam(dt, n, f)
          let acc_n = them(ghi, #(gioi_han, n), acc_n)
          let acc_f = them(ghi, #(gioi_han, f2), acc_f)
          case gioi_han >=. nam {
            True -> QuyDao(list.reverse(acc_n), list.reverse(acc_f), f2, None)
            False -> {
              let #(b2, n2, h) = g.sang_nam(p, n, h)
              let acc_n = case n2 == n {
                True -> acc_n
                False -> them(ghi, #(het_nam, n2), acc_n)
              }
              lap(
                p,
                dt,
                n2,
                f2,
                het_nam,
                b2,
                het_nam +. 1.0,
                nam,
                ghi,
                h,
                acc_n,
                acc_f,
              )
            }
          }
        }
        False -> {
          let #(u, h) = ngau_so.deu(h)
          let n2 = case u *. tong <. lam {
            True -> n + 1
            False -> n - 1
          }
          lap(p, dt, n2, f, t_moi, b_nam, het_nam, nam, ghi, h, acc_n, acc_f)
        }
      }
    }
  }
}

fn them(ghi: Bool, x: a, acc: List(a)) -> List(a) {
  case ghi {
    True -> [x, ..acc]
    False -> acc
  }
}

pub type KetQua {
  KetQua(
    tk: ThongKe,
    /// F lúc hết hạn của các lần còn sống.
    f_con_song: List(Float),
  )
}

pub fn nhieu_lan(
  p: ThamSo,
  dt: DiTruyen,
  n0: Int,
  nam: Float,
  so_lan: Int,
  h: Hat,
) -> KetQua {
  let #(tg, fs) =
    song_song.lap(so_lan, fn(i) {
      let q = chay(p, dt, n0, nam, ngau_so.tach(h, i))
      #(q.tuyet_chung, q.f_cuoi)
    })
    |> list.fold(#([], []), fn(acc, q) {
      case q.0 {
        Some(t) -> #([t, ..acc.0], acc.1)
        None -> #(acc.0, [q.1, ..acc.1])
      }
    })
  KetQua(ThongKe(so_lan, list.length(tg), list.sort(tg, float.compare)), fs)
}

pub fn trung_binh(xs: List(Float)) -> Float {
  case xs {
    [] -> 0.0
    _ -> float.sum(xs) /. int.to_float(list.length(xs))
  }
}
