//// Bảo tồn: thống kê Sách Đỏ, phân tích mối đe dọa, và xếp hạng ưu tiên
//// theo tinh thần chỉ số EDGE của Hội Động vật học London (ZSL).

import gleam/float
import gleam/int
import gleam/list
import gleam/option
import gleam/order
import gleam/string
import sinh_quyen/loai.{type Loai, type MoiDeDoa, type TinhTrang}

pub type ThongKe {
  ThongKe(
    tong: Int,
    dong_vat: Int,
    thuc_vat: Int,
    nam: Int,
    bi_de_doa: Int,
    dac_huu: Int,
    tuyet_chung_vn: Int,
    theo_tinh_trang: List(#(TinhTrang, Int)),
  )
}

/// Thống kê trên các loài ĐANG SỐNG (loài tiền sử bị loại).
pub fn thong_ke(tat_ca: List(Loai)) -> ThongKe {
  let ds = list.filter(tat_ca, loai.dang_song)
  let dem = fn(pred) { list.count(ds, pred) }
  let cac_muc = [
    loai.CucKyNguyCap,
    loai.NguyCap,
    loai.SapNguyCap,
    loai.GanBiDeDoa,
    loai.ItQuanTam,
    loai.ThieuDuLieu,
    loai.ChuaXacMinh,
  ]
  ThongKe(
    tong: list.length(ds),
    dong_vat: dem(fn(l) { l.phan_loai.gioi == loai.DongVat }),
    thuc_vat: dem(fn(l) { l.phan_loai.gioi == loai.ThucVat }),
    nam: dem(fn(l) { l.phan_loai.gioi == loai.Nam }),
    bi_de_doa: dem(fn(l) { loai.bi_de_doa(l.tinh_trang) }),
    dac_huu: dem(fn(l) { l.dac_huu_vn }),
    tuyet_chung_vn: dem(fn(l) { option.is_some(l.tuyet_chung_vn) }),
    theo_tinh_trang: list.map(cac_muc, fn(t) {
      #(t, dem(fn(l) { l.tinh_trang == t }))
    }),
  )
}

/// Các loài đang sống bị đe dọa (CR/EN/VU), nguy nhất lên trước.
pub fn danh_sach_do(ds: List(Loai)) -> List(Loai) {
  ds
  |> list.filter(fn(l) { loai.dang_song(l) && loai.bi_de_doa(l.tinh_trang) })
  |> list.sort(fn(a, b) {
    int.compare(loai.muc_de_doa(b.tinh_trang), loai.muc_de_doa(a.tinh_trang))
  })
}

/// Lọc theo một mức Sách Đỏ cụ thể ("cr", "en", "vu", "ex"...).
pub fn theo_muc(ds: List(Loai), ma: String) -> List(Loai) {
  let ma = string.uppercase(ma)
  list.filter(ds, fn(l) { loai.tinh_trang_ma(l.tinh_trang) == ma })
}

pub fn bieu_do(tk: ThongKe) -> String {
  tk.theo_tinh_trang
  |> list.filter(fn(c) { c.1 > 0 })
  |> list.map(fn(c) {
    let #(t, n) = c
    string.pad_end(loai.tinh_trang_sang_chuoi(t), 24, " ")
    <> " "
    <> string.repeat("■", n)
    <> " "
    <> int.to_string(n)
  })
  |> string.join("\n")
}

// ── Mối đe dọa ────────────────────────────────────────────────────────

/// Với mỗi mối đe dọa: các loài đang sống chịu ảnh hưởng, nhiều nhất trước.
pub fn phan_tich_de_doa(ds: List(Loai)) -> List(#(MoiDeDoa, List(Loai))) {
  let song = list.filter(ds, loai.dang_song)
  loai.tat_ca_moi_de_doa
  |> list.map(fn(m) {
    #(m, list.filter(song, fn(l) { list.contains(l.moi_de_doa, m) }))
  })
  |> list.filter(fn(c) { c.1 != [] })
  |> list.sort(fn(a, b) { int.compare(list.length(b.1), list.length(a.1)) })
}

// ── EDGE: Evolutionarily Distinct & Globally Endangered ───────────────

pub type Edge {
  Edge(loai: Loai, ed: Float, ge: Int, diem: Float)
}

/// Mức "khác biệt tiến hóa" (ED), giản lược.
///
/// EDGE thật tính ED từ chiều dài nhánh trên cây phát sinh chủng loại.
/// Ở đây ta xấp xỉ: với mỗi bậc Lớp, Bộ, Họ, Chi, cộng 1/n, trong đó n là số
/// loài đang sống trong dữ liệu cùng chung bậc đó. Loài "cô độc" (vd. tê tê
/// là đại diện duy nhất của bộ Pholidota) nhận điểm cao.
pub fn ed(l: Loai, ds: List(Loai)) -> Float {
  let song = list.filter(ds, loai.dang_song)
  let p = l.phan_loai
  let cac_bac = [
    fn(x: Loai) { x.phan_loai.lop == p.lop },
    fn(x: Loai) { x.phan_loai.bo == p.bo },
    fn(x: Loai) { x.phan_loai.ho == p.ho },
    fn(x: Loai) { x.phan_loai.chi == p.chi },
  ]
  list.fold(cac_bac, 0.0, fn(tong, cung_bac) {
    let n =
      list.count(song, fn(x) { x.phan_loai.gioi == p.gioi && cung_bac(x) })
    tong +. 1.0 /. int.to_float(int.max(n, 1))
  })
}

const ln2 = 0.6931471805599453

/// Công thức EDGE (Isaac và cộng sự, 2007): EDGE = ln(1 + ED) + GE · ln 2.
/// Chỉ xếp hạng được các loài có tình trạng IUCN rõ ràng.
pub fn xep_hang_edge(ds: List(Loai)) -> List(Edge) {
  ds
  |> list.filter(loai.dang_song)
  |> list.filter_map(fn(l) {
    case loai.muc_ge(l.tinh_trang) {
      Error(Nil) -> Error(Nil)
      Ok(ge) -> {
        let e = ed(l, ds)
        let assert Ok(ln) = float.logarithm(1.0 +. e)
        Ok(Edge(loai: l, ed: e, ge:, diem: ln +. int.to_float(ge) *. ln2))
      }
    }
  })
  |> list.sort(fn(a, b) {
    float.compare(b.diem, a.diem)
    |> order.break_tie(string.compare(a.loai.ma, b.loai.ma))
  })
}
