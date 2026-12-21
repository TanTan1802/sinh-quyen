//// Lệnh CLI về bảo tồn: báo cáo Sách Đỏ, mối đe dọa, ưu tiên EDGE,
//// loài đã tuyệt chủng tại Việt Nam.

import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/string
import sinh_quyen/bao_ton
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

pub fn uu_tien(ds: List(Loai)) -> String {
  let dong =
    bao_ton.xep_hang_edge(ds)
    |> list.take(15)
    |> list.index_map(fn(e, i) {
      string.pad_start(int.to_string(i + 1), 2, " ")
      <> ". "
      <> string.pad_end(e.loai.ten, 28, " ")
      <> loai.tinh_trang_ma(e.loai.tinh_trang)
      <> "  ED "
      <> hien_thi.so_2(e.ed)
      <> "  EDGE "
      <> hien_thi.so_2(e.diem)
    })
  [
    "🧬 ƯU TIÊN BẢO TỒN (chỉ số EDGE, giản lược)",
    "EDGE = ln(1 + ED) + GE · ln2",
    "  ED: loài càng ít họ hàng trong dữ liệu thì điểm càng cao (khác biệt tiến hóa)",
    "  GE: LC=0, NT=1, VU=2, EN=3, CR=4 (mức nguy cấp toàn cầu)",
    "",
    ..dong
  ]
  |> list.append([
    "",
    "Mất một loài 'cô độc' như tê tê (bộ Pholidota) hay bạch quả (lớp Ginkgoopsida) là mất cả một nhánh dài trên cây sự sống.",
    "(ED thật được tính từ cây phát sinh chủng loại, ở đây chỉ xấp xỉ theo bậc phân loại TRONG DỮ LIỆU này.\n Ví dụ sao la thực ra là chi đơn loài rất khác biệt, nhưng bị điểm thấp vì họ Trâu bò có nhiều đại diện ở đây.)",
  ])
  |> string.join("\n")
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
