//// Lotka–Volterra tổng quát (GLV) cho cả lưới thức ăn:
////
////     dxᵢ/dt = xᵢ · (rᵢ + Σⱼ aᵢⱼ · xⱼ)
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
    /// (chỉ số j, hệ số aᵢⱼ), gồm cả aᵢᵢ.
    tuong_tac: List(#(Int, Float)),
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
    let i = idx(ma)
    let e = list.key_find(khai_thac, ma) |> result.unwrap(0.0)
    let #(r, tu_han_che) = case l.che_do_an {
      TuDuong -> #(ch.r_thuc_vat, 0.0 -. ch.r_thuc_vat /. ch.k_thuc_vat)
      _ -> {
        let he_so = mu(ch.giam_chet_theo_bac, bac(luoi, ma) - 2)
        #(0.0 -. ch.chet *. he_so, 0.0 -. ch.canh_tranh)
      }
    }
    // i ăn các con mồi: được +ε·β/n từ mỗi con mồi.
    let moi = l.thuc_an
    let n_moi = int.to_float(int.max(list.length(moi), 1))
    let duoc_an =
      list.map(moi, fn(q) { #(idx(q), ch.hieu_suat *. ch.san /. n_moi) })
    // i bị các loài khác ăn: mất β/n_p cho mỗi kẻ săn p.
    let bi_an =
      lta.ke_an(luoi, ma)
      |> list.map(fn(p) {
        let n_p = int.to_float(int.max(list.length(lta.con_moi(luoi, p)), 1))
        #(idx(p), 0.0 -. ch.san /. n_p)
      })
    Nut(
      ma:,
      r: r -. e,
      tuong_tac: [#(i, tu_han_che), ..list.append(duoc_an, bi_an)],
      bac: bac(luoi, ma),
    )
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

fn dao_ham(he: List(Nut), x: List(Float)) -> List(Float) {
  let bang = x |> list.index_map(fn(v, i) { #(i, v) }) |> dict.from_list()
  list.map2(he, x, fn(n, xi) {
    let tong =
      list.fold(n.tuong_tac, n.r, fn(acc, c) {
        let #(j, a) = c
        acc +. a *. result.unwrap(dict.get(bang, j), 0.0)
      })
    xi *. tong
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
