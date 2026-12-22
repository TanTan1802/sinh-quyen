//// Lệnh CLI `luoi-dong`: Lotka–Volterra cho cả lưới thức ăn, kèm thí
//// nghiệm loại bỏ / săn bắt loài và so sánh với kịch bản gốc.

import gleam/dict
import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/set
import gleam/string
import sinh_quyen/bieu_do
import sinh_quyen/cong_sinh.{type QuanHe} as cs
import sinh_quyen/hien_thi.{so_2}
import sinh_quyen/loai.{type Loai}
import sinh_quyen/luoi_dong.{type KetQua, type Nut} as ld
import sinh_quyen/luoi_thuc_an as lta

pub type ThiNghiem {
  ThiNghiem(
    nam: Float,
    bo: List(String),
    san: List(#(String, Float)),
    /// Thời gian xử lý Holling II, áp dụng cho mọi kẻ săn.
    h: Float,
    /// Mật độ mồi cho nửa hiệu quả tìm kiếm (Holling III).
    xn: Float,
    /// Mức cản trở giữa kẻ săn cùng loài (Beddington–DeAngelis).
    c: Float,
    /// Phản ứng phụ thuộc tỉ lệ (Arditi–Ginzburg).
    ag: Bool,
    /// γ: cường độ hỗ sinh (0 = tắt).
    hs: Float,
    /// h_m: bão hòa của lợi ích hỗ sinh.
    hsh: Float,
    /// Các quan hệ hỗ sinh đang dùng ([] khi hs = 0).
    quan_he: List(QuanHe),
    /// Tệp ảnh SVG để lưu biểu đồ ("" = không lưu).
    svg: String,
  )
}

const dt = 0.1

pub fn huong_dan() -> String {
  "🕸  LƯỚI THỨC ĂN ĐỘNG: Lotka–Volterra tổng quát cho cả hệ sinh thái

Cách dùng: gleam run -- luoi-dong [tùy chọn...]

  nam=300            số năm mô phỏng
  bo=ho              loại bỏ một loài ngay từ đầu (lặp lại được, hoặc bo=ho,bao-hoa-mai)
  san=ho:0.05        con người săn bắt một loài với cường độ e (lặp lại được)
  h=0.5              thời gian xử lý mồi Holling loại II (mặc định 0 = loại I)
                     kẻ săn nhiều mồi chia thời gian: F = β·x·y / (1 + h·Σ βₖxₖ)
  xn=1               Holling loại III: mồi hiếm (x ≪ xn) khó tìm, kẻ săn chuyển
                     sang mồi đông hơn. Nhân β với s = x/(x + xn)
  c=0.5              Beddington–DeAngelis: kẻ săn cùng loài cản trở nhau,
                     mẫu số cộng thêm c·x_kẻ_săn
  ag                 Arditi–Ginzburg: lượng ăn chỉ phụ thuộc tỉ lệ mồi/kẻ săn
                     (cần c > 0 và h > 0; bỏ số hạng 1 trong mẫu số)
  hs=1            Hỗ sinh: thêm quan hệ thụ phấn, phát tán hạt, nấm rễ...
                     vào lưới. Mỗi loài nhận Mᵢ = Σ γxⱼ / (1 + h_m·Σ γxⱼ).
                     Loài phụ thuộc bắt buộc có r < 0 khi thiếu đối tác.
  hsh=1              Bão hòa của lợi ích hỗ sinh (tối đa 1/h_m). hsh=0 là
                     tuyến tính, có thể bùng nổ (May 1981)

Ví dụ:
  gleam run -- luoi-dong
  gleam run -- luoi-dong bo=dieu-hau
  gleam run -- luoi-dong bo=sung
  gleam run -- luoi-dong san=ran-rao:0.02 san=dieu-hau:0.02
  gleam run -- luoi-dong h=0.5
  gleam run -- luoi-dong h=0.5 san=ho:0.05
  gleam run -- luoi-dong h=0.5 xn=1
  gleam run -- luoi-dong h=0.5 c=0.5
  gleam run -- luoi-dong h=0.5 c=0.5 ag
  gleam run -- luoi-dong hs=1
  gleam run -- luoi-dong hs=1 bo=ong-sung
  gleam run -- luoi-dong hs=1 hsh=0"
}

// ── Đọc tùy chọn ─────────────────────────────────────────────────────

fn doc_so(s: String) -> Result(Float, Nil) {
  case float.parse(s) {
    Ok(f) -> Ok(f)
    Error(Nil) -> int.parse(s) |> result.map(int.to_float)
  }
}

fn doc_tuy_chon(
  args: List(String),
  hop_le: set.Set(String),
) -> Result(ThiNghiem, String) {
  let kiem_ma = fn(ma) {
    case set.contains(hop_le, ma) {
      True -> Ok(ma)
      False ->
        Error(
          "'"
          <> ma
          <> "' không nằm trong lưới thức ăn (loài phải ăn hoặc bị ăn bởi loài khác).",
        )
    }
  }
  list.try_fold(
    args,
    ThiNghiem(300.0, [], [], 0.0, 0.0, 0.0, False, 0.0, 1.0, [], ""),
    fn(tn, arg) {
      case string.split_once(arg, "=") {
        Ok(#("nam", v)) ->
          case doc_so(v) {
            Ok(n) if n >. 0.0 && n <=. 2000.0 -> Ok(ThiNghiem(..tn, nam: n))
            _ -> Error("'nam' phải là số trong khoảng (0, 2000].")
          }
        Ok(#("h", v)) ->
          case doc_so(v) {
            Ok(h) if h >=. 0.0 && h <=. 100.0 -> Ok(ThiNghiem(..tn, h: h))
            _ -> Error("'h' phải là số trong khoảng [0, 100].")
          }
        Ok(#("xn", v)) ->
          case doc_so(v) {
            Ok(x) if x >=. 0.0 && x <=. 1000.0 -> Ok(ThiNghiem(..tn, xn: x))
            _ -> Error("'xn' phải là số trong khoảng [0, 1000].")
          }
        Ok(#("c", v)) ->
          case doc_so(v) {
            Ok(c) if c >=. 0.0 && c <=. 1000.0 -> Ok(ThiNghiem(..tn, c: c))
            _ -> Error("'c' phải là số trong khoảng [0, 1000].")
          }
        Ok(#("hs", v)) ->
          case doc_so(v) {
            Ok(g) if g >=. 0.0 && g <=. 10.0 -> Ok(ThiNghiem(..tn, hs: g))
            _ -> Error("'hs' phải là số trong khoảng [0, 10].")
          }
        Ok(#("hsh", v)) ->
          case doc_so(v) {
            Ok(g) if g >=. 0.0 && g <=. 100.0 -> Ok(ThiNghiem(..tn, hsh: g))
            _ -> Error("'hsh' phải là số trong khoảng [0, 100].")
          }
        Ok(#("bo", v)) -> {
          use mas <- result.try(list.try_map(string.split(v, ","), kiem_ma))
          Ok(ThiNghiem(..tn, bo: list.append(tn.bo, mas)))
        }
        Ok(#("san", v)) ->
          case string.split_once(v, ":") {
            Ok(#(ma, e)) -> {
              use ma <- result.try(kiem_ma(ma))
              case doc_so(e) {
                Ok(e) if e >=. 0.0 ->
                  Ok(ThiNghiem(..tn, san: list.append(tn.san, [#(ma, e)])))
                _ -> Error("Cường độ săn của '" <> ma <> "' phải là số ≥ 0.")
              }
            }
            Error(Nil) ->
              Error("Viết 'san=<mã>:<cường độ>', ví dụ san=ho:0.05.")
          }
        Ok(#("svg", v)) ->
          case string.ends_with(v, ".svg") {
            True -> Ok(ThiNghiem(..tn, svg: v))
            False -> Error("Tên tệp ảnh phải kết thúc bằng .svg")
          }
        Error(Nil) if arg == "ag" -> Ok(ThiNghiem(..tn, ag: True))
        _ -> Error("Không hiểu tùy chọn '" <> arg <> "'.")
      }
    },
  )
  |> result.try(fn(tn) {
    case tn.ag, tn.c >. 0.0, tn.h >. 0.0 {
      False, _, _ | True, True, True -> Ok(tn)
      True, False, _ -> Error("'ag' cần c > 0 (hệ số tỉ lệ). Thử thêm c=0.5.")
      True, True, False ->
        Error(
          "'ag' cần h > 0: không có thời gian xử lý thì một kẻ săn đơn độc ăn vô hạn (x/y → ∞ khi y → 0). Thử thêm h=0.5.",
        )
    }
  })
}

// ── Lệnh chính ───────────────────────────────────────────────────────

/// Đọc tùy chọn và dựng cấu hình mô phỏng (dùng chung với lệnh `on-dinh`).
pub fn chuan_bi(
  luoi: lta.Luoi,
  qs: List(QuanHe),
  args: List(String),
) -> Result(#(ThiNghiem, ld.CauHinh), String) {
  let mas = ld.thanh_vien(luoi)
  let mas_hs = ld.thanh_vien_ho_sinh(luoi, qs)
  use tn <- result.try(doc_tuy_chon(args, set.from_list(mas_hs)))
  use tn <- result.try(
    case tn.hs >. 0.0, list.find(tn.bo, fn(m) { !list.contains(mas, m) }) {
      False, Ok(m) ->
        Error(
          "'"
          <> m
          <> "' chỉ vào lưới qua quan hệ hỗ sinh. Thêm hs=1 để bật hỗ sinh.",
        )
      True, _ -> Ok(ThiNghiem(..tn, quan_he: qs))
      False, Error(Nil) -> Ok(tn)
    },
  )
  Ok(#(
    tn,
    ld.CauHinh(
      ..ld.mac_dinh,
      thoi_gian_xu_ly: tn.h,
      nua_tim_kiem: tn.xn,
      can_tro_ke_san: tn.c,
      ty_le: tn.ag,
      ho_sinh: tn.hs,
      bao_hoa_ho_sinh: tn.hsh,
    ),
  ))
}

pub fn chay(
  ds: List(Loai),
  luoi: lta.Luoi,
  qs: List(QuanHe),
  args: List(String),
) -> String {
  case chuan_bi(luoi, qs, args) {
    Error(loi) ->
      "❌ " <> loi <> "\nXem hướng dẫn: gleam run -- luoi-dong tro-giup"
    Ok(#(tn, ch)) -> {
      let goc_he = ld.dung_ho_sinh(luoi, ch, [], tn.quan_he)
      let goc = ld.mo_phong(goc_he, ld.khoi_dau(goc_he, []), tn.nam, dt, 400)
      case tn.bo, tn.san {
        [], [] ->
          bao_cao_goc(ds, luoi, goc_he, goc, tn)
          <> luu_hinh(ds, goc_he, goc, goc, tn)
        _, _ -> {
          let he = ld.dung_ho_sinh(luoi, ch, tn.san, tn.quan_he)
          let kq = ld.mo_phong(he, ld.khoi_dau(he, tn.bo), tn.nam, dt, 400)
          bao_cao_so_sanh(ds, luoi, he, goc, kq, tn)
          <> luu_hinh(ds, he, goc, kq, tn)
        }
      }
    }
  }
}

fn tieu_de(he: List(Nut), luoi: lta.Luoi, tn: ThiNghiem) -> List(String) {
  let so_canh =
    he |> list.map(fn(n) { list.length(lta.con_moi(luoi, n.ma)) }) |> int.sum
  [
    "🕸  LƯỚI THỨC ĂN ĐỘNG · Lotka–Volterra tổng quát · "
      <> int.to_string(list.length(he))
      <> " loài · "
      <> int.to_string(so_canh)
      <> " quan hệ ăn · "
      <> int.to_string(float.round(tn.nam))
      <> " năm",
    case tn.xn >. 0.0, tn.h >. 0.0 {
      True, _ ->
        "   Holling III · h="
        <> float.to_string(tn.h)
        <> " · xₙ="
        <> float.to_string(tn.xn)
        <> " · F_pq = β·s_q·x_q·x_p / (1 + h·Σₖ βₖsₖxₖ), s = x/(x + xₙ) · RK4 dt="
        <> float.to_string(dt)
      False, True ->
        "   Holling II · h="
        <> float.to_string(tn.h)
        <> " · F_pq = β·x_q·x_p / (1 + h·Σₖ βₖxₖ) · RK4 dt="
        <> float.to_string(dt)
      False, False ->
        "   dxᵢ/dt = xᵢ·(rᵢ + Σⱼ aᵢⱼ·xⱼ) · Holling I · RK4 dt="
        <> float.to_string(dt)
    },
    ..list.append(
      case tn.hs >. 0.0 {
        True -> [
          "   + Hỗ sinh · γ="
          <> float.to_string(tn.hs)
          <> " · h_m="
          <> float.to_string(tn.hsh)
          <> " · Mᵢ = Σⱼ γxⱼ / (1 + h_m·Σⱼ γxⱼ) · "
          <> int.to_string(list.length(tn.quan_he))
          <> " quan hệ hỗ trợ",
        ]
        False -> []
      },
      case tn.c >. 0.0 {
        True -> [
          case tn.ag {
            True ->
              "   + Arditi–Ginzburg · c="
              <> float.to_string(tn.c)
              <> " · mẫu số c·x_p + h·Σβsx (phụ thuộc tỉ lệ mồi / kẻ săn)"
            False ->
              "   + Beddington–DeAngelis · c="
              <> float.to_string(tn.c)
              <> " · mẫu số thêm c·x_p (kẻ săn cùng loài cản trở nhau)"
          },
          "",
        ]
        False -> [""]
      },
    )
  ]
}

fn ten_bac(b: Int) -> String {
  case b {
    1 -> "Bậc 1 · Sinh vật sản xuất"
    2 -> "Bậc 2 · Sinh vật tiêu thụ bậc 1 (ăn thực vật)"
    n -> "Bậc " <> int.to_string(n) <> " · Kẻ săn bậc " <> int.to_string(n - 2)
  }
}

fn bao_cao_goc(
  ds: List(Loai),
  luoi: lta.Luoi,
  he: List(Nut),
  kq: KetQua,
  tn: ThiNghiem,
) -> String {
  let cuoi = ld.cuoi(kq)
  let bang =
    nhom_theo_bac(he)
    |> list.flat_map(fn(nhom) {
      let #(b, cac) = nhom
      [
        ten_bac(b),
        ..list.map(cac, fn(c) {
          let #(i, n) = c
          dong_loai(ds, n, ld.chuoi(kq, i), lay(cuoi, i), dict.get(kq.mat, i))
        })
      ]
    })
  let mat = mat_trong(he, kq)
  let con_song =
    list.zip(he, cuoi)
    |> list.filter(fn(c) { c.1 >. ld.nguong })
    |> list.map(fn(c) { { c.0 }.ma })
  let ghi_mat = case kq.bung_no, mat {
    Some(t), _ -> [
      "💥 BÙNG NỔ ở năm "
      <> so_2(t)
      <> ": sinh khối vượt "
      <> float.to_string(ld.tran_bung_no)
      <> ", mô phỏng dừng lại. Xem phần HỖ SINH bên dưới.",
    ]
    None, [] -> ["✅ Mọi loài cùng tồn tại."]
    None, _ ->
      [
        "☠ "
          <> int.to_string(list.length(mat))
          <> " loài bị loại khỏi hệ ngay cả khi KHÔNG có tác động của con người:",
        ..list.map(mat, fn(c) {
          let #(n, t) = c
          "   "
          <> hien_thi.ten(ds, n.ma)
          <> " (năm "
          <> so_2(t)
          <> "): "
          <> nguyen_nhan(ds, luoi, n, con_song)
        })
      ]
      |> list.append([
        "   💡 Loại trừ cạnh tranh (nguyên lý Gause): hai loài dùng cùng một nguồn sống thì khó cùng tồn tại lâu dài, loài kém hiệu quả hơn bị đẩy ra. Kẻ săn chuyên một nguồn (tê tê chỉ ăn kiến) còn dễ chết đói hơn.",
      ])
  }
  list.flatten([
    tieu_de(he, luoi, tn),
    [
      "   Sinh khối theo thời gian (mỗi loài một thang riêng) → giá trị cuối",
      "",
    ],
    bang,
    [""],
    ghi_mat,
    [""],
    kim_tu_thap(he, cuoi),
    ["", ..on_dinh(ds, he, kq)],
    ghi_holling(ds, he, tn),
    ghi_holling_3(ds, he, cuoi, tn),
    ghi_bd(ds, he, cuoi, tn),
    ghi_ag(ds, he, cuoi, tn),
    ghi_ho_sinh(ds, he, kq, tn),
    [
      "",
      "Thử nghiệm: gleam run -- luoi-dong bo=<mã>  ·  luoi-dong san=<mã>:<cường độ>",
      "⚠ Tham số chung cho mọi loài, chỉ để minh họa, không phải số đo thực địa.",
    ],
  ])
  |> string.join("\n")
}

/// Với Holling II, một kẻ săn dù có vô hạn mồi cũng chỉ ăn được tối đa
/// 1/h, nên tăng trưởng tối đa là ε/h − m. Nếu ε/h ≤ m, loài chắc chắn
/// chết đói, bất kể mồi nhiều đến đâu.
pub fn chet_doi_chac_chan(he: List(Nut)) -> List(Nut) {
  list.filter(he, fn(n) {
    n.con_moi != [] && n.h >. 0.0 && n.hieu_suat /. n.h <=. 0.0 -. n.r
  })
}

/// Các loài đang ở "vùng trú ẩn" của Holling III: còn sống, có kẻ săn,
/// và sinh khối dưới xₙ nên hiệu quả tìm kiếm s = x/(x + xₙ) < 1/2.
pub fn vung_tru_an(
  he: List(Nut),
  x: List(Float),
  xn: Float,
) -> List(#(Nut, Float)) {
  let bi_san =
    he
    |> list.flat_map(fn(n) { list.map(n.con_moi, fn(c) { c.0 }) })
    |> set.from_list
  list.zip(he, x)
  |> list.index_map(fn(c, i) { #(c, i) })
  |> list.filter(fn(c) {
    let #(#(_, v), i) = c
    set.contains(bi_san, i) && v >. ld.nguong && v <. xn
  })
  |> list.map(fn(c) {
    let #(#(n, v), _) = c
    #(n, v /. { v +. xn })
  })
}

fn ghi_holling_3(
  ds: List(Loai),
  he: List(Nut),
  cuoi: List(Float),
  tn: ThiNghiem,
) -> List(String) {
  case tn.xn >. 0.0 {
    False -> []
    True -> {
      let tru_an = vung_tru_an(he, cuoi, tn.xn)
      let chuyen_mot =
        he
        |> list.filter(fn(n) { n.bac >= 3 && list.length(n.con_moi) == 1 })
        |> list.map(fn(n) { hien_thi.ten(ds, n.ma) })
      [
        "",
        "🦎 PHẢN ỨNG CHỨC NĂNG HOLLING III (xₙ = "
          <> float.to_string(tn.xn)
          <> ")",
        "   Tốc độ tấn công nhân với s = x/(x + xₙ): mồi càng hiếm càng khó tìm. Kẻ săn nhiều mồi tự CHUYỂN sang mồi đông hơn (prey switching).",
      ]
      |> list.append(case tru_an {
        [] -> [
          "   Không có con mồi nào đang ở vùng trú ẩn (x < xₙ): mọi con mồi đều đông, loại III gần như loại II.",
        ]
        _ -> [
          "   🛡 "
          <> int.to_string(list.length(tru_an))
          <> " con mồi đang ở VÙNG TRÚ ẨN (x < xₙ, bị săn với dưới nửa hiệu quả): "
          <> tru_an
          |> list.map(fn(c) {
            hien_thi.ten(ds, { c.0 }.ma) <> " (s=" <> so_2(c.1) <> ")"
          })
          |> string.join(", "),
        ]
      })
      |> list.append([
        "   💡 Con mồi hiếm được 'nghỉ' nên khó bị săn tới tuyệt chủng, và đối thủ cạnh tranh của nó cũng không bị dồn tới đường cùng. Vì vậy loại III giúp nhiều loài cùng tồn tại hơn (so sánh: bỏ xn=).",
        "   ⚠ Loại III bảo vệ CON MỒI, không bảo vệ kẻ săn chuyên một loại mồi: khi mồi duy nhất hiếm đi, chúng ăn ít hơn mà không có mồi khác để chuyển sang. Ví dụ ở bậc ≥ 3: "
          <> string.join(chuyen_mot, ", ")
          <> ".",
      ])
    }
  }
}

fn ghi_bd(
  ds: List(Loai),
  he: List(Nut),
  cuoi: List(Float),
  tn: ThiNghiem,
) -> List(String) {
  case tn.c >. 0.0 && !tn.ag {
    False -> []
    True -> {
      let mat =
        ld.mat_do_can_tro(he, cuoi)
        |> list.sort(fn(a, b) { float.compare(b.1, a.1) })
      let theo_bac =
        mat
        |> list.group(fn(c) { { c.0 }.bac })
        |> dict.to_list
        |> list.sort(fn(a, b) { int.compare(a.0, b.0) })
        |> list.map(fn(g) {
          let #(b, cac) = g
          let tb =
            list.fold(cac, 0.0, fn(s, c) { s +. c.1 })
            /. int.to_float(list.length(cac))
          "bậc " <> int.to_string(b) <> ": " <> so_2(tb *. 100.0) <> "%"
        })
      [
        "",
        "🤼 KẺ SĂN CẢN TRỞ NHAU · BEDDINGTON–DeANGELIS (c = "
          <> float.to_string(tn.c)
          <> ")",
        "   Mẫu số cộng thêm c·x_kẻ_săn: cùng loài càng đông thì càng tốn thời gian tranh mồi, giữ lãnh thổ, nên mỗi con ăn ít hơn.",
        "   Lượng ăn bị mất do cản trở, trung bình theo bậc: "
          <> string.join(theo_bac, " · "),
        "   Mất nhiều nhất: "
          <> mat
        |> list.take(3)
        |> list.map(fn(c) {
          hien_thi.ten(ds, { c.0 }.ma) <> " " <> so_2(c.1 *. 100.0) <> "%"
        })
        |> string.join(", "),
        "   💡 Đây là cơ chế TỰ GIỚI HẠN: kẻ săn đông lên thì tự hãm lại trước khi ăn cạn mồi. Dao động tắt nhanh hơn, loại trừ cạnh tranh chậm lại (so sánh: bỏ c=).",
        "   ⚠ Cái giá: ít năng lượng chảy lên bậc trên hơn. Kẻ săn đầu bảng vốn đã thưa, nay càng thưa, nên về lâu dài vẫn có thể biến mất (thử thêm nam=1500).",
      ]
    }
  }
}

fn ghi_ag(
  ds: List(Loai),
  he: List(Nut),
  cuoi: List(Float),
  tn: ThiNghiem,
) -> List(String) {
  case tn.ag {
    False -> []
    True -> {
      // So sánh trên CÙNG trạng thái cuối: cùng tham số nhưng có số hạng 1
      // (Beddington–DeAngelis).
      let he_bd = list.map(he, fn(n) { ld.Nut(..n, ty_le: False) })
      let ke_san =
        he
        |> list.index_map(fn(n, i) { #(n, i) })
        |> list.filter(fn(c) { { c.0 }.con_moi != [] })
      let hoi_phuc = fn(h) {
        list.filter(ke_san, fn(c) {
          ld.tang_truong_khi_hiem(h, cuoi, c.1) >. 0.0
        })
      }
      let ag = hoi_phuc(he)
      let bd = hoi_phuc(he_bd)
      let chi_ag =
        list.filter(ag, fn(c) { !list.contains(bd, c) })
        |> list.map(fn(c) { hien_thi.ten(ds, { c.0 }.ma) })
      let n = int.to_string(list.length(ke_san))
      [
        "",
        "⚖ PHẢN ỨNG TỈ LỆ · ARDITI–GINZBURG (c = "
          <> float.to_string(tn.c)
          <> ")",
        "   Mẫu số c·x_p + h·Σβsx, không có số hạng 1: lượng ăn của mỗi kẻ săn chỉ phụ thuộc tỉ lệ mồi / kẻ săn.",
        "   🌱 Tốc độ tăng trưởng KHI HIẾM (đẩy một loài xuống gần 0, giữ nguyên các loài khác): bao nhiêu kẻ săn tự hồi phục được?",
        "      Arditi–Ginzburg: "
          <> int.to_string(list.length(ag))
          <> "/"
          <> n
          <> " · Beddington–DeAngelis cùng c: "
          <> int.to_string(list.length(bd))
          <> "/"
          <> n,
      ]
      |> list.append(case chi_ag {
        [] -> []
        _ -> ["      Chỉ hồi phục được với AG: " <> string.join(chi_ag, ", ")]
      })
      |> list.append([
        "   💡 LỢI THẾ KHI HIẾM: kẻ săn tụt xuống gần 0 thì tỉ lệ mồi / kẻ săn tăng vọt, nên mỗi con lại ăn gần mức tối đa 1/h dù mồi không nhiều. Theo Beddington–DeAngelis, số hạng 1 giữ lượng ăn khi hiếm ở mức β·x/(1 + β·h·x), bị giới hạn bởi lượng mồi. Vì vậy AG giữ kẻ săn đầu bảng tốt hơn (so sánh: bỏ 'ag').",
        "   ⚠ Mặt trái: c nhỏ thì kẻ săn quá hiệu quả, có thể ăn cạn mồi rồi chết theo (thử c=0.1).",
      ])
    }
  }
}

fn ghi_holling(ds: List(Loai), he: List(Nut), tn: ThiNghiem) -> List(String) {
  case tn.h == 0.0 {
    True -> []
    False -> {
      let doi = chet_doi_chac_chan(he)
      [
        "",
        "🍽  PHẢN ỨNG CHỨC NĂNG HOLLING II (h = " <> float.to_string(tn.h) <> ")",
        "   Mỗi kẻ săn mất thời gian h để xử lý một con mồi, nên ăn tối đa 1/h = "
          <> so_2(1.0 /. tn.h)
          <> " dù mồi nhiều đến đâu.",
        "   Mẫu số chung 1 + h·Σβₖxₖ: kẻ săn nhiều mồi phải chia thời gian, bận ăn loài này thì bớt săn loài kia.",
        "   Tăng trưởng tối đa của kẻ săn = ε/h − m = "
          <> so_2(ld.mac_dinh.hieu_suat /. tn.h)
          <> " − m.",
      ]
      |> list.append(case doi {
        [] -> [
          "   ✅ Mọi kẻ săn đều có ε/h > m: đủ sức sống nếu mồi dồi dào.",
        ]
        _ -> [
          "   ☠ ε/h ≤ m, chắc chắn suy giảm đến tuyệt chủng dù mồi vô hạn (chậm nếu ε/h sát m): "
          <> doi
          |> list.map(fn(n) { hien_thi.ten(ds, n.ma) })
          |> string.join(", "),
        ]
      })
      |> list.append([
        "   💡 h nhỏ làm kẻ săn no sớm, mồi được giải phóng một phần. h lớn thì kẻ săn ăn chậm và đói dần. Bậc thấp có tỷ lệ chết m cao nhất nên chạm ngưỡng ε/h ≤ m trước, rồi kẻ săn bậc trên sụp theo vì mất mồi.",
      ])
    }
  }
}

fn bao_cao_so_sanh(
  ds: List(Loai),
  luoi: lta.Luoi,
  he: List(Nut),
  goc: KetQua,
  kq: KetQua,
  tn: ThiNghiem,
) -> String {
  let cuoi_goc = ld.cuoi(goc)
  let cuoi = ld.cuoi(kq)
  let thay_doi = fn(i) {
    let a = lay(cuoi_goc, i)
    let b = lay(cuoi, i)
    case a >. ld.nguong {
      True -> Ok({ b -. a } /. a *. 100.0)
      False -> Error(Nil)
    }
  }
  let mo_ta_tn =
    list.flatten([
      list.map(tn.bo, fn(m) { "loại bỏ " <> hien_thi.ten(ds, m) }),
      list.map(tn.san, fn(c) {
        "săn " <> hien_thi.ten(ds, c.0) <> " (e=" <> float.to_string(c.1) <> ")"
      }),
    ])
    |> string.join(", ")

  let bang =
    nhom_theo_bac(he)
    |> list.flat_map(fn(nhom) {
      let #(b, cac) = nhom
      [
        ten_bac(b),
        ..list.map(cac, fn(c) {
          let #(i, n) = c
          let delta = case list.contains(tn.bo, n.ma), thay_doi(i) {
            True, _ -> "  (đã loại bỏ)"
            False, Ok(p) -> "  " <> phan_tram(p)
            False, Error(Nil) -> "  (gốc đã mất)"
          }
          dong_loai(ds, n, ld.chuoi(kq, i), lay(cuoi, i), dict.get(kq.mat, i))
          <> delta
        })
      ]
    })

  // Loài mất thêm so với kịch bản gốc.
  let mat_goc = mat_trong(he, goc) |> list.map(fn(c) { { c.0 }.ma })
  let mat_moi =
    mat_trong(he, kq)
    |> list.filter(fn(c) {
      !list.contains(mat_goc, { c.0 }.ma) && !list.contains(tn.bo, { c.0 }.ma)
    })
  let mat_moi_ma = list.map(mat_moi, fn(c) { { c.0 }.ma })

  // Dự đoán tĩnh (chỉ dựa trên cấu trúc lưới) cho các loài bị loại bỏ.
  let tinh =
    tn.bo
    |> list.flat_map(fn(m) {
      case tn.quan_he {
        [] -> lta.tuyet_chung_day_chuyen(luoi, m)
        qs -> cs.tuyet_chung_toan_dien(luoi, qs, m) |> list.map(fn(x) { x.0 })
      }
    })
    |> list.unique()
    |> list.filter(fn(m) { !list.contains(tn.bo, m) })
  let ca_hai = list.filter(mat_moi_ma, list.contains(tinh, _))
  let chi_dong = list.filter(mat_moi_ma, fn(m) { !list.contains(tinh, m) })
  let chi_tinh =
    list.filter(tinh, fn(m) {
      !list.contains(mat_moi_ma, m) && !list.contains(mat_goc, m)
    })
  let danh = fn(mas: List(String)) {
    case mas {
      [] -> "(không có)"
      _ -> mas |> list.map(hien_thi.ten(ds, _)) |> string.join(", ")
    }
  }

  let bien_dong =
    he
    |> list.index_map(fn(n, i) { #(n, thay_doi(i)) })
    |> list.filter_map(fn(c) {
      case c.1 {
        Ok(p) if p >. 20.0 || p <. -20.0 -> Ok(#({ c.0 }.ma, p))
        _ -> Error(Nil)
      }
    })
    |> list.filter(fn(c) {
      !list.contains(tn.bo, c.0) && !list.contains(mat_moi_ma, c.0)
    })
    |> list.sort(fn(a, b) { float.compare(b.1, a.1) })

  let thac = thac_dinh_duong(ds, luoi, he, thay_doi, tn)
  let gian_tiep = tac_dong_gian_tiep(ds, luoi, he, thay_doi, tn, mat_moi_ma)

  list.flatten([
    tieu_de(he, luoi, tn),
    [
      "🧪 Thí nghiệm: " <> mo_ta_tn,
      "   So với kịch bản gốc (không tác động) → % thay đổi sinh khối cuối",
      "",
    ],
    bang,
    [
      "",
      "☠ Mất thêm so với kịch bản gốc: " <> danh(mat_moi_ma),
      "📈📉 Biến động mạnh (>20%): "
        <> case bien_dong {
        [] -> "(không có)"
        _ ->
          bien_dong
          |> list.map(fn(c) { hien_thi.ten(ds, c.0) <> " " <> phan_tram(c.1) })
          |> string.join(", ")
      },
    ],
    thac,
    gian_tiep,
    case tn.bo {
      [] -> []
      _ -> [
        "",
        case tn.quan_he {
          [] ->
            "🔍 So với mô hình TĨNH (lệnh tuyet-chung, chỉ xét ai mất hết thức ăn):"
          _ ->
            "🔍 So với mô hình TĨNH (lệnh tuyet-chung, xét ai mất hết thức ăn hoặc mất đối tác bắt buộc):"
        },
        "   Cả hai cùng dự đoán mất : " <> danh(ca_hai),
        "   Chỉ mô hình động thấy   : " <> danh(chi_dong),
        "   Chỉ mô hình tĩnh dự đoán: " <> danh(chi_tinh),
        case chi_dong, chi_tinh {
          [], [] ->
            "   💡 Hai mô hình khớp nhau: các loài mất đi đều là loài chỉ ăn loài bị loại bỏ. Mô hình động cho thêm thông tin về những loài SUY GIẢM mà chưa mất hẳn (xem phần biến động)."
          _, _ ->
            "   💡 Hai mô hình khác nhau. Mô hình động thấy thêm các hiệu ứng mà cấu trúc lưới không cho thấy: cạnh tranh, giải phóng kẻ săn, chết đói dù vẫn còn chút thức ăn..."
        },
      ]
    },
    [""],
    kim_tu_thap(he, cuoi),
    [
      "",
      "⚠ Tham số chung cho mọi loài, chỉ để minh họa, không phải số đo thực địa.",
    ],
  ])
  |> string.join("\n")
}

/// Tìm thác dinh dưỡng: kẻ săn bị tác động giảm → con mồi của nó tăng →
/// thức ăn của con mồi giảm.
fn thac_dinh_duong(
  ds: List(Loai),
  luoi: lta.Luoi,
  he: List(Nut),
  thay_doi: fn(Int) -> Result(Float, Nil),
  tn: ThiNghiem,
) -> List(String) {
  let chi_so = he |> list.index_map(fn(n, i) { #(n.ma, i) }) |> dict.from_list()
  let d = fn(ma) {
    dict.get(chi_so, ma) |> result.try(thay_doi) |> result.unwrap(0.0)
  }
  let nguon = list.append(tn.bo, list.map(tn.san, fn(c) { c.0 }))
  let chuoi =
    nguon
    |> list.flat_map(fn(p) {
      lta.con_moi(luoi, p)
      |> list.filter(fn(q) { d(q) >. 5.0 })
      |> list.flat_map(fn(q) {
        lta.con_moi(luoi, q)
        |> list.filter(fn(r) { d(r) <. -5.0 })
        |> list.map(fn(r) {
          "   "
          <> hien_thi.ten(ds, p)
          <> " ↓ → "
          <> hien_thi.ten(ds, q)
          <> " "
          <> phan_tram(d(q))
          <> " → "
          <> hien_thi.ten(ds, r)
          <> " "
          <> phan_tram(d(r))
        })
      })
    })
  case chuoi {
    [] -> []
    _ -> [
      "",
      "🌊 THÁC DINH DƯỠNG (trophic cascade): bớt kẻ săn → con mồi tăng → thức ăn của con mồi giảm",
      ..chuoi
    ]
  }
}

/// Phân loại các loài biến động mạnh theo CƠ CHẾ, dựa trên quan hệ của chúng
/// với loài bị tác động (p):
/// - con mồi của p là động vật và tăng → giải phóng kẻ săn trung gian
/// - cùng ăn một con mồi với p và tăng → giải phóng cạnh tranh
/// - không liên hệ trực tiếp với p → lan truyền gián tiếp qua nhiều bước
fn tac_dong_gian_tiep(
  ds: List(Loai),
  luoi: lta.Luoi,
  he: List(Nut),
  thay_doi: fn(Int) -> Result(Float, Nil),
  tn: ThiNghiem,
  mat_moi: List(String),
) -> List(String) {
  let nguon = list.append(tn.bo, list.map(tn.san, fn(c) { c.0 }))
  let la_dong_vat = fn(ma) {
    case dict.get(luoi, ma) {
      Ok(l) -> l.che_do_an != loai.TuDuong
      Error(Nil) -> False
    }
  }
  let ket_qua =
    he
    |> list.index_map(fn(n, i) { #(n.ma, thay_doi(i)) })
    |> list.filter_map(fn(c) {
      case c.1 {
        Ok(d) -> Ok(#(c.0, d))
        Error(Nil) -> Error(Nil)
      }
    })
    |> list.filter(fn(c) {
      !list.contains(nguon, c.0) && !list.contains(mat_moi, c.0)
    })
    |> list.filter_map(fn(c) {
      let #(s, d) = c
      let la_moi_cua =
        list.find(nguon, fn(p) { list.contains(lta.con_moi(luoi, p), s) })
      let canh_tranh_voi =
        list.find(nguon, fn(p) {
          list.any(lta.con_moi(luoi, s), list.contains(lta.con_moi(luoi, p), _))
        })
      let ke_lien = fn(p) {
        list.contains(lta.con_moi(luoi, p), s)
        || list.contains(lta.con_moi(luoi, s), p)
      }
      let ten = hien_thi.ten(ds, _)
      let lan_truyen = fn(s, d) {
        case !list.any(nguon, ke_lien) && { d >. 20.0 || d <. -20.0 } {
          True ->
            Ok(
              "   🔗 Lan truyền gián tiếp: "
              <> ten(s)
              <> " "
              <> phan_tram(d)
              <> ", dù không trực tiếp ăn hay bị ăn bởi loài bị tác động",
            )
          False -> Error(Nil)
        }
      }
      case la_moi_cua, canh_tranh_voi {
        Ok(p), _ if d >. 10.0 ->
          case list.any(lta.con_moi(luoi, s), la_dong_vat) {
            True ->
              Ok(
                "   🐍 Giải phóng kẻ săn trung gian: "
                <> ten(s)
                <> " "
                <> phan_tram(d)
                <> ". Nó cũng là kẻ săn và không còn bị "
                <> ten(p)
                <> " khống chế",
              )
            False ->
              Ok(
                "   🦌 Con mồi được giải phóng: "
                <> ten(s)
                <> " "
                <> phan_tram(d)
                <> ", vì bớt bị "
                <> ten(p)
                <> " săn",
              )
          }
        _, Ok(p) if d >. 10.0 ->
          Ok(
            "   🤝 Giải phóng cạnh tranh: "
            <> ten(s)
            <> " "
            <> phan_tram(d)
            <> ", vì bớt "
            <> ten(p)
            <> " tranh mồi",
          )
        _, _ if d <. -10.0 ->
          case
            list.find(nguon, fn(p) { list.contains(lta.con_moi(luoi, s), p) })
          {
            Ok(p) ->
              Ok(
                "   🍽  Mất nguồn thức ăn trực tiếp: "
                <> ten(s)
                <> " "
                <> phan_tram(d)
                <> ", vì "
                <> ten(p)
                <> " bị tác động",
              )
            Error(Nil) -> lan_truyen(s, d)
          }
        _, _ -> lan_truyen(s, d)
      }
    })
  case ket_qua {
    [] -> []
    _ -> [
      "",
      "🔗 CƠ CHẾ TÁC ĐỘNG (phân loại theo quan hệ với loài bị tác động)",
      ..ket_qua
    ]
  }
}

// ── Tiện ích hiển thị ────────────────────────────────────────────────

fn nhom_theo_bac(he: List(Nut)) -> List(#(Int, List(#(Int, Nut)))) {
  he
  |> list.index_map(fn(n, i) { #(i, n) })
  |> list.chunk(fn(c) { { c.1 }.bac })
  |> list.map(fn(nhom) {
    let assert [#(_, dau), ..] = nhom
    #(dau.bac, nhom)
  })
}

fn dong_loai(
  ds: List(Loai),
  n: Nut,
  chuoi: List(Float),
  cuoi: Float,
  mat: Result(Float, Nil),
) -> String {
  let trang_thai = case mat {
    Ok(t) -> "☠ năm " <> so_2(t)
    Error(Nil) -> string.pad_start(so_2(cuoi), 8, " ")
  }
  "  "
  <> string.pad_end(hien_thi.ten(ds, n.ma), 28, " ")
  <> hien_thi.tia_lua(chuoi, 40)
  <> " "
  <> string.pad_end(trang_thai, 12, " ")
}

fn kim_tu_thap(he: List(Nut), cuoi: List(Float)) -> List(String) {
  let thap = ld.kim_tu_thap(he, cuoi)
  let max = list.fold(thap, 1.0, fn(m, c) { float.max(m, c.1) })
  let dong =
    thap
    |> list.reverse()
    |> list.map(fn(c) {
      let #(b, tong) = c
      let do_rong = case tong >. 0.0 {
        True -> int.max(1, float.round(tong /. max *. 50.0))
        False -> 0
      }
      let le = { 50 - do_rong } / 2
      "  Bậc "
      <> int.to_string(b)
      <> " │"
      <> string.repeat(" ", le)
      <> string.repeat("█", do_rong)
      <> string.repeat(" ", 50 - le - do_rong)
      <> " "
      <> so_2(tong)
    })
  ["🔺 KIM TỰ THÁP SINH KHỐI (tổng sinh khối cuối mỗi bậc)", ..dong]
  |> list.append([
    "   💡 Mỗi bậc chỉ nhận được một phần nhỏ năng lượng của bậc dưới (hiệu suất ε = "
    <> float.to_string(ld.mac_dinh.hieu_suat)
    <> "), nên sinh khối thu hẹp dần lên đỉnh. Vì vậy kẻ săn đầu bảng luôn hiếm và dễ tổn thương nhất.",
  ])
}

/// Hệ đã ổn định chưa? So trạng thái cuối với trạng thái ở 90% thời gian,
/// và chỉ ra những loài còn đang tăng hoặc giảm.
fn on_dinh(ds: List(Loai), he: List(Nut), kq: KetQua) -> List(String) {
  let n = list.length(kq.mau)
  let truoc = list.drop(kq.mau, n * 9 / 10) |> list.first |> result.unwrap([])
  let sau = ld.cuoi(kq)
  let dang_doi =
    list.zip(he, list.zip(truoc, sau))
    |> list.filter_map(fn(c) {
      let #(nut, #(a, b)) = c
      case a >. ld.nguong && b >. ld.nguong {
        True -> {
          let p = { b -. a } /. a *. 100.0
          case float.absolute_value(p) >. 1.0 {
            True -> Ok(#(nut.ma, p))
            False -> Error(Nil)
          }
        }
        False -> Error(Nil)
      }
    })
  case dang_doi {
    [] -> [
      "⚖ Hệ đã ổn định: ở 10% thời gian cuối, sinh khối mọi loài thay đổi dưới 1%.",
    ]
    _ -> [
      "🔁 Hệ chưa ổn định hẳn. Ở 10% thời gian cuối, vẫn có loài thay đổi trên 1%:",
      "   "
        <> {
        dang_doi
        |> list.map(fn(c) { hien_thi.ten(ds, c.0) <> " " <> phan_tram(c.1) })
        |> string.join(", ")
      },
      "   Loài đang giảm đều có thể đang bị loại trừ chậm. Thử tăng nam= để xem tiếp.",
    ]
  }
}

fn mat_trong(he: List(Nut), kq: KetQua) -> List(#(Nut, Float)) {
  he
  |> list.index_map(fn(n, i) { #(n, dict.get(kq.mat, i)) })
  |> list.filter_map(fn(c) {
    case c.1 {
      Ok(t) -> Ok(#(c.0, t))
      Error(Nil) -> Error(Nil)
    }
  })
}

/// Vì sao một loài biến mất: bị đối thủ còn sống đẩy ra (cạnh tranh), hay
/// không còn đối thủ nào mà vẫn chết (nguồn thức ăn quá ít).
fn nguyen_nhan(
  ds: List(Loai),
  luoi: lta.Luoi,
  n: Nut,
  con_song: List(String),
) -> String {
  let ma = n.ma
  let moi = lta.con_moi(luoi, ma)
  let doi_con = list.filter(n.can_doi_tac, list.contains(con_song, _))
  let ly_do_ho_sinh = case n.can_doi_tac, doi_con, moi, n.doi_tac {
    [_, ..] as doi, [], _, _ ->
      Ok(
        "mất đối tác bắt buộc ("
        <> hien_thi.danh_ten(ds, doi)
        <> "): không sinh sản được, quần thể già dần rồi mất.",
      )
    [_, ..] as doi, _, [], _ ->
      Ok(
        "đối tác bắt buộc ("
        <> hien_thi.danh_ten(ds, doi)
        <> ") còn nhưng quá ít, lợi ích không bù được r < 0.",
      )
    [], _, [], [_, ..] ->
      Ok("lợi ích hỗ sinh không bù được cạnh tranh và việc bị ăn.")
    _, _, _, _ -> Error(Nil)
  }
  use <- bool_guard(result.is_ok(ly_do_ho_sinh), fn() {
    result.unwrap(ly_do_ho_sinh, "")
  })
  let doi_thu =
    dict.values(luoi)
    |> list.filter(fn(l) {
      l.ma != ma
      && list.contains(con_song, l.ma)
      && list.any(l.thuc_an, list.contains(moi, _))
    })
    |> list.map(fn(l) { hien_thi.ten(ds, l.ma) })
    |> list.sort(string.compare)
  case doi_thu {
    [] ->
      "chết đói, vì nguồn thức ăn ("
      <> hien_thi.danh_ten(ds, moi)
      <> ") không đủ nuôi một quần thể kẻ săn."
    _ ->
      "thua trong cạnh tranh với "
      <> string.join(doi_thu, ", ")
      <> ", những loài cùng ăn "
      <> hien_thi.danh_ten(ds, moi)
      <> "."
  }
}

fn lay(xs: List(Float), i: Int) -> Float {
  list.drop(xs, i) |> list.first |> result.unwrap(0.0)
}

fn phan_tram(p: Float) -> String {
  case p >=. 0.0 {
    True -> "+" <> so_2(p) <> "%"
    False -> so_2(p) <> "%"
  }
}

/// `bool.guard` viết gọn: nếu `dk` đúng thì trả `khac()`, không thì chạy tiếp.
fn bool_guard(dk: Bool, khac: fn() -> String, tiep: fn() -> String) -> String {
  case dk {
    True -> khac()
    False -> tiep()
  }
}

// ── Hỗ sinh ──────────────────────────────────────────────────────────

fn ghi_ho_sinh(
  ds: List(Loai),
  he: List(Nut),
  kq: KetQua,
  tn: ThiNghiem,
) -> List(String) {
  case tn.hs >. 0.0 {
    False -> []
    True -> {
      let cuoi = ld.cuoi(kq)
      let m = ld.cac_loi_ich_ho_sinh(he, cuoi)
      let them =
        he
        |> list.filter(fn(n) { n.con_moi == [] })
        |> list.filter(fn(n) {
          !list.any(he, fn(k) {
            list.any(k.con_moi, fn(c) { c.0 == idx(he, n.ma) })
          })
        })
      let bat_buoc =
        list.zip(he, list.zip(cuoi, m))
        |> list.filter(fn(c) { { c.0 }.can_doi_tac != [] })
        |> list.map(fn(c) {
          let #(n, #(x, mi)) = c
          "   "
          <> string.pad_end(hien_thi.ten(ds, n.ma), 22, " ")
          <> " cần "
          <> string.pad_end(hien_thi.danh_ten(ds, n.can_doi_tac), 22, " ")
          <> case x >. ld.nguong {
            True ->
              " còn "
              <> so_2(x)
              <> " · lợi ích Mᵢ = "
              <> so_2(mi)
              <> " ("
              <> so_2(mi /. n.thang_ho_sinh *. 100.0)
              <> "% thang tốc độ)"
            False -> " ☠ đã mất"
          }
        })
      let bung_no = case kq.bung_no {
        Some(t) -> [
          "",
          "   💥 Bùng nổ ở năm "
            <> so_2(t)
            <> ". Với h_m = "
            <> float.to_string(tn.hsh)
            <> case tn.hsh >. 0.0 {
            True -> ", lợi ích vẫn quá lớn so với cạnh tranh trong loài."
            False ->
              ", lợi ích tăng TUYẾN TÍNH theo đối tác. Hai loài nuôi nhau thì dx/dt ∝ x², nên nổ ra vô cực trong thời gian hữu hạn: \"cuộc truy hoan của lợi ích qua lại\" (May 1981)."
          },
          "   Ngoài tự nhiên lợi ích luôn bão hòa: hoa chỉ cần đủ phấn, ong chỉ uống được ngần ấy mật. Thử hsh=1.",
        ]
        None -> []
      }
      list.flatten([
        [
          "",
          "🤝 HỖ SINH TRONG LƯỚI (γ = "
            <> float.to_string(tn.hs)
            <> ", h_m = "
            <> float.to_string(tn.hsh)
            <> ")",
          "   "
            <> int.to_string(list.length(tn.quan_he))
            <> " quan hệ hỗ trợ. "
            <> int.to_string(list.length(them))
            <> " loài chỉ vào lưới nhờ hỗ sinh (không ăn ai, không bị ai ăn): "
            <> hien_thi.danh_ten(ds, list.map(them, fn(n) { n.ma })),
          "   Loài phụ thuộc bắt buộc (r < 0 khi thiếu đối tác):",
        ],
        bat_buoc,
        bung_no,
        [
          "   💡 Thử bo=ong-sung: không loài nào ăn ong sung, nhưng mất nó thì sung không ra hạt và 5 loài linh trưởng, sao la chết đói theo. Lưới thức ăn đơn thuần không thấy được điều này.",
        ],
      ])
    }
  }
}

fn idx(he: List(Nut), ma: String) -> Int {
  he
  |> list.index_map(fn(n, i) { #(n.ma, i) })
  |> list.key_find(ma)
  |> result.unwrap(-1)
}

// ── Ảnh SVG ──────────────────────────────────────────────────────────

fn luu_hinh(
  ds: List(Loai),
  he: List(Nut),
  goc: KetQua,
  kq: KetQua,
  tn: ThiNghiem,
) -> String {
  case tn.svg {
    "" -> ""
    tep -> {
      let thi_nghiem = tn.bo != [] || tn.san != []
      let hinh = hinh_luoi(ds, he, goc, kq, tn, thi_nghiem)
      case hien_thi.ghi_tep(tep, bieu_do.svg("Lưới thức ăn động", hinh)) {
        Ok(Nil) -> "\n\n🖼  Đã lưu ảnh: " <> tep
        Error(e) -> "\n\n❌ Không lưu được ảnh: " <> e
      }
    }
  }
}

fn thoi_gian(kq: KetQua, tn: ThiNghiem) -> List(Float) {
  let buoc = int.to_float(int.max(1, float.round(tn.nam /. dt) / 400)) *. dt
  list.index_map(kq.mau, fn(_, i) { int.to_float(i) *. buoc })
}

fn hinh_luoi(
  ds: List(Loai),
  he: List(Nut),
  goc: KetQua,
  kq: KetQua,
  tn: ThiNghiem,
  thi_nghiem: Bool,
) -> List(bieu_do.Hinh) {
  let t = thoi_gian(kq, tn)
  // Tổng sinh khối mỗi nhóm bậc dinh dưỡng theo thời gian (thang log).
  let nhom = [
    #("Sinh vật sản xuất (bậc 1)", fn(b) { b == 1 }),
    #("Động vật ăn thực vật (bậc 2)", fn(b) { b == 2 }),
    #("Động vật ăn thịt (bậc ≥ 3)", fn(b) { b >= 3 }),
  ]
  let chuoi_bac =
    list.index_map(nhom, fn(nh, j) {
      let #(ten, loc) = nh
      let diem =
        list.zip(t, kq.mau)
        |> list.map(fn(c) {
          let tong =
            list.zip(he, c.1)
            |> list.filter(fn(p) { loc({ p.0 }.bac) })
            |> list.fold(0.0, fn(s, p) { s +. p.1 })
          #(c.0, float.max(tong, 1.0e-3))
        })
      bieu_do.Chuoi(ten, j, bieu_do.Dam, False, diem)
    })
  let lon =
    list.fold(chuoi_bac, 1.0, fn(m, c) {
      list.fold(c.diem, m, fn(m2, p) { float.max(m2, p.1) })
    })
  let nho =
    list.fold(chuoi_bac, lon, fn(m, c) {
      list.fold(c.diem, m, fn(m2, p) { float.min(m2, p.1) })
    })
  let truc_log = fn(nho, lon) {
    let #(a, b) = bieu_do.khoang_log(float.max(1.0e-3, nho), lon)
    bieu_do.Truc("sinh khối (thang log)", a, b, True)
  }
  let hinh1 =
    bieu_do.BieuDo(
      tieu_de: "Sinh khối theo bậc dinh dưỡng",
      ghi_chu: "Mô phỏng Lotka–Volterra tổng quát · "
        <> int.to_string(list.length(he))
        <> " loài · "
        <> mo_ta_ngan(tn),
      x: bieu_do.Truc("năm", 0.0, tn.nam, False),
      y: truc_log(nho, lon),
      chuoi: chuoi_bac,
      moc: [],
    )
  // Các loài mất thêm so với kịch bản gốc (hoặc mất trong kịch bản gốc).
  let mat =
    dict.keys(kq.mat)
    |> list.filter(fn(i) { !thi_nghiem || !dict.has_key(goc.mat, i) })
    |> list.sort(fn(a, b) {
      float.compare(
        dict.get(kq.mat, a) |> result.unwrap(0.0),
        dict.get(kq.mat, b) |> result.unwrap(0.0),
      )
    })
  let hinh2 = case mat {
    [] -> []
    _ -> {
      // Đường dừng tại điểm đầu tiên dưới ngưỡng biến mất.
      let duong = fn(i: Int) {
        list.zip(t, kq.mau)
        |> list.map(fn(c) {
          #(c.0, list.drop(c.1, i) |> list.first |> result.unwrap(0.0))
        })
        |> cat_khi_mat
      }
      let ten_i = fn(i: Int) {
        list.drop(he, i)
        |> list.first
        |> result.map(fn(n) { hien_thi.ten(ds, n.ma) })
        |> result.unwrap("?")
      }
      let chinh =
        list.take(mat, 3)
        |> list.index_map(fn(i, j) {
          bieu_do.Chuoi(
            ten_i(i)
              <> " (☠ năm "
              <> bieu_do.so_gon(
              int.to_float(float.round(
                dict.get(kq.mat, i) |> result.unwrap(0.0),
              )),
            )
              <> ")",
            j,
            bieu_do.Dam,
            False,
            duong(i),
          )
        })
      let khac =
        list.drop(mat, 3)
        |> list.index_map(fn(i, j) {
          bieu_do.Chuoi(
            case j {
              0 -> int.to_string(list.length(mat) - 3) <> " loài mất khác"
              _ -> ""
            },
            0,
            bieu_do.Mo,
            False,
            duong(i),
          )
        })
      let tat_ca = list.append(khac, chinh)
      let lon2 =
        list.fold(tat_ca, 1.0e-3, fn(m, c) {
          list.fold(c.diem, m, fn(m2, p) { float.max(m2, p.1) })
        })
      [
        bieu_do.Duong(
          bieu_do.BieuDo(
            tieu_de: case thi_nghiem {
              True ->
                "Loài mất thêm so với kịch bản gốc: "
                <> int.to_string(list.length(mat))
              False ->
                "Loài bị loại ngay cả khi không có tác động: "
                <> int.to_string(list.length(mat))
            },
            ghi_chu: case thi_nghiem {
              True ->
                "Thí nghiệm: "
                <> string.join(
                  list.append(
                    list.map(tn.bo, fn(m) { "bỏ " <> hien_thi.ten(ds, m) }),
                    list.map(tn.san, fn(c) {
                      "săn "
                      <> hien_thi.ten(ds, c.0)
                      <> " "
                      <> bieu_do.so_gon(c.1)
                    }),
                  ),
                  ", ",
                )
                <> " · ngưỡng biến mất "
                <> bieu_do.so_gon(ld.nguong)
              False -> "Ngưỡng biến mất " <> bieu_do.so_gon(ld.nguong)
            },
            x: bieu_do.Truc("năm", 0.0, tn.nam, False),
            y: truc_log(1.0e-3, lon2),
            chuoi: tat_ca,
            moc: [#(ld.nguong, "ngưỡng biến mất")],
          ),
        ),
      ]
    }
  }
  [bieu_do.Duong(hinh1), ..hinh2]
}

fn cat_khi_mat(diem: List(#(Float, Float))) -> List(#(Float, Float)) {
  case diem {
    [] -> []
    [#(t, x), ..con] ->
      case x <=. ld.nguong {
        True -> [#(t, ld.nguong)]
        False -> [#(t, x), ..cat_khi_mat(con)]
      }
  }
}

fn mo_ta_ngan(tn: ThiNghiem) -> String {
  case tn.xn >. 0.0, tn.ag, tn.c >. 0.0, tn.h >. 0.0 {
    True, _, _, _ -> "Holling III"
    _, True, _, _ -> "Arditi–Ginzburg"
    _, _, True, _ -> "Beddington–DeAngelis"
    _, _, _, True -> "Holling II"
    _, _, _, _ -> "Holling I"
  }
  <> case tn.hs >. 0.0 {
    True -> " · hỗ sinh γ = " <> bieu_do.so_gon(tn.hs)
    False -> ""
  }
}
