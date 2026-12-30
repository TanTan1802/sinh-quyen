//// Cấu trúc mạng và ổn định (Thébault & Fontaine 2010).
////
//// Mạng hai phía: hàng là cây (hay con mồi), cột là động vật (thụ phấn
//// hay ăn thực vật). Cùng số loài, cùng số liên kết L, chỉ đổi CÁCH sắp
//// liên kết theo hai trục:
////
////   lồng    loài chuyên hóa chỉ dùng đối tác mà loài đa năng cũng dùng
////   mô-đun  liên kết dồn trong k khối, ít liên kết giữa các khối
////
//// Tham số t ∈ [0, 1]: 0 là ngẫu nhiên, 1 là cấu trúc hoàn hảo nhất có thể
//// với L liên kết. Mỗi ô được gán khóa t·d + (1 − t + ε)·u, với d là "khoảng
//// cách" tới cấu trúc lý tưởng và u ngẫu nhiên; L ô có khóa nhỏ nhất được
//// chọn (sau khi mỗi loài đã có ít nhất một liên kết).
////
//// Trên mỗi mạng chạy một mô hình động lực học kiểu Lotka–Volterra với phản
//// ứng chức năng Holling II, hỗ sinh (+/+) hoặc săn mồi (+/−), rồi đo:
////   độ bền      tỉ lệ loài còn sống ở cuối
////   đàn hồi     −Re λ₁ của ma trận Jacobi tại cân bằng (Newton)

import gleam/float
import gleam/int
import gleam/list
import gleam/result
import gleam/set
import sinh_quyen/cong_sinh as cs
import sinh_quyen/ma_tran as mt
import sinh_quyen/ngau_so.{type Hat}
import sinh_quyen/song_song

// ── Mạng ─────────────────────────────────────────────────────────────

pub type Truc {
  /// Lồng (nested).
  Long
  /// Mô-đun (modular / compartmentalised).
  MoDun
}

pub type Mang {
  Mang(
    so_cay: Int,
    so_con: Int,
    /// Số mô-đun đã cài (dùng cho trục mô-đun và để tính Q).
    so_khoi: Int,
    o: List(List(Bool)),
  )
}

/// Khối của loài thứ i trong n loài khi chia đều thành k khối.
pub fn khoi(i: Int, n: Int, k: Int) -> Int {
  i * k / int.max(n, 1)
}

/// Khoảng cách tới cấu trúc lý tưởng của ô (i, j), trong [0, 1].
fn khoang_cach(
  truc: Truc,
  i: Int,
  j: Int,
  so_cay: Int,
  so_con: Int,
  k: Int,
) -> Float {
  case truc {
    // Mạng lồng hoàn hảo: ô càng gần góc trên trái (loài đa năng) càng trước.
    Long ->
      {
        int.to_float(i)
        /. int.to_float(int.max(so_cay - 1, 1))
        +. int.to_float(j)
        /. int.to_float(int.max(so_con - 1, 1))
      }
      /. 2.0
    MoDun ->
      case khoi(i, so_cay, k) == khoi(j, so_con, k) {
        True -> 0.0
        False -> 1.0
      }
  }
}

/// Sinh mạng với `so_lk` liên kết. Mỗi loài có ít nhất một liên kết: với
/// xác suất t đối tác bắt buộc theo cấu trúc (lồng: loài đa năng nhất bên
/// kia; mô-đun: một loài cùng khối), còn lại chọn ngẫu nhiên.
pub fn tao_mang(
  so_cay: Int,
  so_con: Int,
  so_lk: Int,
  so_khoi: Int,
  truc: Truc,
  t: Float,
  h: Hat,
) -> Mang {
  let k = int.max(so_khoi, 1)
  // Đối tác bắt buộc của cây i.
  let chon = fn(h: Hat, goc: Int, n_goc: Int, n_kia: Int) -> #(Int, Hat) {
    let #(u, h) = ngau_so.deu(h)
    let #(v, h) = ngau_so.deu(h)
    case u <. t {
      True ->
        case truc {
          Long -> #(0, h)
          MoDun -> {
            let b = khoi(goc, n_goc, k)
            let tu = dau_khoi(b, n_kia, k)
            let den = dau_khoi(b + 1, n_kia, k)
            #(
              tu
                + int.min(
                float.truncate(v *. int.to_float(den - tu)),
                den - tu - 1,
              ),
              h,
            )
          }
        }
      False -> #(
        int.min(float.truncate(v *. int.to_float(n_kia)), n_kia - 1),
        h,
      )
    }
  }
  let #(bat_buoc, h) =
    mt.day(0, so_cay)
    |> list.fold(#(set.new(), h), fn(acc, i) {
      let #(s, h) = acc
      let #(j, h) = chon(h, i, so_cay, so_con)
      #(set.insert(s, #(i, j)), h)
    })
  let #(bat_buoc, h) =
    mt.day(0, so_con)
    |> list.fold(#(bat_buoc, h), fn(acc, j) {
      let #(s, h) = acc
      let #(i, h) = chon(h, j, so_con, so_cay)
      #(set.insert(s, #(i, j)), h)
    })
  let #(khoa, _) =
    mt.day(0, so_cay)
    |> list.flat_map(fn(i) { mt.day(0, so_con) |> list.map(fn(j) { #(i, j) }) })
    |> list.fold(#([], h), fn(acc, ij) {
      let #(ds, h) = acc
      let #(u, h) = ngau_so.deu(h)
      let d = khoang_cach(truc, ij.0, ij.1, so_cay, so_con, k)
      #([#(t *. d +. { 1.0 -. t +. 1.0e-3 } *. u, ij), ..ds], h)
    })
  let con_lai = int.max(so_lk - set.size(bat_buoc), 0)
  let them =
    khoa
    |> list.filter(fn(c) { !set.contains(bat_buoc, c.1) })
    |> list.sort(fn(a, b) { float.compare(a.0, b.0) })
    |> list.take(con_lai)
    |> list.map(fn(c) { c.1 })
  let tat_ca = set.union(bat_buoc, set.from_list(them))
  Mang(
    so_cay:,
    so_con:,
    so_khoi: k,
    o: mt.day(0, so_cay)
      |> list.map(fn(i) {
        mt.day(0, so_con) |> list.map(fn(j) { set.contains(tat_ca, #(i, j)) })
      }),
  )
}

fn dau_khoi(b: Int, n: Int, k: Int) -> Int {
  // Chỉ số nhỏ nhất i có khoi(i, n, k) >= b.
  { b * n + k - 1 } / k
}

pub fn so_lien_ket(m: Mang) -> Int {
  list.fold(m.o, 0, fn(s, hang) { s + list.count(hang, fn(x) { x }) })
}

/// Độ lồng NODF (0–100), dùng lại `cong_sinh.nodf`.
pub fn nodf(m: Mang) -> Float {
  let ten_cay = list.map(mt.day(0, m.so_cay), fn(i) { "p" <> int.to_string(i) })
  let ten_con = list.map(mt.day(0, m.so_con), fn(j) { "a" <> int.to_string(j) })
  let lk =
    list.index_map(m.o, fn(hang, i) {
      list.index_map(hang, fn(x, j) { #(x, i, j) })
    })
    |> list.flatten
    |> list.filter(fn(c) { c.0 })
    |> list.map(fn(c) {
      #("p" <> int.to_string(c.1), "a" <> int.to_string(c.2))
    })
    |> set.from_list
  cs.nodf(cs.Mang(ten_cay, ten_con, lk))
}

/// Độ mô-đun Q của Barber (2007) cho mạng hai phía với phân hoạch đã cài
/// (k khối chia đều): Q = (1/L)·Σ (aᵢⱼ − kᵢ·dⱼ/L)·δ(khối i, khối j).
/// Ngẫu nhiên ≈ 0; hoàn toàn tách khối → 1 − 1/k.
pub fn do_mo_dun(m: Mang) -> Float {
  let l = int.to_float(int.max(so_lien_ket(m), 1))
  let bac_cay =
    list.map(m.o, fn(h) { int.to_float(list.count(h, fn(x) { x })) })
  let bac_con =
    mt.day(0, m.so_con)
    |> list.map(fn(j) { int.to_float(list.count(m.o, fn(h) { lay(h, j) })) })
  list.index_map(m.o, fn(hang, i) {
    list.index_map(hang, fn(x, j) {
      case khoi(i, m.so_cay, m.so_khoi) == khoi(j, m.so_con, m.so_khoi) {
        False -> 0.0
        True -> {
          let a = case x {
            True -> 1.0
            False -> 0.0
          }
          a -. lay(bac_cay, i) *. lay(bac_con, j) /. l
        }
      }
    })
    |> float.sum
  })
  |> float.sum
  |> fn(s) { s /. l }
}

fn lay(xs: List(a), i: Int) -> a {
  let assert [x, ..] = list.drop(xs, i)
  x
}

// ── Động lực học ─────────────────────────────────────────────────────

pub type TuongTac {
  /// Thụ phấn, phát tán hạt: cả hai bên cùng lợi, Holling II.
  HoSinh
  /// Động vật ăn thực vật: cây mất, động vật được, Holling II.
  SanMoi
}

pub type ThamSo {
  ThamSo(
    /// Tốc độ tăng nội tại trung bình của cây và độ trải (đều ± trải).
    r_cay: Float,
    r_con: Float,
    trai: Float,
    /// Tự điều chỉnh.
    c_cay: Float,
    c_con: Float,
    /// Độ mạnh tương tác trung bình (mỗi liên kết ~ a·Đều(0,5; 1,5)).
    a: Float,
    /// Thời gian xử lý (Holling II).
    h: Float,
    /// Hiệu suất chuyển hóa (chỉ dùng cho săn mồi).
    e: Float,
  )
}

/// Tham số mặc định. Hỗ sinh: phần lớn loài cần đối tác để tăng (r < 0
/// trung bình). Săn mồi: cây tăng tự do, động vật chết nếu không ăn.
pub fn mac_dinh(tt: TuongTac) -> ThamSo {
  case tt {
    HoSinh ->
      ThamSo(
        r_cay: -0.1,
        r_con: -0.1,
        trai: 0.3,
        c_cay: 1.0,
        c_con: 1.0,
        a: 0.6,
        h: 0.5,
        e: 1.0,
      )
    SanMoi ->
      ThamSo(
        r_cay: 1.0,
        r_con: -0.25,
        trai: 0.15,
        c_cay: 1.0,
        c_con: 0.05,
        a: 1.0,
        h: 0.5,
        e: 0.5,
      )
  }
}

/// Một cộng đồng cụ thể: ma trận độ mạnh W (cây × động vật) và r của từng loài.
pub type CongDong {
  CongDong(
    tt: TuongTac,
    p: ThamSo,
    w: List(List(Float)),
    wt: List(List(Float)),
    r: List(Float),
  )
}

pub fn cong_dong(m: Mang, tt: TuongTac, p: ThamSo, h: Hat) -> CongDong {
  let #(w, h) =
    list.fold(m.o, #([], h), fn(acc, hang) {
      let #(ds, h) = acc
      let #(dong, h) =
        list.fold(hang, #([], h), fn(acc2, x) {
          let #(d, h) = acc2
          let #(u, h) = ngau_so.deu(h)
          let v = case x {
            True -> p.a *. { 0.5 +. u }
            False -> 0.0
          }
          #([v, ..d], h)
        })
      #([list.reverse(dong), ..ds], h)
    })
  let w = list.reverse(w)
  let #(r, _) =
    list.fold(mt.day(0, m.so_cay + m.so_con), #([], h), fn(acc, i) {
      let #(ds, h) = acc
      let #(u, h) = ngau_so.deu(h)
      let goc = case i < m.so_cay {
        True -> p.r_cay
        False -> p.r_con
      }
      #([goc +. p.trai *. { 2.0 *. u -. 1.0 }, ..ds], h)
    })
  CongDong(tt:, p:, w:, wt: mt.chuyen_vi(w), r: list.reverse(r))
}

/// Vế phải dx/dt. x = cây ++ động vật.
pub fn dao_ham(cd: CongDong, x: List(Float)) -> List(Float) {
  let n_cay = list.length(cd.w)
  let cay = list.take(x, n_cay)
  let con = list.drop(x, n_cay)
  let r_cay = list.take(cd.r, n_cay)
  let r_con = list.drop(cd.r, n_cay)
  let p = cd.p
  case cd.tt {
    HoSinh -> {
      let loi = fn(b) { b /. { 1.0 +. p.h *. b } }
      let f_cay =
        list.map2(list.zip(cay, r_cay), cd.w, fn(xr, hang) {
          let #(xi, ri) = xr
          xi *. { ri -. p.c_cay *. xi +. loi(mt.tich_vo_huong(hang, con)) }
        })
      let f_con =
        list.map2(list.zip(con, r_con), cd.wt, fn(xr, cot) {
          let #(xj, rj) = xr
          xj *. { rj -. p.c_con *. xj +. loi(mt.tich_vo_huong(cot, cay)) }
        })
      list.append(f_cay, f_con)
    }
    SanMoi -> {
      // Động vật j: lượng ăn cⱼ = Σᵢ wᵢⱼ Pᵢ, mẫu số 1 + h·cⱼ.
      let an = list.map(cd.wt, fn(cot) { mt.tich_vo_huong(cot, cay) })
      let mau = list.map(an, fn(a) { 1.0 +. p.h *. a })
      let ap_luc = list.map2(con, mau, fn(aj, mj) { aj /. mj })
      let f_cay =
        list.map2(list.zip(cay, r_cay), cd.w, fn(xr, hang) {
          let #(xi, ri) = xr
          xi *. { ri -. p.c_cay *. xi -. mt.tich_vo_huong(hang, ap_luc) }
        })
      let f_con =
        list.map2(list.zip(con, r_con), list.zip(an, mau), fn(xr, am) {
          let #(xj, rj) = xr
          let #(a, m) = am
          xj *. { rj +. p.e *. a /. m -. p.c_con *. xj }
        })
      list.append(f_cay, f_con)
    }
  }
}

const nguong_chet = 1.0e-6

fn rk4(cd: CongDong, x: List(Float), dt: Float) -> List(Float) {
  let cong_k = fn(a: List(Float), k: List(Float), s: Float) {
    list.map2(a, k, fn(u, v) { u +. s *. v })
  }
  let k1 = dao_ham(cd, x)
  let k2 = dao_ham(cd, cong_k(x, k1, dt /. 2.0))
  let k3 = dao_ham(cd, cong_k(x, k2, dt /. 2.0))
  let k4 = dao_ham(cd, cong_k(x, k3, dt))
  list.zip(list.zip(x, k1), list.zip(list.zip(k2, k3), k4))
  |> list.map(fn(c) {
    let #(#(xi, a), #(#(b, cc), d)) = c
    let moi = xi +. dt /. 6.0 *. { a +. 2.0 *. b +. 2.0 *. cc +. d }
    case moi <. nguong_chet {
      True -> 0.0
      False -> moi
    }
  })
}

pub fn tich_phan(
  cd: CongDong,
  x0: List(Float),
  nam: Float,
  dt: Float,
) -> List(Float) {
  let so_buoc = float.round(nam /. dt)
  int.range(0, so_buoc, x0, fn(x, _) { rk4(cd, x, dt) })
}

// ── Cân bằng và đàn hồi ──────────────────────────────────────────────

pub type KetQua {
  KetQua(
    /// Tỉ lệ loài còn sống.
    ben: Float,
    so_song: Int,
    /// −Re λ₁ nếu tìm được cân bằng (mọi loài sống dương, |f| < 10⁻⁹).
    dan_hoi: Result(Float, Nil),
    /// Mật độ cuối của từng loài (cây rồi động vật): tại cân bằng nếu có,
    /// không thì ở cuối mô phỏng.
    mat_do: List(Float),
  )
}

fn jacobi_con(
  cd: CongDong,
  x: List(Float),
  song: List(Int),
) -> List(List(Float)) {
  let f_tai = fn(y: List(Float)) {
    let f = dao_ham(cd, y)
    list.map(song, fn(i) { lay(f, i) })
  }
  let cot =
    list.map(song, fn(k) {
      let xk = lay(x, k)
      let buoc = 1.0e-6 *. float.max(1.0, float.absolute_value(xk))
      let doi = fn(d) {
        list.index_map(x, fn(v, i) {
          case i == k {
            True -> v +. d
            False -> v
          }
        })
      }
      list.map2(f_tai(doi(buoc)), f_tai(doi(0.0 -. buoc)), fn(a, b) {
        { a -. b } /. { 2.0 *. buoc }
      })
    })
  mt.chuyen_vi(cot)
}

/// Newton trên các loài còn sống. Loài nào bị bước Newton đẩy về ≤ 0 thì
/// đặt bằng 0 và giải tiếp với phần còn lại (nó đang chết dần chậm).
fn newton(
  cd: CongDong,
  x: List(Float),
  song: List(Int),
  con: Int,
) -> Result(#(List(Float), List(Int)), Nil) {
  let f = dao_ham(cd, x)
  let fs = list.map(song, fn(i) { lay(f, i) })
  let sai =
    list.fold(fs, 0.0, fn(m, v) { float.max(m, float.absolute_value(v)) })
  case sai <. 1.0e-10, con, song {
    True, _, _ -> Ok(#(x, song))
    _, _, [] -> Error(Nil)
    False, 0, _ -> Error(Nil)
    False, _, _ -> {
      use buoc <- result.try(mt.giai(jacobi_con(cd, x, song), fs))
      let x2 =
        list.fold(list.zip(song, buoc), x, fn(y, c) {
          list.index_map(y, fn(v, i) {
            case i == c.0 {
              True -> v -. c.1
              False -> v
            }
          })
        })
      let am = list.filter(song, fn(i) { lay(x2, i) <=. 0.0 })
      case am {
        [] -> newton(cd, x2, song, con - 1)
        _ -> {
          let x3 =
            list.index_map(x2, fn(v, i) {
              case list.contains(am, i) {
                True -> 0.0
                False -> v
              }
            })
          let x3 =
            list.index_map(x3, fn(v, i) {
              case list.contains(song, i) && v <=. 0.0 {
                True -> 0.0
                False -> v
              }
            })
          newton(
            cd,
            x3,
            list.filter(song, fn(i) { !list.contains(am, i) }),
            con - 1,
          )
        }
      }
    }
  }
}

/// Tốc độ tăng khi hiếm (f_i / x_i khi x_i → 0) của loài i tại trạng thái x.
fn tang_khi_hiem(cd: CongDong, x: List(Float), i: Int) -> Float {
  let y =
    list.index_map(x, fn(v, k) {
      case k == i {
        True -> 1.0e-9
        False -> v
      }
    })
  lay(dao_ham(cd, y), i) /. 1.0e-9
}

/// Chạy cộng đồng từ mật độ 0,5 trong `nam` năm (RK4, bước 0,2), rồi giải
/// Newton tới cân bằng. Cân bằng hợp lệ khi mọi loài còn sống dương và không
/// loài đã mất nào tăng được khi hiếm; khi đó độ bền tính tại cân bằng và
/// đàn hồi = −Re λ₁. Nếu không (hệ còn dao động), độ bền lấy từ mô phỏng.
pub fn chay(cd: CongDong, nam: Float) -> KetQua {
  let n = list.length(cd.r)
  let x = tich_phan(cd, list.repeat(0.5, n), nam, 0.2)
  let song =
    list.index_map(x, fn(v, i) { #(v, i) })
    |> list.filter(fn(c) { c.0 >. 0.0 })
    |> list.map(fn(c) { c.1 })
  let can_bang = {
    use #(xc, song_c) <- result.try(newton(cd, x, song, 20))
    let xc =
      list.index_map(xc, fn(v, i) {
        case list.contains(song_c, i) {
          True -> v
          False -> 0.0
        }
      })
    let mat = list.filter(mt.day(0, n), fn(i) { !list.contains(song_c, i) })
    use <- bool_guard(
      list.any(mat, fn(i) { tang_khi_hiem(cd, xc, i) >. 1.0e-9 }),
    )
    case song_c {
      [] -> Ok(#(song_c, 0.0, xc))
      _ -> {
        let assert [l1, ..] = mt.pho(jacobi_con(cd, xc, song_c))
        case l1.0 <. 0.0 {
          True -> Ok(#(song_c, 0.0 -. l1.0, xc))
          False -> Error(Nil)
        }
      }
    }
  }
  let so_song = case can_bang {
    Ok(#(s, _, _)) -> list.length(s)
    Error(Nil) -> list.length(song)
  }
  KetQua(
    ben: int.to_float(so_song) /. int.to_float(int.max(n, 1)),
    so_song:,
    dan_hoi: case can_bang {
      Ok(#([], _, _)) -> Error(Nil)
      Ok(#(_, d, _)) -> Ok(d)
      Error(Nil) -> Error(Nil)
    },
    mat_do: case can_bang {
      Ok(#(_, _, xc)) -> xc
      Error(Nil) -> x
    },
  )
}

fn bool_guard(dieu_kien: Bool, tiep: fn() -> Result(a, Nil)) -> Result(a, Nil) {
  case dieu_kien {
    True -> Error(Nil)
    False -> tiep()
  }
}

// ── Thí nghiệm: quét độ cấu trúc ─────────────────────────────────────

pub type ThiNghiem {
  ThiNghiem(
    so_cay: Int,
    so_con: Int,
    ket_noi: Float,
    so_khoi: Int,
    lap: Int,
    nam: Float,
  )
}

pub fn thi_nghiem_mac_dinh() -> ThiNghiem {
  ThiNghiem(
    so_cay: 15,
    so_con: 15,
    ket_noi: 0.15,
    so_khoi: 3,
    lap: 8,
    nam: 400.0,
  )
}

pub type Diem {
  Diem(
    t: Float,
    nodf: Float,
    q: Float,
    ben: Float,
    /// Sai số chuẩn của độ bền trung bình (độ lệch chuẩn / √lap).
    ben_ss: Float,
    /// Trung bình −Re λ₁ trên các lần có cân bằng ổn định.
    dan_hoi: Result(Float, Nil),
    so_can_bang: Int,
  )
}

pub fn so_lk(tn: ThiNghiem) -> Int {
  float.round(tn.ket_noi *. int.to_float(tn.so_cay * tn.so_con))
}

/// Một điểm của đường quét: `lap` mạng với cùng t, mỗi mạng một hạt riêng.
/// Lần lặp i dùng tach(h, i) cho mạng và tach(h, 1000 + i) cho tham số loài,
/// nên mọi trục và mọi t dùng CHUNG bộ tham số loài: chỉ cấu trúc khác.
pub fn diem(
  tn: ThiNghiem,
  tt: TuongTac,
  p: ThamSo,
  truc: Truc,
  t: Float,
  h: Hat,
) -> Diem {
  song_song.lap(tn.lap, mot_lan(tn, tt, p, truc, t, h, _))
  |> gop_diem(tn, t, _)
}

fn mot_lan(
  tn: ThiNghiem,
  tt: TuongTac,
  p: ThamSo,
  truc: Truc,
  t: Float,
  h: Hat,
  i: Int,
) -> #(Float, Float, KetQua) {
  let m =
    tao_mang(
      tn.so_cay,
      tn.so_con,
      so_lk(tn),
      tn.so_khoi,
      truc,
      t,
      ngau_so.tach(h, i),
    )
  let cd = cong_dong(m, tt, p, ngau_so.tach(h, 1000 + i))
  #(nodf(m), do_mo_dun(m), chay(cd, tn.nam))
}

fn gop_diem(tn: ThiNghiem, t: Float, kq: List(#(Float, Float, KetQua))) -> Diem {
  let n = int.to_float(int.max(tn.lap, 1))
  let dh = list.filter_map(kq, fn(c) { { c.2 }.dan_hoi })
  Diem(
    t:,
    nodf: float.sum(list.map(kq, fn(c) { c.0 })) /. n,
    q: float.sum(list.map(kq, fn(c) { c.1 })) /. n,
    ben: float.sum(list.map(kq, fn(c) { { c.2 }.ben })) /. n,
    ben_ss: sai_so_chuan(list.map(kq, fn(c) { { c.2 }.ben })),
    dan_hoi: case dh {
      [] -> Error(Nil)
      _ -> Ok(float.sum(dh) /. int.to_float(list.length(dh)))
    },
    so_can_bang: list.length(dh),
  )
}

pub fn quet(
  tn: ThiNghiem,
  tt: TuongTac,
  p: ThamSo,
  truc: Truc,
  cac_t: List(Float),
  h: Hat,
) -> List(Diem) {
  // Trải mọi cặp (t, lần lặp) thành một danh sách để chia đều cho các nhân.
  let lap = mt.day(0, tn.lap)
  let kq =
    list.flat_map(cac_t, fn(t) { list.map(lap, fn(i) { #(t, i) }) })
    |> song_song.anh_xa(fn(c) { mot_lan(tn, tt, p, truc, c.0, h, c.1) })
  list.index_map(cac_t, fn(t, k) {
    gop_diem(tn, t, kq |> list.drop(k * tn.lap) |> list.take(tn.lap))
  })
}

/// Sai số chuẩn của trung bình: độ lệch chuẩn mẫu / √n (0 nếu n < 2).
pub fn sai_so_chuan(xs: List(Float)) -> Float {
  let n = list.length(xs)
  case n < 2 {
    True -> 0.0
    False -> {
      let nf = int.to_float(n)
      let tb = float.sum(xs) /. nf
      let pv =
        float.sum(list.map(xs, fn(x) { { x -. tb } *. { x -. tb } }))
        /. { nf -. 1.0 }
      can(pv /. nf)
    }
  }
}

fn can(x: Float) -> Float {
  float.square_root(float.max(x, 0.0)) |> result.unwrap(0.0)
}
