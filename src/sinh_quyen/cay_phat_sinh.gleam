//// Cây phát sinh chủng loại: đọc Newick, tính độ khác biệt tiến hóa (ED).
////
//// ED theo "fair proportion" (Isaac và cộng sự 2007): mỗi nhánh dài L có n
//// lá con cháu chia đều chiều dài cho các lá đó, nên
////
////   ED(i) = Σ L(e) / n(e)   trên mọi nhánh e từ gốc tới lá i.
////
//// Tổng ED của mọi lá đúng bằng tổng chiều dài cây (đa dạng phát sinh PD),
//// đây là phép kiểm tra trong test. Với cây có định tuổi, ED tính bằng triệu
//// năm: loài cô độc trên một nhánh dài (tê tê, bạch quả) có ED lớn.
////
//// Bộ đọc làm việc trên BitArray để đọc được cả cây 117 nghìn lá (cây thực
//// vật của Carruthers và cộng sự) mà không tách thành từng ký tự.

import gleam/bit_array
import gleam/dict.{type Dict}
import gleam/float
import gleam/int
import gleam/list
import gleam/result
import gleam/set.{type Set}

pub type Cay {
  /// Lá: tên (dấu cách thay bằng "_" như Newick quen dùng), chiều dài nhánh.
  La(ten: String, dai: Float)
  /// Nút trong: chiều dài nhánh phía trên, các con, số lá con cháu.
  Nut(dai: Float, con: List(Cay), so_la: Int)
}

// ── Đọc Newick ───────────────────────────────────────────────────────

/// Đọc một cây Newick, ví dụ "((A:1,B:1):2,C:3);". Nhãn nút trong (nếu có)
/// được bỏ qua; nhánh thiếu chiều dài tính là 0.
pub fn doc_newick(van_ban: String) -> Result(Cay, String) {
  let b = bit_array.from_string(van_ban)
  use #(cay, con_lai) <- result.try(doc_cay(bo_trang(b)))
  case bo_trang(con_lai) {
    <<";", _:bytes>> | <<>> -> Ok(cay)
    _ ->
      Error(
        "Newick: thừa ký tự sau cây ở vị trí "
        <> int.to_string(bit_array.byte_size(b) - bit_array.byte_size(con_lai)),
      )
  }
}

fn bo_trang(b: BitArray) -> BitArray {
  case b {
    <<" ", r:bytes>> | <<"\n", r:bytes>> | <<"\r", r:bytes>> | <<"\t", r:bytes>> ->
      bo_trang(r)
    _ -> b
  }
}

fn doc_cay(b: BitArray) -> Result(#(Cay, BitArray), String) {
  case b {
    <<"(", r:bytes>> -> {
      use #(con, r) <- result.try(doc_con(bo_trang(r), []))
      // Nhãn nút trong (bỏ qua), rồi chiều dài.
      let #(_, r) = lay_ten(r, <<>>)
      use #(dai, r) <- result.map(doc_dai(r))
      let so_la =
        list.fold(con, 0, fn(s, c) {
          s
          + case c {
            La(..) -> 1
            Nut(so_la: n, ..) -> n
          }
        })
      #(Nut(dai, con, so_la), r)
    }
    _ -> {
      let #(ten, r) = lay_ten(b, <<>>)
      case ten {
        "" -> Error("Newick: lá không có tên")
        _ -> {
          use #(dai, r) <- result.map(doc_dai(r))
          #(La(ten, dai), r)
        }
      }
    }
  }
}

fn doc_con(
  b: BitArray,
  da_co: List(Cay),
) -> Result(#(List(Cay), BitArray), String) {
  use #(c, r) <- result.try(doc_cay(b))
  case bo_trang(r) {
    <<",", r:bytes>> -> doc_con(bo_trang(r), [c, ..da_co])
    <<")", r:bytes>> -> Ok(#(list.reverse([c, ..da_co]), r))
    _ -> Error("Newick: thiếu ')' hoặc ','")
  }
}

// Tên: mọi byte cho tới ( ) , : ; hoặc khoảng trắng. Tên trong ngoặc đơn
// '...' được giữ nguyên.
fn lay_ten(b: BitArray, da_co: BitArray) -> #(String, BitArray) {
  case b {
    <<"'", r:bytes>> -> {
      let #(ten, r) = lay_ngoac(r, <<>>)
      lay_ten(r, bit_array.append(da_co, ten))
    }
    <<c, r:bytes>>
      if c != 40
      && c != 41
      && c != 44
      && c != 58
      && c != 59
      && c != 32
      && c != 10
    -> lay_ten(r, bit_array.append(da_co, <<c>>))
    _ -> #(bit_array.to_string(da_co) |> result.unwrap(""), b)
  }
}

fn lay_ngoac(b: BitArray, da_co: BitArray) -> #(BitArray, BitArray) {
  case b {
    <<"''", r:bytes>> -> lay_ngoac(r, bit_array.append(da_co, <<"'">>))
    <<"'", r:bytes>> -> #(da_co, r)
    <<c, r:bytes>> -> lay_ngoac(r, bit_array.append(da_co, <<c>>))
    _ -> #(da_co, b)
  }
}

fn doc_dai(b: BitArray) -> Result(#(Float, BitArray), String) {
  case bo_trang(b) {
    <<":", r:bytes>> -> {
      let #(chu, r) = lay_so(bo_trang(r), <<>>)
      case so(chu) {
        Ok(v) -> Ok(#(v, r))
        Error(Nil) ->
          Error(case chu {
            "" -> "Newick: thiếu số sau ':'"
            _ -> "Newick: chiều dài nhánh '" <> chu <> "' không phải số"
          })
      }
    }
    r -> Ok(#(0.0, r))
  }
}

fn lay_so(b: BitArray, da_co: BitArray) -> #(String, BitArray) {
  case b {
    <<c, r:bytes>>
      if { c >= 48 && c <= 57 }
      || c == 46
      || c == 45
      || c == 43
      || c == 101
      || c == 69
    -> lay_so(r, bit_array.append(da_co, <<c>>))
    _ -> #(bit_array.to_string(da_co) |> result.unwrap(""), b)
  }
}

fn so(s: String) -> Result(Float, Nil) {
  case float.parse(s) {
    Ok(v) -> Ok(v)
    Error(Nil) ->
      case int.parse(s) {
        Ok(i) -> Ok(int.to_float(i))
        // "1e-05" hay "5e3": float.parse của Gleam cần dấu chấm.
        Error(Nil) -> so_mu(s)
      }
  }
}

fn so_mu(s: String) -> Result(Float, Nil) {
  use #(co_so, mu) <- result.try(split_e(s))
  use a <- result.try(
    float.parse(co_so)
    |> result.lazy_or(fn() { int.parse(co_so) |> result.map(int.to_float) }),
  )
  use m <- result.try(int.parse(mu))
  // Chia cho 10^|m| khi mũ âm: 1e-05 ra đúng 0.00001.
  use p <- result.map(float.power(10.0, int.to_float(int.absolute_value(m))))
  case m < 0 {
    True -> a /. p
    False -> a *. p
  }
}

fn split_e(s: String) -> Result(#(String, String), Nil) {
  case bit_array.from_string(s) |> tach_e(<<>>) {
    Ok(#(a, b)) ->
      case bit_array.to_string(a), bit_array.to_string(b) {
        Ok(x), Ok(y) -> Ok(#(x, y))
        _, _ -> Error(Nil)
      }
    Error(Nil) -> Error(Nil)
  }
}

fn tach_e(b: BitArray, truoc: BitArray) -> Result(#(BitArray, BitArray), Nil) {
  case b {
    <<"e", r:bytes>> | <<"E", r:bytes>> -> Ok(#(truoc, bo_cong(r)))
    <<c, r:bytes>> -> tach_e(r, bit_array.append(truoc, <<c>>))
    _ -> Error(Nil)
  }
}

fn bo_cong(b: BitArray) -> BitArray {
  case b {
    <<"+", r:bytes>> -> r
    _ -> b
  }
}

// ── Đo cây ───────────────────────────────────────────────────────────

pub fn so_la(c: Cay) -> Int {
  case c {
    La(..) -> 1
    Nut(so_la: n, ..) -> n
  }
}

/// Tổng chiều dài mọi nhánh, không tính nhánh trên gốc (PD của cả cây).
pub fn tong_chieu_dai(c: Cay) -> Float {
  case c {
    La(..) -> 0.0
    Nut(con: con, ..) -> list.fold(con, 0.0, fn(s, x) { s +. cong_nhanh(x) })
  }
}

fn cong_nhanh(c: Cay) -> Float {
  case c {
    La(dai: d, ..) -> d
    Nut(dai: d, con: con, ..) ->
      list.fold(con, d, fn(s, x) { s +. cong_nhanh(x) })
  }
}

/// Tên mọi lá theo thứ tự trên cây.
pub fn ten_la(c: Cay) -> List(String) {
  gom_la(c, []) |> list.reverse
}

fn gom_la(c: Cay, acc: List(String)) -> List(String) {
  case c {
    La(ten: t, ..) -> [t, ..acc]
    Nut(con: con, ..) -> list.fold(con, acc, fn(a, x) { gom_la(x, a) })
  }
}

/// ED (fair proportion) của mọi lá. Nhánh trên gốc không tính.
pub fn ed(c: Cay) -> Dict(String, Float) {
  case c {
    La(ten: t, ..) -> dict.from_list([#(t, 0.0)])
    Nut(con: con, ..) ->
      list.fold(con, dict.new(), fn(d, x) { ed_duoi(x, 0.0, d) })
  }
}

fn ed_duoi(c: Cay, tren: Float, d: Dict(String, Float)) -> Dict(String, Float) {
  case c {
    La(ten: t, dai: l) -> dict.insert(d, t, tren +. l)
    Nut(dai: l, con: con, so_la: n) -> {
      let moi = tren +. l /. int.to_float(n)
      list.fold(con, d, fn(acc, x) { ed_duoi(x, moi, acc) })
    }
  }
}

/// Thứ hạng phần trăm: tỉ lệ lá có ED nhỏ hơn hẳn ED của `ten` (0..1).
/// 0.99 nghĩa là khác biệt hơn 99% loài trên cây.
pub fn hang_phan_tram(ed_cay: Dict(String, Float), gia_tri: Float) -> Float {
  let tat_ca = dict.values(ed_cay)
  int.to_float(list.count(tat_ca, fn(v) { v <. gia_tri }))
  /. int.to_float(int.max(list.length(tat_ca), 1))
}

/// ED của một tập lá đã chọn, cùng thứ hạng phần trăm trong cả cây.
pub fn ed_cua(c: Cay, chon: Set(String)) -> Dict(String, #(Float, Float)) {
  let tat_ca = ed(c)
  let sap = dict.values(tat_ca) |> list.sort(float.compare)
  let n = int.to_float(int.max(list.length(sap), 1))
  dict.filter(tat_ca, fn(k, _) { set.contains(chon, k) })
  |> dict.map_values(fn(_, v) {
    #(v, int.to_float(dem_nho_hon(sap, v, 0)) /. n)
  })
}

fn dem_nho_hon(sap: List(Float), v: Float, acc: Int) -> Int {
  case sap {
    [x, ..r] if x <. v -> dem_nho_hon(r, v, acc + 1)
    _ -> acc
  }
}

// ── Thống kê qua nhiều cây hậu nghiệm ───────────────────────────────

/// Phân vị p (0..1), nội suy tuyến tính như quantile type 7 của R.
pub fn phan_vi(ds: List(Float), p: Float) -> Float {
  let sap = list.sort(ds, float.compare)
  let n = list.length(sap)
  case n {
    0 -> 0.0
    1 -> {
      let assert [x] = sap
      x
    }
    _ -> {
      let h = p *. int.to_float(n - 1)
      let k = float.truncate(h)
      let assert [a, ..] = list.drop(sap, k)
      let b = list.drop(sap, k + 1) |> list.first |> result.unwrap(a)
      a +. { h -. int.to_float(k) } *. { b -. a }
    }
  }
}
