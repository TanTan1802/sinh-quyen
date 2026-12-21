//// Lệnh CLI cho quan hệ hỗ trợ: `cong-sinh`, `thu-phan`, `ho-sinh`.

import gleam/float
import gleam/int
import gleam/list
import gleam/result
import gleam/string
import sinh_quyen/cong_sinh.{type DoiTac, type QuanHe} as cs
import sinh_quyen/hien_thi.{so_2, ten}
import sinh_quyen/ho_sinh as hs
import sinh_quyen/loai.{type Loai}
import sinh_quyen/luoi_thuc_an as lta

// ── cong-sinh ───────────────────────────────────────────────────────

pub fn tong_quan(ds: List(Loai), luoi: lta.Luoi, qs: List(QuanHe)) -> String {
  let nhom =
    cs.cac_kieu()
    |> list.filter_map(fn(k) {
      case list.filter(qs, fn(q) { cs.kieu(q) == k }) {
        [] -> Error(Nil)
        cung -> {
          let dong = list.map(cung, dong_quan_he(ds, _))
          Ok(string.join(
            [
              "▸ "
                <> cs.kieu_sang_chuoi(k)
                <> " · "
                <> int.to_string(list.length(cung)),
              ..dong
            ],
            "\n",
          ))
        }
      }
    })
  let then_chot =
    cs.then_chot(luoi, qs)
    |> list.filter(fn(x) { x.1 > x.2 })
    |> list.take(6)
    |> list.map(fn(x) {
      "  "
      <> string.pad_end(ten(ds, x.0), 24, " ")
      <> " kéo theo "
      <> int.to_string(x.1)
      <> " loài (chỉ tính lưới thức ăn: "
      <> int.to_string(x.2)
      <> ")"
    })
  [
    "🤝 QUAN HỆ HỖ TRỢ GIỮA CÁC LOÀI · "
      <> int.to_string(list.length(qs))
      <> " quan hệ",
    "   (+ có lợi, 0 không ảnh hưởng, − bị hại · ⚓ = bắt buộc: thiếu đối tác thì không sinh sản được)",
    "",
    string.join(nhom, "\n\n"),
    "",
    "🔗 LOÀI THEN CHỐT KHI TÍNH CẢ CỘNG SINH BẮT BUỘC",
    string.join(then_chot, "\n"),
    "   💡 Một loài nhỏ, không ai ăn, vẫn có thể là then chốt. Lưới thức ăn chỉ thấy năng lượng đi từ cây lên. Mất loài thụ phấn bắt buộc thì cây không ra hạt, rồi mọi loài sống nhờ cây mất theo (tuyệt chủng đồng hành, co-extinction).",
    "",
    "Xem thêm: cong-sinh <mã> · thu-phan · ho-sinh <mã1> <mã2>",
  ]
  |> string.join("\n")
}

fn dong_quan_he(ds: List(Loai), q: QuanHe) -> String {
  let neo = fn(b) {
    case b {
      True -> " ⚓"
      False -> ""
    }
  }
  "  "
  <> ten(ds, q.a)
  <> " ("
  <> cs.dau(q.len_a)
  <> neo(q.a_can_b)
  <> ") ⇄ "
  <> ten(ds, q.b)
  <> " ("
  <> cs.dau(q.len_b)
  <> neo(q.b_can_a)
  <> ") · "
  <> cs.co_che_sang_chuoi(q.co_che)
  <> "\n      "
  <> q.ghi
}

pub fn mot_loai(
  ds: List(Loai),
  luoi: lta.Luoi,
  qs: List(QuanHe),
  l: Loai,
) -> String {
  case cs.doi_tac(qs, l.ma) {
    [] ->
      l.ten
      <> " chưa có quan hệ hỗ trợ nào trong dữ liệu. Thử: gleam run -- cong-sinh"
    dt -> {
      let mat = cs.tuyet_chung_toan_dien(luoi, qs, l.ma)
      [
        "🤝 " <> string.uppercase(l.ten) <> " VÀ CÁC ĐỐI TÁC",
        ..list.map(dt, dong_doi_tac(ds, _))
      ]
      |> list.append(["", ..ve_tuyet_chung(ds, l.ten, mat)])
      |> string.join("\n")
    }
  }
}

/// Một dòng mô tả đối tác, dùng cho `cong-sinh <mã>` và `xem <mã>`.
pub fn dong_doi_tac(ds: List(Loai), d: DoiTac) -> String {
  let phu_thuoc = case d.can, d.duoc_can {
    True, True -> " · hai bên phụ thuộc bắt buộc"
    True, False -> " · ⚓ cần đối tác này"
    False, True -> " · đối tác này cần nó"
    False, False -> ""
  }
  "  "
  <> cs.dau(d.nhan)
  <> " "
  <> ten(ds, d.ma)
  <> " · "
  <> cs.co_che_sang_chuoi(d.quan_he.co_che)
  <> " · "
  <> cs.kieu_sang_chuoi(cs.kieu(d.quan_he))
  <> phu_thuoc
}

/// Mô tả tuyệt chủng đồng hành, dùng chung cho `tuyet-chung` và
/// `cong-sinh <mã>`.
pub fn ve_tuyet_chung(
  ds: List(Loai),
  ten_goc: String,
  mat: List(#(String, cs.LyDo)),
) -> List(String) {
  case mat {
    [] -> [
      "Nếu " <> ten_goc <> " biến mất, không loài nào mất hẳn đối tác bắt buộc.",
    ]
    _ -> [
      "🤝 Tính cả cộng sinh bắt buộc, nếu "
        <> ten_goc
        <> " biến mất thì "
        <> int.to_string(list.length(mat))
        <> " loài mất theo:",
      ..list.index_map(mat, fn(x, i) {
        let ly_do = case x.1 {
          cs.HetThucAn -> "hết thức ăn"
          cs.MatDoiTac(c, doi) ->
            "mất đối tác "
            <> cs.co_che_sang_chuoi(c)
            <> " bắt buộc ("
            <> string.join(list.map(doi, ten(ds, _)), ", ")
            <> ")"
        }
        "  " <> int.to_string(i + 1) <> ". " <> ten(ds, x.0) <> " · " <> ly_do
      })
    ]
  }
}

// ── thu-phan ────────────────────────────────────────────────────────

pub fn thu_phan(ds: List(Loai), qs: List(QuanHe)) -> String {
  let m = cs.mang_thu_phan(qs)
  let rong = 6
  let viet_tat = fn(ma) { string.slice(ten(ds, ma), 0, rong - 1) }
  let dau_cot =
    string.pad_end("", 18, " ")
    <> string.concat(
      list.map(m.con, fn(c) { string.pad_end(viet_tat(c), rong, " ") }),
    )
  let hang =
    list.map(m.cay, fn(c) {
      string.pad_end(ten(ds, c), 18, " ")
      <> string.concat(
        list.map(m.con, fn(p) {
          case cs.co_lien_ket(m, c, p) {
            True -> string.pad_end("■", rong, " ")
            False -> string.pad_end("·", rong, " ")
          }
        }),
      )
    })
  let bac = fn(p) { list.count(m.cay, fn(c) { cs.co_lien_ket(m, c, p) }) }
  let da_nang_truoc = m.con
  let chuyen_hoa_truoc = list.reverse(m.con)
  let duong = fn(thu_tu) {
    cs.suc_chiu_dung(m, thu_tu)
    |> list.map(fn(x) {
      "    − "
      <> string.pad_end(ten(ds, x.0), 20, " ")
      <> " → "
      <> int.to_string(x.1)
      <> "/"
      <> int.to_string(list.length(m.cay))
      <> " cây mất hết loài thụ phấn"
    })
  }
  let mot_doi_tac =
    m.cay
    |> list.filter(fn(c) { list.count(m.con, cs.co_lien_ket(m, c, _)) == 1 })
    |> list.map(ten(ds, _))
  [
    "🐝 MẠNG THỤ PHẤN · "
      <> int.to_string(list.length(m.cay))
      <> " cây × "
      <> int.to_string(list.length(m.con))
      <> " loài thụ phấn · "
      <> int.to_string(list.length(set_lk(m)))
      <> " liên kết",
    "   (hàng và cột xếp theo số liên kết giảm dần)",
    "",
    dau_cot,
    ..hang
  ]
  |> list.append([
    "",
    "   Độ kết nối C = L / (cây × con) = " <> so_2(cs.do_ket_noi(m)),
    "   Độ lồng NODF = "
      <> so_2(cs.nodf(m))
      <> " / 100 (0 = không lồng, 100 = lồng hoàn hảo)",
    "   Số cây mỗi loài thụ phấn ghé: "
      <> string.join(
      list.map(m.con, fn(p) { ten(ds, p) <> " " <> int.to_string(bac(p)) }),
      " · ",
    ),
    "   Cây chỉ có MỘT loài thụ phấn: " <> string.join(mot_doi_tac, ", "),
    "",
    "📉 SỨC CHỊU ĐỰNG (Memmott và cộng sự, 2004): xóa dần loài thụ phấn",
    "   Xóa loài đa năng trước:",
    ..duong(da_nang_truoc)
  ])
  |> list.append(["   Xóa loài chuyên hóa trước:", ..duong(chuyen_hoa_truoc)])
  |> list.append([
    "",
    "💡 Mạng thụ phấn thật thường LỒNG NHAU: loài chuyên hóa dùng những cây mà loài đa năng cũng dùng. Nhờ vậy mất loài chuyên hóa ít gây hại, còn mất loài đa năng (ở đây là ong nội) thì nhiều cây mất cùng lúc.",
    "   Ngoại lệ là các cặp cộng sinh bắt buộc tách riêng như sung – ong sung. Chúng không được ai 'dự phòng', nên mất một bên là mất cả hai.",
    "⚠ Mạng nhỏ, chỉ để minh họa. Mạng thật có hàng trăm loài và nhiều cây được côn trùng khác thụ phấn.",
  ])
  |> string.join("\n")
}

fn set_lk(m: cs.Mang) -> List(#(String, String)) {
  list.flat_map(m.cay, fn(c) {
    m.con
    |> list.filter(cs.co_lien_ket(m, c, _))
    |> list.map(fn(p) { #(c, p) })
  })
}

// ── ho-sinh ─────────────────────────────────────────────────────────

pub fn huong_dan() -> String {
  "Cách dùng: gleam run -- ho-sinh <mã1> <mã2> [h=<số>] [b=<số>] [nam=<số>] [x0=<số>] [y0=<số>]

Mô phỏng hai loài hỗ trợ nhau:
  dx/dt = x·(r₁ − a₁·x + b₁·y/(1 + h·b₁·y))
  dy/dt = y·(r₂ − a₂·y + b₂·x/(1 + h·b₂·x))

Hai loài phải có quan hệ trong dữ liệu (xem: gleam run -- cong-sinh).
Loài phụ thuộc bắt buộc có r = −0.1 (thiếu đối tác thì suy giảm), loài
không bắt buộc có r = 0.5 và sức chứa K = r/a = 50.

  h=0      Lợi ích tuyến tính, không bão hòa (thử để thấy bùng nổ)
  b=0.05   Lợi ích trên mỗi cá thể đối tác
  x0, y0   Số cá thể ban đầu (mặc định 20)

Ví dụ:
  gleam run -- ho-sinh sung ong-sung
  gleam run -- ho-sinh sung ong-sung x0=2 y0=2
  gleam run -- ho-sinh sen ong-mat h=0"
}

pub fn chay(
  _ds: List(Loai),
  qs: List(QuanHe),
  la: Loai,
  lb: Loai,
  tuy_chon: List(String),
) -> String {
  case list.find(cs.doi_tac(qs, la.ma), fn(d) { d.ma == lb.ma }) {
    Error(Nil) ->
      la.ten
      <> " và "
      <> lb.ten
      <> " không có quan hệ hỗ trợ trong dữ liệu. Thử: gleam run -- cong-sinh "
      <> la.ma
    Ok(d) ->
      case doc_tuy_chon(tuy_chon) {
        Error(sai) -> "Tùy chọn không hợp lệ: " <> sai <> "\n\n" <> huong_dan()
        Ok(tc) -> bao_cao(la, lb, d, tc)
      }
  }
}

type TuyChon {
  TuyChon(h: Float, b: Float, nam: Float, x0: Float, y0: Float)
}

fn doc_tuy_chon(ds: List(String)) -> Result(TuyChon, String) {
  list.try_fold(ds, TuyChon(1.0, 0.05, 200.0, 20.0, 20.0), fn(tc, s) {
    case string.split_once(s, "=") {
      Ok(#(khoa, gia_tri)) ->
        case so(gia_tri), khoa {
          Ok(v), "h" if v >=. 0.0 -> Ok(TuyChon(..tc, h: v))
          Ok(v), "b" if v >. 0.0 -> Ok(TuyChon(..tc, b: v))
          Ok(v), "nam" if v >. 0.0 -> Ok(TuyChon(..tc, nam: v))
          Ok(v), "x0" if v >. 0.0 -> Ok(TuyChon(..tc, x0: v))
          Ok(v), "y0" if v >. 0.0 -> Ok(TuyChon(..tc, y0: v))
          _, _ -> Error(s)
        }
      Error(Nil) -> Error(s)
    }
  })
}

fn so(s: String) -> Result(Float, Nil) {
  float.parse(s)
  |> result.lazy_or(fn() { int.parse(s) |> result.map(int.to_float) })
}

const r_bat_buoc = -0.1

const r_tu_do = 0.5

const a_mac_dinh = 0.01

/// Tham số mô hình từ quan hệ: bên phụ thuộc bắt buộc có r < 0; lợi ích
/// b > 0 nếu có lợi, 0 nếu trung tính, −b/5 nếu bị hại.
pub fn tham_so(d: DoiTac, b: Float, h: Float) -> hs.ThamSo {
  let r = fn(can) {
    case can {
      True -> r_bat_buoc
      False -> r_tu_do
    }
  }
  let he_so = fn(t) {
    case t {
      cs.Loi -> b
      cs.TrungTinh -> 0.0
      cs.Hai -> 0.0 -. b /. 5.0
    }
  }
  let q = d.quan_he
  // Từ phía loài đang xét (`la`) và đối tác (`lb`).
  let nhan_doi_tac = case q.a == d.ma {
    True -> q.len_a
    False -> q.len_b
  }
  hs.ThamSo(
    r1: r(d.can),
    a1: a_mac_dinh,
    b1: he_so(d.nhan),
    r2: r(d.duoc_can),
    a2: a_mac_dinh,
    b2: he_so(nhan_doi_tac),
    h:,
  )
}

fn bao_cao(la: Loai, lb: Loai, d: DoiTac, tc: TuyChon) -> String {
  let p = tham_so(d, tc.b, tc.h)
  let kq = hs.mo_phong(p, tc.x0, tc.y0, tc.nam, 0.05, 400)
  let #(xc, yc) = hs.cuoi(kq)
  let chuoi_x = list.map(kq.diem, fn(t) { t.1 })
  let chuoi_y = list.map(kq.diem, fn(t) { t.2 })
  let dong_loai = fn(
    l: Loai,
    r: Float,
    a: Float,
    b: Float,
    can: Bool,
    khac: String,
  ) {
    "   "
    <> l.ten
    <> ": r = "
    <> so_2(r)
    <> case can {
      True -> " (bắt buộc: suy giảm nếu thiếu " <> khac <> ")"
      False -> " (sống được một mình, K = " <> so_2(r /. a) <> ")"
    }
    <> " · a = "
    <> so_2(a)
    <> " · b = "
    <> float.to_string(float.to_precision(b, 3))
  }
  let ket_thuc = fn(v: Float) {
    case kq.bung_no, v <=. 0.0 {
      True, _ -> "↑ vô hạn"
      _, True -> "☠ đã mất"
      _, False -> so_2(v)
    }
  }
  let ve = fn(ten_l, chuoi, v) {
    "   "
    <> string.pad_end(ten_l, 22, " ")
    <> hien_thi.tia_lua(chuoi, 40)
    <> "  "
    <> ket_thuc(v)
  }
  let cb = hs.can_bang(p)
  let dong_cb =
    list.map(cb, fn(c) {
      "   ("
      <> so_2(c.x)
      <> "; "
      <> so_2(c.y)
      <> ") · "
      <> case c.loai {
        hs.OnDinh -> "ổn định (hút)"
        hs.YenNgua -> "yên ngựa"
        hs.KhongOnDinh -> "không ổn định"
      }
    })
  let hai_bat_buoc = d.can && d.duoc_can
  let nguong = case hai_bat_buoc {
    True -> hs.nguong(p, 200.0, 500.0)
    False -> Error(Nil)
  }
  let giai_thich = case
    hs.bung_no_ly_thuyet(p),
    hai_bat_buoc,
    d.can || d.duoc_can
  {
    True, _, _ -> [
      "💥 BÙNG NỔ: h = 0 nên lợi ích tăng tuyến tính theo đối tác, và b₁·b₂ = "
        <> float.to_string(float.to_precision(p.b1 *. p.b2, 5))
        <> " > a₁·a₂ = "
        <> float.to_string(float.to_precision(p.a1 *. p.a2, 5))
        <> ".",
      "   Hai loài kéo nhau tăng mãi. May (1981) gọi đó là \"cuộc truy hoan của lợi ích qua lại\" (orgy of mutual benefaction).",
      "   Ngoài tự nhiên lợi ích luôn bão hòa: một bông hoa chỉ cần đủ phấn, một con ong chỉ uống được ngần ấy mật. Bỏ h=0 để thấy hệ ổn định trở lại.",
    ]
    False, True, _ -> [
      "⚓ CỘNG SINH BẮT BUỘC → HIỆU ỨNG ALLEE",
      "   Mỗi loài một mình đều suy giảm (r < 0). Hai loài chỉ đứng vững khi cả hai đủ đông để nuôi nhau.",
      case nguong {
        Ok(n) ->
          "   Ngưỡng sụp đổ: bắt đầu cùng nhau dưới ~"
          <> so_2(n)
          <> " cá thể mỗi loài thì CẢ HAI cùng mất (thử x0=2 y0=2)."
        Error(Nil) ->
          "   Với tham số này không có ngưỡng: cả hai luôn cùng sống hoặc luôn cùng chết."
      },
      "   💡 Điểm yên ngựa là ranh giới. Mất sinh cảnh có thể đẩy quần thể qua ranh giới đó dù chưa ai bị săn bắt, và khi đó cả cặp sụp đổ dù vẫn còn cá thể. Phải bảo tồn cả hai cùng lúc.",
    ]
    False, False, True -> [
      "⚓ MỘT BÊN BẮT BUỘC: loài bắt buộc chỉ tồn tại khi có đối tác, còn đối tác sống được một mình.",
      "   Bảo tồn loài bắt buộc mà quên đối tác của nó thì công cốc.",
    ]
    False, False, False -> {
      let tang = fn(v, r, a) { { v /. { r /. a } -. 1.0 } *. 100.0 }
      let pt = fn(v) {
        case v >=. 0.0 {
          True -> "+" <> so_2(v) <> "%"
          False -> so_2(v) <> "%"
        }
      }
      let so_sanh =
        "   So với sức chứa khi sống một mình: "
        <> la.ten
        <> " "
        <> pt(tang(xc, p.r1, p.a1))
        <> " · "
        <> lb.ten
        <> " "
        <> pt(tang(yc, p.r2, p.a2))
      case cs.kieu(d.quan_he) {
        cs.LoiDung -> [
          "🎭 LỢI DỤNG: một bên được lợi, bên kia chịu thiệt.",
          so_sanh,
          "   Bên chịu thiệt vẫn tồn tại vì nó có nguồn sống khác, và thiệt hại bão hòa ở 1/h. Nếu thiệt hại tối đa vượt r của nó, đối tác quá đông có thể đẩy nó tới diệt vong.",
        ]
        cs.HoiSinh -> [
          "🪶 HỘI SINH: một bên được lợi, bên kia không được cũng không mất.",
          so_sanh,
        ]
        _ -> [
          "🤝 HỢP TÁC: mỗi loài vẫn sống được một mình, nhưng có nhau thì đông hơn.",
          so_sanh,
          "   Lợi ích bão hòa (h > 0) giữ hệ ổn định. Thử h=0 để thấy điều ngược lại.",
        ]
      }
    }
  }
  [
    "🤝 HỖ SINH · "
      <> la.ten
      <> " ⇄ "
      <> lb.ten
      <> " · "
      <> cs.kieu_sang_chuoi(cs.kieu(d.quan_he))
      <> " · "
      <> cs.co_che_sang_chuoi(d.quan_he.co_che),
    "   dx/dt = x·(r₁ − a₁x + b₁y/(1 + h·b₁y)) · dy/dt = y·(r₂ − a₂y + b₂x/(1 + h·b₂x)) · RK4",
    dong_loai(la, p.r1, p.a1, p.b1, d.can, lb.ten),
    dong_loai(lb, p.r2, p.a2, p.b2, d.duoc_can, la.ten),
    "   h = "
      <> so_2(p.h)
      <> case p.h >. 0.0 {
      True -> " → lợi ích tối đa 1/h = " <> so_2(1.0 /. p.h)
      False -> " → lợi ích tuyến tính, không bão hòa"
    },
    "",
    "   "
      <> so_2(tc.nam)
      <> " năm từ ("
      <> so_2(tc.x0)
      <> "; "
      <> so_2(tc.y0)
      <> "):",
    ve(la.ten, chuoi_x, xc),
    ve(lb.ten, chuoi_y, yc),
    "",
    "⚖ ĐIỂM CÂN BẰNG (" <> la.ten <> "; " <> lb.ten <> ")",
  ]
  |> list.append(case hs.bung_no_ly_thuyet(p) {
    True -> [
      "   Không có điểm cân bằng nội: các đường đẳng tăng không cắt nhau.",
    ]
    False -> dong_cb
  })
  |> list.append(["", ..giai_thich])
  |> list.append([
    "",
    "📖 " <> d.quan_he.ghi,
    "⚠ Tham số minh họa, không phải số đo thực địa.",
  ])
  |> string.join("\n")
}
