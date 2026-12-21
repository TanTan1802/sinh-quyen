//// Sinh Quyển: công cụ dòng lệnh để khám phá động vật và thực vật Việt Nam.
////
//// Chạy: gleam run -- <lệnh> [tham số]

import gleam/float
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
import gleam/string
import sinh_quyen/bao_ton
import sinh_quyen/du_lieu
import sinh_quyen/loai.{type Loai}
import sinh_quyen/luoi_thuc_an as lta
import sinh_quyen/phan_loai

@external(javascript, "./sinh_quyen_ffi.mjs", "argv")
fn argv() -> List(String)

pub fn main() -> Nil {
  io.println(chay(argv()))
}

/// Toàn bộ logic CLI là một hàm thuần: danh sách tham số vào, chuỗi ra.
/// Nhờ vậy test được dễ dàng mà không cần bắt stdout.
pub fn chay(args: List(String)) -> String {
  let ds = du_lieu.tat_ca()
  let luoi = lta.tao(ds)
  case args {
    [] | ["tro-giup"] | ["help"] -> tro_giup()
    ["danh-sach"] -> danh_sach(ds)
    ["danh-sach", "dong-vat"] -> danh_sach(loc_gioi(ds, loai.DongVat))
    ["danh-sach", "thuc-vat"] -> danh_sach(loc_gioi(ds, loai.ThucVat))
    ["xem", ma] -> voi_loai(ds, ma, fn(l) { xem(l, luoi, ds) })
    ["tim", ..tu] -> tim(ds, string.join(tu, " "))
    ["cay"] -> phan_loai.ve(phan_loai.dung_cay(ds))
    ["cay", "dong-vat"] ->
      phan_loai.ve(phan_loai.dung_cay(loc_gioi(ds, loai.DongVat)))
    ["cay", "thuc-vat"] ->
      phan_loai.ve(phan_loai.dung_cay(loc_gioi(ds, loai.ThucVat)))
    ["ho-hang", a, b] ->
      voi_loai(ds, a, fn(la) {
        voi_loai(ds, b, fn(lb) { phan_loai.mo_ta_ho_hang(la, lb) })
      })
    ["chuoi", a, b] ->
      voi_loai(ds, a, fn(_) { voi_loai(ds, b, fn(_) { chuoi(luoi, ds, a, b) }) })
    ["chuoi-dai-nhat"] ->
      "Chuỗi thức ăn dài nhất:\n  " <> ve_chuoi(ds, lta.chuoi_dai_nhat(luoi))
    ["tuyet-chung", ma] -> voi_loai(ds, ma, fn(l) { tuyet_chung(luoi, ds, l) })
    ["then-chot"] -> then_chot(luoi, ds)
    ["bao-ton"] -> bao_ton_bao_cao(ds)
    _ -> "Không hiểu lệnh: " <> string.join(args, " ") <> "\n\n" <> tro_giup()
  }
}

fn tro_giup() -> String {
  "🌿 SINH QUYỂN: khám phá động vật & thực vật Việt Nam (viết bằng Gleam)

Cách dùng: gleam run -- <lệnh>

  danh-sach [dong-vat|thuc-vat]   Liệt kê các loài
  xem <mã>                        Hồ sơ chi tiết một loài
  tim <từ khóa>                   Tìm theo tên Việt, tên khoa học, mã
  cay [dong-vat|thuc-vat]         Vẽ cây phân loại (Giới → Loài)
  ho-hang <mã1> <mã2>             Hai loài gần nhau tới đâu?
  chuoi <mã1> <mã2>               Năng lượng đi từ mã1 tới mã2 qua những ai?
  chuoi-dai-nhat                  Chuỗi thức ăn dài nhất trong dữ liệu
  tuyet-chung <mã>                Mô phỏng tuyệt chủng dây chuyền
  then-chot                       Xếp hạng loài then chốt của hệ sinh thái
  bao-ton                         Thống kê Sách Đỏ IUCN

Ví dụ:
  gleam run -- xem sao-la
  gleam run -- ho-hang ho bao-hoa-mai
  gleam run -- chuoi lua ran-ho-mang-chua
  gleam run -- tuyet-chung lua"
}

fn loc_gioi(ds: List(Loai), g: loai.Gioi) -> List(Loai) {
  list.filter(ds, fn(l) { l.phan_loai.gioi == g })
}

/// Tìm loài theo mã. Nếu không có, gợi ý mã gần giống.
fn voi_loai(ds: List(Loai), ma: String, f: fn(Loai) -> String) -> String {
  case list.find(ds, fn(l) { l.ma == ma }) {
    Ok(l) -> f(l)
    Error(Nil) -> {
      let goi_y =
        ds
        |> list.filter(fn(l) {
          string.contains(l.ma, ma) || string.contains(ma, l.ma)
        })
        |> list.map(fn(l) { l.ma })
      case goi_y {
        [] -> "Không có loài mã '" <> ma <> "'. Thử: gleam run -- danh-sach"
        _ ->
          "Không có loài mã '"
          <> ma
          <> "'. Có phải bạn muốn: "
          <> string.join(goi_y, ", ")
          <> "?"
      }
    }
  }
}

fn ten(ds: List(Loai), ma: String) -> String {
  case list.find(ds, fn(l) { l.ma == ma }) {
    Ok(l) -> l.ten
    Error(Nil) -> ma
  }
}

fn dong_tom_tat(l: Loai) -> String {
  let bieu_tuong = case l.phan_loai.gioi {
    loai.DongVat -> "🐾"
    loai.ThucVat -> "🌱"
  }
  let dac_huu = case l.dac_huu_vn {
    True -> " ★"
    False -> ""
  }
  bieu_tuong
  <> " "
  <> string.pad_end(l.ma, 18, " ")
  <> string.pad_end(l.ten <> dac_huu, 30, " ")
  <> loai.ten_khoa_hoc(l)
}

fn danh_sach(ds: List(Loai)) -> String {
  list.map(ds, dong_tom_tat)
  |> list.append([
    "",
    int.to_string(list.length(ds)) <> " loài · ★ = đặc hữu Việt Nam",
  ])
  |> string.join("\n")
}

fn tim(ds: List(Loai), tu: String) -> String {
  let tu = string.lowercase(tu)
  let kq =
    list.filter(ds, fn(l) {
      string.contains(string.lowercase(l.ten), tu)
      || string.contains(string.lowercase(loai.ten_khoa_hoc(l)), tu)
      || string.contains(l.ma, tu)
      || string.contains(string.lowercase(l.phan_loai.ho), tu)
    })
  case kq {
    [] -> "Không tìm thấy loài nào khớp '" <> tu <> "'."
    _ -> danh_sach(kq)
  }
}

fn xem(l: Loai, luoi: lta.Luoi, ds: List(Loai)) -> String {
  let p = l.phan_loai
  let danh_ten = fn(mas: List(String)) {
    case mas {
      [] -> "(chưa có dữ liệu)"
      _ -> mas |> list.map(ten(ds, _)) |> string.join(", ")
    }
  }
  let bac = case lta.bac_dinh_duong(luoi, l.ma) {
    Ok(b) -> float.to_string(float.to_precision(b, 2))
    Error(Nil) -> "(chưa đủ dữ liệu)"
  }
  let dong = [
    "━━ " <> string.uppercase(l.ten) <> " ━━",
    nhan("Tên khoa học") <> loai.ten_khoa_hoc(l),
    nhan("Giới") <> loai.gioi_sang_chuoi(p.gioi),
    nhan("Ngành") <> p.nganh,
    nhan("Lớp") <> p.lop,
    nhan("Bộ") <> p.bo,
    nhan("Họ") <> p.ho,
    nhan("IUCN") <> loai.tinh_trang_sang_chuoi(l.tinh_trang),
    nhan("Đặc hữu VN")
      <> case l.dac_huu_vn {
      True -> "Có ★"
      False -> "Không"
    },
    nhan("Dinh dưỡng") <> loai.che_do_an_sang_chuoi(l.che_do_an),
    nhan("Bậc dinh dưỡng") <> bac,
  ]
  let an = case l.che_do_an {
    loai.TuDuong -> []
    _ -> [nhan("Ăn") <> danh_ten(l.thuc_an)]
  }
  let bi_an = [nhan("Bị ăn bởi") <> danh_ten(lta.ke_an(luoi, l.ma))]
  let ghi = case l.ghi_chu {
    Some(g) -> ["", "💡 " <> g]
    None -> []
  }
  list.flatten([dong, an, bi_an, ghi]) |> string.join("\n")
}

fn nhan(s: String) -> String {
  string.pad_end(s, 15, " ") <> ": "
}

fn ve_chuoi(ds: List(Loai), mas: List(String)) -> String {
  mas |> list.map(ten(ds, _)) |> string.join(" → ")
}

fn chuoi(luoi: lta.Luoi, ds: List(Loai), a: String, b: String) -> String {
  case lta.chuoi(luoi, a, b) {
    Ok(c) ->
      "Chuỗi thức ăn ("
      <> int.to_string(list.length(c))
      <> " mắt xích):\n  "
      <> ve_chuoi(ds, c)
    Error(Nil) ->
      "Không có chuỗi thức ăn nào đưa năng lượng từ "
      <> ten(ds, a)
      <> " tới "
      <> ten(ds, b)
      <> ". Thử đổi chiều xem?"
  }
}

fn tuyet_chung(luoi: lta.Luoi, ds: List(Loai), l: Loai) -> String {
  case lta.tuyet_chung_day_chuyen(luoi, l.ma) {
    [] ->
      "Nếu "
      <> l.ten
      <> " biến mất, không loài nào trong dữ liệu mất hết nguồn thức ăn.\n"
      <> "(Nhưng hệ sinh thái thật phức tạp hơn nhiều: thụ phấn, phát tán hạt, cân bằng quần thể...)"
    mat ->
      "☠ Nếu "
      <> l.ten
      <> " biến mất, "
      <> int.to_string(list.length(mat))
      <> " loài sẽ mất toàn bộ nguồn thức ăn theo dây chuyền:\n"
      <> {
        mat
        |> list.index_map(fn(m, i) {
          "  " <> int.to_string(i + 1) <> ". " <> ten(ds, m)
        })
        |> string.join("\n")
      }
  }
}

fn then_chot(luoi: lta.Luoi, ds: List(Loai)) -> String {
  let dau = "Loài then chốt (xóa đi thì kéo theo bao nhiêu loài):\n"
  dau
  <> {
    lta.loai_then_chot(luoi)
    |> list.filter(fn(x) { x.1 > 0 || x.2 > 1 })
    |> list.take(10)
    |> list.map(fn(x) {
      let #(ma, keo_theo, ke_an) = x
      "  "
      <> string.pad_end(ten(ds, ma), 22, " ")
      <> " kéo theo "
      <> int.to_string(keo_theo)
      <> " · bị "
      <> int.to_string(ke_an)
      <> " loài ăn trực tiếp"
    })
    |> string.join("\n")
  }
}

fn bao_ton_bao_cao(ds: List(Loai)) -> String {
  let tk = bao_ton.thong_ke(ds)
  let ty_le = tk.bi_de_doa * 100 / tk.tong
  [
    "📕 BÁO CÁO BẢO TỒN",
    "Tổng: "
      <> int.to_string(tk.tong)
      <> " loài ("
      <> int.to_string(tk.dong_vat)
      <> " động vật, "
      <> int.to_string(tk.thuc_vat)
      <> " thực vật) · đặc hữu VN: "
      <> int.to_string(tk.dac_huu),
    "Bị đe dọa (CR+EN+VU): "
      <> int.to_string(tk.bi_de_doa)
      <> " loài ≈ "
      <> int.to_string(ty_le)
      <> "%",
    "",
    bao_ton.bieu_do(tk),
    "",
    "Nguy cấp nhất:",
    ..list.map(bao_ton.danh_sach_do(ds), fn(l) {
      "  "
      <> string.slice(loai.tinh_trang_sang_chuoi(l.tinh_trang), 0, 2)
      <> "  "
      <> l.ten
    })
  ]
  |> string.join("\n")
}
