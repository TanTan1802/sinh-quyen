//// Bảo tồn: thống kê Sách Đỏ, phân tích mối đe dọa, và xếp hạng ưu tiên
//// theo tinh thần chỉ số EDGE của Hội Động vật học London (ZSL).

import gleam/float
import gleam/int
import gleam/list
import gleam/option
import gleam/order
import gleam/string
import sinh_quyen/du_lieu/bao_ve_vn.{type BaoVe, type MucBaoVe}
import sinh_quyen/du_lieu/ed_cay.{type EdLoai, type NguonCay}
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

/// Mức "khác biệt tiến hóa" (ED), giản lược: không có đơn vị, chỉ dùng khi
/// loài chưa có trên cây phát sinh nào (xem `xep_hang_edge_that`).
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

// ── EDGE với ED thật từ cây phát sinh có định tuổi ───────────────────

pub type EdgeThat {
  EdgeThat(loai: Loai, ed: EdLoai, nguon: NguonCay, ge: Int, diem: Float)
}

fn nguon_cua(ma: String) -> Result(NguonCay, Nil) {
  list.find(ed_cay.nguon(), fn(n) { n.ma == ma })
}

/// ED thật (trung vị, triệu năm) của một loài, nếu loài có trên cây.
pub fn ed_that(l: Loai) -> Result(EdLoai, Nil) {
  list.find(ed_cay.tat_ca(), fn(e) { e.ma_loai == l.ma })
}

/// EDGE = ln(1 + ED) + GE · ln 2 (Isaac và cộng sự 2007), ED là trung vị
/// qua các cây hậu nghiệm, tính bằng triệu năm. Chỉ loài vừa có ED thật vừa
/// có mức IUCN rõ ràng.
pub fn xep_hang_edge_that(ds: List(Loai)) -> List(EdgeThat) {
  ds
  |> list.filter(loai.dang_song)
  |> list.filter_map(fn(l) {
    case loai.muc_ge(l.tinh_trang), ed_that(l) {
      Ok(ge), Ok(e) -> {
        let assert Ok(n) = nguon_cua(e.nguon)
        let assert Ok(ln) = float.logarithm(1.0 +. e.trung_vi)
        Ok(EdgeThat(l, e, n, ge, ln +. int.to_float(ge) *. ln2))
      }
      _, _ -> Error(Nil)
    }
  })
  |> list.sort(fn(a, b) {
    float.compare(b.diem, a.diem)
    |> order.break_tie(string.compare(a.loai.ma, b.loai.ma))
  })
}

/// Loài đang sống chưa vào được bảng EDGE thật, kèm lý do.
pub fn ngoai_bang_edge(ds: List(Loai)) -> List(#(Loai, String)) {
  ds
  |> list.filter(loai.dang_song)
  |> list.filter_map(fn(l) {
    case ed_that(l), loai.muc_ge(l.tinh_trang) {
      Ok(_), Ok(_) -> Error(Nil)
      Ok(_), Error(Nil) ->
        Ok(#(
          l,
          "có ED nhưng IUCN chưa đánh giá hoặc thiếu dữ liệu (không có GE)",
        ))
      Error(Nil), _ ->
        case list.find(ed_cay.khong_co(), fn(x) { x.0 == l.ma }) {
          Ok(#(_, ly_do)) -> Ok(#(l, ly_do))
          Error(Nil) -> Ok(#(l, "chưa có trên cây"))
        }
    }
  })
}

/// Hệ số tương quan hạng Spearman (thứ hạng trung bình cho giá trị bằng nhau).
pub fn spearman(cap: List(#(Float, Float))) -> Float {
  let hang = fn(xs: List(Float)) {
    let sap = list.sort(xs, float.compare)
    list.map(xs, fn(x) {
      let nho = list.count(sap, fn(v) { v <. x })
      let bang = list.count(sap, fn(v) { v == x })
      int.to_float(nho) +. { int.to_float(bang) +. 1.0 } /. 2.0
    })
  }
  let a = hang(list.map(cap, fn(c) { c.0 }))
  let b = hang(list.map(cap, fn(c) { c.1 }))
  let n = int.to_float(list.length(cap))
  let tb = fn(x: List(Float)) { float.sum(x) /. n }
  let ma = tb(a)
  let mb = tb(b)
  let cov = float.sum(list.map2(a, b, fn(x, y) { { x -. ma } *. { y -. mb } }))
  let va = float.sum(list.map(a, fn(x) { { x -. ma } *. { x -. ma } }))
  let vb = float.sum(list.map(b, fn(y) { { y -. mb } *. { y -. mb } }))
  case va *. vb >. 0.0 {
    True -> {
      let assert Ok(c) = float.square_root(va *. vb)
      cov /. c
    }
    False -> 0.0
  }
}

// ── Bảo vệ theo pháp luật Việt Nam (Thông tư 85/2025/TT-BNNMT, Phụ lục I) ──

/// Mục của loài trong Phụ lục I, nếu có tên.
pub fn bao_ve_vn(l: Loai) -> Result(BaoVe, Nil) {
  list.find(bao_ve_vn.tat_ca(), fn(b) { b.ma_loai == l.ma })
}

/// Nhóm chặt nhất của loài (1 = Nhóm I), khi loài có nhiều mục.
pub fn nhom_bao_ve(b: BaoVe) -> Int {
  list.fold(b.muc, 3, fn(n, m) { int.min(n, m.nhom) })
}

pub fn la_ma(n: Int) -> String {
  case n {
    1 -> "I"
    _ -> "II"
  }
}

/// Ví dụ "Nhóm I · ưu tiên bảo vệ · IA (từ rừng tự nhiên)".
pub fn mo_ta_muc(m: MucBaoVe) -> String {
  let phan =
    ["Nhóm " <> la_ma(m.nhom)]
    |> list.append(case m.uu_tien {
      True -> ["ưu tiên bảo vệ"]
      False -> []
    })
    |> list.append(case m.rung {
      "" -> []
      r -> [r]
    })
    |> string.join(" · ")
  case m.dieu_kien {
    "" -> phan
    d -> phan <> " (" <> d <> ")"
  }
}

/// Các mục của các loài trong `ds`, xếp theo nhóm, phần (động vật trước), số thứ tự.
pub fn muc_bao_ve(ds: List(Loai)) -> List(#(Loai, MucBaoVe)) {
  ds
  |> list.flat_map(fn(l) {
    case bao_ve_vn(l) {
      Ok(b) -> list.map(b.muc, fn(m) { #(l, m) })
      Error(Nil) -> []
    }
  })
  |> list.sort(fn(a, b) {
    let #(_, x) = a
    let #(_, y) = b
    int.compare(x.nhom, y.nhom)
    |> order.break_tie(string.compare(x.phan, y.phan) |> order.negate)
    |> order.break_tie(int.compare(x.tt, y.tt))
  })
}
