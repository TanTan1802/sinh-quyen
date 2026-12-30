//// Đọc dữ liệu thí nghiệm cho ăn từ CSV hoặc JSON, chạy được cả trong trình
//// duyệt (không dùng node:fs; đọc tệp do lớp gọi lo).
////
//// CSV (RFC 4180): dòng đầu là tên cột; ô có thể đặt trong ngoặc kép, "" là
//// một dấu ngoặc kép; tự nhận dấu phân cách `,` `;` hoặc tab (Excel tiếng
//// Việt hay xuất bằng `;`). Cột nhận theo tên, không phân biệt hoa thường:
////   N₀         density | n0 | mat_do | so_moi
////   số bị ăn   eaten | an | bi_an | so_bi_an
////   (tùy chọn) alive | con_song: nếu có thì phải bằng N₀ − số bị ăn
////   (tùy chọn) group | nhom | spp | size | loai: chia nhóm, theo thứ tự xuất hiện
////
//// JSON: hoặc một mảng bản ghi cùng tên trường như CSV, ví dụ
////   [{"density": 2, "eaten": 1, "group": "A"}, …]
//// hoặc một đối tượng có siêu dữ liệu (dạng mà `phan-ung xuat=…json` ghi ra):
////   {"ten": "…", "thoi_gian": 40, "nguon": "…",
////    "nhom": [{"ma": "a", "ten": "…", "thi_nghiem": [[2, 1], [4, 3]]}]}
//// Số đọc bằng gleam/dynamic/decode; mỗi lỗi chỉ rõ dòng hoặc đường dẫn.

import gleam/dynamic.{type Dynamic}
import gleam/dynamic/decode
import gleam/float
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/result
import gleam/string
import sinh_quyen/du_lieu/cho_an.{type BoDuLieu, type Nhom, BoDuLieu, Nhom}
import sinh_quyen/so

// ── CSV ──────────────────────────────────────────────────────────────

/// Tách văn bản CSV thành các dòng ô. Bỏ dòng trống; giữ nguyên khoảng trắng
/// trong ô (gọi string.trim nếu cần). Lỗi khi ngoặc kép không đóng.
pub fn csv(
  van_ban: String,
  phan_cach: String,
) -> Result(List(List(String)), String) {
  let ky_tu =
    van_ban
    |> bo_bom
    |> string.to_graphemes
  tach_csv(ky_tu, phan_cach, False, "", [], [], 1)
  |> result.map(fn(dong) { list.filter(dong, fn(o) { o != [""] && o != [] }) })
}

/// Dấu phân cách hay gặp nhất trên dòng đầu (ngoài ngoặc kép).
pub fn doan_phan_cach(van_ban: String) -> String {
  let dau =
    bo_bom(van_ban)
    |> string.split_once("\n")
    |> result.map(fn(p) { p.0 })
    |> result.unwrap(van_ban)
  let dem = fn(c) { list.length(string.split(bo_ngoac(dau), c)) - 1 }
  [",", ";", "\t"]
  |> list.map(fn(c) { #(c, dem(c)) })
  |> list.fold(#(",", 0), fn(m, x) {
    case x.1 > m.1 {
      True -> x
      False -> m
    }
  })
  |> fn(x) { x.0 }
}

fn bo_bom(s: String) -> String {
  case string.starts_with(s, "\u{FEFF}") {
    True -> string.drop_start(s, 1)
    False -> s
  }
}

// Bỏ phần trong ngoặc kép để đếm dấu phân cách.
fn bo_ngoac(s: String) -> String {
  string.split(s, "\"")
  |> list.index_map(fn(p, i) {
    case i % 2 {
      0 -> p
      _ -> ""
    }
  })
  |> string.concat
}

fn tach_csv(
  ky_tu: List(String),
  pc: String,
  trong_ngoac: Bool,
  o: String,
  dong: List(String),
  ket_qua: List(List(String)),
  so_dong: Int,
) -> Result(List(List(String)), String) {
  case ky_tu, trong_ngoac {
    [], True ->
      Error(
        "CSV: dấu ngoặc kép mở ở dòng "
        <> int.to_string(so_dong)
        <> " không được đóng.",
      )
    [], False -> Ok(list.reverse([list.reverse([o, ..dong]), ..ket_qua]))
    ["\"", "\"", ..con], True ->
      tach_csv(con, pc, True, o <> "\"", dong, ket_qua, so_dong)
    ["\"", ..con], True -> tach_csv(con, pc, False, o, dong, ket_qua, so_dong)
    [c, ..con], True -> {
      let sd = case c == "\n" || c == "\r\n" {
        True -> so_dong + 1
        False -> so_dong
      }
      tach_csv(con, pc, True, o <> c, dong, ket_qua, sd)
    }
    ["\"", ..con], False if o == "" ->
      tach_csv(con, pc, True, o, dong, ket_qua, so_dong)
    [c, ..con], False if c == pc ->
      tach_csv(con, pc, False, "", [o, ..dong], ket_qua, so_dong)
    // "\r\n" là một grapheme; "\r" đứng riêng cũng là xuống dòng.
    [c, ..con], False if c == "\n" || c == "\r\n" || c == "\r" ->
      tach_csv(
        con,
        pc,
        False,
        "",
        [],
        [list.reverse([o, ..dong]), ..ket_qua],
        so_dong + 1,
      )
    [c, ..con], False ->
      tach_csv(con, pc, False, o <> c, dong, ket_qua, so_dong)
  }
}

/// Ghi một ô CSV: đặt trong ngoặc kép khi cần.
pub fn o_csv(s: String) -> String {
  case
    string.contains(s, ",")
    || string.contains(s, "\"")
    || string.contains(s, "\n")
    || string.contains(s, ";")
  {
    True -> "\"" <> string.replace(s, "\"", "\"\"") <> "\""
    False -> s
  }
}

// ── Tên cột ──────────────────────────────────────────────────────────

pub type Cot {
  CotMatDo
  CotBiAn
  CotConSong
  CotNhom
}

fn cot_cua(ten: String) -> Result(Cot, Nil) {
  case string.lowercase(string.trim(ten)) {
    "density" | "n0" | "n₀" | "mat_do" | "so_moi" | "prey" -> Ok(CotMatDo)
    "eaten" | "an" | "bi_an" | "so_bi_an" | "killed" -> Ok(CotBiAn)
    "alive" | "con_song" | "con" -> Ok(CotConSong)
    "group" | "nhom" | "spp" | "size" | "loai" | "treatment" -> Ok(CotNhom)
    _ -> Error(Nil)
  }
}

const ten_mat_do = "density, n0, mat_do, so_moi"

const ten_bi_an = "eaten, an, bi_an, so_bi_an"

// ── Bản ghi → nhóm ───────────────────────────────────────────────────

/// Một lần thí nghiệm đã đọc, trước khi chia nhóm.
pub type BanGhi {
  BanGhi(mat_do: Int, bi_an: Int, con_song: Option(Int), nhom: String)
}

fn kiem_tra(b: BanGhi, noi: String) -> Result(#(String, #(Int, Int)), String) {
  case b.mat_do < 1, b.bi_an < 0 || b.bi_an > b.mat_do, b.con_song {
    True, _, _ ->
      Error(noi <> ": N₀ = " <> int.to_string(b.mat_do) <> " phải ≥ 1.")
    _, True, _ ->
      Error(
        noi
        <> ": số bị ăn "
        <> int.to_string(b.bi_an)
        <> " phải trong [0, N₀ = "
        <> int.to_string(b.mat_do)
        <> "].",
      )
    _, _, Some(c) if c + b.bi_an != b.mat_do ->
      Error(
        noi
        <> ": bị ăn + còn sống = "
        <> int.to_string(b.bi_an + c)
        <> " khác N₀ = "
        <> int.to_string(b.mat_do)
        <> ".",
      )
    _, _, _ -> Ok(#(b.nhom, #(b.mat_do, b.bi_an)))
  }
}

/// Chia bản ghi theo nhóm (thứ tự xuất hiện) và ghép thành một bộ dữ liệu.
pub fn tu_ban_ghi(
  ban_ghi: List(#(String, BanGhi)),
  ten: String,
  thoi_gian: Float,
  nguon: String,
) -> Result(BoDuLieu, String) {
  use da <- result.try(list.try_map(ban_ghi, fn(x) { kiem_tra(x.1, x.0) }))
  case da {
    [] -> Error("Không có lần thí nghiệm nào.")
    _ -> {
      let ten_nhom =
        list.map(da, fn(x) { x.0 })
        |> list.unique
      let nhom =
        list.index_map(ten_nhom, fn(t, i) {
          let ma = case t {
            "" -> "tat-ca"
            _ -> ma_cua(t, i)
          }
          let hien = case t {
            "" -> "tất cả"
            _ -> t
          }
          Nhom(
            ma,
            hien,
            list.filter_map(da, fn(x) {
              case x.0 == t {
                True -> Ok(x.1)
                False -> Error(Nil)
              }
            }),
          )
        })
      kiem_tra_nhom(nhom)
      |> result.map(fn(_) {
        BoDuLieu(
          ma: "tep",
          ten: ten,
          ke_san: "kẻ săn trong tệp",
          con_moi: "con mồi trong tệp",
          thoi_gian: thoi_gian,
          nguon: nguon,
          nhom: nhom,
        )
      })
    }
  }
}

// Mã nhóm dùng được trên dòng lệnh: chữ thường, chữ số, "-".
@external(erlang, "sinh_quyen_ffi", "bo_dau")
@external(javascript, "../sinh_quyen_ffi.mjs", "bo_dau")
fn bo_dau(s: String) -> String

fn ma_cua(t: String, i: Int) -> String {
  let ma =
    string.lowercase(bo_dau(t))
    |> string.to_graphemes
    |> list.map(fn(c) {
      case string.contains("abcdefghijklmnopqrstuvwxyz0123456789", c) {
        True -> c
        False -> "-"
      }
    })
    |> string.concat
    |> string.split("-")
    |> list.filter(fn(p) { p != "" })
    |> string.join("-")
  case ma {
    "" -> "nhom-" <> int.to_string(i + 1)
    _ -> ma
  }
}

// Khớp bốn mô hình cần ít nhất 5 lần thí nghiệm (AICc của mô hình 3 tham
// số cần n > 4) và ít nhất 2 mật độ khác nhau mỗi nhóm.
fn kiem_tra_nhom(nhom: List(Nhom)) -> Result(Nil, String) {
  list.try_each(nhom, fn(n) {
    let mat_do = list.map(n.thi_nghiem, fn(d) { d.0 }) |> list.unique
    case list.length(n.thi_nghiem) < 5, list.length(mat_do) < 2 {
      True, _ ->
        Error(
          "Nhóm '"
          <> n.ten
          <> "' chỉ có "
          <> int.to_string(list.length(n.thi_nghiem))
          <> " lần thí nghiệm; cần ít nhất 5 để so bốn mô hình bằng AICc.",
        )
      _, True ->
        Error(
          "Nhóm '" <> n.ten <> "' chỉ có một mật độ N₀; cần ít nhất 2 mật độ.",
        )
      _, _ -> Ok(Nil)
    }
  })
}

// ── CSV → bộ dữ liệu ─────────────────────────────────────────────────

fn so_nguyen(s: String) -> Result(Int, Nil) {
  let s = string.trim(s)
  case int.parse(s) {
    Ok(v) -> Ok(v)
    // "12.0" hoặc "12,0" từ bảng tính.
    Error(Nil) ->
      case float.parse(string.replace(s, ",", ".")) {
        Ok(f) ->
          case f == float.floor(f) {
            True -> Ok(float.round(f))
            False -> Error(Nil)
          }
        Error(Nil) -> Error(Nil)
      }
  }
}

/// Đọc số thực kiểu Việt hoặc kiểu Anh: "40", "40.5", "40,5".
pub fn so_thuc(s: String) -> Result(Float, Nil) {
  let s = string.replace(string.trim(s), ",", ".")
  case float.parse(s) {
    Ok(v) -> Ok(v)
    Error(Nil) -> int.parse(s) |> result.map(int.to_float)
  }
}

pub fn tu_csv(
  van_ban: String,
  ten: String,
  thoi_gian: Float,
) -> Result(BoDuLieu, String) {
  let pc = doan_phan_cach(van_ban)
  use dong <- result.try(csv(van_ban, pc))
  case dong {
    [] -> Error("CSV rỗng.")
    [dau, ..than] -> {
      let vi_tri = fn(c) {
        list.index_map(dau, fn(t, i) { #(cot_cua(t), i) })
        |> list.find_map(fn(x) {
          case x.0 == Ok(c) {
            True -> Ok(x.1)
            False -> Error(Nil)
          }
        })
      }
      let co_dau = string.join(dau, pc)
      use i_n <- result.try(
        vi_tri(CotMatDo)
        |> result.replace_error(
          "CSV: không thấy cột N₀ (một trong: "
          <> ten_mat_do
          <> "). Dòng đầu: "
          <> co_dau,
        ),
      )
      use i_a <- result.try(
        vi_tri(CotBiAn)
        |> result.replace_error(
          "CSV: không thấy cột số bị ăn (một trong: "
          <> ten_bi_an
          <> "). Dòng đầu: "
          <> co_dau,
        ),
      )
      let i_s = vi_tri(CotConSong)
      let i_g = vi_tri(CotNhom)
      use ban_ghi <- result.try(
        list.index_map(than, fn(o, k) { #(o, k + 2) })
        |> list.try_map(fn(x) {
          let #(o, so_dong) = x
          let noi = "CSV dòng " <> int.to_string(so_dong)
          let lay = fn(i) { list.drop(o, i) |> list.first }
          let so = fn(i, ten_cot) {
            case lay(i) {
              Error(Nil) -> Error(noi <> ": thiếu cột " <> ten_cot <> ".")
              Ok(v) ->
                so_nguyen(v)
                |> result.replace_error(
                  noi
                  <> ": '"
                  <> string.trim(v)
                  <> "' ở cột "
                  <> ten_cot
                  <> " không phải số nguyên.",
                )
            }
          }
          use n <- result.try(so(i_n, "N₀"))
          use a <- result.try(so(i_a, "số bị ăn"))
          use s <- result.try(case i_s {
            Ok(i) -> so(i, "còn sống") |> result.map(Some)
            Error(Nil) -> Ok(None)
          })
          let g = case i_g {
            Ok(i) -> lay(i) |> result.map(string.trim) |> result.unwrap("")
            Error(Nil) -> ""
          }
          Ok(#(noi, BanGhi(n, a, s, g)))
        }),
      )
      tu_ban_ghi(ban_ghi, ten, thoi_gian, "tệp CSV của người dùng")
    }
  }
}

// ── JSON ─────────────────────────────────────────────────────────────

@external(erlang, "sinh_quyen_ffi", "json_doc")
@external(javascript, "../sinh_quyen_ffi.mjs", "json_doc")
fn json_doc(van_ban: String) -> Result(Dynamic, String)

/// Giải JSON thành Dynamic (JSON.parse của JavaScript).
pub fn json(van_ban: String) -> Result(Dynamic, String) {
  json_doc(bo_bom(van_ban))
  |> result.map_error(fn(e) { "JSON không hợp lệ: " <> e })
}

// Số nguyên trong JSON: chấp nhận 12 và 12.0, chấp nhận cả chuỗi "12".
fn so_nguyen_json() -> decode.Decoder(Int) {
  decode.one_of(decode.int, [
    decode.float
      |> decode.then(fn(f) {
        case f == float.floor(f) {
          True -> decode.success(float.round(f))
          False -> decode.failure(0, "số nguyên")
        }
      }),
    decode.string
      |> decode.then(fn(s) {
        case so_nguyen(s) {
          Ok(v) -> decode.success(v)
          Error(Nil) -> decode.failure(0, "số nguyên")
        }
      }),
  ])
}

fn so_thuc_json() -> decode.Decoder(Float) {
  decode.one_of(decode.float, [decode.int |> decode.map(int.to_float)])
}

fn ban_ghi_json() -> decode.Decoder(BanGhi) {
  use n <- decode.then(truong_bat_buoc(
    ["density", "n0", "N0", "mat_do", "so_moi"],
    so_nguyen_json(),
    0,
  ))
  use a <- decode.then(truong_bat_buoc(
    ["eaten", "an", "bi_an", "so_bi_an"],
    so_nguyen_json(),
    0,
  ))
  use s <- decode.then(truong_tuy_chon(["alive", "con_song"], so_nguyen_json()))
  use g <- decode.then(truong_tuy_chon(
    ["group", "nhom", "spp", "size", "loai"],
    decode.one_of(decode.string, [
      decode.int |> decode.map(int.to_string),
    ]),
  ))
  decode.success(BanGhi(n, a, s, option.unwrap(g, "")))
}

fn truong_tuy_chon(
  ten: List(String),
  bo_giai: decode.Decoder(a),
) -> decode.Decoder(Option(a)) {
  list.fold(ten, decode.success(None), fn(acc, t) {
    use a <- decode.then(acc)
    use b <- decode.optional_field(t, None, decode.optional(bo_giai))
    decode.success(option.or(a, b))
  })
}

fn truong_bat_buoc(
  ten: List(String),
  bo_giai: decode.Decoder(a),
  gia_tri_gia: a,
) -> decode.Decoder(a) {
  use v <- decode.then(truong_tuy_chon(ten, bo_giai))
  case v {
    Some(x) -> decode.success(x)
    None -> {
      let assert [dau, ..] = ten
      decode.failure(gia_tri_gia, "trường " <> dau)
    }
  }
}

fn nhom_json() -> decode.Decoder(Nhom) {
  use ma <- decode.then(truong_tuy_chon(["ma"], decode.string))
  use ten <- decode.then(truong_bat_buoc(["ten", "name"], decode.string, ""))
  use tn <- decode.field(
    "thi_nghiem",
    decode.list({
      use n <- decode.field(0, so_nguyen_json())
      use a <- decode.field(1, so_nguyen_json())
      decode.success(#(n, a))
    }),
  )
  decode.success(Nhom(option.unwrap(ma, ten), ten, tn))
}

pub type DangJson {
  MangBanGhi(List(BanGhi))
  CoSieuDuLieu(
    ten: Option(String),
    thoi_gian: Option(Float),
    nguon: Option(String),
    nhom: List(Nhom),
  )
}

fn dang_json(la_mang: Bool) -> decode.Decoder(DangJson) {
  case la_mang {
    True -> decode.list(ban_ghi_json()) |> decode.map(MangBanGhi)
    False -> {
      use ten <- decode.then(truong_tuy_chon(["ten", "name"], decode.string))
      use t <- decode.then(truong_tuy_chon(["thoi_gian", "T"], so_thuc_json()))
      use nguon <- decode.then(truong_tuy_chon(
        ["nguon", "source"],
        decode.string,
      ))
      use nhom <- decode.field("nhom", decode.list(nhom_json()))
      decode.success(CoSieuDuLieu(ten, t, nguon, nhom))
    }
  }
}

fn ten_kieu(k: String) -> String {
  case k {
    "Int" -> "số nguyên"
    "Float" -> "số"
    "String" -> "chuỗi"
    "List" -> "mảng"
    "Dict" | "Object" -> "đối tượng"
    "Nil" -> "null"
    "Bool" -> "true/false"
    "Field" -> "trường"
    _ -> k
  }
}

// Đường dẫn decode: chỉ số mảng đếm từ 1 cho dễ đọc.
fn duong_dan(p: List(String)) -> String {
  list.map(p, fn(x) {
    case int.parse(x) {
      Ok(i) -> "[" <> int.to_string(i + 1) <> "]"
      Error(Nil) -> "." <> x
    }
  })
  |> string.concat
  |> fn(s) {
    case string.starts_with(s, ".") {
      True -> string.drop_start(s, 1)
      False -> s
    }
  }
}

fn loi_giai_ma(ds: List(decode.DecodeError)) -> String {
  case ds {
    [] -> "JSON: không đúng dạng."
    [e, ..] ->
      "JSON: cần "
      <> ten_kieu(e.expected)
      <> ", gặp "
      <> ten_kieu(e.found)
      <> case e.path {
        [] -> ""
        p -> " ở " <> duong_dan(p)
      }
      <> ". Dạng nhận: mảng [{\"density\": 2, \"eaten\": 1}, …] hoặc {\"thoi_gian\": 40, \"nhom\": [{\"ten\": …, \"thi_nghiem\": [[2, 1], …]}]}."
  }
}

/// Đọc JSON. `thoi_gian` của dòng lệnh (nếu có) được ưu tiên hơn trong tệp.
pub fn tu_json(
  van_ban: String,
  ten: String,
  thoi_gian: Option(Float),
) -> Result(BoDuLieu, String) {
  use d <- result.try(json(van_ban))
  use dang <- result.try(
    decode.run(
      d,
      dang_json(result.is_ok(decode.run(d, decode.list(decode.dynamic)))),
    )
    |> result.map_error(loi_giai_ma),
  )
  case dang {
    MangBanGhi(ds) -> {
      use t <- result.try(can_thoi_gian(thoi_gian))
      tu_ban_ghi(
        list.index_map(ds, fn(b, i) {
          #("JSON bản ghi " <> int.to_string(i + 1), b)
        }),
        ten,
        t,
        "tệp JSON của người dùng",
      )
    }
    CoSieuDuLieu(ten_tep, t_tep, nguon, nhom) -> {
      use t <- result.try(can_thoi_gian(option.or(thoi_gian, t_tep)))
      let ban_ghi =
        list.flat_map(nhom, fn(n) {
          list.index_map(n.thi_nghiem, fn(d, i) {
            #(
              "JSON nhóm '" <> n.ten <> "' lần " <> int.to_string(i + 1),
              BanGhi(d.0, d.1, None, n.ten),
            )
          })
        })
      use bo <- result.try(tu_ban_ghi(
        ban_ghi,
        option.unwrap(ten_tep, ten),
        t,
        option.unwrap(nguon, "tệp JSON của người dùng"),
      ))
      // Giữ mã nhóm ghi trong tệp.
      Ok(
        BoDuLieu(
          ..bo,
          nhom: list.map2(bo.nhom, nhom, fn(a, b) { Nhom(..a, ma: b.ma) }),
        ),
      )
    }
  }
}

fn can_thoi_gian(t: Option(Float)) -> Result(Float, String) {
  case t {
    Some(v) if v >. 0.0 -> Ok(v)
    Some(_) -> Error("Thời gian thí nghiệm T phải > 0.")
    None ->
      Error(
        "Cần thời gian thí nghiệm: thêm T=<giờ> (ví dụ T=24). Không có T thì không ước lượng được tốc độ tấn công và thời gian xử lý.",
      )
  }
}

/// Đọc theo đuôi tệp: .json → JSON, còn lại → CSV.
pub fn doc(
  duong_dan: String,
  van_ban: String,
  thoi_gian: Option(Float),
) -> Result(BoDuLieu, String) {
  let ten = case string.split(duong_dan, "/") |> list.last {
    Ok(t) -> t
    Error(Nil) -> duong_dan
  }
  case string.ends_with(string.lowercase(duong_dan), ".json") {
    True -> tu_json(van_ban, ten, thoi_gian)
    False -> {
      use t <- result.try(can_thoi_gian(thoi_gian))
      tu_csv(van_ban, ten, t)
    }
  }
}

// ── Ghi ra ───────────────────────────────────────────────────────────

/// CSV dạng dài: density,eaten,alive,group.
pub fn sang_csv(b: BoDuLieu) -> String {
  [
    "density,eaten,alive,group",
    ..list.flat_map(b.nhom, fn(n) {
      list.map(n.thi_nghiem, fn(d) {
        int.to_string(d.0)
        <> ","
        <> int.to_string(d.1)
        <> ","
        <> int.to_string(d.0 - d.1)
        <> ","
        <> o_csv(n.ten)
      })
    })
  ]
  |> string.join("\n")
  |> string.append("\n")
}

fn chuoi_json(s: String) -> String {
  "\""
  <> {
    string.to_graphemes(s)
    |> list.map(fn(c) {
      case c {
        "\"" -> "\\\""
        "\\" -> "\\\\"
        "\n" -> "\\n"
        "\t" -> "\\t"
        "\r" -> "\\r"
        _ -> c
      }
    })
    |> string.concat
  }
  <> "\""
}

/// JSON có siêu dữ liệu, đọc lại được bằng tu_json.
pub fn sang_json(b: BoDuLieu) -> String {
  let nhom =
    list.map(b.nhom, fn(n) {
      "    {\"ma\": "
      <> chuoi_json(n.ma)
      <> ", \"ten\": "
      <> chuoi_json(n.ten)
      <> ",\n     \"thi_nghiem\": ["
      <> {
        list.map(n.thi_nghiem, fn(d) {
          "[" <> int.to_string(d.0) <> ", " <> int.to_string(d.1) <> "]"
        })
        |> string.join(", ")
      }
      <> "]}"
    })
    |> string.join(",\n")
  "{\n  \"ten\": "
  <> chuoi_json(b.ten)
  <> ",\n  \"thoi_gian\": "
  <> so.viet(b.thoi_gian)
  <> ",\n  \"nguon\": "
  <> chuoi_json(b.nguon)
  <> ",\n  \"nhom\": [\n"
  <> nhom
  <> "\n  ]\n}\n"
}
