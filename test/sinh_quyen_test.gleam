import gleam/list
import gleam/set
import gleam/string
import gleeunit
import sinh_quyen
import sinh_quyen/bao_ton
import sinh_quyen/du_lieu
import sinh_quyen/loai
import sinh_quyen/luoi_thuc_an as lta
import sinh_quyen/phan_loai

pub fn main() -> Nil {
  gleeunit.main()
}

fn lay(ma: String) -> loai.Loai {
  let assert Ok(l) = list.find(du_lieu.tat_ca(), fn(l) { l.ma == ma })
  l
}

fn luoi() {
  lta.tao(du_lieu.tat_ca())
}

// ── Toàn vẹn dữ liệu ─────────────────────────────────────────────────

pub fn ma_khong_trung_test() {
  let mas = list.map(du_lieu.tat_ca(), fn(l) { l.ma })
  assert list.length(mas) == set.size(set.from_list(mas))
}

pub fn thuc_an_tro_toi_loai_co_that_test() {
  let mas = set.from_list(list.map(du_lieu.tat_ca(), fn(l) { l.ma }))
  du_lieu.tat_ca()
  |> list.each(fn(l) {
    list.each(l.thuc_an, fn(m) {
      assert set.contains(mas, m)
    })
  })
}

pub fn thuc_vat_la_tu_duong_test() {
  du_lieu.tat_ca()
  |> list.filter(fn(l) { l.phan_loai.gioi == loai.ThucVat })
  |> list.each(fn(l) {
    assert l.che_do_an == loai.TuDuong
    assert l.thuc_an == []
  })
}

// ── Phân loại học ────────────────────────────────────────────────────

pub fn ho_va_bao_cung_chi_test() {
  assert phan_loai.ho_hang(lay("ho"), lay("bao-hoa-mai"))
    == phan_loai.ChungBac(bac: "Chi", taxon: "Panthera", do_sau: 6)
}

pub fn lua_va_tre_cung_ho_test() {
  assert phan_loai.ho_hang(lay("lua"), lay("tre-gai"))
    == phan_loai.ChungBac(bac: "Họ", taxon: "Poaceae", do_sau: 5)
}

pub fn dong_vat_va_thuc_vat_khac_gioi_test() {
  assert phan_loai.ho_hang(lay("ho"), lay("lua")) == phan_loai.KhacGioi
}

pub fn cung_loai_test() {
  assert phan_loai.ho_hang(lay("sao-la"), lay("sao-la")) == phan_loai.CungLoai
}

pub fn cay_co_hai_goc_test() {
  let rung = phan_loai.dung_cay(du_lieu.tat_ca())
  assert list.map(rung, fn(n) { n.ten }) == ["Animalia", "Plantae"]
}

// ── Lưới thức ăn ─────────────────────────────────────────────────────

pub fn thuc_vat_bac_1_test() {
  assert lta.bac_dinh_duong(luoi(), "lua") == Ok(1.0)
}

pub fn trau_bac_2_test() {
  assert lta.bac_dinh_duong(luoi(), "trau") == Ok(2.0)
}

pub fn ho_bac_3_test() {
  // hổ → hươu sao (2) → bậc 3
  assert lta.bac_dinh_duong(luoi(), "ho") == Ok(3.0)
}

pub fn thieu_du_lieu_test() {
  assert lta.bac_dinh_duong(luoi(), "sao-la") == Error(Nil)
}

pub fn chuoi_ngan_nhat_test() {
  assert lta.chuoi(luoi(), "lua", "ran-ho-mang-chua")
    == Ok(["lua", "chuot-dong", "ran-rao", "ran-ho-mang-chua"])
}

pub fn chuoi_nguoc_chieu_khong_co_test() {
  assert lta.chuoi(luoi(), "ho", "lua") == Error(Nil)
}

pub fn chuoi_dai_nhat_bat_dau_tu_thuc_vat_test() {
  let assert [dau, ..] = lta.chuoi_dai_nhat(luoi())
  assert lay(dau).che_do_an == loai.TuDuong
  assert list.length(lta.chuoi_dai_nhat(luoi())) == 6
}

pub fn tuyet_chung_lua_keo_theo_chuot_test() {
  assert lta.tuyet_chung_day_chuyen(luoi(), "lua") == ["chuot-dong"]
}

pub fn tuyet_chung_lan_truyen_nhieu_dot_test() {
  // châu chấu mất → kiến vàng & gà lôi mất → ếch mất (hết cả châu chấu
  // lẫn kiến) → tê tê mất (hết kiến).
  let mat = lta.tuyet_chung_day_chuyen(luoi(), "chau-chau")
  assert list.contains(mat, "ech-dong")
  assert list.contains(mat, "te-te")
}

pub fn ke_an_test() {
  assert lta.ke_an(luoi(), "ran-rao") == ["dieu-hau", "ran-ho-mang-chua"]
}

// ── Bảo tồn & CLI ────────────────────────────────────────────────────

pub fn thong_ke_test() {
  let tk = bao_ton.thong_ke(du_lieu.tat_ca())
  assert tk.tong == tk.dong_vat + tk.thuc_vat
  assert tk.tong == list.fold(tk.theo_tinh_trang, 0, fn(acc, c) { acc + c.1 })
}

pub fn cli_goi_y_ma_test() {
  assert string.contains(sinh_quyen.chay(["xem", "hoo"]), "ho")
}

pub fn cli_lenh_la_test() {
  assert string.starts_with(sinh_quyen.chay(["bay"]), "Không hiểu lệnh")
}
