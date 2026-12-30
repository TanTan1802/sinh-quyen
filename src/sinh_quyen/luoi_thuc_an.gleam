//// Lưới thức ăn: ai ăn ai, năng lượng đi đường nào, và nếu một loài
//// biến mất thì những loài nào bị kéo theo.
////
//// Mọi dữ liệu trong Gleam đều bất biến, nên các thuật toán dưới đây
//// dùng đệ quy và `fold` thay cho vòng lặp và biến đếm.

import gleam/dict.{type Dict}
import gleam/float
import gleam/int
import gleam/list
import gleam/order
import gleam/result
import gleam/set.{type Set}
import gleam/string
import sinh_quyen/loai.{type Loai, TuDuong}

pub type Luoi =
  Dict(String, Loai)

pub fn tao(ds: List(Loai)) -> Luoi {
  ds |> list.map(fn(l) { #(l.ma, l) }) |> dict.from_list()
}

/// Những loài mà `ma` ăn.
pub fn con_moi(luoi: Luoi, ma: String) -> List(String) {
  case dict.get(luoi, ma) {
    Ok(l) -> l.thuc_an
    Error(Nil) -> []
  }
}

/// Những loài ăn `ma`.
pub fn ke_an(luoi: Luoi, ma: String) -> List(String) {
  luoi
  |> dict.values()
  |> list.filter(fn(l) { list.contains(l.thuc_an, ma) })
  |> list.map(fn(l) { l.ma })
  |> list.sort(string.compare)
}

/// Bậc dinh dưỡng (trophic level), theo công thức thường dùng trong
/// sinh thái học: sinh vật sản xuất = 1, sinh vật tiêu thụ = 1 + trung bình
/// bậc của các con mồi. Trả `Error` nếu chưa có dữ liệu thức ăn.
pub fn bac_dinh_duong(luoi: Luoi, ma: String) -> Result(Float, Nil) {
  tinh_bac(luoi, ma, set.new())
}

fn tinh_bac(luoi: Luoi, ma: String, dang_xet: Set(String)) -> Result(Float, Nil) {
  // `use` của Gleam giúp tránh lồng `case` khi xử lý Result.
  use l <- result.try(dict.get(luoi, ma))
  case l.che_do_an, l.thuc_an {
    TuDuong, _ -> Ok(1.0)
    _, [] -> Error(Nil)
    _, moi -> {
      let dang_xet = set.insert(dang_xet, ma)
      let cac_bac =
        moi
        // Bỏ qua cạnh tạo vòng (A ăn B, B ăn A) để không đệ quy vô hạn.
        |> list.filter(fn(m) { !set.contains(dang_xet, m) })
        |> list.filter_map(fn(m) { tinh_bac(luoi, m, dang_xet) })
      case cac_bac {
        [] -> Error(Nil)
        _ -> Ok(1.0 +. float.sum(cac_bac) /. int.to_float(list.length(cac_bac)))
      }
    }
  }
}

/// Tìm chuỗi thức ăn ngắn nhất (BFS) theo chiều dòng năng lượng:
/// từ `tu` (bị ăn) tới `den` (kẻ ăn).
pub fn chuoi(luoi: Luoi, tu: String, den: String) -> Result(List(String), Nil) {
  bfs(luoi, den, [[tu]], set.from_list([tu]))
}

fn bfs(
  luoi: Luoi,
  dich: String,
  hang_doi: List(List(String)),
  da_tham: Set(String),
) -> Result(List(String), Nil) {
  case hang_doi {
    [] -> Error(Nil)
    [duong, ..con_lai] -> {
      // Đường đi được lưu ngược: phần tử đầu là nút hiện tại.
      let assert [hien_tai, ..] = duong
      case hien_tai == dich {
        True -> Ok(list.reverse(duong))
        False -> {
          let ke =
            ke_an(luoi, hien_tai)
            |> list.filter(fn(k) { !set.contains(da_tham, k) })
          let moi = list.map(ke, fn(k) { [k, ..duong] })
          let da_tham = list.fold(ke, da_tham, set.insert)
          bfs(luoi, dich, list.append(con_lai, moi), da_tham)
        }
      }
    }
  }
}

/// Chuỗi thức ăn dài nhất trong lưới, bắt đầu từ một sinh vật sản xuất.
pub fn chuoi_dai_nhat(luoi: Luoi) -> List(String) {
  luoi
  |> dict.values()
  |> list.filter(fn(l) { l.che_do_an == TuDuong })
  // Thứ tự duyệt Dict khác nhau giữa các nền: sắp theo mã để hòa thì vẫn
  // chọn cùng một chuỗi.
  |> list.sort(fn(a, b) { string.compare(a.ma, b.ma) })
  |> list.map(fn(l) { dfs_dai_nhat(luoi, l.ma, set.new()) })
  |> list.fold([], fn(tot_nhat, c) {
    case list.length(c) > list.length(tot_nhat) {
      True -> c
      False -> tot_nhat
    }
  })
}

fn dfs_dai_nhat(luoi: Luoi, ma: String, da_tham: Set(String)) -> List(String) {
  let da_tham = set.insert(da_tham, ma)
  let duoi =
    ke_an(luoi, ma)
    |> list.filter(fn(k) { !set.contains(da_tham, k) })
    |> list.map(fn(k) { dfs_dai_nhat(luoi, k, da_tham) })
    |> list.fold([], fn(tot, c) {
      case list.length(c) > list.length(tot) {
        True -> c
        False -> tot
      }
    })
  [ma, ..duoi]
}

/// Mô phỏng tuyệt chủng dây chuyền: xóa `ma` khỏi hệ sinh thái, rồi lặp
/// lại việc xóa mọi loài đã mất *toàn bộ* nguồn thức ăn, tới khi ổn định.
/// Trả về các loài bị kéo theo, theo thứ tự biến mất.
pub fn tuyet_chung_day_chuyen(luoi: Luoi, ma: String) -> List(String) {
  lan_truyen(luoi, set.from_list([ma]), [])
  |> list.reverse()
}

fn lan_truyen(luoi: Luoi, da_mat: Set(String), ket_qua: List(String)) {
  let dot_moi =
    luoi
    |> dict.values()
    |> list.filter(fn(l) {
      !set.contains(da_mat, l.ma)
      && l.thuc_an != []
      && list.all(l.thuc_an, fn(m) { set.contains(da_mat, m) })
    })
    |> list.map(fn(l) { l.ma })
    |> list.sort(string.compare)
  case dot_moi {
    [] -> ket_qua
    _ ->
      lan_truyen(
        luoi,
        list.fold(dot_moi, da_mat, set.insert),
        list.append(list.reverse(dot_moi), ket_qua),
      )
  }
}

/// Xếp hạng "loài then chốt" (keystone): loài nào biến mất thì kéo theo
/// nhiều loài nhất. Hòa thì xét số loài trực tiếp ăn nó.
pub fn loai_then_chot(luoi: Luoi) -> List(#(String, Int, Int)) {
  luoi
  |> dict.keys()
  |> list.map(fn(ma) {
    #(
      ma,
      list.length(tuyet_chung_day_chuyen(luoi, ma)),
      list.length(ke_an(luoi, ma)),
    )
  })
  |> list.sort(fn(a, b) {
    int.compare(b.1, a.1)
    |> order.break_tie(int.compare(b.2, a.2))
    |> order.break_tie(string.compare(a.0, b.0))
  })
}
