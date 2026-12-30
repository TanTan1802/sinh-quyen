//// Biểu đồ: cùng một mô tả, vẽ ra hai nơi.
////
//// - Terminal: chữ braille (mỗi ô 2×4 chấm, nên độ phân giải gấp 8 lần ô
////   chữ), có màu ANSI 24 bit khi in ra terminal thật.
//// - SVG: hình tĩnh để lưu, nhúng vào README; tự đổi màu theo chế độ sáng /
////   tối của người xem (`prefers-color-scheme`).
////
//// Bảng màu: 3 ô đầu của bảng phân loại đã kiểm định (xanh, cam, ngọc),
//// phân biệt được với cả người mù màu. Màu xám chỉ dùng cho đường tham
//// chiếu (đường tất định, ngưỡng). Chữ luôn dùng màu chữ, không dùng màu
//// của chuỗi số liệu.

import gleam/dict.{type Dict}
import gleam/float
import gleam/int
import gleam/list
import gleam/option.{type Option}
import gleam/result
import gleam/string
import sinh_quyen/so

// ── Mô tả biểu đồ ────────────────────────────────────────────────────

pub type Kieu {
  /// Đường chính, nét 2px.
  Dam
  /// Một trong nhiều quỹ đạo: nét mảnh, mờ.
  Mo
  /// Tham chiếu: nét đứt, màu xám.
  NetDut
  /// Chỉ chấm rời, không nối (biểu đồ tán xạ).
  Cham
}

pub type Chuoi {
  Chuoi(
    ten: String,
    /// Ô màu 0..2 (bỏ qua với NetDut).
    mau: Int,
    kieu: Kieu,
    /// Vẽ chấm tại từng điểm.
    cham: Bool,
    diem: List(#(Float, Float)),
  )
}

pub type Truc {
  Truc(nhan: String, tu: Float, den: Float, log: Bool)
}

pub type BieuDo {
  BieuDo(
    tieu_de: String,
    ghi_chu: String,
    x: Truc,
    y: Truc,
    chuoi: List(Chuoi),
    /// Đường ngang tham chiếu (giá trị y, nhãn).
    moc: List(#(Float, String)),
  )
}

pub type Cot {
  Cot(
    tieu_de: String,
    ghi_chu: String,
    nhan_x: String,
    nhan_y: String,
    /// (từ, đến, số lượng)
    khoang: List(#(Float, Float, Int)),
    mau: Int,
  )
}

/// Bản đồ nhiệt: mỗi hàng một đối tượng (vd. một mảnh sống), mỗi cột một
/// thời điểm. Một màu duy nhất, đậm nhạt theo giá trị (thang tuần tự).
pub type BanNhiet {
  BanNhiet(
    tieu_de: String,
    ghi_chu: String,
    /// Trục thời gian (ngang).
    x: Truc,
    nhan_y: String,
    /// Nhãn từng hàng, từ trên xuống.
    hang: List(String),
    /// Giá trị: mỗi hàng một danh sách, các cột cách đều trên trục x.
    o: List(List(Float)),
    /// Giá trị ứng với màu đậm nhất.
    tran: Float,
    /// Ô màu 0..2.
    mau: Int,
    /// Tên đại lượng (cho chú giải và chú thích khi rê chuột).
    ten: String,
  )
}

/// Vài ảnh chụp một lưới 2 chiều, xếp cạnh nhau (vd. mồi trên lưới mảnh
/// ở các năm khác nhau).
pub type BanLuoi {
  BanLuoi(
    tieu_de: String,
    ghi_chu: String,
    /// (nhãn, giá trị theo hàng từ trên xuống) của từng ảnh.
    khung: List(#(String, List(List(Float)))),
    tran: Float,
    mau: Int,
    ten: String,
  )
}

pub type Hinh {
  Duong(BieuDo)
  Thanh(Cot)
  Nhiet(BanNhiet)
  Luoi(BanLuoi)
}

// ── Bảng màu ─────────────────────────────────────────────────────────

const mau_sang = ["#257de0", "#f47230", "#00b894"]

const mau_toi = ["#338ced", "#e76624", "#00a888"]

fn lay_mau(ds: List(String), i: Int) -> String {
  ds |> list.drop(int.clamp(i, 0, 2)) |> list.first |> result.unwrap("#888888")
}

// ── Thang đo ─────────────────────────────────────────────────────────

fn bien_doi(t: Truc, v: Float) -> Float {
  case t.log {
    True -> log10(float.max(v, 1.0e-12))
    False -> v
  }
}

/// Vị trí trong [0, 1] trên trục.
fn ti_le(t: Truc, v: Float) -> Float {
  let a = bien_doi(t, t.tu)
  let b = bien_doi(t, t.den)
  case b -. a {
    0.0 -> 0.5
    w -> float.clamp({ bien_doi(t, v) -. a } /. w, 0.0, 1.0)
  }
}

pub fn log10(x: Float) -> Float {
  { float.logarithm(x) |> result.unwrap(0.0) } /. 2.302585092994046
}

/// Các vạch chia "đẹp" (1, 2, 5 × 10ᵏ).
pub fn vach(t: Truc) -> List(Float) {
  case t.log {
    True -> {
      let a = float.floor(log10(t.tu))
      let b = float.ceiling(log10(t.den))
      // Trục trải hơn 3 bậc: chỉ ghi lũy thừa của 10.
      let thua = b -. a >. 3.0
      int.range(float.round(a), float.round(b) + 1, [], fn(acc, k) {
        let p = mu10(k)
        case thua {
          True -> [p, ..acc]
          False -> [p *. 5.0, p *. 2.0, p, ..acc]
        }
      })
      |> list.filter(fn(v) { v >=. t.tu *. 0.999 && v <=. t.den *. 1.001 })
      |> list.sort(float.compare)
    }
    False -> {
      let buoc = dep({ t.den -. t.tu } /. 5.0)
      let dau = float.ceiling(t.tu /. buoc -. 1.0e-9)
      int.range(0, 12, [], fn(acc, i) {
        [{ dau +. int.to_float(i) } *. buoc, ..acc]
      })
      |> list.filter(fn(v) { v <=. t.den +. buoc *. 1.0e-6 })
      |> list.sort(float.compare)
    }
  }
}

fn mu10(k: Int) -> Float {
  float.power(10.0, int.to_float(k)) |> result.unwrap(1.0)
}

fn dep(x: Float) -> Float {
  case x <=. 0.0 {
    True -> 1.0
    False -> {
      let p = mu10(float.round(float.floor(log10(x))))
      let f = x /. p
      case f <=. 1.0, f <=. 2.0, f <=. 5.0 {
        True, _, _ -> p
        _, True, _ -> 2.0 *. p
        _, _, True -> 5.0 *. p
        _, _, _ -> 10.0 *. p
      }
    }
  }
}

/// Số gọn cho nhãn trục: 0, 0.5, 20, 1 000, 2.5e6.
pub fn so_gon(x: Float) -> String {
  let a = float.absolute_value(x)
  case a >=. 1.0e5, a == 0.0 {
    _, True -> "0"
    True, _ -> {
      let k = float.round(float.floor(log10(a)))
      so_gon(x /. mu10(k)) <> "e" <> int.to_string(k)
    }
    False, _ ->
      case float.absolute_value(x -. int.to_float(float.round(x))) <. 1.0e-9 {
        True -> nghin(float.round(x))
        False -> {
          // Số chữ số thập phân theo độ lớn: 0.95, 0.0012, 12.5.
          let d = case a >=. 1.0 {
            True -> 2
            False -> int.clamp(1 - float.round(float.floor(log10(a))), 1, 6)
          }
          let mu = mu10(d)
          let k = float.round(x *. mu)
          let nguyen = int.absolute_value(k) / float.round(mu)
          let le =
            int.absolute_value(k) % float.round(mu)
            |> int.to_string
            |> string.pad_start(d, "0")
            |> bo_so_0
          let dau = case k < 0 {
            True -> "−"
            False -> ""
          }
          case le {
            "" -> dau <> nghin(nguyen)
            _ -> dau <> nghin(nguyen) <> "." <> le
          }
        }
      }
  }
}

fn bo_so_0(s: String) -> String {
  case string.ends_with(s, "0") {
    True -> bo_so_0(string.drop_end(s, 1))
    False -> s
  }
}

fn nghin(n: Int) -> String {
  case n < 0 {
    True -> "−" <> nghin(0 - n)
    False ->
      case n >= 10_000 {
        True ->
          nghin(n / 1000)
          <> " "
          <> string.pad_start(int.to_string(n % 1000), 3, "0")
        False -> int.to_string(n)
      }
  }
}

// ── Terminal: braille ────────────────────────────────────────────────

/// Màu của một ô: -1 là xám, 0..2 là ô màu; `mo` là nét mờ.
type O {
  O(bit: Int, mau: Int, mo: Bool)
}

pub fn ve_terminal(bd: BieuDo, rong: Int, cao: Int, mau: Bool) -> List(String) {
  let w = rong * 2
  let h = cao * 4
  // Điểm rơi đúng giữa hai ô (như trị riêng thực trên trục đối xứng) luôn
  // làm tròn lên, không để sai số làm tròn 10⁻¹⁶ quyết định.
  let o_cua = fn(v) { float.round(v +. 1.0e-9) }
  let toa_do = fn(p: #(Float, Float)) {
    #(
      o_cua(ti_le(bd.x, p.0) *. int.to_float(w - 1)),
      h - 1 - o_cua(ti_le(bd.y, p.1) *. int.to_float(h - 1)),
    )
  }
  let moc_chuoi =
    list.map(bd.moc, fn(m) {
      Chuoi(m.1, -1, NetDut, False, [#(bd.x.tu, m.0), #(bd.x.den, m.0)])
    })
  // Vẽ quỹ đạo mờ trước, đường chính sau cùng để nằm trên.
  let thu_tu = fn(c: Chuoi) {
    case c.kieu {
      Mo -> 0
      Dam -> 1
      Cham -> 1
      NetDut -> 2
    }
  }
  let o =
    list.append(moc_chuoi, bd.chuoi)
    |> list.sort(fn(a, b) { int.compare(thu_tu(a), thu_tu(b)) })
    |> list.fold(dict.new(), fn(o, c) {
      let pts = list.map(c.diem, toa_do)
      let mau_c = case c.kieu {
        NetDut -> -1
        _ -> c.mau
      }
      let net =
        list.window_by_2(pts) |> list.flat_map(fn(ab) { doan(ab.0, ab.1) })
      let net = case pts, c.kieu {
        _, Cham -> pts
        [p], _ -> [p]
        _, _ -> net
      }
      let net = case c.kieu {
        NetDut ->
          list.index_map(net, fn(p, i) { #(p, i % 6 < 3) })
          |> list.filter(fn(c) { c.1 })
          |> list.map(fn(c) { c.0 })
        _ -> net
      }
      list.fold(net, o, fn(o, p) { cham(o, p, mau_c, c.kieu == Mo) })
    })
  // Nhãn trục đứng: mỗi vạch chia vào đúng hàng của nó (hàng đã có nhãn
  // thì bỏ qua), luôn có hai đầu mút.
  let hang_nhan =
    vach(bd.y)
    |> list.fold(dict.new(), fn(d, v) {
      let r = float.round({ 1.0 -. ti_le(bd.y, v) } *. int.to_float(cao - 1))
      case dict.has_key(d, r) {
        True -> d
        False -> dict.insert(d, r, v)
      }
    })
  let nhan_y = fn(r: Int) {
    case dict.get(hang_nhan, r) {
      Ok(v) -> string.pad_start(so_gon(v), 7, " ") <> " ┤"
      Error(Nil) -> "        │"
    }
  }
  let hang =
    int.range(0, cao, [], fn(acc, r) {
      let cells =
        int.range(0, rong, [], fn(acc2, c) {
          [ky_tu(dict.get(o, #(c, r)), mau), ..acc2]
        })
        |> list.reverse
        |> string.concat
      [nhan_y(r) <> cells, ..acc]
    })
    |> list.reverse
  // Nhãn trục ngang: đặt giữa đúng cột của vạch, bỏ nhãn chồng lên nhau.
  let #(dong_x, _) =
    vach(bd.x)
    |> list.fold(#("", 0), fn(acc, v) {
      let #(dong, het) = acc
      let chu = so_gon(v)
      let l = string.length(chu)
      let cot = float.round(ti_le(bd.x, v) *. int.to_float(rong - 1))
      let dau = int.clamp(cot - l / 2, 0, int.max(rong - l, 0))
      case dau >= het + bool_int(het > 0) {
        True -> #(dong <> string.repeat(" ", dau - het) <> chu, dau + l)
        False -> acc
      }
    })
  list.flatten([
    [tieu_de_terminal(bd.tieu_de, mau)],
    case bd.ghi_chu {
      "" -> []
      g -> ["  " <> mo_chu(g, mau)]
    },
    hang,
    [
      "        └" <> string.repeat("─", rong),
      "         " <> dong_x,
      "         " <> bd.x.nhan <> " · trục đứng: " <> bd.y.nhan,
      "         " <> chu_giai(list.append(bd.chuoi, moc_chuoi), mau),
    ],
  ])
}

/// Mức trần "đẹp" (bội của bước chia 1, 2, 5 × 10ᵏ) không nhỏ hơn x.
pub fn tran_dep(x: Float) -> Float {
  let buoc = dep(x /. 5.0)
  float.ceiling(x /. buoc -. 1.0e-9) *. buoc
}

fn doan(a: #(Int, Int), b: #(Int, Int)) -> List(#(Int, Int)) {
  let dx = b.0 - a.0
  let dy = b.1 - a.1
  let n = int.max(int.max(int.absolute_value(dx), int.absolute_value(dy)), 1)
  int.range(0, n + 1, [], fn(acc, i) {
    let f = int.to_float(i) /. int.to_float(n)
    [
      #(
        a.0 + float.round(f *. int.to_float(dx)),
        a.1 + float.round(f *. int.to_float(dy)),
      ),
      ..acc
    ]
  })
}

fn cham(
  o: Dict(#(Int, Int), O),
  p: #(Int, Int),
  mau: Int,
  mo: Bool,
) -> Dict(#(Int, Int), O) {
  let #(px, py) = p
  let o_x = px / 2
  let o_y = py / 4
  let dx = px % 2
  let dy = py % 4
  let bit = case dx, dy {
    0, 0 -> 1
    0, 1 -> 2
    0, 2 -> 4
    1, 0 -> 8
    1, 1 -> 16
    1, 2 -> 32
    0, _ -> 64
    _, _ -> 128
  }
  let cu = dict.get(o, #(o_x, o_y)) |> result.unwrap(O(0, mau, mo))
  dict.insert(o, #(o_x, o_y), O(int.bitwise_or(cu.bit, bit), mau, mo))
}

fn ky_tu(o: Result(O, Nil), mau: Bool) -> String {
  case o {
    Error(Nil) -> " "
    Ok(O(bit, m, mo)) -> {
      let c = case string.utf_codepoint(0x2800 + bit) {
        Ok(cp) -> string.from_utf_codepoints([cp])
        Error(Nil) -> "·"
      }
      to_mau(c, m, mo, mau)
    }
  }
}

fn rgb(hex: String) -> String {
  let so = fn(s) {
    int.base_parse(s, 16) |> result.unwrap(128) |> int.to_string
  }
  so(string.slice(hex, 1, 2))
  <> ";"
  <> so(string.slice(hex, 3, 2))
  <> ";"
  <> so(string.slice(hex, 5, 2))
}

fn to_mau(s: String, m: Int, mo: Bool, mau: Bool) -> String {
  case mau {
    False -> s
    True -> {
      let hex = case m {
        -1 -> "#9c9c9c"
        _ -> lay_mau(mau_toi, m)
      }
      let dim = case mo {
        True -> "2;"
        False -> ""
      }
      "\u{1b}[" <> dim <> "38;2;" <> rgb(hex) <> "m" <> s <> "\u{1b}[0m"
    }
  }
}

fn tieu_de_terminal(s: String, mau: Bool) -> String {
  case mau {
    True -> "\u{1b}[1m" <> s <> "\u{1b}[0m"
    False -> s
  }
}

fn mo_chu(s: String, mau: Bool) -> String {
  case mau {
    True -> "\u{1b}[2m" <> s <> "\u{1b}[0m"
    False -> s
  }
}

fn chu_giai(ds: List(Chuoi), mau: Bool) -> String {
  ds
  |> list.filter(fn(c) { c.ten != "" })
  |> list.map(fn(c) {
    let mau_c = case c.kieu {
      NetDut -> -1
      _ -> c.mau
    }
    let ky = case c.kieu {
      Dam -> "━━"
      Mo -> "──"
      NetDut -> "┄┄"
      Cham -> "••"
    }
    to_mau(ky, mau_c, False, mau) <> " " <> c.ten
  })
  |> string.join("   ")
}

/// Biểu đồ cột nằm ngang cho terminal, với ký tự 1/8 ô.
pub fn cot_terminal(c: Cot, rong: Int, mau: Bool) -> List(String) {
  let lon_nhat = list.fold(c.khoang, 1, fn(m, k) { int.max(m, k.2) })
  let nhan = list.map(c.khoang, fn(k) { so_gon(k.0) <> "–" <> so_gon(k.1) })
  let rong_nhan = list.fold(nhan, 0, fn(m, s) { int.max(m, string.length(s)) })
  let hang =
    list.zip(nhan, c.khoang)
    |> list.map(fn(p) {
      let #(nh, #(_, _, n)) = p
      let tam = n * rong * 8 / lon_nhat
      let thanh =
        string.repeat("█", tam / 8)
        <> case tam % 8 {
          0 -> ""
          1 -> "▏"
          2 -> "▎"
          3 -> "▍"
          4 -> "▌"
          5 -> "▋"
          6 -> "▊"
          _ -> "▉"
        }
      "  "
      <> string.pad_start(nh, rong_nhan, " ")
      <> " │"
      <> to_mau(thanh, c.mau, False, mau)
      <> " "
      <> int.to_string(n)
    })
  list.flatten([
    [tieu_de_terminal(c.tieu_de, mau)],
    case c.ghi_chu {
      "" -> []
      g -> ["  " <> mo_chu(g, mau)]
    },
    hang,
    [
      "  "
      <> string.repeat(" ", rong_nhan)
      <> "   "
      <> c.nhan_x
      <> " → "
      <> c.nhan_y,
    ],
  ])
}

// ── SVG ──────────────────────────────────────────────────────────────

const rong_svg = 760

const cao_khung = 340

const le_trai = 72

const le_phai = 28

const dinh_ve = 96

const day_ve = 52

fn bien(s: String) -> String {
  s
  |> string.replace("&", "&amp;")
  |> string.replace("<", "&lt;")
  |> string.replace(">", "&gt;")
  |> string.replace("\"", "&quot;")
}

fn f(x: Float) -> String {
  so.viet(int.to_float(float.round(x *. 10.0)) /. 10.0)
}

fn kieu_svg() -> String {
  let bien_mau = fn(ds) {
    list.index_map(ds, fn(m, i) { "--s" <> int.to_string(i) <> ":" <> m <> ";" })
    |> string.concat
  }
  "<style>
svg{--nen:#ffffff;--chu:#191919;--chu2:#666666;--luoi:#e6e6e6;--truc:#bdbdbd;--xam:#8a8a8a;" <> bien_mau(
    mau_sang,
  ) <> "}
@media (prefers-color-scheme: dark){svg{--nen:#191919;--chu:#efefef;--chu2:#9c9c9c;--luoi:#2e2e2e;--truc:#4a4a4a;--xam:#8f8f8f;" <> bien_mau(
    mau_toi,
  ) <> "}}
text{font-family:system-ui,-apple-system,'Segoe UI',Roboto,sans-serif;fill:var(--chu2);font-size:12px}
.td{fill:var(--chu);font-size:16px;font-weight:600}
.nhan{fill:var(--chu);font-size:12px}
.luoi{stroke:var(--luoi);stroke-width:1}
.truc{stroke:var(--truc);stroke-width:1}
.c0{stroke:var(--s0)}.c1{stroke:var(--s1)}.c2{stroke:var(--s2)}.cx{stroke:var(--xam)}
.f0{fill:var(--s0)}.f1{fill:var(--s1)}.f2{fill:var(--s2)}.fx{fill:var(--xam)}
.dam{fill:none;stroke-width:2;stroke-linejoin:round;stroke-linecap:round}
.mo{fill:none;stroke-width:1;stroke-opacity:.35;stroke-linejoin:round}
.dut{fill:none;stroke-width:1.5;stroke-dasharray:5 4}
.cham{stroke:var(--nen);stroke-width:2}
</style>"
}

/// Ghép nhiều hình thành một trang SVG, xếp dọc.
pub fn svg(tieu_de: String, hinh: List(Hinh)) -> String {
  let cao = cao_khung * list.length(hinh) + 16
  let than =
    list.index_map(hinh, fn(h, i) {
      "<g transform=\"translate(0,"
      <> int.to_string(i * cao_khung + 8)
      <> ")\">"
      <> case h {
        Duong(bd) -> svg_duong(bd)
        Thanh(c) -> svg_cot(c)
        Nhiet(b) -> svg_nhiet(b)
        Luoi(b) -> svg_luoi(b)
      }
      <> "</g>"
    })
    |> string.concat
  "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 "
  <> int.to_string(rong_svg)
  <> " "
  <> int.to_string(cao)
  <> "\" width=\""
  <> int.to_string(rong_svg)
  <> "\" height=\""
  <> int.to_string(cao)
  <> "\" role=\"img\" aria-label=\""
  <> bien(tieu_de)
  <> "\">"
  <> kieu_svg()
  <> "<rect width=\"100%\" height=\"100%\" rx=\"12\" style=\"fill:var(--nen)\"/>"
  <> than
  <> "</svg>\n"
}

fn khung(td: String, ghi: String) -> String {
  "<text class=\"td\" x=\"24\" y=\"30\">"
  <> bien(td)
  <> "</text><text x=\"24\" y=\"50\">"
  <> bien(ghi)
  <> "</text>"
}

fn vung() -> #(Float, Float, Float, Float) {
  let x0 = int.to_float(le_trai)
  let y0 = int.to_float(dinh_ve)
  let w = int.to_float(rong_svg - le_trai - le_phai)
  let h = int.to_float(cao_khung - dinh_ve - day_ve)
  #(x0, y0, w, h)
}

fn svg_duong(bd: BieuDo) -> String {
  let #(x0, y0, w, h) = vung()
  let px = fn(v) { x0 +. ti_le(bd.x, v) *. w }
  let py = fn(v) { y0 +. h -. ti_le(bd.y, v) *. h }
  let luoi_y =
    vach(bd.y)
    |> list.map(fn(v) {
      "<line class=\"luoi\" x1=\""
      <> f(x0)
      <> "\" x2=\""
      <> f(x0 +. w)
      <> "\" y1=\""
      <> f(py(v))
      <> "\" y2=\""
      <> f(py(v))
      <> "\"/><text text-anchor=\"end\" x=\""
      <> f(x0 -. 8.0)
      <> "\" y=\""
      <> f(py(v) +. 4.0)
      <> "\">"
      <> so_gon(v)
      <> "</text>"
    })
    |> string.concat
  let vach_x =
    vach(bd.x)
    |> list.map(fn(v) {
      "<line class=\"truc\" x1=\""
      <> f(px(v))
      <> "\" x2=\""
      <> f(px(v))
      <> "\" y1=\""
      <> f(y0 +. h)
      <> "\" y2=\""
      <> f(y0 +. h +. 4.0)
      <> "\"/><text text-anchor=\"middle\" x=\""
      <> f(px(v))
      <> "\" y=\""
      <> f(y0 +. h +. 18.0)
      <> "\">"
      <> so_gon(v)
      <> "</text>"
    })
    |> string.concat
  let duong = fn(c: Chuoi) {
    let lop = case c.kieu {
      Dam -> "dam c" <> int.to_string(c.mau)
      Mo -> "mo c" <> int.to_string(c.mau)
      NetDut -> "dut cx"
      Cham -> "an"
    }
    let pts =
      c.diem
      |> list.map(fn(p) { f(px(p.0)) <> "," <> f(py(p.1)) })
      |> string.join(" ")
    let ban_kinh = case c.kieu {
      Cham -> "3"
      _ -> "4.5"
    }
    let cham = case c.cham || c.kieu == Cham {
      False -> ""
      True ->
        c.diem
        |> list.map(fn(p) {
          "<circle class=\"cham f"
          <> int.to_string(c.mau)
          <> "\" r=\""
          <> ban_kinh
          <> "\" cx=\""
          <> f(px(p.0))
          <> "\" cy=\""
          <> f(py(p.1))
          <> "\"><title>"
          <> bien(c.ten)
          <> ": "
          <> so_gon(p.0)
          <> " → "
          <> so_gon(p.1)
          <> "</title></circle>"
        })
        |> string.concat
    }
    let net = case c.kieu {
      Cham -> ""
      _ -> "<polyline class=\"" <> lop <> "\" points=\"" <> pts <> "\"/>"
    }
    "<g><title>" <> bien(c.ten) <> "</title>" <> net <> cham <> "</g>"
  }
  let thu_tu = fn(c: Chuoi) {
    case c.kieu {
      Mo -> 0
      NetDut -> 1
      Dam -> 2
      Cham -> 3
    }
  }
  let cac_duong =
    bd.chuoi
    |> list.sort(fn(a, b) { int.compare(thu_tu(a), thu_tu(b)) })
    |> list.map(duong)
    |> string.concat
  let moc =
    bd.moc
    |> list.map(fn(m) {
      "<line class=\"dut cx\" x1=\""
      <> f(x0)
      <> "\" x2=\""
      <> f(x0 +. w)
      <> "\" y1=\""
      <> f(py(m.0))
      <> "\" y2=\""
      <> f(py(m.0))
      <> "\"/><text text-anchor=\"end\" x=\""
      <> f(x0 +. w -. 4.0)
      <> "\" y=\""
      // Sát đáy thì nhãn đặt phía trên đường, khỏi đè nhãn trục ngang.
      <> f(case ti_le(bd.y, m.0) <. 0.12 {
        True -> py(m.0) -. 8.0
        False -> py(m.0) +. 16.0
      })
      <> "\">"
      <> bien(m.1)
      <> "</text>"
    })
    |> string.concat
  khung(bd.tieu_de, bd.ghi_chu)
  <> chu_giai_svg(bd.chuoi)
  <> luoi_y
  <> "<line class=\"truc\" x1=\""
  <> f(x0)
  <> "\" x2=\""
  <> f(x0 +. w)
  <> "\" y1=\""
  <> f(y0 +. h)
  <> "\" y2=\""
  <> f(y0 +. h)
  <> "\"/>"
  <> vach_x
  <> moc
  <> cac_duong
  <> nhan_truc(bd.x.nhan, bd.y.nhan)
}

fn nhan_truc(nx: String, ny: String) -> String {
  let #(x0, y0, w, h) = vung()
  "<text text-anchor=\"middle\" x=\""
  <> f(x0 +. w /. 2.0)
  <> "\" y=\""
  <> f(y0 +. h +. 38.0)
  <> "\">"
  <> bien(nx)
  <> "</text><text text-anchor=\"middle\" transform=\"translate(18,"
  <> f(y0 +. h /. 2.0)
  <> ") rotate(-90)\">"
  <> bien(ny)
  <> "</text>"
}

fn chu_giai_svg(ds: List(Chuoi)) -> String {
  let ds = list.filter(ds, fn(c) { c.ten != "" })
  case list.length(ds) < 2 {
    True -> ""
    False ->
      ds
      |> list.fold(#(24.0, ""), fn(acc, c) {
        let #(x, s) = acc
        let lop = case c.kieu {
          Dam -> "dam c" <> int.to_string(c.mau)
          Mo ->
            "dam c" <> int.to_string(c.mau) <> "\" style=\"stroke-opacity:.5"
          NetDut -> "dut cx"
          Cham -> "dam c" <> int.to_string(c.mau) <> "\" stroke-dasharray=\"0 8"
        }
        let rong_chu = int.to_float(string.length(c.ten)) *. 6.6
        #(
          x +. 34.0 +. rong_chu +. 18.0,
          s
            <> "<line class=\""
            <> lop
            <> "\" x1=\""
            <> f(x)
            <> "\" x2=\""
            <> f(x +. 26.0)
            <> "\" y1=\"72\" y2=\"72\"/><text class=\"nhan\" x=\""
            <> f(x +. 32.0)
            <> "\" y=\"76\">"
            <> bien(c.ten)
            <> "</text>",
        )
      })
      |> fn(p) { p.1 }
  }
}

fn svg_nhiet(b: BanNhiet) -> String {
  let #(x0, y0, w, h) = vung()
  let so_hang = int.max(list.length(b.o), 1)
  let cao_o = h /. int.to_float(so_hang)
  let mau = int.to_string(int.clamp(b.mau, 0, 2))
  let tran = float.max(b.tran, 1.0e-12)
  let o =
    list.index_map(b.o, fn(hang, i) {
      let n = int.max(list.length(hang), 1)
      let rong_o = w /. int.to_float(n)
      let y = y0 +. int.to_float(i) *. cao_o
      let ten_hang =
        list.drop(b.hang, i) |> list.first |> result.unwrap(int.to_string(i))
      list.index_map(hang, fn(v, j) {
        let do_dam = float.clamp(v /. tran, 0.0, 1.0)
        case do_dam >. 0.0 {
          False -> ""
          True ->
            "<rect class=\"f"
            <> mau
            <> "\" x=\""
            <> f(x0 +. int.to_float(j) *. rong_o)
            <> "\" y=\""
            <> f(y)
            <> "\" width=\""
            <> f(rong_o +. 0.3)
            <> "\" height=\""
            <> f(cao_o -. 1.0)
            <> "\" fill-opacity=\""
            <> f(0.08 +. 0.92 *. do_dam)
            <> "\"><title>"
            <> bien(ten_hang)
            <> " · "
            <> bien(b.x.nhan)
            <> " "
            <> so_gon(
              int.to_float(float.round(
                {
                  b.x.tu
                  +. { b.x.den -. b.x.tu }
                  *. { int.to_float(j) +. 0.5 }
                  /. int.to_float(n)
                }
                *. 10.0,
              ))
              /. 10.0,
            )
            <> ": "
            <> bien(b.ten)
            <> " "
            <> so_gon(int.to_float(float.round(v)))
            <> "</title></rect>"
        }
      })
      |> string.concat
      <> "<text text-anchor=\"end\" x=\""
      <> f(x0 -. 8.0)
      <> "\" y=\""
      <> f(y +. cao_o /. 2.0 +. 4.0)
      <> "\">"
      <> bien(ten_hang)
      <> "</text>"
    })
    |> string.concat
  let px = fn(v) { x0 +. ti_le(b.x, v) *. w }
  let vach_x =
    vach(b.x)
    |> list.map(fn(v) {
      "<line class=\"truc\" x1=\""
      <> f(px(v))
      <> "\" x2=\""
      <> f(px(v))
      <> "\" y1=\""
      <> f(y0 +. h)
      <> "\" y2=\""
      <> f(y0 +. h +. 4.0)
      <> "\"/><text text-anchor=\"middle\" x=\""
      <> f(px(v))
      <> "\" y=\""
      <> f(y0 +. h +. 18.0)
      <> "\">"
      <> so_gon(v)
      <> "</text>"
    })
    |> string.concat
  // Chú giải: dải 5 ô từ nhạt tới đậm.
  let chu_giai =
    "<text class=\"nhan\" x=\"24\" y=\"76\">"
    <> bien(b.ten)
    <> ": 0</text>"
    <> {
      [0.0, 0.25, 0.5, 0.75, 1.0]
      |> list.index_map(fn(d, i) {
        "<rect class=\"f"
        <> mau
        <> "\" x=\""
        <> f(
          24.0
          +. int.to_float(string.length(b.ten))
          *. 6.6
          +. 34.0
          +. int.to_float(i)
          *. 22.0,
        )
        <> "\" y=\"66\" width=\"20\" height=\"12\" rx=\"2\" fill-opacity=\""
        <> f(0.08 +. 0.92 *. d)
        <> "\"/>"
      })
      |> string.concat
    }
    <> "<text class=\"nhan\" x=\""
    <> f(24.0 +. int.to_float(string.length(b.ten)) *. 6.6 +. 34.0 +. 114.0)
    <> "\" y=\"76\">"
    <> so_gon(b.tran)
    <> " trở lên</text>"
  khung(b.tieu_de, b.ghi_chu)
  <> chu_giai
  <> o
  <> "<line class=\"truc\" x1=\""
  <> f(x0)
  <> "\" x2=\""
  <> f(x0 +. w)
  <> "\" y1=\""
  <> f(y0 +. h)
  <> "\" y2=\""
  <> f(y0 +. h)
  <> "\"/>"
  <> vach_x
  <> nhan_truc(b.x.nhan, b.nhan_y)
}

fn muc_luoi(v: Float, tran: Float) -> Int {
  case v <=. 0.0 {
    True -> 0
    False -> int.clamp(float.round(v /. tran *. 8.0) + 1, 1, 9)
  }
}

/// Dải 5 ô từ nhạt tới đậm, ở dòng chú giải.
fn chu_giai_dam(ten: String, mau: String, tran: Float) -> String {
  let x0 = 24.0 +. int.to_float(string.length(ten)) *. 6.6 +. 34.0
  "<text class=\"nhan\" x=\"24\" y=\"76\">"
  <> bien(ten)
  <> ": 0</text>"
  <> {
    [0.0, 0.25, 0.5, 0.75, 1.0]
    |> list.index_map(fn(d, i) {
      "<rect class=\"f"
      <> mau
      <> "\" x=\""
      <> f(x0 +. int.to_float(i) *. 22.0)
      <> "\" y=\"66\" width=\"20\" height=\"12\" rx=\"2\" fill-opacity=\""
      <> f(0.08 +. 0.92 *. d)
      <> "\"/>"
    })
    |> string.concat
  }
  <> "<text class=\"nhan\" x=\""
  <> f(x0 +. 114.0)
  <> "\" y=\"76\">"
  <> so_gon(tran)
  <> " trở lên</text>"
}

fn svg_luoi(b: BanLuoi) -> String {
  let so_khung = int.max(list.length(b.khung), 1)
  let khe = 16.0
  let rong = int.to_float(rong_svg) -. 48.0
  let canh =
    float.min(
      { rong -. khe *. int.to_float(so_khung - 1) } /. int.to_float(so_khung),
      int.to_float(cao_khung) -. 96.0 -. 34.0,
    )
  let x_dau =
    24.0
    +. {
      rong
      -. canh
      *. int.to_float(so_khung)
      -. khe
      *. int.to_float(so_khung - 1)
    }
    /. 2.0
  let y0 = 92.0
  let mau = int.to_string(int.clamp(b.mau, 0, 2))
  let tran = float.max(b.tran, 1.0e-12)
  let anh =
    list.index_map(b.khung, fn(k, i) {
      let #(nhan, hang) = k
      let x0 = x_dau +. int.to_float(i) *. { canh +. khe }
      let so_hang = int.max(list.length(hang), 1)
      let so_cot = case hang {
        [d, ..] -> int.max(list.length(d), 1)
        [] -> 1
      }
      // Các đoạn liền nhau cùng mức (mức, hàng, cột đầu, độ dài).
      let doan =
        list.index_map(hang, fn(dong, r) {
          let #(ds, cuoi_doan) =
            list.index_fold(dong, #([], #(-1, 0, 0)), fn(acc, v, j) {
              let #(ds, #(muc, tu, dai)) = acc
              let m = muc_luoi(v, tran)
              case m == muc {
                True -> #(ds, #(muc, tu, dai + 1))
                False -> #([#(muc, tu, dai), ..ds], #(m, j, 1))
              }
            })
          [cuoi_doan, ..ds]
          |> list.filter(fn(d) { d.0 > 0 })
          |> list.map(fn(d) { #(d.0, r, d.1, d.2) })
        })
        |> list.flatten
      // Mỗi mức là MỘT path: các ô cùng mức hòa làm một hình, không có
      // vệt ở chỗ nối (điều các hình chữ nhật bán trong suốt riêng lẻ gặp).
      let o =
        int.range(1, 10, [], fn(acc, muc) {
          let d =
            list.filter(doan, fn(d) { d.0 == muc })
            |> list.map(fn(d) {
              let dai = int.to_string(d.3)
              "M"
              <> int.to_string(d.2)
              <> " "
              <> int.to_string(d.1)
              <> "h"
              <> dai
              <> "v1h-"
              <> dai
              <> "z"
            })
            |> string.concat
          case d {
            "" -> acc
            _ -> [
              "<path d=\""
                <> d
                <> "\" fill-opacity=\""
                <> f(0.08 +. 0.92 *. int.to_float(muc - 1) /. 8.0)
                <> "\"/>",
              ..acc
            ]
          }
        })
        |> list.reverse
        |> string.concat
      "<svg class=\"f"
      <> mau
      <> "\" x=\""
      <> f(x0)
      <> "\" y=\""
      <> f(y0)
      <> "\" width=\""
      <> f(canh)
      <> "\" height=\""
      <> f(canh)
      <> "\" viewBox=\"0 0 "
      <> int.to_string(so_cot)
      <> " "
      <> int.to_string(so_hang)
      <> "\" preserveAspectRatio=\"none\"><title>"
      <> bien(b.ten <> " · " <> nhan)
      <> "</title>"
      <> o
      <> "</svg><rect class=\"truc\" fill=\"none\" x=\""
      <> f(x0)
      <> "\" y=\""
      <> f(y0)
      <> "\" width=\""
      <> f(canh)
      <> "\" height=\""
      <> f(canh)
      <> "\"/><text text-anchor=\"middle\" x=\""
      <> f(x0 +. canh /. 2.0)
      <> "\" y=\""
      <> f(y0 +. canh +. 20.0)
      <> "\">"
      <> bien(nhan)
      <> "</text>"
    })
    |> string.concat
  khung(b.tieu_de, b.ghi_chu) <> chu_giai_dam(b.ten, mau, b.tran) <> anh
}

/// Các ảnh lưới cạnh nhau trong terminal; mỗi ký tự là trung bình một khối
/// ô (rộng × cao = 1 × 2 để gần vuông), độ đậm bằng ░▒▓█.
pub fn luoi_terminal(b: BanLuoi, rong: Int, mau: Bool) -> List(String) {
  let cao = int.max(rong / 2, 1)
  let muc = [" ", "░", "▒", "▓", "█"]
  let tran = float.max(b.tran, 1.0e-12)
  let ky = fn(v: Float) {
    let i = case v <=. 0.0 {
      True -> 0
      False -> int.clamp(float.round(v /. tran *. 3.0) + 1, 1, 4)
    }
    list.drop(muc, i) |> list.first |> result.unwrap(" ")
  }
  let to = fn(s: String) {
    case mau {
      True ->
        "\u{1b}[38;2;"
        <> rgb(lay_mau(mau_toi, b.mau))
        <> "m"
        <> s
        <> "\u{1b}[0m"
      False -> s
    }
  }
  let anh =
    list.map(b.khung, fn(k) {
      let hang = k.1
      let n_hang = int.max(list.length(hang), 1)
      // Gom hàng thành `cao` dải, rồi cột thành `rong` dải.
      int.range(0, cao, [], fn(acc, r) {
        let tu = r * n_hang / cao
        let den = int.max({ r + 1 } * n_hang / cao, tu + 1)
        let dai = list.drop(hang, tu) |> list.take(den - tu)
        let n_cot = case dai {
          [d, ..] -> int.max(list.length(d), 1)
          [] -> 1
        }
        let tong_cot =
          list.fold(dai, list.repeat(0.0, n_cot), fn(a, d) {
            list.map2(a, d, fn(x, y) { x +. y })
          })
        let dong =
          int.range(0, rong, [], fn(acc2, c) {
            let t = c * n_cot / rong
            let d = int.max({ c + 1 } * n_cot / rong, t + 1)
            let v =
              list.drop(tong_cot, t)
              |> list.take(d - t)
              |> list.fold(0.0, fn(a, x) { a +. x })
            [ky(v /. int.to_float({ d - t } * list.length(dai))), ..acc2]
          })
          |> list.reverse
          |> string.concat
        [dong, ..acc]
      })
      |> list.reverse
    })
  let ghep =
    int.range(0, cao, [], fn(acc, r) {
      [
        "  "
          <> list.map(anh, fn(a) {
          "│" <> to(list.drop(a, r) |> list.first |> result.unwrap("")) <> "│"
        })
        |> string.join("  "),
        ..acc
      ]
    })
    |> list.reverse
  let vien = fn(trai: String, phai: String) {
    "  "
    <> list.map(b.khung, fn(_) { trai <> string.repeat("─", rong) <> phai })
    |> string.join("  ")
  }
  list.flatten([
    [tieu_de_terminal(b.tieu_de, mau), "  " <> mo_chu(b.ghi_chu, mau)],
    [vien("┌", "┐")],
    ghep,
    [
      vien("└", "┘"),
      "  "
        <> list.map(b.khung, fn(k) { " " <> string.pad_end(k.0, rong + 3, " ") })
      |> string.concat,
      "  " <> mo_chu(b.ten <> ": ░ ít → █ ≥ " <> so_gon(b.tran), mau),
    ],
  ])
}

/// Bản đồ nhiệt trong terminal: mỗi hàng một dòng, độ đậm bằng ░▒▓█.
pub fn nhiet_terminal(b: BanNhiet, rong: Int, mau: Bool) -> List(String) {
  let rong_nhan =
    list.fold(b.hang, 1, fn(m, s) { int.max(m, string.length(s)) })
  let muc = [" ", "░", "▒", "▓", "█"]
  let tran = float.max(b.tran, 1.0e-12)
  let ky = fn(v: Float) {
    let i = case v <=. 0.0 {
      True -> 0
      False -> int.clamp(float.round(v /. tran *. 3.0) + 1, 1, 4)
    }
    list.drop(muc, i) |> list.first |> result.unwrap(" ")
  }
  let to = fn(s: String) {
    case mau {
      True ->
        "\u{1b}[38;2;"
        <> rgb(lay_mau(mau_toi, b.mau))
        <> "m"
        <> s
        <> "\u{1b}[0m"
      False -> s
    }
  }
  let dong =
    list.index_map(b.o, fn(hang, i) {
      let n = int.max(list.length(hang), 1)
      let mang = hang
      let o =
        int.range(0, rong, [], fn(acc, c) {
          let j = c * n / rong
          let v = list.drop(mang, j) |> list.first |> result.unwrap(0.0)
          [ky(v), ..acc]
        })
        |> list.reverse
        |> string.concat
      "  "
      <> string.pad_start(
        list.drop(b.hang, i) |> list.first |> result.unwrap(""),
        rong_nhan,
        " ",
      )
      <> " │"
      <> to(o)
    })
  list.flatten([
    [tieu_de_terminal(b.tieu_de, mau), "  " <> mo_chu(b.ghi_chu, mau)],
    dong,
    [
      "  " <> string.repeat(" ", rong_nhan) <> " └" <> string.repeat("─", rong),
      "  "
        <> string.repeat(" ", rong_nhan)
        <> "  "
        <> string.pad_end(
        so_gon(b.x.tu),
        rong - string.length(so_gon(b.x.den)),
        " ",
      )
        <> so_gon(b.x.den),
      "  "
        <> string.repeat(" ", rong_nhan)
        <> "  "
        <> mo_chu(
        b.x.nhan
          <> " · mỗi dòng: "
          <> b.nhan_y
          <> " · "
          <> b.ten
          <> ": ░ ít → █ ≥ "
          <> so_gon(b.tran),
        mau,
      ),
    ],
  ])
}

fn svg_cot(c: Cot) -> String {
  let #(x0, y0, w, h) = vung()
  let n = int.max(list.length(c.khoang), 1)
  let lon = list.fold(c.khoang, 1, fn(m, k) { int.max(m, k.2) })
  let truc_y = Truc(c.nhan_y, 0.0, int.to_float(lon), False)
  let tran = list.fold(vach(truc_y), int.to_float(lon), float.max)
  let truc_y = Truc(..truc_y, den: tran)
  let py = fn(v) { y0 +. h -. v /. tran *. h }
  let rong_o = w /. int.to_float(n)
  let luoi =
    vach(truc_y)
    |> list.map(fn(v) {
      "<line class=\"luoi\" x1=\""
      <> f(x0)
      <> "\" x2=\""
      <> f(x0 +. w)
      <> "\" y1=\""
      <> f(py(v))
      <> "\" y2=\""
      <> f(py(v))
      <> "\"/><text text-anchor=\"end\" x=\""
      <> f(x0 -. 8.0)
      <> "\" y=\""
      <> f(py(v) +. 4.0)
      <> "\">"
      <> so_gon(v)
      <> "</text>"
    })
    |> string.concat
  let cot =
    c.khoang
    |> list.index_map(fn(k, i) {
      let #(tu, den, so) = k
      // Khe 2px giữa các cột; đầu cột bo tròn 4px, chân cột vuông.
      let xa = x0 +. int.to_float(i) *. rong_o +. 1.0
      let rw = rong_o -. 2.0
      let yt = py(int.to_float(so))
      let day = y0 +. h
      let r = float.min(4.0, float.min(rw /. 2.0, day -. yt))
      let duong = case so {
        0 -> ""
        _ ->
          "<path class=\"f"
          <> int.to_string(c.mau)
          <> "\" d=\"M"
          <> f(xa)
          <> ","
          <> f(day)
          <> "V"
          <> f(yt +. r)
          <> "Q"
          <> f(xa)
          <> ","
          <> f(yt)
          <> " "
          <> f(xa +. r)
          <> ","
          <> f(yt)
          <> "H"
          <> f(xa +. rw -. r)
          <> "Q"
          <> f(xa +. rw)
          <> ","
          <> f(yt)
          <> " "
          <> f(xa +. rw)
          <> ","
          <> f(yt +. r)
          <> "V"
          <> f(day)
          <> "Z\"><title>"
          <> so_gon(tu)
          <> "–"
          <> so_gon(den)
          <> ": "
          <> int.to_string(so)
          <> "</title></path>"
      }
      let nhan = case i % int.max(1, n / 8) == 0 {
        True ->
          "<text text-anchor=\"middle\" x=\""
          <> f(xa -. 1.0)
          <> "\" y=\""
          <> f(day +. 18.0)
          <> "\">"
          <> so_gon(tu)
          <> "</text>"
        False -> ""
      }
      duong <> nhan
    })
    |> string.concat
  let cuoi = case list.last(c.khoang) {
    Ok(#(_, den, _)) ->
      "<text text-anchor=\"middle\" x=\""
      <> f(x0 +. w)
      <> "\" y=\""
      <> f(y0 +. h +. 18.0)
      <> "\">"
      <> so_gon(den)
      <> "</text>"
    Error(Nil) -> ""
  }
  khung(c.tieu_de, c.ghi_chu)
  <> luoi
  <> cot
  <> "<line class=\"truc\" x1=\""
  <> f(x0)
  <> "\" x2=\""
  <> f(x0 +. w)
  <> "\" y1=\""
  <> f(y0 +. h)
  <> "\" y2=\""
  <> f(y0 +. h)
  <> "\"/>"
  <> cuoi
  <> nhan_truc(c.nhan_x, c.nhan_y)
}

// ── Tiện ích ─────────────────────────────────────────────────────────

/// Chia các giá trị vào `so_khoang` khoảng đều trên [tu, den].
pub fn chia_khoang(
  gia_tri: List(Float),
  tu: Float,
  den: Float,
  so_khoang: Int,
) -> List(#(Float, Float, Int)) {
  let buoc = { den -. tu } /. int.to_float(so_khoang)
  let dem =
    list.fold(gia_tri, dict.new(), fn(d, v) {
      let i = int.clamp(float.truncate({ v -. tu } /. buoc), 0, so_khoang - 1)
      dict.upsert(d, i, fn(c) { result.unwrap(option_sang_result(c), 0) + 1 })
    })
  int.range(0, so_khoang, [], fn(acc, i) {
    [
      #(
        tu +. int.to_float(i) *. buoc,
        tu +. int.to_float(i + 1) *. buoc,
        dict.get(dem, i) |> result.unwrap(0),
      ),
      ..acc
    ]
  })
  |> list.reverse
}

fn option_sang_result(o: Option(Int)) -> Result(Int, Nil) {
  option.to_result(o, Nil)
}

fn bool_int(b: Bool) -> Int {
  case b {
    True -> 1
    False -> 0
  }
}

/// Giới hạn trục log gọn theo dãy 1, 2, 5 × 10ᵏ: lớn nhất ≤ nho, nhỏ nhất ≥ lon.
pub fn khoang_log(nho: Float, lon: Float) -> #(Float, Float) {
  let moc = fn(x) {
    let k = float.round(float.floor(log10(x)))
    [mu10(k - 1) *. 5.0, mu10(k), mu10(k) *. 2.0, mu10(k) *. 5.0, mu10(k + 1)]
  }
  let duoi =
    moc(nho)
    |> list.filter(fn(v) { v <=. nho *. 1.0000001 })
    |> list.last
    |> result.unwrap(nho)
  let tren =
    moc(lon)
    |> list.filter(fn(v) { v >=. lon *. 0.9999999 })
    |> list.first
    |> result.unwrap(lon)
  #(duoi, tren)
}
