//// Phân loại học: dựng cây sự sống và tìm tổ tiên chung gần nhất.

import gleam/list
import gleam/string
import sinh_quyen/loai.{type Loai}

/// Một nút trong cây phân loại. Kiểu đệ quy: một nút chứa các nút con.
pub type Nut {
  Nut(ten: String, con: List(Nut))
}

/// Kết quả so sánh họ hàng giữa hai loài.
pub type HoHang {
  /// Hai mã trỏ tới cùng một loài.
  CungLoai
  /// Hai loài cùng chung tới bậc `bac` (vd "Họ"), với taxon `taxon`.
  ChungBac(bac: String, taxon: String, do_sau: Int)
  /// Khác giới: tổ tiên chung nằm ở gốc cây sự sống (Eukaryota).
  KhacGioi
}

/// Dựng rừng phân loại từ danh sách loài, bằng cách nhóm các dòng dõi
/// theo phần tử đầu tiên rồi đệ quy với phần còn lại.
pub fn dung_cay(ds: List(Loai)) -> List(Nut) {
  ds
  |> list.map(fn(l) {
    // Lá của cây: tên khoa học + tên tiếng Việt cho dễ đọc.
    let dong = loai.dong_doi(l)
    let dau_thap = case loai.dang_song(l) {
      True -> ""
      // Quy ước của cổ sinh vật học: † đánh dấu taxon đã tuyệt chủng.
      False -> "† "
    }
    let la = dau_thap <> loai.ten_khoa_hoc(l) <> " · " <> l.ten
    list.append(list.take(dong, 6), [la])
  })
  |> nhom()
}

fn nhom(dong_dois: List(List(String))) -> List(Nut) {
  dong_dois
  |> list.filter_map(fn(d) {
    case d {
      [dau, ..duoi] -> Ok(#(dau, duoi))
      [] -> Error(Nil)
    }
  })
  |> nhom_giu_thu_tu()
  |> list.map(fn(cap) {
    let #(ten, cac_duoi) = cap
    Nut(ten:, con: nhom(cac_duoi))
  })
}

/// Giống `list.group` nhưng giữ thứ tự xuất hiện đầu tiên, để cây ổn định.
fn nhom_giu_thu_tu(
  cap: List(#(String, List(String))),
) -> List(#(String, List(List(String)))) {
  list.fold(cap, [], fn(acc, c) {
    let #(khoa, gia_tri) = c
    case list.key_find(acc, khoa) {
      Ok(cu) -> list.key_set(acc, khoa, list.append(cu, [gia_tri]))
      Error(Nil) -> list.append(acc, [#(khoa, [gia_tri])])
    }
  })
}

/// Vẽ cây dạng ASCII, kiểu lệnh `tree` của Unix.
pub fn ve(rung: List(Nut)) -> String {
  rung
  |> list.flat_map(fn(goc) { [goc.ten, ..ve_con(goc.con, "")] })
  |> string.join("\n")
}

fn ve_con(con: List(Nut), tien_to: String) -> List(String) {
  let n = list.length(con)
  con
  |> list.index_map(fn(nut, i) {
    let cuoi = i == n - 1
    let nhanh = case cuoi {
      True -> "└── "
      False -> "├── "
    }
    let tiep = case cuoi {
      True -> "    "
      False -> "│   "
    }
    [tien_to <> nhanh <> nut.ten, ..ve_con(nut.con, tien_to <> tiep)]
  })
  |> list.flatten()
}

/// So sánh dòng dõi hai loài, tìm bậc sâu nhất mà hai bên còn giống nhau.
pub fn ho_hang(a: Loai, b: Loai) -> HoHang {
  let chung =
    list.zip(loai.dong_doi(a), loai.dong_doi(b))
    |> list.take_while(fn(cap) { cap.0 == cap.1 })
  case list.length(chung) {
    0 -> KhacGioi
    7 -> CungLoai
    n -> {
      let assert Ok(#(taxon, _)) = list.last(chung)
      let assert Ok(bac) = list.first(list.drop(loai.ten_bac, n - 1))
      ChungBac(bac:, taxon:, do_sau: n)
    }
  }
}

/// Mô tả mối quan hệ họ hàng bằng lời.
pub fn mo_ta_ho_hang(a: Loai, b: Loai) -> String {
  case ho_hang(a, b) {
    CungLoai -> a.ten <> " và " <> b.ten <> " là cùng một loài."
    KhacGioi ->
      a.ten
      <> " và "
      <> b.ten
      <> " khác giới. Tổ tiên chung của chúng là một sinh vật nhân thực đơn bào sống hơn 1,5 tỷ năm trước."
    ChungBac(bac:, taxon:, do_sau:) ->
      a.ten
      <> " và "
      <> b.ten
      <> " cùng "
      <> string.lowercase(bac)
      <> " "
      <> taxon
      <> ". Độ gần gũi: "
      <> string.repeat("█", do_sau)
      <> string.repeat("░", 7 - do_sau)
      <> " ("
      <> string.inspect(do_sau)
      <> "/7 bậc chung)"
  }
}
