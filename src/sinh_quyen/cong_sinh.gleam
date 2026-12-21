//// Quan hệ hỗ trợ giữa các loài: thụ phấn, phát tán hạt, nấm rễ, "nông
//// nghiệp" của mối, kiến bảo vệ cây... Lưới thức ăn chỉ cho biết ai ăn ai.
//// Ở đây ta ghi thêm ai *cần* ai.
////
//// Mỗi quan hệ ghi ảnh hưởng lên từng bên (+, 0, −) và bên đó có phụ
//// thuộc bắt buộc hay không. Từ đó xếp loại theo sách Sinh học 12:
////
//// | Loại      | Bên A | Bên B | Ví dụ                       |
//// |-----------|-------|-------|-----------------------------|
//// | Cộng sinh | +     | +     | mối – nấm mối (cả hai bắt buộc) |
//// | Hợp tác   | +     | +     | ong – sen (không bắt buộc)  |
//// | Hội sinh  | +     | 0     | cò – trâu                   |
//// | Lợi dụng  | +     | −     | lan lừa ruồi thụ phấn       |

import gleam/dict
import gleam/float
import gleam/int
import gleam/list
import gleam/order
import gleam/set.{type Set}
import gleam/string
import sinh_quyen/luoi_thuc_an.{type Luoi} as lta

/// Ảnh hưởng của quan hệ lên một bên.
pub type TacDong {
  Loi
  TrungTinh
  Hai
}

/// Cơ chế của quan hệ: hai bên trao đổi cái gì.
pub type CoChe {
  /// Động vật mang phấn hoa, đổi lấy mật hoặc phấn.
  ThuPhan
  /// Động vật ăn quả, mang hạt đi xa.
  PhatTanHat
  /// Nấm cho khoáng và nước, cây cho đường.
  NamRe
  /// Một bên "trồng" và nuôi bên kia (mối trồng nấm).
  NuoiTrong
  /// Một bên bảo vệ bên kia khỏi sâu hại hay kẻ thù.
  BaoVe
  /// Một bên được lợi khi đi cùng bên kia khi kiếm ăn.
  KiemAnCung
}

pub type QuanHe {
  QuanHe(
    a: String,
    b: String,
    co_che: CoChe,
    len_a: TacDong,
    len_b: TacDong,
    /// A không sống / sinh sản được nếu thiếu B.
    a_can_b: Bool,
    /// B không sống / sinh sản được nếu thiếu A.
    b_can_a: Bool,
    ghi: String,
  )
}

/// Bốn loại quan hệ hỗ trợ theo sách Sinh học 12.
pub type Kieu {
  CongSinh
  HopTac
  HoiSinh
  LoiDung
}

pub fn kieu(q: QuanHe) -> Kieu {
  case q.len_a, q.len_b {
    Loi, Loi ->
      case q.a_can_b && q.b_can_a {
        True -> CongSinh
        False -> HopTac
      }
    Hai, _ | _, Hai -> LoiDung
    _, _ -> HoiSinh
  }
}

pub fn kieu_sang_chuoi(k: Kieu) -> String {
  case k {
    CongSinh -> "Cộng sinh (+/+, cả hai bắt buộc)"
    HopTac -> "Hợp tác (+/+, không bắt buộc cả hai)"
    HoiSinh -> "Hội sinh (+/0)"
    LoiDung -> "Lợi dụng (+/−)"
  }
}

pub fn co_che_sang_chuoi(c: CoChe) -> String {
  case c {
    ThuPhan -> "thụ phấn"
    PhatTanHat -> "phát tán hạt"
    NamRe -> "nấm rễ"
    NuoiTrong -> "nuôi trồng"
    BaoVe -> "bảo vệ"
    KiemAnCung -> "kiếm ăn cùng"
  }
}

pub fn dau(t: TacDong) -> String {
  case t {
    Loi -> "+"
    TrungTinh -> "0"
    Hai -> "−"
  }
}

pub fn cac_kieu() -> List(Kieu) {
  [CongSinh, HopTac, HoiSinh, LoiDung]
}

/// Một đối tác của `ma`, nhìn từ phía `ma`.
pub type DoiTac {
  DoiTac(
    quan_he: QuanHe,
    ma: String,
    /// Ảnh hưởng mà `ma` (bên đang xét) nhận được.
    nhan: TacDong,
    /// `ma` phụ thuộc bắt buộc vào đối tác.
    can: Bool,
    /// Đối tác phụ thuộc bắt buộc vào `ma`.
    duoc_can: Bool,
  )
}

pub fn doi_tac(qs: List(QuanHe), ma: String) -> List(DoiTac) {
  list.filter_map(qs, fn(q) {
    case q.a == ma, q.b == ma {
      True, _ -> Ok(DoiTac(q, q.b, q.len_a, q.a_can_b, q.b_can_a))
      _, True -> Ok(DoiTac(q, q.a, q.len_b, q.b_can_a, q.a_can_b))
      _, _ -> Error(Nil)
    }
  })
}

// ── Tuyệt chủng đồng hành (co-extinction) ───────────────────────────

pub type LyDo {
  /// Mất toàn bộ nguồn thức ăn.
  HetThucAn
  /// Mất mọi đối tác bắt buộc theo một cơ chế (vd. mọi loài thụ phấn).
  MatDoiTac(co_che: CoChe, doi_tac: List(String))
}

/// Tuyệt chủng dây chuyền qua CẢ quan hệ ăn lẫn quan hệ hỗ trợ bắt buộc.
///
/// Một loài mất khi:
/// - nó có ghi thức ăn và mọi nguồn thức ăn đều đã mất, hoặc
/// - với một cơ chế nào đó, nó phụ thuộc bắt buộc và mọi đối tác theo cơ
///   chế đó đều đã mất. Cây sung cần ong sung để thụ phấn: mất ong sung
///   thì sung không ra hạt, quần thể già dần rồi mất.
///
/// Lặp tới khi không thêm loài nào. Trả về theo thứ tự biến mất.
pub fn tuyet_chung_toan_dien(
  luoi: Luoi,
  qs: List(QuanHe),
  ma: String,
) -> List(#(String, LyDo)) {
  lan(luoi, qs, set.from_list([ma]), [])
  |> list.reverse()
}

fn lan(
  luoi: Luoi,
  qs: List(QuanHe),
  da_mat: Set(String),
  kq: List(#(String, LyDo)),
) -> List(#(String, LyDo)) {
  let dot =
    luoi
    |> dict.values()
    |> list.filter(fn(l) { !set.contains(da_mat, l.ma) })
    |> list.filter_map(fn(l) {
      case
        l.thuc_an != [] && list.all(l.thuc_an, set.contains(da_mat, _)),
        mat_doi_tac(qs, l.ma, da_mat)
      {
        True, _ -> Ok(#(l.ma, HetThucAn))
        False, Ok(ly_do) -> Ok(#(l.ma, ly_do))
        False, Error(Nil) -> Error(Nil)
      }
    })
    |> list.sort(fn(x, y) { string.compare(x.0, y.0) })
  case dot {
    [] -> kq
    _ ->
      lan(
        luoi,
        qs,
        list.fold(dot, da_mat, fn(s, x) { set.insert(s, x.0) }),
        list.append(list.reverse(dot), kq),
      )
  }
}

fn mat_doi_tac(
  qs: List(QuanHe),
  ma: String,
  da_mat: Set(String),
) -> Result(LyDo, Nil) {
  let bat_buoc = doi_tac(qs, ma) |> list.filter(fn(d) { d.can })
  bat_buoc
  |> list.map(fn(d) { d.quan_he.co_che })
  |> list.unique()
  |> list.find_map(fn(c) {
    let cung = bat_buoc |> list.filter(fn(d) { d.quan_he.co_che == c })
    case list.all(cung, fn(d) { set.contains(da_mat, d.ma) }) {
      True -> Ok(MatDoiTac(c, list.map(cung, fn(d) { d.ma })))
      False -> Error(Nil)
    }
  })
}

/// Xếp hạng loài then chốt khi tính cả quan hệ hỗ trợ bắt buộc:
/// #(mã, số loài kéo theo khi tính cộng sinh, số loài kéo theo chỉ qua
/// lưới thức ăn).
pub fn then_chot(luoi: Luoi, qs: List(QuanHe)) -> List(#(String, Int, Int)) {
  luoi
  |> dict.keys()
  |> list.map(fn(ma) {
    #(
      ma,
      list.length(tuyet_chung_toan_dien(luoi, qs, ma)),
      list.length(lta.tuyet_chung_day_chuyen(luoi, ma)),
    )
  })
  |> list.sort(fn(x, y) {
    int.compare(y.1, x.1)
    |> order.break_tie(int.compare(y.1 - y.2, x.1 - x.2))
    |> order.break_tie(string.compare(x.0, y.0))
  })
}

// ── Mạng thụ phấn ────────────────────────────────────────────────────

/// Mạng hai phía: hàng là cây, cột là loài thụ phấn.
pub type Mang {
  Mang(cay: List(String), con: List(String), lien_ket: Set(#(String, String)))
}

/// Dựng mạng thụ phấn. Quy ước: bên `a` là loài thụ phấn, `b` là cây.
pub fn mang_thu_phan(qs: List(QuanHe)) -> Mang {
  let tp = list.filter(qs, fn(q) { q.co_che == ThuPhan })
  let lk = tp |> list.map(fn(q) { #(q.b, q.a) }) |> set.from_list()
  let theo_bac = fn(ds: List(String), bac: fn(String) -> Int) {
    ds
    |> list.unique()
    |> list.sort(fn(x, y) {
      int.compare(bac(y), bac(x)) |> order.break_tie(string.compare(x, y))
    })
  }
  let cay = list.map(tp, fn(q) { q.b })
  let con = list.map(tp, fn(q) { q.a })
  let bac_cay = fn(c) { list.count(tp, fn(q) { q.b == c }) }
  let bac_con = fn(c) { list.count(tp, fn(q) { q.a == c }) }
  Mang(theo_bac(cay, bac_cay), theo_bac(con, bac_con), lk)
}

pub fn co_lien_ket(m: Mang, cay: String, con: String) -> Bool {
  set.contains(m.lien_ket, #(cay, con))
}

/// Độ kết nối C = L / (số cây × số loài thụ phấn).
pub fn do_ket_noi(m: Mang) -> Float {
  let o = list.length(m.cay) * list.length(m.con)
  case o {
    0 -> 0.0
    _ -> int.to_float(set.size(m.lien_ket)) /. int.to_float(o)
  }
}

/// Độ lồng NODF (Almeida-Neto và cộng sự, 2008), thang 0–100.
///
/// Mạng lồng nhau (nested): loài chuyên hóa chỉ dùng những đối tác mà loài
/// đa năng cũng dùng. Với mỗi cặp hàng (i, j) có bậc i > bậc j, điểm là tỉ
/// lệ liên kết của j trùng với i; bậc bằng nhau thì điểm 0. NODF là trung
/// bình trên mọi cặp hàng và mọi cặp cột.
pub fn nodf(m: Mang) -> Float {
  let hang = list.map(m.cay, fn(c) { tap(m, c, m.con, fn(x, y) { #(x, y) }) })
  let cot = list.map(m.con, fn(c) { tap(m, c, m.cay, fn(x, y) { #(y, x) }) })
  let cap = list.append(cap_diem(hang), cap_diem(cot))
  case cap {
    [] -> 0.0
    _ -> 100.0 *. float.sum(cap) /. int.to_float(list.length(cap))
  }
}

fn tap(
  m: Mang,
  goc: String,
  ben_kia: List(String),
  khoa: fn(String, String) -> #(String, String),
) -> Set(String) {
  ben_kia
  |> list.filter(fn(k) { set.contains(m.lien_ket, khoa(goc, k)) })
  |> set.from_list()
}

fn cap_diem(ds: List(Set(String))) -> List(Float) {
  list.combination_pairs(ds)
  |> list.map(fn(cap) {
    let #(a, b) = cap
    let #(lon, nho) = case set.size(a) >= set.size(b) {
      True -> #(a, b)
      False -> #(b, a)
    }
    case set.size(lon) == set.size(nho) || set.size(nho) == 0 {
      True -> 0.0
      False ->
        int.to_float(set.size(set.intersection(lon, nho)))
        /. int.to_float(set.size(nho))
    }
  })
}

/// Đường cong sức chịu đựng (Memmott và cộng sự, 2004): xóa dần loài thụ
/// phấn theo `thu_tu`, sau mỗi lần xóa đếm số cây không còn loài thụ phấn
/// nào. Trả về danh sách #(loài vừa xóa, số cây mất hết thụ phấn).
pub fn suc_chiu_dung(m: Mang, thu_tu: List(String)) -> List(#(String, Int)) {
  thu_tu
  |> list.scan(#("", set.new()), fn(acc, con) { #(con, set.insert(acc.1, con)) })
  |> list.map(fn(x) {
    let #(con, da_xoa) = x
    let mo_coi =
      list.count(m.cay, fn(c) {
        list.all(m.con, fn(p) {
          !co_lien_ket(m, c, p) || set.contains(da_xoa, p)
        })
      })
    #(con, mo_coi)
  })
}
