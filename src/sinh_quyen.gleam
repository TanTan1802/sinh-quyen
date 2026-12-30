//// Sinh Quyển: công cụ dòng lệnh để khám phá động vật và thực vật, từ thời
//// tiền sử tới Sách Đỏ hôm nay.
////
//// Chạy: gleam run -- <lệnh> [tham số]

import gleam/float
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/string
import sinh_quyen/cong_sinh
import sinh_quyen/dia_chat
import sinh_quyen/do_vui
import sinh_quyen/du_lieu
import sinh_quyen/du_lieu/anh
import sinh_quyen/du_lieu/bai_viet
import sinh_quyen/hien_thi.{danh_sach, danh_ten, nhan, ten}
import sinh_quyen/lenh_bao_ton
import sinh_quyen/lenh_can_huyet
import sinh_quyen/lenh_cau_truc
import sinh_quyen/lenh_cong_sinh
import sinh_quyen/lenh_luoi_dong
import sinh_quyen/lenh_ngau_nhien
import sinh_quyen/lenh_on_dinh
import sinh_quyen/lenh_phan_ung
import sinh_quyen/lenh_quan_the
import sinh_quyen/lenh_tien_su
import sinh_quyen/loai.{type Loai, DaTuyetChung, HienDai, HoaThachSong}
import sinh_quyen/luoi_thuc_an as lta
import sinh_quyen/phan_loai
import sinh_quyen/so

@external(erlang, "sinh_quyen_ffi", "argv")
@external(javascript, "./sinh_quyen_node.mjs", "argv")
fn argv() -> List(String)

pub fn main() -> Nil {
  io.println(chay(argv()))
}

/// Toàn bộ logic CLI là một hàm thuần: danh sách tham số vào, chuỗi ra.
/// Nhờ vậy test được dễ dàng mà không cần bắt stdout.
pub fn chay(args: List(String)) -> String {
  let ds = du_lieu.tat_ca()
  let song = du_lieu.dang_song()
  let luoi = lta.tao(song)
  let qs = du_lieu.quan_he()
  let mot = fn(ma, f) { voi_loai(ds, ma, f) }
  let hai = fn(a, b, f) { mot(a, fn(la) { mot(b, fn(lb) { f(la, lb) }) }) }
  case args {
    [] | ["tro-giup"] | ["help"] -> tro_giup()
    // ── Tra cứu ──
    ["danh-sach"] -> danh_sach(ds)
    ["danh-sach", "dong-vat"] -> danh_sach(loc_gioi(song, loai.DongVat))
    ["danh-sach", "thuc-vat"] -> danh_sach(loc_gioi(song, loai.ThucVat))
    ["danh-sach", "nam"] -> danh_sach(loc_gioi(song, loai.Nam))
    ["danh-sach", "tien-su"] ->
      danh_sach(list.filter(ds, fn(l) { !loai.dang_song(l) }))
    ["xem", ma] -> mot(ma, xem(_, luoi, ds, qs))
    ["tim", ..tu] -> tim(ds, string.join(tu, " "))
    ["do-vui"] -> do_vui.ve(do_vui.tao_de(ds, 1, 10), 1)
    ["do-vui", so] ->
      case int.parse(so) {
        Ok(h) -> do_vui.ve(do_vui.tao_de(ds, h, 10), h)
        Error(_) -> "Cách dùng: gleam run -- do-vui [số bộ đề]"
      }
    // ── Phân loại ──
    ["cay"] -> phan_loai.ve(phan_loai.dung_cay(ds))
    ["cay", "dong-vat"] ->
      phan_loai.ve(phan_loai.dung_cay(loc_gioi(ds, loai.DongVat)))
    ["cay", "thuc-vat"] ->
      phan_loai.ve(phan_loai.dung_cay(loc_gioi(ds, loai.ThucVat)))
    ["cay", "nam"] -> phan_loai.ve(phan_loai.dung_cay(loc_gioi(ds, loai.Nam)))
    ["ho-hang", a, b] -> hai(a, b, phan_loai.mo_ta_ho_hang)
    // ── Sinh thái ──
    ["chuoi", a, b] -> hai(a, b, fn(_, _) { chuoi(luoi, ds, a, b) })
    ["chuoi-dai-nhat"] ->
      "Chuỗi thức ăn dài nhất:\n  " <> ve_chuoi(ds, lta.chuoi_dai_nhat(luoi))
    ["tuyet-chung", ma] -> mot(ma, tuyet_chung(luoi, ds, qs, _))
    ["then-chot"] -> then_chot(luoi, ds, qs)
    // ── Cộng sinh & thụ phấn ──
    ["cong-sinh"] -> lenh_cong_sinh.tong_quan(ds, luoi, qs)
    ["cong-sinh", ma] -> mot(ma, lenh_cong_sinh.mot_loai(ds, luoi, qs, _))
    ["thu-phan"] -> lenh_cong_sinh.thu_phan(ds, qs)
    ["ho-sinh"] -> lenh_cong_sinh.huong_dan()
    ["ho-sinh", a, b, ..tuy_chon] ->
      hai(a, b, fn(la, lb) { lenh_cong_sinh.chay(ds, qs, la, lb, tuy_chon) })
    ["quan-the"] -> lenh_quan_the.huong_dan(ds)
    ["quan-the", a, b, ..tuy_chon] ->
      hai(a, b, fn(moi, san) {
        lenh_quan_the.chay(ds, luoi, moi, san, tuy_chon)
      })
    ["can-huyet", "tro-giup"] -> lenh_can_huyet.huong_dan()
    ["can-huyet", ..tuy_chon] -> lenh_can_huyet.chay(du_lieu.tat_ca(), tuy_chon)
    ["ngau-nhien", "tro-giup"] -> lenh_ngau_nhien.huong_dan()
    ["ngau-nhien", ..tuy_chon] ->
      lenh_ngau_nhien.chay(du_lieu.tat_ca(), tuy_chon)
    ["cau-truc", "tro-giup"] -> lenh_cau_truc.huong_dan()
    ["cau-truc", ..tuy_chon] -> lenh_cau_truc.chay(tuy_chon)
    ["phan-ung", "tro-giup"] -> lenh_phan_ung.huong_dan()
    ["phan-ung", ..tuy_chon] -> lenh_phan_ung.chay(tuy_chon)
    ["on-dinh", "tro-giup"] -> lenh_on_dinh.huong_dan()
    ["on-dinh", "ngau-nhien", "tro-giup"] -> lenh_on_dinh.huong_dan_ngau_nhien()
    ["on-dinh", "ngau-nhien", ..tuy_chon] ->
      lenh_on_dinh.chay_ngau_nhien(tuy_chon)
    ["on-dinh", ..tuy_chon] -> lenh_on_dinh.chay(ds, luoi, qs, tuy_chon)
    ["luoi-dong", "tro-giup"] -> lenh_luoi_dong.huong_dan()
    ["luoi-dong", ..tuy_chon] -> lenh_luoi_dong.chay(ds, luoi, qs, tuy_chon)
    // ── Tiền sử ──
    ["dong-thoi-gian"] -> lenh_tien_su.dong_thoi_gian(ds)
    ["ky", ma] -> lenh_tien_su.ky(ds, ma)
    ["cung-thoi", a, b] -> hai(a, b, lenh_tien_su.cung_thoi)
    ["hoa-thach-song"] -> lenh_tien_su.hoa_thach_song(ds)
    // ── Bảo tồn ──
    ["bao-ton"] -> lenh_bao_ton.bao_cao(ds)
    ["sach-do"] -> lenh_bao_ton.sach_do_tat_ca(ds)
    ["sach-do", muc] -> lenh_bao_ton.sach_do(song, muc)
    ["de-doa"] -> lenh_bao_ton.de_doa(ds)
    ["bao-ve"] -> lenh_bao_ton.bao_ve(ds)
    ["uu-tien"] -> lenh_bao_ton.uu_tien(ds, False)
    ["uu-tien", "tat-ca"] -> lenh_bao_ton.uu_tien(ds, True)
    ["tuyet-chung-vn"] -> lenh_bao_ton.tuyet_chung_vn(ds)
    _ -> "Không hiểu lệnh: " <> string.join(args, " ") <> "\n\n" <> tro_giup()
  }
}

fn tro_giup() -> String {
  "🌿 SINH QUYỂN: động vật & thực vật từ tiền sử tới Sách Đỏ (viết bằng Gleam)

Cách dùng: gleam run -- <lệnh>

TRA CỨU
  danh-sach [dong-vat|thuc-vat|nam|tien-su]  Liệt kê các loài
  xem <mã>                               Hồ sơ chi tiết một loài
  tim <từ khóa>                          Tìm theo tên, họ, và trong bài viết
  do-vui [số]                            Phiếu đố vui 10 câu (có đáp án), mỗi số một bộ đề
PHÂN LOẠI
  cay [dong-vat|thuc-vat|nam]            Cây phân loại (Giới → Loài, † = tuyệt chủng)
  ho-hang <mã1> <mã2>                    Hai loài gần nhau tới đâu?
SINH THÁI
  chuoi <mã1> <mã2>                      Năng lượng đi từ mã1 tới mã2 qua những ai?
  chuoi-dai-nhat                         Chuỗi thức ăn dài nhất
  tuyet-chung <mã>                       Mô phỏng tuyệt chủng dây chuyền
  then-chot                              Xếp hạng loài then chốt
  quan-the <mồi> <kẻ săn> [tùy chọn]     Lotka–Volterra cho một cặp mồi – kẻ săn
  quan-the <mồi> <kẻ săn> ngau-nhien     Bản ngẫu nhiên (Gillespie): bao lâu thì mất một loài
  quan-the <mồi> <kẻ săn> manh-song      Nhiều mảnh sống nối nhau bằng di cư (Huffaker)
  quan-the <mồi> <kẻ săn> luoi           Lưới 2 chiều: sóng xoắn ốc của mồi và kẻ săn
  quan-the <mồi> <kẻ săn> luoi ngau-nhien  Lưới 2 chiều có nhiễu: nhiễu phá vỡ hay sinh ra xoắn ốc
  quan-the <mồi> <kẻ săn> nguon-hut      Mảnh nguồn – mảnh hút: phá mảnh nào thì mất nhiều nhất
  luoi-dong [bo=<mã>] [san=<mã>:<e>]     Lotka–Volterra cho CẢ lưới thức ăn
  on-dinh [hs=<γ>] [quet]                Ổn định của lưới: phổ trị riêng, May, định luật elip
  on-dinh ngau-nhien [s=] [pm=]          Phổ trị riêng của ma trận ngẫu nhiên và elip
  cau-truc [ho-sinh|san-moi] [ket-noi]   Cấu trúc lồng / mô-đun và ổn định (Thébault & Fontaine)
  phan-ung [gammarus|bythotrephes]       Ước lượng phản ứng chức năng từ thí nghiệm cho ăn thật, chọn mô hình bằng AIC
  phan-ung tep=<csv|json> T=<giờ>        … từ dữ liệu cho ăn của bạn (xuat= để ghi bộ có sẵn ra CSV / JSON)
  ngau-nhien [mã] [n=] [th=] [svg=]     Quần thể nhỏ & may rủi (Gillespie), MVP, ảnh SVG
  can-huyet [mã] [B=] [ne=] [nhap=]     Cận huyết, vòng xoáy tuyệt chủng, cứu hộ di truyền
CỘNG SINH & THỤ PHẤN
  cong-sinh [mã]                         Cộng sinh, hợp tác, hội sinh; tuyệt chủng đồng hành
  thu-phan                               Mạng thụ phấn: độ lồng NODF, sức chịu đựng
  ho-sinh <mã1> <mã2> [tùy chọn]         Động lực hai loài hỗ trợ nhau (ngưỡng Allee)
TIỀN SỬ
  dong-thoi-gian                         538 triệu năm sự sống & 5 lần đại tuyệt chủng
  ky <cambri|...|jura|phan-trang|de-tu>  Ai sống ở kỷ đó?
  cung-thoi <mã1> <mã2>                  Hai loài có từng sống cùng thời?
  hoa-thach-song                         Những dòng dõi sống sót từ thời xa xưa
BẢO TỒN
  bao-ton                                Tổng quan Sách Đỏ IUCN
  sach-do [cr|en|vu|ex|lc|dd]            Danh sách theo mức đe dọa
  de-doa                                 Phân tích các mối đe dọa
  bao-ve                                 Nhóm bảo vệ theo pháp luật VN (TT 85/2025/TT-BNNMT)
  uu-tien [tat-ca]                       Xếp hạng EDGE với ED thật từ cây phát sinh có định tuổi
  tuyet-chung-vn                         Loài đã mất tại Việt Nam

Ví dụ:
  gleam run -- xem sao-la
  gleam run -- ho-hang gigantopithecus vuon-cao-vit
  gleam run -- cung-thoi t-rex ca-sau-xiem
  gleam run -- tuyet-chung sung
  gleam run -- tuyet-chung ong-sung
  gleam run -- ho-sinh sung ong-sung
  gleam run -- quan-the chuot-dong ran-rao pha"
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

fn tim(ds: List(Loai), tu: String) -> String {
  let tu = string.lowercase(string.trim(tu))
  let kq =
    list.filter(ds, fn(l) {
      string.contains(string.lowercase(l.ten), tu)
      || string.contains(string.lowercase(loai.ten_khoa_hoc(l)), tu)
      || string.contains(l.ma, tu)
      || string.contains(string.lowercase(l.phan_loai.ho), tu)
    })
  // Tìm thêm trong nội dung bài viết: mỗi loài lấy mục đầu tiên có từ khóa.
  let trong_bai =
    list.filter_map(ds, fn(l) {
      use b <- result.try(bai_viet.cua(l.ma))
      use #(muc, doan) <- result.map(
        list.find_map([#("Tóm tắt", b.tom_tat), ..b.muc], fn(m) {
          trich(m.1, tu, 36) |> result.map(fn(t) { #(m.0, t) })
        }),
      )
      "  ▸ " <> l.ten <> " (" <> l.ma <> ") · " <> muc <> "\n    " <> doan
    })
  case kq, trong_bai, tu {
    _, _, "" -> "Cách dùng: gleam run -- tim <từ khóa>"
    [], [], _ -> "Không tìm thấy loài nào khớp '" <> tu <> "'."
    _, _, _ ->
      [
        case kq {
          [] -> ""
          _ -> danh_sach(kq)
        },
        case trong_bai {
          [] -> ""
          _ ->
            "📖 TRONG BÀI VIẾT ("
            <> int.to_string(list.length(trong_bai))
            <> " loài)\n"
            <> string.join(trong_bai, "\n")
        },
      ]
      |> list.filter(fn(x) { x != "" })
      |> string.join("\n\n")
  }
}

/// Đoạn trích quanh lần xuất hiện đầu tiên của `tu` (đã viết thường) trong
/// `doan`, mỗi bên tối đa `rong` ký tự, có "…" khi bị cắt.
pub fn trich(doan: String, tu: String, rong: Int) -> Result(String, Nil) {
  use #(truoc, _) <- result.map(string.split_once(string.lowercase(doan), tu))
  let vt = string.length(truoc)
  let dai = string.length(doan)
  let bd = int.max(0, vt - rong)
  let kt = int.min(dai, vt + string.length(tu) + rong)
  let dau = case bd > 0 {
    True -> "…"
    False -> ""
  }
  let cuoi = case kt < dai {
    True -> "…"
    False -> ""
  }
  let giua = string.slice(doan, bd, kt - bd)
  // Bỏ nửa chữ ở hai đầu chỗ cắt.
  let giua = case bd > 0, string.split_once(giua, " ") {
    True, Ok(#(_, sau)) -> sau
    _, _ -> giua
  }
  let giua = case kt < dai {
    True ->
      case list.reverse(string.split(giua, " ")) {
        [_, ..con] if con != [] -> string.join(list.reverse(con), " ")
        _ -> giua
      }
    False -> giua
  }
  dau <> string.trim(giua) <> cuoi
}

fn xem(
  l: Loai,
  luoi: lta.Luoi,
  ds: List(Loai),
  qs: List(cong_sinh.QuanHe),
) -> String {
  let p = l.phan_loai
  let co_khong = fn(b) {
    case b {
      True -> "Có ★"
      False -> "Không"
    }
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
    nhan("Đặc hữu VN") <> co_khong(l.dac_huu_vn),
    nhan("Dinh dưỡng") <> loai.che_do_an_sang_chuoi(l.che_do_an),
    ..list.append(lenh_bao_ton.dong_bao_ve(l), lenh_bao_ton.dong_ed(l))
  ]
  let thoi_gian = case l.nien_dai {
    HienDai -> []
    HoaThachSong(tu:, dong_doi:) -> [
      nhan("Hóa thạch sống")
      <> dong_doi
      <> " có từ ~"
      <> dia_chat.dinh_dang(tu)
      <> " triệu năm trước",
    ]
    DaTuyetChung(tu:, den:) -> [
      nhan("Niên đại")
      <> dia_chat.dinh_dang(tu)
      <> " → "
      <> dia_chat.dinh_dang(den)
      <> " triệu năm trước (⏰ "
      <> dia_chat.dong_ho_24h(tu)
      <> " → "
      <> dia_chat.dong_ho_24h(den)
      <> ")",
    ]
  }
  let sinh_thai = case loai.dang_song(l) {
    False -> []
    True -> {
      let bac = case lta.bac_dinh_duong(luoi, l.ma) {
        Ok(b) -> so.viet(float.to_precision(b, 2))
        Error(Nil) -> "(chưa đủ dữ liệu)"
      }
      let an = case l.che_do_an {
        loai.TuDuong -> []
        loai.PhanGiai -> [
          nhan("Vai trò")
          <> "Sinh vật phân giải: trả chất dinh dưỡng về đất, không nằm trên chuỗi ăn",
        ]
        _ -> [nhan("Ăn") <> danh_ten(ds, l.thuc_an)]
      }
      [
        [nhan("Bậc dinh dưỡng") <> bac],
        an,
        [nhan("Bị ăn bởi") <> danh_ten(ds, lta.ke_an(luoi, l.ma))],
        case cong_sinh.doi_tac(qs, l.ma) {
          [] -> []
          dt -> [
            nhan("Đối tác"),
            ..list.map(dt, lenh_cong_sinh.dong_doi_tac(ds, _))
          ]
        },
      ]
      |> list.flatten()
    }
  }
  let bao_ton = case l.moi_de_doa, l.noi_bao_ton, l.tuyet_chung_vn {
    [], [], None -> []
    de_doa, noi, mat -> {
      let dd = case de_doa {
        [] -> []
        _ -> [
          nhan("Mối đe dọa")
          <> {
            de_doa |> list.map(loai.moi_de_doa_sang_chuoi) |> string.join(", ")
          },
        ]
      }
      let nb = case noi {
        [] -> []
        _ -> [nhan("Bảo tồn tại") <> string.join(noi, "; ")]
      }
      let m = case mat {
        Some(nam) -> [nhan("Mất tại VN") <> "năm " <> int.to_string(nam)]
        None -> []
      }
      list.flatten([dd, nb, m])
    }
  }
  let ghi = case l.ghi_chu {
    Some(g) -> ["", "💡 " <> g]
    None -> []
  }
  list.flatten([dong, thoi_gian, sinh_thai, bao_ton, ghi, bai(l), anh_nguon(l)])
  |> string.join("\n")
}

/// Bài viết chi tiết (docs/bai), ngắt dòng cho vừa màn hình.
fn bai(l: Loai) -> List(String) {
  case bai_viet.cua(l.ma) {
    Error(Nil) -> []
    Ok(b) ->
      list.flatten([
        ["", "📖 BÀI VIẾT", ..ngat(b.tom_tat, 76, "  ")],
        list.flat_map(b.muc, fn(m) {
          ["", "  ▸ " <> m.0, ..ngat(m.1, 76, "    ")]
        }),
      ])
  }
}

/// Ngắt một đoạn văn thành các dòng không quá `rong` ký tự, mỗi dòng có lề.
pub fn ngat(doan: String, rong: Int, le: String) -> List(String) {
  let #(dong, hien) =
    string.split(doan, " ")
    |> list.filter(fn(t) { t != "" })
    |> list.fold(#([], ""), fn(acc, tu) {
      let #(xong, dang) = acc
      case dang {
        "" -> #(xong, tu)
        _ ->
          case string.length(dang) + 1 + string.length(tu) > rong {
            True -> #([dang, ..xong], tu)
            False -> #(xong, dang <> " " <> tu)
          }
      }
    })
  let tat = case hien {
    "" -> dong
    _ -> [hien, ..dong]
  }
  tat |> list.reverse |> list.map(fn(d) { le <> d })
}

/// Ảnh thật (iNaturalist, Wikimedia Commons) và nơi đọc thêm.
fn anh_nguon(l: Loai) -> List(String) {
  case anh.cua(l.ma) {
    Error(Nil) -> []
    Ok(a) -> {
      let co = fn(s, dong) {
        case s {
          "" -> []
          _ -> [dong]
        }
      }
      let tam =
        list.map(a.anh, fn(t) {
          nhan("Ảnh")
          <> "docs/anh/"
          <> t.tep
          <> " · "
          <> t.tac_gia
          <> " · "
          <> t.giay_phep
          <> " · "
          <> t.nguon
          <> " · "
          <> t.trang
        })
      list.flatten([
        ["", "📷 ẢNH VÀ NGUỒN"],
        case tam {
          [] -> [nhan("Ảnh") <> "chưa tìm được ảnh có giấy phép mở"]
          _ -> tam
        },
        co(a.wiki, nhan("Wikipedia") <> a.wiki),
        co(a.wiki_vi, nhan("Wikipedia VN") <> a.wiki_vi),
        co(a.natgeo, nhan("Nat Geo") <> a.natgeo),
      ])
    }
  }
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
      <> ". Thử đổi chiều xem? (Loài tiền sử không nằm trong lưới thức ăn.)"
  }
}

fn tuyet_chung(
  luoi: lta.Luoi,
  ds: List(Loai),
  qs: List(cong_sinh.QuanHe),
  l: Loai,
) -> String {
  let thuc_an = tuyet_chung_thuc_an(luoi, ds, l)
  let tat_ca = cong_sinh.tuyet_chung_toan_dien(luoi, qs, l.ma)
  case
    loai.dang_song(l),
    list.length(tat_ca) > list.length(lta.tuyet_chung_day_chuyen(luoi, l.ma))
  {
    True, True ->
      thuc_an
      <> "\n\n"
      <> string.join(lenh_cong_sinh.ve_tuyet_chung(ds, l.ten, tat_ca), "\n")
    _, _ -> thuc_an
  }
}

fn tuyet_chung_thuc_an(luoi: lta.Luoi, ds: List(Loai), l: Loai) -> String {
  let luu_y =
    "\n\n⚠ Lưu ý: lưới thức ăn đã được giản lược. Ngoài tự nhiên, nhiều loài ăn hàng chục nguồn khác nhau nên khó mất hết thức ăn như vậy. Mô phỏng chỉ cho thấy loài nào PHỤ THUỘC nhiều vào loài bị mất."
  case loai.dang_song(l), lta.tuyet_chung_day_chuyen(luoi, l.ma) {
    False, _ ->
      l.ten
      <> " đã tuyệt chủng từ thời tiền sử, không nằm trong lưới thức ăn hiện tại."
    True, [] ->
      "Nếu "
      <> l.ten
      <> " biến mất, không loài nào trong dữ liệu mất hết nguồn thức ăn.\n"
      <> "(Nhưng hệ sinh thái thật phức tạp hơn nhiều: thụ phấn, phát tán hạt, cân bằng quần thể...)"
    True, mat ->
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
      <> luu_y
  }
}

fn then_chot(
  luoi: lta.Luoi,
  ds: List(Loai),
  qs: List(cong_sinh.QuanHe),
) -> String {
  let cong_sinh_dau = case cong_sinh.then_chot(luoi, qs) {
    [#(ma, n, chi_an), ..] if n > chi_an ->
      "\n\n🤝 Tính cả cộng sinh bắt buộc, đứng đầu là "
      <> ten(ds, ma)
      <> ": kéo theo "
      <> int.to_string(n)
      <> " loài (chỉ qua lưới thức ăn: "
      <> int.to_string(chi_an)
      <> "). Xem: gleam run -- cong-sinh"
    _ -> ""
  }
  then_chot_thuc_an(luoi, ds) <> cong_sinh_dau
}

fn then_chot_thuc_an(luoi: lta.Luoi, ds: List(Loai)) -> String {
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
