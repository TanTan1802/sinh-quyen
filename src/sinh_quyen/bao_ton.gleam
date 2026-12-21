//// Thống kê bảo tồn: bao nhiêu loài đang bị đe dọa, loài nào đặc hữu.

import gleam/int
import gleam/list
import gleam/string
import sinh_quyen/loai.{type Loai, type TinhTrang}

pub type ThongKe {
  ThongKe(
    tong: Int,
    dong_vat: Int,
    thuc_vat: Int,
    bi_de_doa: Int,
    dac_huu: Int,
    theo_tinh_trang: List(#(TinhTrang, Int)),
  )
}

pub fn thong_ke(ds: List(Loai)) -> ThongKe {
  let dem = fn(pred) { list.count(ds, pred) }
  let cac_muc = [
    loai.CucKyNguyCap,
    loai.NguyCap,
    loai.SapNguyCap,
    loai.GanBiDeDoa,
    loai.ItQuanTam,
    loai.ThieuDuLieu,
    loai.ChuaXacMinh,
  ]
  ThongKe(
    tong: list.length(ds),
    dong_vat: dem(fn(l) { l.phan_loai.gioi == loai.DongVat }),
    thuc_vat: dem(fn(l) { l.phan_loai.gioi == loai.ThucVat }),
    bi_de_doa: dem(fn(l) { loai.bi_de_doa(l.tinh_trang) }),
    dac_huu: dem(fn(l) { l.dac_huu_vn }),
    theo_tinh_trang: list.map(cac_muc, fn(t) {
      #(t, dem(fn(l) { l.tinh_trang == t }))
    }),
  )
}

/// Các loài bị đe dọa, nguy nhất lên trước.
pub fn danh_sach_do(ds: List(Loai)) -> List(Loai) {
  ds
  |> list.filter(fn(l) { loai.bi_de_doa(l.tinh_trang) })
  |> list.sort(fn(a, b) {
    int.compare(loai.muc_de_doa(b.tinh_trang), loai.muc_de_doa(a.tinh_trang))
  })
}

pub fn bieu_do(tk: ThongKe) -> String {
  tk.theo_tinh_trang
  |> list.filter(fn(c) { c.1 > 0 })
  |> list.map(fn(c) {
    let #(t, n) = c
    string.pad_end(loai.tinh_trang_sang_chuoi(t), 24, " ")
    <> " "
    <> string.repeat("■", n)
    <> " "
    <> int.to_string(n)
  })
  |> string.join("\n")
}
