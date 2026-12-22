//// Đố vui trắc nghiệm sinh từ dữ liệu: lớp, mức IUCN, đặc hữu, chuỗi thức
//// ăn, kỷ địa chất. Cùng hạt giống cho cùng bộ đề, nên in ra được phiếu
//// câu hỏi cố định (để học nhóm, ra đề kiểm tra) và kiểm thử được.

import gleam/float
import gleam/int
import gleam/list
import gleam/result
import gleam/string
import sinh_quyen/dia_chat
import sinh_quyen/loai.{type Loai, ChuaXacMinh}
import sinh_quyen/ngau_so.{type Hat}

pub type Cau {
  /// `dung` là vị trí (từ 0) của đáp án đúng trong `chon`.
  Cau(hoi: String, chon: List(String), dung: Int, giai: String)
}

/// Bộ đề `so` câu, xoay vòng năm dạng câu hỏi.
pub fn tao_de(ds: List(Loai), hat: Int, so: Int) -> List(Cau) {
  let #(cau, _) =
    int.range(0, int.max(so, 1), #([], ngau_so.tao(hat)), fn(acc, i) {
      let #(cs, h) = acc
      // Một dạng không tạo được câu (thiếu dữ liệu) thì thử dạng kế tiếp.
      let #(c, h) = thu_dang(ds, i, 0, h)
      case c {
        Ok(c) -> #([c, ..cs], h)
        Error(_) -> #(cs, h)
      }
    })
  list.reverse(cau)
}

fn thu_dang(ds, i, lan, h) -> #(Result(Cau, Nil), Hat) {
  let #(c, h) = case { i + lan } % 5 {
    0 -> cau_lop(ds, h)
    1 -> cau_dac_huu(ds, h)
    2 -> cau_iucn(ds, h)
    3 -> cau_thuc_an(ds, h)
    _ -> cau_ky(ds, h)
  }
  case c, lan < 4 {
    Error(_), True -> thu_dang(ds, i, lan + 1, h)
    _, _ -> #(c, h)
  }
}

/// In bộ đề thành phiếu: câu hỏi A–D rồi đáp án và lời giải ở cuối.
pub fn ve(de: List(Cau), hat: Int) -> String {
  let chu = ["A", "B", "C", "D"]
  let cau =
    list.index_map(de, fn(c, i) {
      let dong =
        list.zip(chu, c.chon)
        |> list.map(fn(p) { "     " <> p.0 <> ". " <> p.1 })
      string.join([int.to_string(i + 1) <> ". " <> c.hoi, ..dong], "\n")
    })
  let dap_an =
    list.index_map(de, fn(c, i) {
      let ch = list.drop(chu, c.dung) |> list.first |> result.unwrap("?")
      "  " <> int.to_string(i + 1) <> "-" <> ch <> "  " <> c.giai
    })
  string.join(
    [
      "🎯 ĐỐ VUI SINH QUYỂN · bộ đề số " <> int.to_string(hat),
      "",
      string.join(cau, "\n\n"),
      "",
      "── ĐÁP ÁN ──",
      string.join(dap_an, "\n"),
      "",
      "Bộ đề khác: gleam run -- do-vui " <> int.to_string(hat + 1),
    ],
    "\n",
  )
}

// ── Năm dạng câu hỏi ──

fn cau_lop(ds: List(Loai), h: Hat) -> #(Result(Cau, Nil), Hat) {
  let #(l, h) = chon_mot(ds, h)
  use l <- tiep(l, h)
  // Lựa chọn sai lấy trong cùng giới để không đoán được ngay.
  let lop =
    list.filter(ds, fn(x) { x.phan_loai.gioi == l.phan_loai.gioi })
    |> list.map(fn(x) { x.phan_loai.lop })
    |> list.unique
  let dung = l.phan_loai.lop
  lap(
    "'" <> l.ten <> "' (" <> loai.ten_khoa_hoc(l) <> ") thuộc lớp nào?",
    dung,
    list.filter(lop, fn(x) { x != dung }),
    l.ten <> " thuộc lớp " <> dung <> ", họ " <> l.phan_loai.ho <> ".",
    h,
  )
}

fn cau_dac_huu(ds: List(Loai), h: Hat) -> #(Result(Cau, Nil), Hat) {
  let song = list.filter(ds, loai.dang_song)
  let #(l, h) = chon_mot(list.filter(song, fn(x) { x.dac_huu_vn }), h)
  use l <- tiep(l, h)
  lap(
    "Loài nào sau đây là đặc hữu Việt Nam (không sống tự nhiên ở nơi khác)?",
    l.ten,
    list.filter(song, fn(x) { !x.dac_huu_vn }) |> list.map(fn(x) { x.ten }),
    l.ten <> " chỉ có ở Việt Nam.",
    h,
  )
}

fn cau_iucn(ds: List(Loai), h: Hat) -> #(Result(Cau, Nil), Hat) {
  let co_muc =
    list.filter(ds, fn(x) { loai.dang_song(x) && x.tinh_trang != ChuaXacMinh })
  let #(l, h) = chon_mot(co_muc, h)
  use l <- tiep(l, h)
  let muc = fn(x: Loai) { loai.tinh_trang_sang_chuoi(x.tinh_trang) }
  let dung = muc(l)
  lap(
    "Sách Đỏ IUCN xếp '" <> l.ten <> "' ở mức nào?",
    dung,
    list.map(co_muc, muc) |> list.unique |> list.filter(fn(x) { x != dung }),
    l.ten <> ": " <> dung <> ".",
    h,
  )
}

fn cau_thuc_an(ds: List(Loai), h: Hat) -> #(Result(Cau, Nil), Hat) {
  let ten_cua = fn(ma) {
    list.find(ds, fn(x) { x.ma == ma })
    |> result.map(fn(x) { x.ten })
  }
  let #(ke_an, h) =
    chon_mot(
      list.filter(ds, fn(x) {
        list.any(x.thuc_an, fn(m) { result.is_ok(ten_cua(m)) })
      }),
      h,
    )
  use ke_an <- tiep(ke_an, h)
  let #(moi, h) = chon_mot(ke_an.thuc_an |> list.filter_map(ten_cua), h)
  use moi <- tiep(moi, h)
  // Lựa chọn sai: loài cũng ăn loài khác, nhưng không ăn con mồi này.
  let khong_an =
    list.filter(ds, fn(x) {
      x.thuc_an != []
      && !list.any(x.thuc_an, fn(m) { ten_cua(m) == Ok(moi) })
      && x.ten != moi
    })
  lap(
    "Loài nào trong dự án ăn '" <> moi <> "'?",
    ke_an.ten,
    list.map(khong_an, fn(x) { x.ten }),
    ke_an.ten <> " ăn " <> moi <> " (xem: gleam run -- xem " <> ke_an.ma <> ").",
    h,
  )
}

fn cau_ky(ds: List(Loai), h: Hat) -> #(Result(Cau, Nil), Hat) {
  let co_ky =
    list.filter_map(ds, fn(x) {
      case loai.dang_song(x) {
        True -> Error(Nil)
        False -> {
          let #(tu, _) = dia_chat.khoang(x)
          dia_chat.cac_ky()
          |> list.find(fn(k) { tu <=. k.bat_dau && tu >. k.ket_thuc })
          |> result.map(fn(k) { #(x, k) })
        }
      }
    })
  let #(p, h) = chon_mot(co_ky, h)
  use #(l, k) <- tiep(p, h)
  lap(
    "'" <> l.ten <> "' xuất hiện vào kỷ nào?",
    k.ten,
    dia_chat.cac_ky()
      |> list.map(fn(x) { x.ten })
      |> list.filter(fn(x) { x != k.ten }),
    l.ten
      <> ": từ khoảng "
      <> dia_chat.dinh_dang(dia_chat.khoang(l).0)
      <> " triệu năm trước, kỷ "
      <> k.ten
      <> ".",
    h,
  )
}

// ── Tiện ích ──

fn tiep(
  r: Result(a, Nil),
  h: Hat,
  f: fn(a) -> #(Result(Cau, Nil), Hat),
) -> #(Result(Cau, Nil), Hat) {
  case r {
    Ok(x) -> f(x)
    Error(_) -> #(Error(Nil), h)
  }
}

/// Ghép đáp án đúng với ba lựa chọn sai ngẫu nhiên, rồi trộn thứ tự.
fn lap(
  hoi: String,
  dung: String,
  sai: List(String),
  giai: String,
  h: Hat,
) -> #(Result(Cau, Nil), Hat) {
  let #(sai, h) = tron(list.unique(sai), h)
  case list.take(sai, 3) {
    [_, _, _] as ba -> {
      let #(chon, h) = tron([dung, ..ba], h)
      let vt =
        list.index_map(chon, fn(x, i) { #(x, i) })
        |> list.find(fn(p) { p.0 == dung })
        |> result.map(fn(p) { p.1 })
        |> result.unwrap(0)
      #(Ok(Cau(hoi, chon, vt, giai)), h)
    }
    _ -> #(Error(Nil), h)
  }
}

fn chon_mot(xs: List(a), h: Hat) -> #(Result(a, Nil), Hat) {
  let #(u, h) = ngau_so.deu(h)
  let n = list.length(xs)
  let i = int.min(n - 1, float.truncate(u *. int.to_float(n)))
  #(list.drop(xs, i) |> list.first, h)
}

/// Trộn bằng khóa ngẫu nhiên rồi sắp xếp.
pub fn tron(xs: List(a), h: Hat) -> #(List(a), Hat) {
  let #(cap, h) =
    list.fold(xs, #([], h), fn(acc, x) {
      let #(ds, h) = acc
      let #(u, h) = ngau_so.deu(h)
      #([#(u, x), ..ds], h)
    })
  #(
    list.sort(cap, fn(a, b) { float.compare(a.0, b.0) })
      |> list.map(fn(p) { p.1 }),
    h,
  )
}
