//// Lệnh CLI về bảo tồn: báo cáo Sách Đỏ, mối đe dọa, ưu tiên EDGE,
//// loài đã tuyệt chủng tại Việt Nam.

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/string
import sinh_quyen/bao_ton
import sinh_quyen/du_lieu/bao_ve_vn
import sinh_quyen/du_lieu/ed_cay
import sinh_quyen/hien_thi
import sinh_quyen/loai.{type Loai}

pub fn bao_cao(ds: List(Loai)) -> String {
  let tk = bao_ton.thong_ke(ds)
  let ty_le = tk.bi_de_doa * 100 / int.max(tk.tong, 1)
  [
    "📕 BÁO CÁO BẢO TỒN (chỉ tính loài đang sống)",
    "Tổng: "
      <> int.to_string(tk.tong)
      <> " loài ("
      <> int.to_string(tk.dong_vat)
      <> " động vật, "
      <> int.to_string(tk.thuc_vat)
      <> " thực vật, "
      <> int.to_string(tk.nam)
      <> " nấm) · đặc hữu VN: "
      <> int.to_string(tk.dac_huu)
      <> " · đã mất tại VN: "
      <> int.to_string(tk.tuyet_chung_vn),
    "Bị đe dọa (CR+EN+VU): "
      <> int.to_string(tk.bi_de_doa)
      <> " loài ≈ "
      <> int.to_string(ty_le)
      <> "%",
    "",
    bao_ton.bieu_do(tk),
    "",
    "Xem thêm: sach-do <cr|en|vu> · de-doa · uu-tien · tuyet-chung-vn",
  ]
  |> string.join("\n")
}

pub fn sach_do(ds: List(Loai), muc: String) -> String {
  case bao_ton.theo_muc(ds, muc) {
    [] -> "Không có loài nào ở mức '" <> string.uppercase(muc) <> "'."
    kq -> {
      let assert [dau, ..] = kq
      "📕 "
      <> loai.tinh_trang_sang_chuoi(dau.tinh_trang)
      <> "\n\n"
      <> hien_thi.danh_sach(kq)
    }
  }
}

pub fn sach_do_tat_ca(ds: List(Loai)) -> String {
  "📕 CÁC LOÀI BỊ ĐE DỌA (CR → EN → VU)\n\n"
  <> hien_thi.danh_sach(bao_ton.danh_sach_do(ds))
}

pub fn de_doa(ds: List(Loai)) -> String {
  let ket_qua = bao_ton.phan_tich_de_doa(ds)
  let max = case ket_qua {
    [#(_, ds_dau), ..] -> list.length(ds_dau)
    [] -> 1
  }
  "⚠  CÁC MỐI ĐE DỌA (số loài chịu ảnh hưởng)\n\n"
  <> {
    ket_qua
    |> list.map(fn(c) {
      let #(m, cac_loai) = c
      let n = list.length(cac_loai)
      string.pad_end(loai.moi_de_doa_sang_chuoi(m), 24, " ")
      <> string.pad_end(string.repeat("█", n * 20 / max), 21, " ")
      <> int.to_string(n)
      <> "\n    "
      <> { cac_loai |> list.map(fn(l) { l.ten }) |> string.join(", ") }
    })
    |> string.join("\n")
  }
  <> "\n\n💡 Săn bắt, bẫy và buôn bán đều là tác động TRỰC TIẾP của con người. Chúng có thể giảm ngay nếu thực thi pháp luật tốt và giảm nhu cầu tiêu thụ."
}

pub fn uu_tien(ds: List(Loai), tat_ca: Bool) -> String {
  let bang = bao_ton.xep_hang_edge_that(ds)
  let cu = bao_ton.xep_hang_edge(ds)
  let hang_cu = fn(l: Loai) {
    list.index_map(cu, fn(e, i) { #(e.loai.ma, i + 1) })
    |> list.key_find(l.ma)
  }
  let so_dong = case tat_ca {
    True -> list.length(bang)
    False -> 20
  }
  let dong =
    bang
    |> list.take(so_dong)
    |> list.index_map(fn(e, i) {
      let khoang = case e.ed.tren >. e.ed.duoi {
        True -> " [" <> so_g(e.ed.duoi) <> "–" <> so_g(e.ed.tren) <> "]"
        False -> ""
      }
      string.pad_start(int.to_string(i + 1), 3, " ")
      <> ". "
      <> string.pad_end(e.loai.ten, 28, " ")
      <> loai.tinh_trang_ma(e.loai.tinh_trang)
      <> string.pad_start(so_g(e.ed.trung_vi), 8, " ")
      <> string.pad_end(khoang, 16, " ")
      <> string.pad_start(phan_tram(e.ed.hang), 9, " ")
      <> string.pad_start(hien_thi.so_2(e.diem), 8, " ")
      <> "   "
      <> string.pad_end(e.nguon.ten, 30, " ")
      <> case hang_cu(e.loai) {
        Ok(h) -> "  (xấp xỉ cũ: " <> int.to_string(h) <> ")"
        Error(Nil) -> ""
      }
    })
  // So hai cách tính ED trên cùng các loài, trong từng nhóm cây (ED thật
  // chỉ so được với nhau khi cùng một cây).
  let so_sanh =
    ed_cay.nguon()
    |> list.filter_map(fn(n) {
      let cap =
        list.filter_map(ds, fn(l) {
          case loai.dang_song(l), bao_ton.ed_that(l) {
            True, Ok(e) if e.nguon == n.ma ->
              Ok(#(bao_ton.ed(l, ds), e.trung_vi))
            _, _ -> Error(Nil)
          }
        })
      case list.length(cap) >= 5 {
        True ->
          Ok(
            "   "
            <> string.pad_end(n.ten, 46, " ")
            <> string.pad_start(int.to_string(list.length(cap)), 3, " ")
            <> " loài   ρ = "
            <> hien_thi.so_2(bao_ton.spearman(cap)),
          )
        False -> Error(Nil)
      }
    })
  let sao_la =
    list.find(bang, fn(e) { e.loai.ma == "sao-la" })
    |> result.map(fn(e) {
      [
        "",
        "🦌 Sao la: ED "
          <> so_g(e.ed.trung_vi)
          <> " triệu năm ["
          <> so_g(e.ed.duoi)
          <> "–"
          <> so_g(e.ed.tren)
          <> "], khác biệt hơn "
          <> phan_tram(e.ed.hang)
          <> " trong "
          <> int.to_string(e.nguon.so_la)
          <> " loài thú.",
        "   Cách xấp xỉ cũ đặt sao la thấp vì họ Trâu bò có nhiều đại diện TRONG DỮ LIỆU này;",
        "   trên cây thật, chi Pseudoryx chỉ có một loài nên nhánh riêng dẫn tới nó không phải chia cho loài nào khác.",
      ]
    })
    |> result.unwrap([])
  // Loài có ED bị đánh giá cao vì cây thiếu họ hàng gần (ghi rõ, không sửa số).
  let cao =
    bang
    |> list.filter(fn(e) { string.contains(e.ed.ghi_chu, "cao hơn thực tế") })
    |> list.map(fn(e) { e.loai.ten })
  let canh_bao_cao = case cao {
    [] -> []
    _ -> [
      "",
      "🐢 Cây rùa (Thomson 2021) mới có 286 loài, chưa phủ hết: cây thiếu họ hàng gần của "
        <> string.join(cao, ", ")
        <> ",",
      "   nên nhánh chung chỉ chia cho ít loài hơn và ED của các loài này CAO HƠN THỰC TẾ (xem lệnh xem <mã>).",
    ]
  }
  let ngoai = bao_ton.ngoai_bang_edge(ds)
  let nhom_ly_do =
    ngoai
    |> list.map(fn(x) { x.1 })
    |> list.unique
    |> list.map(fn(ly_do) {
      "   • "
      <> ly_do
      <> ": "
      <> {
        list.filter(ngoai, fn(x) { x.1 == ly_do })
        |> list.map(fn(x) { { x.0 }.ten })
        |> string.join(", ")
      }
    })
  list.flatten([
    [
      "🧬 ƯU TIÊN BẢO TỒN: chỉ số EDGE với ED thật từ cây phát sinh có định tuổi",
      "EDGE = ln(1 + ED) + GE · ln 2 (Isaac và cộng sự 2007)",
      "  ED: độ khác biệt tiến hóa (fair proportion) = Σ chiều dài nhánh / số loài dưới nhánh, từ gốc tới loài,",
      "      tính bằng TRIỆU NĂM; trung vị qua các cây hậu nghiệm, [ ] là khoảng 2,5–97,5%.",
      "  GE: LC=0, NT=1, VU=2, EN=3, CR=4 (mức nguy cấp toàn cầu)",
      "  hạng: loài khác biệt hơn bao nhiêu % số loài trên cùng cây.",
      "",
      "  #  Loài                        IUCN    ED (triệu năm)          hạng    EDGE   Cây",
    ],
    dong,
    case tat_ca || list.length(bang) <= so_dong {
      True -> []
      False -> [
        "     … còn "
        <> int.to_string(list.length(bang) - so_dong)
        <> " loài: gleam run -- uu-tien tat-ca",
      ]
    },
    sao_la,
    canh_bao_cao,
    [
      "",
      "📐 Hai cách tính ED có xếp hạng giống nhau không? (tương quan hạng Spearman, trong từng cây)",
      ..so_sanh
    ],
    [
      "",
      "⚠  Mỗi nhóm một cây: ED so được trong cùng một cây. Trộn các nhóm vào một bảng chỉ để tham khảo,",
      "   vì cây càng nhiều loài thì ED trung bình càng nhỏ. Danh sách EDGE chính thức của ZSL lập riêng từng nhóm.",
      "",
      "🌳 Nguồn cây (phần lớn lấy qua gói R megatrees 1.0.4 của Daijiang Li, giấy phép MIT;",
      "   cây rùa lấy từ bộ dữ liệu Dryad của tác giả, cây cá sấu từ TimeTree):",
    ],
    list.map(ed_cay.nguon(), fn(n) {
      "   • "
      <> n.ten
      <> ": "
      <> int.to_string(n.so_cay)
      <> case n.so_cay {
        1 -> " cây × "
        _ -> " cây hậu nghiệm × "
      }
      <> int.to_string(n.so_la)
      <> " loài. "
      <> n.trich_dan
    }),
    case nhom_ly_do {
      [] -> []
      _ -> [
        "",
        "∅ " <> int.to_string(list.length(ngoai)) <> " loài chưa vào bảng:",
        ..nhom_ly_do
      ]
    },
  ])
  |> string.join("\n")
}

/// Dòng "Khác biệt tiến hóa" cho lệnh `xem`, nếu loài có trên cây phát sinh.
pub fn dong_ed(l: Loai) -> List(String) {
  case bao_ton.ed_that(l) {
    Error(Nil) -> []
    Ok(e) -> {
      let assert Ok(n) = list.find(ed_cay.nguon(), fn(n) { n.ma == e.nguon })
      let khoang = case e.tren >. e.duoi {
        True -> " [" <> so_g(e.duoi) <> "–" <> so_g(e.tren) <> "]"
        False -> ""
      }
      [
        hien_thi.nhan("ED (tiến hóa)")
          <> so_g(e.trung_vi)
          <> " triệu năm"
          <> khoang
          <> ", khác biệt hơn "
          <> phan_tram(e.hang)
          <> " trong "
          <> int.to_string(n.so_la)
          <> " loài trên cây "
          <> n.ten,
        ..case e.ghi_chu {
          "" -> []
          g -> [string.repeat(" ", 17) <> "(" <> g <> ")"]
        }
      ]
    }
  }
}

// Phần trăm 1 chữ số thập phân; trên 99,9% thì thêm chữ số để không làm
// tròn thành 100% (bạch quả: 99,9992%).
fn phan_tram(x: Float) -> String {
  let v = x *. 100.0
  case v >=. 99.9 {
    True -> {
      let s = float.to_string(float.floor(v *. 1000.0) /. 1000.0)
      s <> "%"
    }
    False ->
      float.to_string(int.to_float(float.round(v *. 10.0)) /. 10.0) <> "%"
  }
}

/// 3 chữ số có nghĩa.
fn so_g(x: Float) -> String {
  case x >=. 100.0, x >=. 10.0 {
    True, _ -> int.to_string(float.round(x))
    _, True -> float.to_string(int.to_float(float.round(x *. 10.0)) /. 10.0)
    _, _ -> hien_thi.so_2(x)
  }
}

pub fn tuyet_chung_vn(ds: List(Loai)) -> String {
  let mat =
    list.filter_map(ds, fn(l) {
      case l.tuyet_chung_vn {
        Some(nam) -> Ok(#(nam, l))
        None -> Error(Nil)
      }
    })
  // Loài đặc hữu cực kỳ nguy cấp: mất ở Việt Nam là mất trên cả Trái Đất.
  let nguy =
    list.filter(ds, fn(l) {
      loai.dang_song(l) && l.dac_huu_vn && l.tinh_trang == loai.CucKyNguyCap
    })
  [
    "🕯  ĐÃ MẤT TẠI VIỆT NAM",
    ..list.map(mat, fn(c) {
      let #(nam, l) = c
      "  "
      <> int.to_string(nam)
      <> "  "
      <> l.ten
      <> "\n        "
      <> option.unwrap(l.ghi_chu, "")
    })
  ]
  |> list.append([
    "",
    "⚠  Đặc hữu + Cực kỳ nguy cấp: nếu mất ở Việt Nam là mất vĩnh viễn trên Trái Đất:",
  ])
  |> list.append(list.map(nguy, fn(l) { "  • " <> l.ten }))
  |> string.join("\n")
}

// ── Bảo vệ theo pháp luật Việt Nam ──

/// Lệnh `bao-ve`: loài có tên trong Phụ lục I Thông tư 85/2025/TT-BNNMT.
pub fn bao_ve(ds: List(Loai)) -> String {
  let vb = bao_ve_vn.nguon()
  let song = list.filter(ds, loai.dang_song)
  let muc = bao_ton.muc_bao_ve(song)
  let bang =
    muc
    |> list.chunk(fn(c) { #({ c.1 }.nhom, { c.1 }.phan) })
    |> list.map(fn(nhom) {
      let assert [#(_, dau), ..] = nhom
      [
        "",
        "Nhóm "
          <> bao_ton.la_ma(dau.nhom)
          <> " · "
          <> dau.phan
          <> " ("
          <> int.to_string(list.length(nhom))
          <> ")",
        ..list.map(nhom, fn(c) {
          let #(l, m) = c
          "  "
          <> string.pad_end(l.ten, 28, " ")
          <> string.pad_end(loai.tinh_trang_ma(l.tinh_trang), 6, " ")
          <> string.pad_end(
            case m.uu_tien {
              True -> "X"
              False -> "–"
            },
            9,
            " ",
          )
          <> string.pad_end(
            case m.rung {
              "" -> "–"
              r -> r
            },
            6,
            " ",
          )
          <> string.pad_start(int.to_string(m.tt), 4, " ")
          <> string.pad_start(int.to_string(m.trang), 7, " ")
          <> case m.dieu_kien {
            "" -> ""
            d -> "   " <> d
          }
        })
      ]
    })
    |> list.flatten
  let co = list.filter(song, fn(l) { result.is_ok(bao_ton.bao_ve_vn(l)) })
  let dem = fn(n) {
    list.count(co, fn(l) {
      let assert Ok(b) = bao_ton.bao_ve_vn(l)
      bao_ton.nhom_bao_ve(b) == n
    })
  }
  let ten = fn(xs: List(Loai)) {
    xs
    |> list.map(fn(l) {
      l.ten <> " (" <> loai.tinh_trang_ma(l.tinh_trang) <> ")"
    })
    |> string.join(", ")
  }
  let it_lo_nhom_i =
    list.filter(co, fn(l) {
      let assert Ok(b) = bao_ton.bao_ve_vn(l)
      bao_ton.nhom_bao_ve(b) == 1 && !loai.bi_de_doa(l.tinh_trang)
    })
  let de_doa_khong_co =
    list.filter(song, fn(l) {
      loai.bi_de_doa(l.tinh_trang) && result.is_error(bao_ton.bao_ve_vn(l))
    })
  let ghi =
    bao_ve_vn.tat_ca()
    |> list.filter(fn(b) { b.ghi_chu != "" })
    |> list.map(fn(b) {
      let ten = case list.find(ds, fn(l) { l.ma == b.ma_loai }) {
        Ok(l) -> l.ten
        Error(Nil) -> b.ma_loai
      }
      "  • " <> ten <> ": " <> b.ghi_chu
    })
  [
    "🛡  BẢO VỆ THEO PHÁP LUẬT VIỆT NAM",
    "Phụ lục I \"Loài nguy cấp, quý, hiếm\", Thông tư "
      <> vb.so
      <> " (ký "
      <> vb.ngay_ky
      <> ", hiệu lực "
      <> vb.hieu_luc
      <> ")",
    "",
    "Nhóm I : nghiêm cấm khai thác và sử dụng mẫu vật khai thác từ tự nhiên vì mục đích thương mại.",
    "Nhóm II: hạn chế khai thác và sử dụng mẫu vật khai thác từ tự nhiên vì mục đích thương mại.",
    "X      : có tên trong Danh mục loài nguy cấp, quý, hiếm được ưu tiên bảo vệ.",
    "IA–IIB : Danh mục thực vật rừng (A), động vật rừng (B) nguy cấp, quý, hiếm.",
    "",
    "  Loài                        IUCN  Ưu tiên  Rừng    TT  Trang",
    ..bang
  ]
  |> list.append([
    "",
    "Tổng: "
      <> int.to_string(list.length(co))
      <> "/"
      <> int.to_string(list.length(song))
      <> " loài đang sống có tên (Nhóm I: "
      <> int.to_string(dem(1))
      <> ", Nhóm II: "
      <> int.to_string(dem(2))
      <> "). TT = số thứ tự trong văn bản, Trang = trang bản PDF Phụ lục I, ?? = IUCN chưa xác minh.",
    "",
    "Luật VN khác IUCN:",
    "  • Nhóm I dù IUCN chưa xếp vào nhóm bị đe dọa: " <> ten(it_lo_nhom_i),
    "  • IUCN bị đe dọa (CR/EN/VU) nhưng không có tên: " <> ten(de_doa_khong_co),
    "",
    "Ghi chú tên:",
    ..ghi
  ])
  |> list.append([
    "",
    "Không gồm: giống cây trồng, giống vật nuôi địa phương (lúa, lợn…) của Phụ lục I.",
    "Văn bản: " <> vb.trang_van_ban,
    "Phụ lục: " <> vb.tep_phu_luc,
    "Theo văn bản, tên gọi chính thức là tên khoa học; tên tiếng Việt chỉ để tham khảo.",
    "Bậc Sách Đỏ Việt Nam 2007 chưa được điền: chưa có bản chính thức trực tuyến để đối chiếu.",
  ])
  |> string.join("\n")
}

/// Dòng "Bảo vệ VN" cho lệnh `xem` (chỉ loài đang sống).
pub fn dong_bao_ve(l: Loai) -> List(String) {
  case loai.dang_song(l), bao_ton.bao_ve_vn(l) {
    False, _ -> []
    True, Error(Nil) -> [
      hien_thi.nhan("Bảo vệ VN")
      <> "không có tên trong Phụ lục I, TT "
      <> bao_ve_vn.nguon().so,
    ]
    True, Ok(b) -> [
      hien_thi.nhan("Bảo vệ VN")
      <> {
        b.muc
        |> list.map(fn(m) {
          bao_ton.mo_ta_muc(m)
          <> ", "
          <> string.lowercase(m.phan)
          <> " mục "
          <> int.to_string(m.tt)
        })
        |> string.join("; ")
      }
      <> " (TT "
      <> bao_ve_vn.nguon().so
      <> ")",
    ]
  }
}
