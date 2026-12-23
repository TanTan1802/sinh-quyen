//// Lệnh CLI `phan-ung`: ước lượng phản ứng chức năng từ thí nghiệm cho ăn
//// thật và chọn mô hình bằng AICc.

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/result
import gleam/string
import sinh_quyen/bieu_do.{type Hinh, BieuDo, Cham, Chuoi, Dam, Duong, Truc}
import sinh_quyen/doc_du_lieu
import sinh_quyen/du_lieu/cho_an.{type BoDuLieu, type Nhom}
import sinh_quyen/hien_thi
import sinh_quyen/phan_ung.{type Khop, type XepHang, LoaiII, LoaiIII} as pu

pub fn huong_dan() -> String {
  "🦐 phan-ung: ước lượng phản ứng chức năng từ thí nghiệm cho ăn, chọn mô hình bằng AIC

Mỗi lần thí nghiệm: một kẻ săn với N₀ con mồi trong T giờ, mồi không được
thay. Khớp bốn mô hình có tính mồi cạn dần (loại I, loại II Rogers, loại III
a = b·N₀, lũy thừa a = b·N₀^q) bằng hợp lý cực đại nhị thức, khoảng tin cậy
95% từ Hessian, xếp hạng bằng AICc và trọng số Akaike. Kèm phép thử Juliano
(2001): hồi quy logistic tỉ lệ bị ăn theo N₀.

  gleam run -- phan-ung [bộ dữ liệu] [nhom=<mã>] [svg=<tệp>]
  gleam run -- phan-ung tep=<tệp.csv|tệp.json> T=<giờ> [nhom=<mã>]
  gleam run -- phan-ung <bộ dữ liệu> xuat=<tệp.csv|tệp.json>

Bộ dữ liệu (thật, lấy từ gói R frair):
  gammarus       Gammarus ăn ấu trùng ruồi đen, 40 giờ (Paterson và cộng sự 2014)
                 nhóm: pulex (xâm hại), celticus (bản địa)
  bythotrephes   bọ nước Bythotrephes ăn mồi ba cỡ, 12 giờ (Barrios-O'Neill)
                 nhóm: nho, vua, lon

Dữ liệu của bạn (tep=):
  CSV, dòng đầu là tên cột; dấu phân cách , ; hoặc tab tự nhận:
    density,eaten,group          (hoặc n0 / mat_do, an / bi_an, nhom / spp)
    2,1,A
    4,3,A
  Tùy chọn cột alive (còn sống): nếu có thì phải bằng density − eaten.
  JSON: mảng [{\"density\": 2, \"eaten\": 1, \"group\": \"A\"}, …], hoặc đối tượng
  {\"thoi_gian\": 24, \"nhom\": [{\"ten\": \"A\", \"thi_nghiem\": [[2, 1], [4, 3]]}]}
  (dạng xuat=…json ghi ra). T là thời gian mỗi lần thí nghiệm, tính bằng giờ;
  bắt buộc với CSV, với JSON thì có thể ghi trong tệp. Mỗi nhóm cần ≥ 5 lần
  thí nghiệm ở ≥ 2 mật độ. Mồi phải KHÔNG được thay trong lúc thí nghiệm.

Ví dụ:
  gleam run -- phan-ung
  gleam run -- phan-ung gammarus
  gleam run -- phan-ung bythotrephes nhom=vua svg=vua.svg
  gleam run -- phan-ung gammarus xuat=gammarus.csv
  gleam run -- phan-ung tep=gammarus.csv T=40 nhom=g-pulex-xam-hai"
}

pub type TuyChon {
  TuyChon(
    bo: List(BoDuLieu),
    nhom: String,
    svg: String,
    tep: String,
    thoi_gian: Option(Float),
    xuat: String,
  )
}

/// Đọc tùy chọn (chưa đọc tệp).
pub fn doc(args: List(String)) -> Result(TuyChon, String) {
  list.try_fold(args, TuyChon(cho_an.tat_ca(), "", "", "", None, ""), fn(tc, a) {
    case
      list.find(cho_an.tat_ca(), fn(b) { b.ma == a }),
      string.split_once(a, "=")
    {
      Ok(b), _ -> Ok(TuyChon(..tc, bo: [b]))
      _, Ok(#("nhom", v)) -> Ok(TuyChon(..tc, nhom: v))
      _, Ok(#("svg", v)) -> Ok(TuyChon(..tc, svg: v))
      _, Ok(#("tep", v)) -> Ok(TuyChon(..tc, tep: v))
      _, Ok(#("xuat", v)) -> Ok(TuyChon(..tc, xuat: v))
      _, Ok(#(k, v)) if k == "T" || k == "t" ->
        case doc_du_lieu.so_thuc(v) {
          Ok(t) if t >. 0.0 -> Ok(TuyChon(..tc, thoi_gian: Some(t)))
          _ -> Error("'T' phải là số giờ > 0, ví dụ T=24.")
        }
      _, _ -> Error("Không hiểu tùy chọn '" <> a <> "'.")
    }
  })
  |> result.try(fn(tc) {
    case tc.tep, tc.thoi_gian, tc.xuat, tc.bo {
      "", Some(_), _, _ -> Error("'T' chỉ dùng cùng tep=<tệp>.")
      "", _, x, [_, _, ..] if x != "" ->
        Error(
          "xuat= cần chọn một bộ dữ liệu: gammarus, bythotrephes, hoặc tep=<tệp>.",
        )
      _, _, _, _ -> Ok(tc)
    }
  })
}

/// Đọc tệp dữ liệu (nếu có) rồi kiểm tra mã nhóm.
pub fn nap(
  tc: TuyChon,
  doc_tep: fn(String) -> Result(String, String),
) -> Result(TuyChon, String) {
  use tc <- result.try(case tc.tep {
    "" -> Ok(tc)
    tep -> {
      use van_ban <- result.try(
        doc_tep(tep)
        |> result.map_error(fn(e) { "Không đọc được tệp " <> tep <> ": " <> e }),
      )
      use bo <- result.map(doc_du_lieu.doc(tep, van_ban, tc.thoi_gian))
      TuyChon(..tc, bo: [bo])
    }
  })
  case tc.nhom {
    "" -> Ok(tc)
    ma ->
      case list.any(tc.bo, fn(b) { list.any(b.nhom, fn(n) { n.ma == ma }) }) {
        True -> Ok(tc)
        False ->
          Error(
            "Không có nhóm '"
            <> ma
            <> "'. Các nhóm: "
            <> string.join(
              list.flat_map(tc.bo, fn(b) { list.map(b.nhom, fn(n) { n.ma }) }),
              ", ",
            )
            <> ".",
          )
      }
  }
}

pub fn chay(args: List(String)) -> String {
  case doc(args) |> result.try(nap(_, hien_thi.doc_tep)) {
    Error(e) -> "❌ " <> e <> "\nXem hướng dẫn: gleam run -- phan-ung tro-giup"
    Ok(TuyChon(xuat: xuat, ..) as tc) if xuat != "" -> xuat_tep(tc)
    Ok(tc) -> bao_cao(tc, hien_thi.co_mau())
  }
}

fn xuat_tep(tc: TuyChon) -> String {
  let assert [b, ..] = tc.bo
  let b = case tc.nhom {
    "" -> b
    ma -> cho_an.BoDuLieu(..b, nhom: list.filter(b.nhom, fn(n) { n.ma == ma }))
  }
  let la_json = string.ends_with(string.lowercase(tc.xuat), ".json")
  let noi_dung = case la_json {
    True -> doc_du_lieu.sang_json(b)
    False -> doc_du_lieu.sang_csv(b)
  }
  let so_lan = list.fold(b.nhom, 0, fn(s, n) { s + list.length(n.thi_nghiem) })
  case hien_thi.ghi_tep(tc.xuat, noi_dung) {
    Error(e) -> "❌ Không ghi được " <> tc.xuat <> ": " <> e
    Ok(Nil) ->
      [
        "💾 Đã ghi "
          <> tc.xuat
          <> case la_json {
          True -> " (JSON)"
          False -> " (CSV)"
        }
          <> ": "
          <> b.ten
          <> " · "
          <> int.to_string(list.length(b.nhom))
          <> " nhóm · "
          <> int.to_string(so_lan)
          <> " lần thí nghiệm · T = "
          <> bieu_do.so_gon(b.thoi_gian)
          <> " giờ",
        "   Nguồn: " <> b.nguon,
        "   Khớp lại: gleam run -- phan-ung tep="
          <> tc.xuat
          <> case la_json {
          True -> ""
          False -> " T=" <> bieu_do.so_gon(b.thoi_gian)
        },
      ]
      |> string.join("\n")
  }
}

fn bao_cao(tc: TuyChon, mau: Bool) -> String {
  let phan =
    list.map(tc.bo, fn(b) {
      let nhom = case tc.nhom {
        "" -> b.nhom
        ma -> list.filter(b.nhom, fn(n) { n.ma == ma })
      }
      phan_bo(b, nhom, mau)
    })
    |> list.filter(fn(p) { p.0 != [] })
  let hinh = list.flat_map(phan, fn(p) { p.1 })
  let luu = case tc.svg {
    "" -> ["", "🖼  Thêm svg=<tệp>.svg để lưu biểu đồ thành ảnh."]
    tep ->
      case hien_thi.ghi_tep(tep, bieu_do.svg("Phản ứng chức năng", hinh)) {
        Ok(Nil) -> ["", "🖼  Đã lưu ảnh: " <> tep]
        Error(e) -> ["", "❌ Không lưu được ảnh: " <> e]
      }
  }
  list.flatten([
    [
      "🦐 PHẢN ỨNG CHỨC NĂNG TỪ THÍ NGHIỆM CHO ĂN · hợp lý cực đại nhị thức · chọn mô hình bằng AICc",
    ],
    list.flat_map(phan, fn(p) { p.0 }),
    luu,
    [
      "",
      "📚 Quy ước (Burnham & Anderson 2002): ΔAICc ≤ 2 là mô hình vẫn được ủng hộ đáng kể;",
      "   khi đó nên chọn mô hình ít tham số hơn. w là trọng số Akaike: xác suất tương đối",
      "   mô hình đó là tốt nhất trong bốn mô hình đã xét.",
    ],
  ])
  |> string.join("\n")
}

fn phan_bo(
  b: BoDuLieu,
  nhom: List(Nhom),
  mau: Bool,
) -> #(List(String), List(Hinh)) {
  case nhom {
    [] -> #([], [])
    _ -> {
      let kq =
        list.map(nhom, fn(n) { #(n, pu.so_sanh(n.thi_nghiem, b.thoi_gian)) })
      let dong =
        list.flatten([
          [
            "",
            "━━ " <> b.ten <> " ━━",
            case b.ma {
              "tep" ->
                "   Dữ liệu từ tệp · T = "
                <> bieu_do.so_gon(b.thoi_gian)
                <> " giờ"
              _ ->
                "   Kẻ săn: "
                <> b.ke_san
                <> " · con mồi: "
                <> b.con_moi
                <> " · T = "
                <> bieu_do.so_gon(b.thoi_gian)
                <> " giờ"
            },
            "   Nguồn: " <> b.nguon,
          ],
          list.flat_map(kq, fn(c) { phan_nhom(b, c.0, c.1, mau) }),
          so_sanh_nhom(b, kq),
        ])
      #(dong, list.map(kq, fn(c) { Duong(bieu_do_nhom(b, c.0, c.1)) }))
    }
  }
}

fn phan_nhom(b: BoDuLieu, n: Nhom, xh: List(XepHang), mau: Bool) -> List(String) {
  let mat_do =
    pu.trung_binh_theo_mat_do(n.thi_nghiem)
    |> list.map(fn(c) { int.to_string(c.0) })
  let assert [tot, ..] = xh
  list.flatten([
    [
      "",
      "🔬 " <> n.ten,
      "   "
        <> int.to_string(list.length(n.thi_nghiem))
        <> " lần thí nghiệm · N₀ = "
        <> string.join(mat_do, ", "),
    ],
    juliano(n),
    [
      "",
      "   Mô hình                 −ln L    k     AICc     ΔAICc     w     tham số (khoảng tin cậy 95%)",
    ],
    list.map(xh, fn(x) {
      let k = x.khop
      "   "
      <> string.pad_end(pu.ten(k.mo_hinh), 22, " ")
      <> string.pad_start(so(k.nll, 2), 8, " ")
      <> string.pad_start(int.to_string(k.k), 5, " ")
      <> string.pad_start(so(k.aicc, 2), 9, " ")
      <> string.pad_start(so(x.delta, 2), 10, " ")
      <> string.pad_start(so(x.trong_so, 3), 7, " ")
      <> "     "
      <> tham_so(b, k)
    }),
    ["", ..bieu_do.ve_terminal(bieu_do_nhom(b, n, xh), 50, 10, mau)],
    ket_luan(b, xh, tot),
  ])
}

/// Juliano (2001): hồi quy logistic bậc ba của tỉ lệ bị ăn theo N₀; dấu hệ
/// số bậc một quyết định: âm → tỉ lệ giảm ngay từ đầu (loại II), dương →
/// tỉ lệ tăng ở mật độ thấp (loại III).
fn juliano(n: Nhom) -> List(String) {
  case pu.juliano(n.thi_nghiem) {
    Error(Nil) -> []
    Ok(j) -> {
      let assert [_, b1, ..] = j.he_so
      let assert [_, s1, ..] = j.sai_so
      let z = b1 /. float.max(s1, 1.0e-12)
      let z1 = j.doc_bac_mot /. float.max(j.doc_bac_mot_ss, 1.0e-12)
      [
        "   Phép thử Juliano (2001), hồi quy logistic bậc ba của tỉ lệ bị ăn theo N₀: hệ số bậc một "
          <> so_dau(b1, 2)
          <> " (z = "
          <> so_dau(z, 1)
          <> ")",
        "     → "
          <> case z <. -1.96, z >. 1.96 {
          True, _ ->
            "âm rõ: tỉ lệ bị ăn giảm ngay từ mật độ thấp, kiểu loại II."
          _, True -> "dương rõ: tỉ lệ bị ăn tăng ở mật độ thấp, kiểu loại III."
          _, _ ->
            case b1 >. 0.0 {
              True -> "dương nhưng chưa rõ (|z| < 1.96): nghiêng về loại III."
              False -> "âm nhưng chưa rõ (|z| < 1.96): nghiêng về loại II."
            }
        }
          <> " Xu hướng chung (bậc một): "
          <> case z1 <. -1.96, z1 >. 1.96 {
          True, _ -> "giảm rõ"
          _, True -> "tăng rõ"
          _, _ -> "phẳng"
        }
          <> " (z = "
          <> so_dau(z1, 1)
          <> ").",
      ]
    }
  }
}

fn tham_so(b: BoDuLieu, k: Khop) -> String {
  pu.tham_so(k)
  |> list.map(fn(t) {
    let tren_bien = case t.ten, k.mo_hinh {
      "h", _ -> t.gia_tri <. 1.0e-6 *. b.thoi_gian
      _, _ -> False
    }
    case tren_bien {
      True -> "h → 0 (chạm biên: về loại I)"
      False ->
        t.ten
        <> " = "
        <> so_g(t.gia_tri)
        <> case t.duoi, t.tren {
          Ok(d), Ok(tr) -> " [" <> so_g(d) <> "; " <> so_g(tr) <> "]"
          _, _ -> " [—]"
        }
    }
  })
  |> string.join(" · ")
}

fn ket_luan(b: BoDuLieu, xh: List(XepHang), tot: XepHang) -> List(String) {
  // Trong nhóm ΔAICc ≤ 2, chọn mô hình ít tham số nhất (tiết kiệm).
  let gan = list.filter(xh, fn(x) { x.delta <=. 2.0 })
  let assert Ok(chon) =
    list.reduce(gan, fn(a, c) {
      case c.khop.k < a.khop.k {
        True -> c
        False -> a
      }
    })
  let dong_chon = case chon.khop.mo_hinh == tot.khop.mo_hinh {
    True -> [
      "   💡 Tốt nhất: "
      <> pu.ten(tot.khop.mo_hinh)
      <> " (w = "
      <> so(tot.trong_so, 2)
      <> ")"
      <> case list.length(gan) > 1 {
        True ->
          ", nhưng "
          <> string.join(
            list.filter_map(gan, fn(x) {
              case x.khop.mo_hinh == tot.khop.mo_hinh {
                True -> Error(Nil)
                False -> Ok(pu.ten(x.khop.mo_hinh))
              }
            }),
            ", ",
          )
          <> " cũng trong ΔAICc ≤ 2."
        False -> "."
      },
    ]
    False -> [
      "   💡 AICc thấp nhất: "
        <> pu.ten(tot.khop.mo_hinh)
        <> " (w = "
        <> so(tot.trong_so, 2)
        <> "), nhưng "
        <> pu.ten(chon.khop.mo_hinh)
        <> " chỉ kém "
        <> so(chon.delta, 2)
        <> " với ít tham số hơn",
      "      → theo nguyên tắc tiết kiệm, chọn "
        <> pu.ten(chon.khop.mo_hinh)
        <> ".",
    ]
  }
  let ghi_q = case chon.khop.mo_hinh {
    pu.LuyThua ->
      case list.find(pu.tham_so(chon.khop), fn(t) { t.ten == "q" }) {
        Ok(pu.ThamSo(_, q, Ok(d), Ok(tr))) ->
          [
            "      q = "
            <> so_g(q)
            <> case q <. 0.0 {
              True ->
                ": tốc độ tấn công GIẢM khi mồi nhiều (trái với loại III, q > 0)."
              False -> ": tốc độ tấn công tăng theo mật độ mồi."
            },
          ]
          |> list.append(case d <. 0.0 && tr >. 0.0 {
            True -> [
              "      Khoảng tin cậy của q chứa 0 → chưa bác được loại II (q = 0); cẩn trọng khi diễn giải.",
            ]
            False -> []
          })
        _ -> []
      }
    _ -> []
  }
  let toi_da = case pu.thoi_gian_xu_ly(chon.khop) {
    Ok(h) if h >. 1.0e-6 *. b.thoi_gian -> [
      "      Thời gian xử lý h = "
      <> so_g(h)
      <> case list.find(pu.tham_so(chon.khop), fn(t) { t.ten == "h" }) {
        Ok(pu.ThamSo(_, _, Ok(d), Ok(tr))) ->
          " [" <> so_g(d) <> "; " <> so_g(tr) <> "]"
        _ -> ""
      }
      <> " giờ/con → ăn tối đa ≈ "
      <> so_g(b.thoi_gian /. h)
      <> " con trong "
      <> bieu_do.so_gon(b.thoi_gian)
      <> " giờ (1/h = "
      <> so_g(1.0 /. h)
      <> " con/giờ).",
    ]
    _ -> []
  }
  list.flatten([[""], dong_chon, ghi_q, toi_da])
}

/// So sánh các nhóm của một bộ dữ liệu trên cùng một mô hình: mô hình có
/// tổng AICc nhỏ nhất qua các nhóm (giữa loại II và loại III).
fn so_sanh_nhom(b: BoDuLieu, kq: List(#(Nhom, List(XepHang)))) -> List(String) {
  case kq {
    [_, _, ..] -> {
      let tong = fn(m) {
        list.fold(kq, 0.0, fn(s, c) {
          s
          +. list.fold(c.1, 0.0, fn(s2, x) {
            case x.khop.mo_hinh == m {
              True -> s2 +. x.khop.aicc
              False -> s2
            }
          })
        })
      }
      let m = case tong(LoaiII) <=. tong(LoaiIII) {
        True -> LoaiII
        False -> LoaiIII
      }
      let khop_m =
        list.map(kq, fn(c) {
          let assert Ok(x) = list.find(c.1, fn(x) { x.khop.mo_hinh == m })
          #(c.0, x.khop)
        })
      let h_ci =
        list.map(khop_m, fn(c) {
          let assert Ok(t) = list.find(pu.tham_so(c.1), fn(t) { t.ten == "h" })
          #(c.0, t)
        })
      let tach_roi =
        list.combination_pairs(h_ci)
        |> list.filter_map(fn(p) {
          let #(#(n1, t1), #(n2, t2)) = p
          case t1.duoi, t1.tren, t2.duoi, t2.tren {
            Ok(d1), Ok(u1), Ok(d2), Ok(u2) if u1 <. d2 || u2 <. d1 ->
              Ok(n1.ten <> " và " <> n2.ten)
            _, _, _, _ -> Error(Nil)
          }
        })
      list.flatten([
        [
          "",
          "⚖  SO SÁNH CÁC NHÓM theo "
            <> pu.ten(m)
            <> " (tổng AICc nhỏ hơn loại còn lại qua mọi nhóm)",
        ],
        list.map(khop_m, fn(c) {
          "   "
          <> string.pad_end({ c.0 }.ten, 32, " ")
          <> tham_so(b, c.1)
          <> case pu.thoi_gian_xu_ly(c.1) {
            Ok(h) -> " · tối đa ≈ " <> so_g(b.thoi_gian /. h) <> " con"
            Error(Nil) -> ""
          }
        }),
        case tach_roi {
          [] -> [
            "   Khoảng tin cậy của h chồng lên nhau: chưa đủ bằng chứng các nhóm khác nhau.",
          ]
          ds -> [
            "   Khoảng tin cậy 95% của h KHÔNG chồng nhau ở: "
            <> string.join(ds, "; ")
            <> " → khác nhau rõ.",
          ]
        },
      ])
    }
    _ -> []
  }
}

pub fn bieu_do_nhom(b: BoDuLieu, n: Nhom, xh: List(XepHang)) -> bieu_do.BieuDo {
  let n_lon =
    list.fold(n.thi_nghiem, 1, fn(m, d) { int.max(m, d.0) }) |> int.to_float
  let y_lon =
    list.fold(n.thi_nghiem, 1, fn(m, d) { int.max(m, d.1) }) |> int.to_float
  let duong = fn(m) {
    let assert Ok(x) = list.find(xh, fn(x) { x.khop.mo_hinh == m })
    int.range(0, 61, [], fn(acc, i) {
      let n0 = float.max(0.05, n_lon *. int.to_float(i) /. 60.0)
      [#(n0, pu.du_doan(m, x.khop.theta, n0, b.thoi_gian)), ..acc]
    })
    |> list.reverse
  }
  let assert [tot, ..] = xh
  BieuDo(
    tieu_de: n.ten <> ": số mồi bị ăn theo mật độ",
    ghi_chu: "chấm: từng lần thí nghiệm · đường: mô hình khớp · tốt nhất theo AICc: "
      <> pu.ten(tot.khop.mo_hinh),
    x: Truc("số mồi ban đầu N₀", 0.0, bieu_do.tran_dep(n_lon), False),
    y: Truc(
      "số bị ăn trong " <> bieu_do.so_gon(b.thoi_gian) <> " giờ",
      0.0,
      bieu_do.tran_dep(y_lon),
      False,
    ),
    chuoi: [
      Chuoi(
        "Thí nghiệm",
        2,
        Cham,
        False,
        list.map(n.thi_nghiem, fn(d) { #(int.to_float(d.0), int.to_float(d.1)) }),
      ),
      Chuoi("Loại II", 0, Dam, False, duong(LoaiII)),
      Chuoi("Loại III", 1, Dam, False, duong(LoaiIII)),
    ],
    moc: [],
  )
}

// ── Định dạng số ─────────────────────────────────────────────────────

fn so(x: Float, le: Int) -> String {
  let mu = int.range(0, le, 1, fn(s, _) { s * 10 })
  let v = float.round(float.absolute_value(x) *. int.to_float(mu))
  let nguyen = v / mu
  let phan = v % mu
  let dau = case x <. 0.0 && v > 0 {
    True -> "−"
    False -> ""
  }
  dau
  <> int.to_string(nguyen)
  <> case le {
    0 -> ""
    _ -> "." <> string.pad_start(int.to_string(phan), le, "0")
  }
}

fn so_dau(x: Float, le: Int) -> String {
  case x >=. 0.0 {
    True -> "+" <> so(x, le)
    False -> so(x, le)
  }
}

/// 3 chữ số có nghĩa.
fn so_g(x: Float) -> String {
  let ax = float.absolute_value(x)
  case ax == 0.0 {
    True -> "0"
    False -> {
      let mu10 = float.round(float.floor(mt_log10(ax)))
      case mu10 >= 5 || mu10 <= -5 {
        // Dạng khoa học: 4.86×10²⁹.
        True -> {
          let dinh = x /. mu_muoi(mu10)
          so(dinh, 2) <> "×10" <> chi_so_tren(mu10)
        }
        False -> so(x, int.clamp(2 - mu10, 0, 6))
      }
    }
  }
}

fn mu_muoi(k: Int) -> Float {
  let assert Ok(v) = float.power(10.0, int.to_float(k))
  v
}

fn chi_so_tren(k: Int) -> String {
  let chu = ["⁰", "¹", "²", "³", "⁴", "⁵", "⁶", "⁷", "⁸", "⁹"]
  let so_chu =
    int.to_string(int.absolute_value(k))
    |> string.to_graphemes
    |> list.map(fn(c) {
      let assert Ok(d) = int.parse(c)
      let assert Ok(s) = list.drop(chu, d) |> list.first
      s
    })
    |> string.concat
  case k < 0 {
    True -> "⁻" <> so_chu
    False -> so_chu
  }
}

fn mt_log10(x: Float) -> Float {
  pu_ln(x) /. 2.302585092994046
}

fn pu_ln(x: Float) -> Float {
  let assert Ok(v) = float.logarithm(x)
  v
}
