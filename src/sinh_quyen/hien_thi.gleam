//// Các hàm định dạng dùng chung cho mọi lệnh CLI.

import gleam/float
import gleam/int
import gleam/list
import gleam/result
import gleam/string
import sinh_quyen/loai.{type Loai}

pub fn ten(ds: List(Loai), ma: String) -> String {
  case list.find(ds, fn(l) { l.ma == ma }) {
    Ok(l) -> l.ten
    Error(Nil) -> ma
  }
}

pub fn bieu_tuong(l: Loai) -> String {
  case loai.dang_song(l), l.phan_loai.gioi {
    False, _ -> "🦴"
    True, loai.DongVat -> "🐾"
    True, loai.ThucVat -> "🌱"
    True, loai.Nam -> "🍄"
  }
}

pub fn dong_tom_tat(l: Loai) -> String {
  let dac_huu = case l.dac_huu_vn {
    True -> " ★"
    False -> ""
  }
  bieu_tuong(l)
  <> " "
  <> string.pad_end(l.ma, 18, " ")
  <> string.pad_end(l.ten <> dac_huu, 34, " ")
  <> string.pad_end(loai.ten_khoa_hoc(l), 32, " ")
  <> loai.tinh_trang_ma(l.tinh_trang)
}

pub fn danh_sach(ds: List(Loai)) -> String {
  list.map(ds, dong_tom_tat)
  |> list.append([
    "",
    int.to_string(list.length(ds))
      <> " loài · ★ = đặc hữu Việt Nam · 🦴 = chỉ còn hóa thạch",
  ])
  |> string.join("\n")
}

/// Nhãn cột cố định cho trang hồ sơ.
pub fn nhan(s: String) -> String {
  string.pad_end(s, 15, " ") <> ": "
}

pub fn danh_ten(ds: List(Loai), mas: List(String)) -> String {
  case mas {
    [] -> "(chưa có dữ liệu)"
    _ -> mas |> list.map(ten(ds, _)) |> string.join(", ")
  }
}

/// Số thực luôn có đúng 2 chữ số thập phân: 3.2 → "3.20", -0.5 → "-0.50".
pub fn so_2(x: Float) -> String {
  let tram = float.round(float.absolute_value(x) *. 100.0)
  let dau = case x <. 0.0 && tram > 0 {
    True -> "-"
    False -> ""
  }
  dau
  <> int.to_string(tram / 100)
  <> "."
  <> string.pad_start(int.to_string(tram % 100), 2, "0")
}

/// Sparkline ▁▂▃▄▅▆▇█, mỗi loài theo thang riêng (0 → giá trị lớn nhất).
pub fn tia_lua(chuoi: List(Float), rong: Int) -> String {
  let n = list.length(chuoi)
  let mau = case n <= rong {
    True -> chuoi
    False ->
      chuoi
      |> list.index_fold([], fn(acc, v, i) {
        case i * rong / n == list.length(acc) {
          True -> [v, ..acc]
          False -> acc
        }
      })
      |> list.reverse()
  }
  let max = list.fold(mau, 0.0, float.max)
  let khoi = ["▁", "▂", "▃", "▄", "▅", "▆", "▇", "█"]
  mau
  |> list.map(fn(v) {
    case v <=. 0.0 || max <=. 0.0 {
      True -> " "
      False -> {
        let k = int.clamp(float.round(v /. max *. 7.0), 0, 7)
        list.drop(khoi, k) |> list.first |> result.unwrap("█")
      }
    }
  })
  |> string.concat()
}

/// Có nên tô màu ANSI không: chỉ khi in ra terminal thật (theo NO_COLOR /
/// FORCE_COLOR).
@external(erlang, "sinh_quyen_ffi", "co_mau")
@external(javascript, "../sinh_quyen_node.mjs", "co_mau")
pub fn co_mau() -> Bool

/// Đọc một tệp văn bản UTF-8.
@external(erlang, "sinh_quyen_ffi", "doc_tep")
@external(javascript, "../sinh_quyen_node.mjs", "doc_tep")
pub fn doc_tep(duong_dan: String) -> Result(String, String)

/// Ghi một tệp văn bản (tạo thư mục nếu cần).
@external(erlang, "sinh_quyen_ffi", "ghi_tep")
@external(javascript, "../sinh_quyen_node.mjs", "ghi_tep")
pub fn ghi_tep(duong_dan: String, noi_dung: String) -> Result(Nil, String)
