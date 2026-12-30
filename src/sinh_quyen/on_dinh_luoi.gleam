//// Ổn định của cả lưới thức ăn: điểm cân bằng, ma trận Jacobi và trị
//// riêng, so với lý thuyết ma trận ngẫu nhiên.
////
//// - Điểm cân bằng x*: f(x*) = 0, tìm bằng Newton xuất phát từ trạng thái
////   cuối của mô phỏng. Loài đã mất giữ ở 0 (cân bằng biên).
//// - Jacobi Jᵢⱼ = ∂fᵢ/∂xⱼ tại x*, tính bằng sai phân.
//// - Ổn định cục bộ ⇔ mọi trị riêng có phần thực âm. Độ đàn hồi
////   (resilience) = −max Re λ, thời gian hồi phục ≈ 1 / độ đàn hồi.
////
//// Hai mốc lý thuyết:
//// - May (1972): ma trận ngẫu nhiên S loài, kết nối C, độ lệch σ, tự điều
////   chỉnh −d ổn định khi σ·√(S·C) < d.
//// - Định luật elip (Allesina & Tang 2012): nếu cặp (Jᵢⱼ, Jⱼᵢ) có hệ số
////   tương quan ρ thì mép phải của "đám" trị riêng ở √(S·V)·(1 + ρ) − d.
////   Săn mồi có ρ < 0 (một bên +, một bên −) nên ổn định hơn ngẫu nhiên;
////   hỗ sinh có ρ > 0 và trung bình dương nên kém ổn định hơn.

import gleam/dict
import gleam/float
import gleam/int
import gleam/list
import gleam/result
import sinh_quyen/luoi_dong.{type Nut} as ld
import sinh_quyen/ma_tran.{type MaTran, type TriRieng} as mt

// ── Jacobi và cân bằng ───────────────────────────────────────────────

/// Jᵢⱼ = ∂fᵢ/∂xⱼ bằng sai phân (trung tâm nếu xⱼ đủ lớn, tiến nếu xⱼ ≈ 0).
pub fn jacobi(he: List(Nut), x: List(Float)) -> MaTran {
  let n = list.length(x)
  let cot =
    mt.day(0, n)
    |> list.map(fn(j) {
      let xj = lay(x, j)
      let h = 1.0e-6 *. float.max(1.0, float.absolute_value(xj))
      let doi = fn(d) {
        list.index_map(x, fn(v, k) {
          case k == j {
            True -> v +. d
            False -> v
          }
        })
      }
      case xj >. 2.0 *. h {
        True ->
          list.map2(
            ld.dao_ham(he, doi(h)),
            ld.dao_ham(he, doi(0.0 -. h)),
            fn(a, b) { { a -. b } /. { 2.0 *. h } },
          )
        False ->
          list.map2(ld.dao_ham(he, doi(h)), ld.dao_ham(he, x), fn(a, b) {
            { a -. b } /. h
          })
      }
    })
  mt.chuyen_vi(cot)
}

pub type CanBang {
  CanBang(x: List(Float), sai_so: Float, so_buoc: Int)
}

/// Newton giảm chấn trên các loài còn sống (xᵢ > ngưỡng), các loài khác
/// giữ bằng 0. Error nếu không hội tụ hoặc nghiệm có loài âm.
pub fn can_bang(he: List(Nut), x0: List(Float)) -> Result(CanBang, Nil) {
  let song =
    x0
    |> list.index_map(fn(v, i) { #(i, v >. ld.nguong) })
    |> list.filter(fn(c) { c.1 })
    |> list.map(fn(c) { c.0 })
  let x0 =
    list.map(x0, fn(v) {
      case v >. ld.nguong {
        True -> v
        False -> 0.0
      }
    })
  bien(he, song, x0, 0)
}

/// Nếu Newton đưa một loài về âm, loài đó không thể tồn tại ở cân bằng:
/// đặt nó bằng 0 và giải lại (cân bằng biên), tối đa 10 lần.
fn bien(
  he: List(Nut),
  song: List(Int),
  x: List(Float),
  lan: Int,
) -> Result(CanBang, Nil) {
  case newton(he, song, x, 0) {
    Ok(cb) -> Ok(cb)
    Error(Am(y)) if lan < 10 -> {
      let am = list.filter(song, fn(i) { lay(y, i) <=. 0.0 })
      let song = list.filter(song, fn(i) { !list.contains(am, i) })
      let x =
        list.index_map(x, fn(v, i) {
          case list.contains(am, i) {
            True -> 0.0
            False -> v
          }
        })
      bien(he, song, x, lan + 1)
    }
    Error(_) -> Error(Nil)
  }
}

type Loi {
  KhongHoiTu
  Am(List(Float))
}

fn sai_so(he: List(Nut), song: List(Int), x: List(Float)) -> Float {
  let f = ld.dao_ham(he, x)
  list.fold(song, 0.0, fn(m, i) {
    float.max(m, float.absolute_value(lay(f, i)))
  })
}

fn newton(
  he: List(Nut),
  song: List(Int),
  x: List(Float),
  buoc: Int,
) -> Result(CanBang, Loi) {
  let e = sai_so(he, song, x)
  case e <. 1.0e-9, buoc >= 60 {
    True, _ -> kiem_duong(CanBang(x, e, buoc), song)
    _, True -> Error(KhongHoiTu)
    False, False -> {
      let j = jacobi(he, x)
      let j_con =
        list.map(song, fn(i) { list.map(song, fn(k) { mt.phan_tu(j, i, k) }) })
      let f = ld.dao_ham(he, x)
      let f_con = list.map(song, fn(i) { 0.0 -. lay(f, i) })
      use delta <- result.try(
        mt.giai(j_con, f_con) |> result.replace_error(KhongHoiTu),
      )
      let thu = fn(a) {
        let dd = list.zip(song, delta)
        list.index_map(x, fn(v, i) {
          case list.key_find(dd, i) {
            Ok(d) -> v +. a *. d
            Error(Nil) -> v
          }
        })
      }
      // Tìm theo đường: chia đôi bước tới khi sai số giảm.
      let x_moi = tim_buoc(he, song, thu, e, 1.0, 0)
      newton(he, song, x_moi, buoc + 1)
    }
  }
}

fn tim_buoc(
  he: List(Nut),
  song: List(Int),
  thu: fn(Float) -> List(Float),
  e: Float,
  a: Float,
  lan: Int,
) -> List(Float) {
  let x = thu(a)
  // Nhận bước nếu sai số giảm. Bước làm một loài âm chỉ được nhận khi đã
  // thu nhỏ hết cỡ: khi đó loài ấy thật sự không có chỗ ở cân bằng.
  let duong = list.all(song, fn(i) { lay(x, i) >. 0.0 })
  case { sai_so(he, song, x) <. e && duong } || lan >= 20 {
    True -> x
    False -> tim_buoc(he, song, thu, e, a /. 2.0, lan + 1)
  }
}

fn kiem_duong(cb: CanBang, song: List(Int)) -> Result(CanBang, Loi) {
  case list.all(song, fn(i) { lay(cb.x, i) >. 0.0 }) {
    True -> Ok(cb)
    False -> Error(Am(cb.x))
  }
}

// ── Thống kê kiểu May ────────────────────────────────────────────────

pub type ThongKe {
  ThongKe(
    s: Int,
    /// Tỉ lệ cặp (i ≠ j) có Jᵢⱼ ≠ 0.
    ket_noi: Float,
    /// Trung bình và phương sai của MỌI phần tử ngoài đường chéo.
    trung_binh: Float,
    phuong_sai: Float,
    /// Độ lệch chuẩn của các phần tử KHÁC 0 (dùng trong tiêu chí May).
    sigma: Float,
    /// Tương quan của cặp (Jᵢⱼ, Jⱼᵢ).
    rho: Float,
    /// d = −trung bình đường chéo.
    d: Float,
  )
}

pub fn thong_ke(j: MaTran) -> ThongKe {
  let s = list.length(j)
  let cap =
    mt.day(0, s)
    |> list.flat_map(fn(i) {
      mt.day(i + 1, s)
      |> list.map(fn(k) { #(mt.phan_tu(j, i, k), mt.phan_tu(j, k, i)) })
    })
  let ngoai = list.flat_map(cap, fn(c) { [c.0, c.1] })
  let n = int.to_float(int.max(list.length(ngoai), 1))
  let tb = float.sum(ngoai) /. n
  let ps = float.sum(list.map(ngoai, fn(v) { { v -. tb } *. { v -. tb } })) /. n
  let khac_0 = list.filter(ngoai, fn(v) { float.absolute_value(v) >. 1.0e-12 })
  let n0 = int.to_float(int.max(list.length(khac_0), 1))
  let tb0 = float.sum(khac_0) /. n0
  let sigma =
    float.sum(list.map(khac_0, fn(v) { { v -. tb0 } *. { v -. tb0 } })) /. n0
    |> float.square_root
    |> result.unwrap(0.0)
  let tich =
    float.sum(list.map(cap, fn(c) { c.0 *. c.1 }))
    /. int.to_float(int.max(list.length(cap), 1))
  let rho = case ps >. 0.0 {
    True -> { tich -. tb *. tb } /. ps
    False -> 0.0
  }
  ThongKe(
    s:,
    ket_noi: int.to_float(list.length(khac_0)) /. n,
    trung_binh: tb,
    phuong_sai: ps,
    sigma:,
    rho:,
    d: 0.0 -. float.sum(mt.duong_cheo(j)) /. int.to_float(int.max(s, 1)),
  )
}

/// Tiêu chí May: σ·√(S·C) − d (âm là ổn định theo May).
pub fn may(t: ThongKe) -> Float {
  t.sigma *. can(int.to_float(t.s) *. t.ket_noi) -. t.d
}

/// Dự đoán max Re λ theo định luật elip, cộng trị riêng "ngoại lai" do
/// trung bình khác 0: max(−d − μ + √(S·V)·(1 + ρ), (S − 1)·μ − d).
pub fn elip(t: ThongKe) -> Float {
  let e = elip_pho(t)
  float.max(e.tam +. e.ngang, e.ngoai_lai)
}

fn can(x: Float) -> Float {
  float.square_root(float.max(x, 0.0)) |> result.unwrap(0.0)
}

// ── Phân tích một hệ ─────────────────────────────────────────────────

pub type PhanTich {
  PhanTich(
    can_bang: CanBang,
    /// Chỉ số các loài còn sống.
    song: List(Int),
    /// Trị riêng phải nhất của J thu hẹp trên loài còn sống: ổn định NỘI.
    noi: TriRieng,
    /// max tốc độ tăng khi hiếm của các loài đã mất (đường chéo của J):
    /// âm nghĩa là không loài nào quay lại được (cân bằng chống xâm nhập).
    xam_nhap: Float,
    thong_ke: ThongKe,
    /// Mọi trị riêng của J thu hẹp (QR), phần thực giảm dần.
    pho: List(mt.Phuc),
  )
}

pub fn phan_tich(he: List(Nut), x0: List(Float)) -> Result(PhanTich, Nil) {
  use cb <- result.try(can_bang(he, x0))
  let j = jacobi(he, cb.x)
  let song =
    cb.x
    |> list.index_map(fn(v, i) { #(i, v >. 0.0) })
    |> list.filter(fn(c) { c.1 })
    |> list.map(fn(c) { c.0 })
  let mat =
    list.filter(mt.day(0, list.length(he)), fn(i) { !list.contains(song, i) })
  let j_song =
    list.map(song, fn(i) { list.map(song, fn(k) { mt.phan_tu(j, i, k) }) })
  Ok(PhanTich(
    can_bang: cb,
    song:,
    noi: mt.phai_nhat_qr(j_song),
    xam_nhap: list.fold(mat, -1.0e9, fn(m, i) {
      float.max(m, mt.phan_tu(j, i, i))
    }),
    thong_ke: thong_ke(j_song),
    pho: mt.pho(j_song),
  ))
}

// ── Tổ hợp ngẫu nhiên (Allesina & Tang 2012) ─────────────────────────

/// Bộ sinh số giả ngẫu nhiên Park–Miller (an toàn với số nguyên 53 bit của
/// JavaScript: 48271 · (2³¹ − 1) < 2⁵³).
pub type Hat {
  Hat(Int)
}

fn tiep(h: Hat) -> #(Float, Hat) {
  let Hat(s) = h
  let s2 = { s * 48_271 } % 2_147_483_647
  #(int.to_float(s2) /. 2_147_483_647.0, Hat(s2))
}

/// |N(0, 1)| bằng Box–Muller.
fn nua_chuan(h: Hat) -> #(Float, Hat) {
  let #(u1, h) = tiep(h)
  let #(u2, h) = tiep(h)
  let r = can(-2.0 *. mt.ln(float.max(u1, 1.0e-300)))
  #(float.absolute_value(r *. cos(6.283185307179586 *. u2)), h)
}

@external(erlang, "math", "cos")
@external(javascript, "../sinh_quyen_ffi.mjs", "cos")
fn cos(x: Float) -> Float

/// Ma trận cộng đồng ngẫu nhiên S loài: mỗi cặp tương tác với xác suất C;
/// với xác suất p_m là hỗ sinh (+|X|σ, +|Y|σ), còn lại là săn mồi
/// (+|X|σ, −|Y|σ, bên nào săn chọn ngẫu nhiên). Đường chéo −d.
pub fn ngau_nhien(
  s: Int,
  c: Float,
  sigma: Float,
  d: Float,
  p_m: Float,
  hat: Int,
) -> MaTran {
  let #(cap, _) =
    mt.day(0, s)
    |> list.flat_map(fn(i) { mt.day(i + 1, s) |> list.map(fn(k) { #(i, k) }) })
    |> list.fold(#([], Hat(int.max(1, hat % 2_147_483_647))), fn(acc, ik) {
      let #(ds, h) = acc
      let #(u, h) = tiep(h)
      case u <. c {
        False -> #(ds, h)
        True -> {
          let #(loai, h) = tiep(h)
          let #(a, h) = nua_chuan(h)
          let #(b, h) = nua_chuan(h)
          let #(chieu, h) = tiep(h)
          let #(x, y) = case loai <. p_m, chieu <. 0.5 {
            True, _ -> #(a, b)
            False, True -> #(a, 0.0 -. b)
            False, False -> #(0.0 -. a, b)
          }
          #([#(ik, sigma *. x, sigma *. y), ..ds], h)
        }
      }
    })
  let bang =
    cap
    |> list.flat_map(fn(c) {
      let #(#(i, k), x, y) = c
      [#(i * s + k, x), #(k * s + i, y)]
    })
    |> dict_tu()
  mt.day(0, s)
  |> list.map(fn(i) {
    mt.day(0, s)
    |> list.map(fn(k) {
      case i == k {
        True -> 0.0 -. d
        False -> dict.get(bang, i * s + k) |> result.unwrap(0.0)
      }
    })
  })
}

/// Dự đoán lý thuyết max Re λ cho tổ hợp ngẫu nhiên ở trên.
pub fn du_doan_ngau_nhien(
  s: Int,
  c: Float,
  sigma: Float,
  d: Float,
  p_m: Float,
) -> Float {
  elip(thong_ke_ngau_nhien(s, c, sigma, d, p_m))
}

/// Thống kê kỳ vọng (μ, V, ρ) của tổ hợp ngẫu nhiên ở trên.
pub fn thong_ke_ngau_nhien(
  s: Int,
  c: Float,
  sigma: Float,
  d: Float,
  p_m: Float,
) -> ThongKe {
  let hai_pi = 2.0 /. 3.141592653589793
  let mu = c *. p_m *. sigma *. can(hai_pi)
  let e_tich = c *. hai_pi *. sigma *. sigma *. { 2.0 *. p_m -. 1.0 }
  let v = c *. sigma *. sigma -. mu *. mu
  let rho = { e_tich -. mu *. mu } /. v
  ThongKe(s, c, mu, v, sigma, rho, d)
}

// ── Elip trị riêng ───────────────────────────────────────────────────

/// Định luật elip (Sommers và cộng sự 1988; Allesina & Tang 2012): trị
/// riêng của ma trận ngẫu nhiên S×S, phần tử ngoài đường chéo trung bình μ,
/// phương sai V, tương quan cặp ρ, nằm đều trong elip tâm −d − μ, bán trục
/// ngang √(SV)·(1 + ρ), bán trục dọc √(SV)·(1 − ρ). Trung bình μ khác 0 đẩy
/// một trị riêng "ngoại lai" ra ≈ (S − 1)·μ − d.
pub type Elip {
  Elip(tam: Float, ngang: Float, doc: Float, ngoai_lai: Float)
}

pub fn elip_pho(t: ThongKe) -> Elip {
  let r = can(int.to_float(t.s) *. t.phuong_sai)
  Elip(
    tam: 0.0 -. t.d -. t.trung_binh,
    ngang: r *. { 1.0 +. t.rho },
    doc: r *. { 1.0 -. t.rho },
    ngoai_lai: int.to_float(t.s - 1) *. t.trung_binh -. t.d,
  )
}

/// Đường viền elip, `so_diem` + 1 điểm (khép kín).
pub fn duong_elip(e: Elip, so_diem: Int) -> List(#(Float, Float)) {
  mt.day(0, so_diem + 1)
  |> list.map(fn(i) {
    let g = 6.283185307179586 *. int.to_float(i) /. int.to_float(so_diem)
    #(e.tam +. e.ngang *. cos(g), e.doc *. sin(g))
  })
}

@external(erlang, "math", "sin")
@external(javascript, "../sinh_quyen_ffi.mjs", "sin")
fn sin(x: Float) -> Float

/// Phần trăm trị riêng nằm trong elip (nới 5% để tính cả mép).
pub fn ty_le_trong_elip(e: Elip, pho: List(mt.Phuc)) -> Float {
  let n = int.max(list.length(pho), 1)
  let trong =
    list.count(pho, fn(z) {
      let x = { z.0 -. e.tam } /. float.max(e.ngang, 1.0e-12)
      let y = z.1 /. float.max(e.doc, 1.0e-12)
      x *. x +. y *. y <=. 1.1025
    })
  int.to_float(trong) /. int.to_float(n)
}

fn lay(xs: List(Float), i: Int) -> Float {
  list.drop(xs, i) |> list.first |> result.unwrap(0.0)
}

/// Đối chứng xáo trộn: giữ nguyên đường chéo và từng CẶP (Jᵢⱼ, Jⱼᵢ), chỉ
/// đổi ngẫu nhiên cặp đó nối hai loài nào. Độ lớn, dấu, ρ giữ nguyên; chỉ
/// cấu trúc (ai tương tác với ai) bị phá.
pub fn xao_tron(j: MaTran, hat: Int) -> MaTran {
  let s = list.length(j)
  let vi_tri =
    mt.day(0, s)
    |> list.flat_map(fn(i) { mt.day(i + 1, s) |> list.map(fn(k) { #(i, k) }) })
  let gia_tri =
    list.map(vi_tri, fn(ik) {
      #(mt.phan_tu(j, ik.0, ik.1), mt.phan_tu(j, ik.1, ik.0))
    })
  // Xáo Fisher–Yates bằng cách gắn khóa ngẫu nhiên rồi sắp xếp.
  let #(khoa, _) =
    list.fold(gia_tri, #([], Hat(int.max(1, hat % 2_147_483_647))), fn(acc, _) {
      let #(ds, h) = acc
      let #(u, h) = tiep(h)
      #([u, ..ds], h)
    })
  let xao =
    list.zip(khoa, gia_tri)
    |> list.sort(fn(a, b) { float.compare(a.0, b.0) })
    |> list.map(fn(c) { c.1 })
  let bang =
    list.zip(vi_tri, xao)
    |> list.flat_map(fn(c) {
      let #(#(i, k), #(a, b)) = c
      [#(i * s + k, a), #(k * s + i, b)]
    })
    |> dict_tu()
  mt.day(0, s)
  |> list.map(fn(i) {
    mt.day(0, s)
    |> list.map(fn(k) {
      case i == k {
        True -> mt.phan_tu(j, i, i)
        False -> dict.get(bang, i * s + k) |> result.unwrap(0.0)
      }
    })
  })
}

fn dict_tu(ds: List(#(Int, Float))) -> dict.Dict(Int, Float) {
  dict.from_list(ds)
}

// ── Phổ của một ma trận ngẫu nhiên ───────────────────────────────────

pub type PhoNgauNhien {
  PhoNgauNhien(s: Int, c: Float, sigma: Float, pm: Float, d: Float, hat: Int)
}

pub fn pho_mac_dinh() -> PhoNgauNhien {
  PhoNgauNhien(s: 50, c: 0.2, sigma: 0.5, pm: 0.0, d: 1.0, hat: 11)
}

/// Kết quả dùng chung cho dòng lệnh và trang web.
pub type KetQuaPho {
  KetQuaPho(
    pho: List(mt.Phuc),
    elip: Elip,
    du_doan: Float,
    trong_elip: Float,
    so_duong: Int,
    so_thuc: Int,
  )
}

/// Phổ đầy đủ của một ma trận ngẫu nhiên và elip dự đoán (dùng chung cho
/// lệnh `on-dinh ngau-nhien` và trang web).
pub fn tinh_pho(p: PhoNgauNhien) -> KetQuaPho {
  let j = ngau_nhien(p.s, p.c, p.sigma, p.d, p.pm, p.hat)
  let pho = mt.pho(j)
  let t = thong_ke_ngau_nhien(p.s, p.c, p.sigma, p.d, p.pm)
  let e = elip_pho(t)
  let thang =
    list.fold(pho, 1.0e-12, fn(m, z) {
      float.max(m, float.absolute_value(z.0) +. float.absolute_value(z.1))
    })
  KetQuaPho(
    pho:,
    elip: e,
    du_doan: elip(t),
    trong_elip: ty_le_trong_elip(e, pho),
    so_duong: list.count(pho, fn(z) { z.0 >. 0.0 }),
    so_thuc: list.count(pho, fn(z) {
      float.absolute_value(z.1) <=. 1.0e-9 *. thang
    }),
  )
}
