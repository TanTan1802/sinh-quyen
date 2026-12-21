//// Lotka–Volterra tổng quát (GLV) cho cả lưới thức ăn:
////
////     dxᵢ/dt = xᵢ · (rᵢ + Σⱼ aᵢⱼ · xⱼ)
////
//// Mở rộng với phản ứng chức năng Holling loại II nhiều con mồi: kẻ săn p
//// ăn con mồi q với tốc độ
////
////     F_pq = β_pq · x_q · x_p / (1 + h · Σ_k β_pk · x_k)
////
//// Mẫu số chung nghĩa là thời gian xử lý được CHIA cho mọi loại mồi:
//// bận ăn loài này thì có ít thời gian săn loài kia. h = 0 thì F_pq =
//// β_pq·x_q·x_p, quay về đúng GLV.
////
//// Holling loại III: tốc độ tấn công nhân thêm s_q = x_q / (x_q + xₙ),
//// nên con mồi hiếm (x_q ≪ xₙ) gần như không bị săn:
////
////     F_pq = β_pq · s_q · x_q · x_p / (1 + h · Σ_k β_pk · s_k · x_k)
////
//// Khi một con mồi hiếm đi, kẻ săn tự "chuyển" sang con mồi đông hơn
//// (prey switching, Murdoch 1969). Con mồi hiếm có cơ hội hồi phục.
////
//// Beddington–DeAngelis: mẫu số cộng thêm c·x_p. Kẻ săn cùng loài càng
//// đông càng cản trở nhau khi săn, nên mỗi con ăn ít hơn:
////
////     F_pq = β_pq · s_q · x_q · x_p / (1 + h · Σ_k β_pk · s_k · x_k + c · x_p)
////
//// Arditi–Ginzburg (`ty_le`): bỏ số hạng 1, lượng ăn của mỗi kẻ săn chỉ
//// phụ thuộc tỉ lệ x_q / x_p:
////
////     F_pq = β_pq · s_q · x_q · x_p / (c · x_p + h · Σ_k β_pk · s_k · x_k)
////
//// - xᵢ  : sinh khối (đơn vị tương đối) của loài i
//// - rᵢ  : tốc độ tăng trưởng nội tại. Thực vật có rᵢ > 0 (quang hợp),
////         động vật có rᵢ < 0 (chết đói nếu không ăn)
//// - aᵢᵢ : cạnh tranh trong loài (< 0), giữ quần thể không bùng nổ vô hạn
//// - aᵢⱼ : với mỗi cạnh "p ăn q": a_qp = −β (q bị ăn), a_pq = +ε·β (p lớn lên)
////
//// Ma trận được lưu dạng THƯA: mỗi loài chỉ giữ danh sách các loài nó tương
//// tác. Lưới có ~40 loài nhưng chỉ ~70 cạnh, nên cách lưu này nhanh hơn
//// nhiều so với ma trận đầy đủ 40×40.

import gleam/dict.{type Dict}
import gleam/float
import gleam/int
import gleam/list
import gleam/option
import gleam/order
import gleam/result
import gleam/set
import gleam/string
import sinh_quyen/loai.{TuDuong}
import sinh_quyen/luoi_thuc_an as lta

/// Một loài trong hệ động lực.
pub type Nut {
  Nut(
    ma: String,
    r: Float,
    /// aᵢᵢ < 0: cạnh tranh trong loài (với thực vật: −r/K).
    tu_han_che: Float,
    /// (chỉ số con mồi q, tốc độ tấn công β_iq).
    con_moi: List(#(Int, Float)),
    /// ε: phần năng lượng của con mồi chuyển thành sinh khối kẻ săn.
    hieu_suat: Float,
    /// Thời gian xử lý (Holling II). 0 = Holling loại I.
    h: Float,
    /// Mật độ mồi cho nửa hiệu quả tìm kiếm (Holling III). 0 = không có.
    x_n: Float,
    /// Mức cản trở giữa các cá thể kẻ săn cùng loài (Beddington–DeAngelis).
    can_tro: Float,
    /// Phản ứng phụ thuộc tỉ lệ (Arditi–Ginzburg).
    ty_le: Bool,
    bac: Int,
  )
}

/// Các hằng số sinh thái dùng để dựng ma trận. Đây là giá trị MINH HỌA.
pub type CauHinh {
  CauHinh(
    /// Tốc độ tăng trưởng của thực vật.
    r_thuc_vat: Float,
    /// Sức chứa của mỗi loài thực vật.
    k_thuc_vat: Float,
    /// Tỷ lệ chết của động vật khi không có thức ăn.
    chet: Float,
    /// Cạnh tranh trong loài của động vật.
    canh_tranh: Float,
    /// Tổng cường độ săn của một kẻ săn, chia đều cho các con mồi của nó.
    san: Float,
    /// Hiệu suất chuyển hóa năng lượng giữa hai bậc dinh dưỡng.
    hieu_suat: Float,
    /// Mỗi bậc dinh dưỡng cao hơn, tỷ lệ chết nhân với hệ số này (< 1).
    /// Theo quy luật trao đổi chất: kẻ săn bậc cao thường to hơn, sống lâu
    /// hơn, nên chết chậm hơn.
    giam_chet_theo_bac: Float,
    /// Thời gian xử lý con mồi (Holling loại II). 0 = loại I (GLV gốc).
    thoi_gian_xu_ly: Float,
    /// Mật độ con mồi để kẻ săn đạt nửa hiệu quả tìm kiếm (Holling III).
    nua_tim_kiem: Float,
    /// Mức cản trở giữa các kẻ săn cùng loài (Beddington–DeAngelis).
    can_tro_ke_san: Float,
    /// Phản ứng phụ thuộc tỉ lệ (Arditi–Ginzburg). Cần can_tro_ke_san > 0
    /// và thoi_gian_xu_ly > 0.
    ty_le: Bool,
  )
}

/// Chọn bằng cách quét nhiều cấu hình và giữ cấu hình mà gần như mọi loài
/// cùng tồn tại, đồng thời kim tự tháp sinh khối giảm dần theo bậc.
pub const mac_dinh = CauHinh(
  r_thuc_vat: 1.0,
  k_thuc_vat: 100.0,
  chet: 0.05,
  canh_tranh: 0.02,
  san: 0.05,
  hieu_suat: 0.2,
  giam_chet_theo_bac: 0.5,
  thoi_gian_xu_ly: 0.0,
  nua_tim_kiem: 0.0,
  can_tro_ke_san: 0.0,
  ty_le: False,
)

fn mu(co_so: Float, so_mu: Int) -> Float {
  case so_mu <= 0 {
    True -> 1.0
    False -> co_so *. mu(co_so, so_mu - 1)
  }
}

/// Dưới mức sinh khối này coi như loài đã biến mất khỏi hệ.
pub const nguong = 0.001

/// Bậc dinh dưỡng làm tròn (1 = thực vật). Loài thiếu dữ liệu coi là bậc 2.
pub fn bac(luoi: lta.Luoi, ma: String) -> Int {
  lta.bac_dinh_duong(luoi, ma)
  |> result.map(float.round)
  |> result.unwrap(2)
}

/// Các loài tham gia lưới: ăn ít nhất một loài hoặc bị ít nhất một loài ăn.
/// Sắp theo bậc dinh dưỡng, rồi theo mã.
pub fn thanh_vien(luoi: lta.Luoi) -> List(String) {
  dict.values(luoi)
  |> list.flat_map(fn(l) {
    case l.thuc_an {
      [] -> []
      moi -> [l.ma, ..moi]
    }
  })
  |> set.from_list()
  |> set.to_list()
  |> list.sort(fn(a, b) {
    int.compare(bac(luoi, a), bac(luoi, b))
    |> order.break_tie(string.compare(a, b))
  })
}

/// Dựng hệ GLV từ lưới thức ăn.
/// `khai_thac`: danh sách (mã loài, cường độ e), trừ thẳng vào rᵢ.
pub fn dung(
  luoi: lta.Luoi,
  ch: CauHinh,
  khai_thac: List(#(String, Float)),
) -> List(Nut) {
  let mas = thanh_vien(luoi)
  let chi_so = mas |> list.index_map(fn(m, i) { #(m, i) }) |> dict.from_list()
  let idx = fn(m) {
    let assert Ok(i) = dict.get(chi_so, m)
    i
  }
  list.map(mas, fn(ma) {
    let assert Ok(l) = dict.get(luoi, ma)
    let e = list.key_find(khai_thac, ma) |> result.unwrap(0.0)
    let #(r, tu_han_che) = case l.che_do_an {
      TuDuong -> #(ch.r_thuc_vat, 0.0 -. ch.r_thuc_vat /. ch.k_thuc_vat)
      _ -> {
        let he_so = mu(ch.giam_chet_theo_bac, bac(luoi, ma) - 2)
        #(0.0 -. ch.chet *. he_so, 0.0 -. ch.canh_tranh)
      }
    }
    // Tổng cường độ săn chia đều cho các con mồi: β_iq = β / n_mồi.
    let moi = l.thuc_an
    let n_moi = int.to_float(int.max(list.length(moi), 1))
    Nut(
      ma:,
      r: r -. e,
      tu_han_che:,
      con_moi: list.map(moi, fn(q) { #(idx(q), ch.san /. n_moi) }),
      hieu_suat: ch.hieu_suat,
      h: ch.thoi_gian_xu_ly,
      x_n: ch.nua_tim_kiem,
      can_tro: ch.can_tro_ke_san,
      ty_le: ch.ty_le,
      bac: bac(luoi, ma),
    )
  })
}

/// Ma trận tương tác aᵢⱼ của dạng tuyến tính (Holling I). Mỗi loài i có
/// danh sách (j, aᵢⱼ), gồm cả aᵢᵢ. Với Holling II, đây là ma trận khi mồi
/// còn rất ít (mẫu số ≈ 1).
pub fn ma_tran(he: List(Nut)) -> List(List(#(Int, Float))) {
  let bi_an =
    he
    |> list.index_fold(dict.new(), fn(d, p, ip) {
      list.fold(p.con_moi, d, fn(d, c) {
        let #(q, beta) = c
        dict.upsert(d, q, fn(cu) {
          [#(ip, 0.0 -. beta), ..option.unwrap(cu, [])]
        })
      })
    })
  list.index_map(he, fn(n, i) {
    let duoc_an = list.map(n.con_moi, fn(c) { #(c.0, n.hieu_suat *. c.1) })
    [
      #(i, n.tu_han_che),
      ..list.append(duoc_an, dict.get(bi_an, i) |> result.unwrap([]))
    ]
  })
}

/// Sinh khối ban đầu theo bậc: thực vật 50, ăn thực vật 2, bậc cao hơn 0,5.
/// Loài trong `bo` bắt đầu bằng 0. Trong GLV, loài bằng 0 sẽ mãi bằng 0,
/// nên đây chính là thí nghiệm "loại bỏ loài".
pub fn khoi_dau(he: List(Nut), bo: List(String)) -> List(Float) {
  list.map(he, fn(n) {
    case list.contains(bo, n.ma), n.bac {
      True, _ -> 0.0
      False, 1 -> 50.0
      False, 2 -> 2.0
      False, _ -> 0.5
    }
  })
}

pub type KetQua {
  KetQua(
    /// Mỗi phần tử là trạng thái của cả hệ tại một thời điểm lấy mẫu.
    mau: List(List(Float)),
    /// Chỉ số loài → năm biến mất (giảm dưới ngưỡng).
    mat: Dict(Int, Float),
  )
}

/// β·s(x)·x: lượng gặp được con mồi, giảm mạnh khi mồi hiếm (loại III).
fn gap(n: Nut, beta: Float, xq: Float) -> Float {
  case n.x_n >. 0.0 {
    False -> beta *. xq
    True -> beta *. xq *. xq /. { xq +. n.x_n }
  }
}

/// Mẫu số của phản ứng chức năng: 1 + h·Σ β·s·x + c·x_p
/// (Arditi–Ginzburg: không có số hạng 1).
fn mau_so(n: Nut, xp: Float, gia_tri: fn(Int) -> Float) -> Float {
  case n.ty_le {
    True -> 0.0
    False -> 1.0
  }
  +. n.h
  *. list.fold(n.con_moi, 0.0, fn(s, m) { s +. gap(n, m.1, gia_tri(m.0)) })
  +. n.can_tro
  *. xp
}

/// Với mỗi kẻ săn còn sống, phần lượng ăn bị mất do cản trở lẫn nhau:
/// 1 − F(c)/F(c = 0) = c·x_p / (1 + h·Σβsx + c·x_p).
pub fn mat_do_can_tro(he: List(Nut), x: List(Float)) -> List(#(Nut, Float)) {
  let bang = x |> list.index_map(fn(v, i) { #(i, v) }) |> dict.from_list()
  let gia_tri = fn(j) { result.unwrap(dict.get(bang, j), 0.0) }
  list.zip(he, x)
  |> list.filter(fn(c) { { c.0 }.con_moi != [] && c.1 >. nguong })
  |> list.map(fn(c) {
    let #(n, xp) = c
    #(n, n.can_tro *. xp /. mau_so(n, xp, gia_tri))
  })
}

/// Tốc độ tăng trưởng KHI HIẾM của loài i (invasion growth rate):
/// lim (dxᵢ/dt)/xᵢ khi xᵢ → 0, các loài khác giữ nguyên. Dương nghĩa là
/// nếu bị đẩy xuống gần 0, loài đó tự hồi phục được.
pub fn tang_truong_khi_hiem(he: List(Nut), x: List(Float), i: Int) -> Float {
  let eps = 1.0e-9
  let x2 =
    list.index_map(x, fn(v, j) {
      case j == i {
        True -> eps
        False -> v
      }
    })
  let assert Ok(d) = dao_ham(he, x2) |> list.drop(i) |> list.first
  d /. eps
}

fn dao_ham(he: List(Nut), x: List(Float)) -> List(Float) {
  let bang = x |> list.index_map(fn(v, i) { #(i, v) }) |> dict.from_list()
  let gia_tri = fn(j) { result.unwrap(dict.get(bang, j), 0.0) }
  // Lượt 1: với mỗi kẻ săn p, tính lượng ăn F_pq từ từng con mồi q.
  // Thu được phần kẻ săn được lợi và tổng phần mỗi con mồi bị mất.
  let #(loi, mat) =
    list.zip(he, x)
    |> list.index_fold(#(dict.new(), dict.new()), fn(acc, c, p) {
      let #(n, xp) = c
      case n.con_moi, xp >. 0.0 {
        [], _ | _, False -> acc
        _, True -> {
          let gap = fn(beta, xq) { gap(n, beta, xq) }
          let mau = mau_so(n, xp, gia_tri)
          list.fold(n.con_moi, acc, fn(acc2, m) {
            let #(q, beta) = m
            let f = gap(beta, gia_tri(q)) *. xp /. mau
            let #(loi, mat) = acc2
            #(
              dict.upsert(loi, p, fn(cu) {
                option.unwrap(cu, 0.0) +. n.hieu_suat *. f
              }),
              dict.upsert(mat, q, fn(cu) { option.unwrap(cu, 0.0) +. f }),
            )
          })
        }
      }
    })
  // Lượt 2: dxᵢ/dt = xᵢ·(rᵢ + aᵢᵢ·xᵢ) + lợi − mất.
  list.index_map(list.zip(he, x), fn(c, i) {
    let #(n, xi) = c
    xi
    *. { n.r +. n.tu_han_che *. xi }
    +. result.unwrap(dict.get(loi, i), 0.0)
    -. result.unwrap(dict.get(mat, i), 0.0)
  })
}

fn cong(x: List(Float), k: List(Float), h: Float) -> List(Float) {
  list.map2(x, k, fn(a, b) { a +. h *. b })
}

fn buoc_rk4(he: List(Nut), x: List(Float), h: Float) -> List(Float) {
  let k1 = dao_ham(he, x)
  let k2 = dao_ham(he, cong(x, k1, h /. 2.0))
  let k3 = dao_ham(he, cong(x, k2, h /. 2.0))
  let k4 = dao_ham(he, cong(x, k3, h))
  list.zip(list.zip(x, k1), list.zip(list.zip(k2, k3), k4))
  |> list.map(fn(c) {
    let #(#(xi, a), #(#(b, c2), d)) = c
    xi +. h /. 6.0 *. { a +. 2.0 *. b +. 2.0 *. c2 +. d }
  })
}

pub fn mo_phong(
  he: List(Nut),
  x0: List(Float),
  nam: Float,
  dt: Float,
  so_mau: Int,
) -> KetQua {
  let so_buoc = float.round(nam /. dt)
  let moi_n = int.max(1, so_buoc / int.max(so_mau, 1))
  lap(he, dt, so_buoc, moi_n, 0, x0, [x0], dict.new())
}

fn lap(
  he: List(Nut),
  dt: Float,
  so_buoc: Int,
  moi_n: Int,
  i: Int,
  x: List(Float),
  acc: List(List(Float)),
  mat: Dict(Int, Float),
) -> KetQua {
  case i >= so_buoc {
    True -> KetQua(list.reverse(acc), mat)
    False -> {
      let i = i + 1
      let t = int.to_float(i) *. dt
      let x_moi = buoc_rk4(he, x, dt)
      // Cắt ngưỡng: loài vừa tụt dưới ngưỡng thì ghi lại năm và đặt về 0.
      let #(x_moi, mat) =
        list.zip(x, x_moi)
        |> list.index_fold(#([], mat), fn(st, cap, j) {
          let #(ds, m) = st
          let #(cu, moi) = cap
          case moi <. nguong {
            True if cu >. 0.0 -> #([0.0, ..ds], dict.insert(m, j, t))
            True -> #([0.0, ..ds], m)
            False -> #([moi, ..ds], m)
          }
        })
      let x_moi = list.reverse(x_moi)
      let acc = case i % moi_n == 0 {
        True -> [x_moi, ..acc]
        False -> acc
      }
      lap(he, dt, so_buoc, moi_n, i, x_moi, acc, mat)
    }
  }
}

/// Chuỗi thời gian của loài thứ `i`.
pub fn chuoi(kq: KetQua, i: Int) -> List(Float) {
  list.filter_map(kq.mau, fn(x) { list.drop(x, i) |> list.first })
}

pub fn cuoi(kq: KetQua) -> List(Float) {
  list.last(kq.mau) |> result.unwrap([])
}

/// Tổng sinh khối mỗi bậc dinh dưỡng ở trạng thái cuối: kim tự tháp sinh khối.
pub fn kim_tu_thap(he: List(Nut), x: List(Float)) -> List(#(Int, Float)) {
  list.zip(he, x)
  |> list.fold(dict.new(), fn(d, c) {
    let #(n, v) = c
    dict.upsert(d, n.bac, fn(cu) {
      case cu {
        option.Some(s) -> s +. v
        option.None -> v
      }
    })
  })
  |> dict.to_list()
  |> list.sort(fn(a, b) { int.compare(a.0, b.0) })
}
