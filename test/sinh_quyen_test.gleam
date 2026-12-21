import gleam/list
import gleam/set
import gleam/string
import gleeunit
import sinh_quyen
import sinh_quyen/bao_ton
import sinh_quyen/dia_chat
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
  lta.tao(du_lieu.dang_song())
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
  assert lta.bac_dinh_duong(luoi(), "mang-truong-son") == Error(Nil)
}

pub fn sao_la_vooc_cha_va_da_co_thuc_an_test() {
  list.each(["sao-la", "vooc-cat-ba", "cha-va-chan-nau"], fn(ma) {
    assert lay(ma).thuc_an != []
    assert lta.bac_dinh_duong(luoi(), ma) == Ok(2.0)
  })
}

pub fn sung_la_tai_nguyen_then_chot_test() {
  let assert [#(dau, _, _), ..] = lta.loai_then_chot(luoi())
  assert dau == "sung"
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

// ── Tiền sử & địa chất ───────────────────────────────────────────────

pub fn cac_ky_lien_tuc_test() {
  // Kỷ sau bắt đầu đúng lúc kỷ trước kết thúc, và kết thúc ở hiện tại.
  let ky = dia_chat.cac_ky()
  list.window_by_2(ky)
  |> list.each(fn(cap) {
    assert { cap.0 }.ket_thuc == { cap.1 }.bat_dau
  })
  let assert Ok(cuoi) = list.last(ky)
  assert cuoi.ket_thuc == 0.0
}

pub fn moi_ky_deu_co_dai_dien_test() {
  dia_chat.cac_ky()
  |> list.each(fn(k) {
    assert list.any(du_lieu.tat_ca(), dia_chat.song_trong_ky(_, k))
  })
}

pub fn nien_dai_hop_le_test() {
  du_lieu.tat_ca()
  |> list.each(fn(l) {
    let #(tu, den) = dia_chat.khoang(l)
    assert tu >=. den
    assert den >=. 0.0
    // Loài tuyệt chủng phải mang nhãn EX, và ngược lại.
    assert loai.dang_song(l) == { l.tinh_trang != loai.TuyetChung }
  })
}

pub fn t_rex_khong_gap_voi_ma_mut_test() {
  let assert dia_chat.CachNhau(trieu_nam:) =
    dia_chat.cung_thoi(lay("t-rex"), lay("voi-ma-mut"))
  assert trieu_nam >. 65.0
}

pub fn t_rex_cung_thoi_ca_sau_test() {
  assert dia_chat.cung_thoi(lay("t-rex"), lay("ca-sau-xiem"))
    == dia_chat.CungThoi(tu: 68.0, den: 66.0)
}

pub fn dong_ho_24h_test() {
  assert dia_chat.dong_ho_24h(538.8) == "00:00:00"
  assert dia_chat.dong_ho_24h(0.0) == "23:59:59"
}

pub fn voi_ma_mut_cung_ho_voi_voi_test() {
  assert phan_loai.ho_hang(lay("voi-ma-mut"), lay("voi"))
    == phan_loai.ChungBac(bac: "Họ", taxon: "Elephantidae", do_sau: 5)
}

pub fn tien_su_khong_vao_luoi_thuc_an_test() {
  assert lta.bac_dinh_duong(luoi(), "t-rex") == Error(Nil)
}

// ── Bảo tồn mở rộng ──────────────────────────────────────────────────

pub fn thong_ke_bo_qua_tien_su_test() {
  let tk = bao_ton.thong_ke(du_lieu.tat_ca())
  assert tk.tong == list.length(du_lieu.dang_song())
  assert tk.tuyet_chung_vn == 1
}

pub fn edge_xep_giam_dan_test() {
  let ds = bao_ton.xep_hang_edge(du_lieu.tat_ca())
  list.window_by_2(ds)
  |> list.each(fn(cap) {
    assert { cap.0 }.diem >=. { cap.1 }.diem
  })
  // Loài không rõ tình trạng hoặc đã tuyệt chủng không được xếp hạng.
  assert !list.any(ds, fn(e) { e.loai.ma == "t-rex" || e.loai.ma == "ran-rao" })
}

pub fn ed_loai_co_doc_cao_nhat_test() {
  // Bạch quả là đại diện duy nhất của cả lớp Ginkgoopsida → ED = 4.
  assert bao_ton.ed(lay("bach-qua"), du_lieu.tat_ca()) == 4.0
}

pub fn loai_bi_de_doa_co_moi_de_doa_test() {
  // Mọi loài đang sống bị đe dọa đều phải ghi ít nhất một mối đe dọa.
  bao_ton.danh_sach_do(du_lieu.tat_ca())
  |> list.each(fn(l) {
    assert l.moi_de_doa != []
  })
}

pub fn sach_do_loc_theo_muc_test() {
  let cr = bao_ton.theo_muc(du_lieu.dang_song(), "cr")
  assert list.all(cr, fn(l) { l.tinh_trang == loai.CucKyNguyCap })
  assert list.any(cr, fn(l) { l.ma == "sao-la" })
}

pub fn moi_lenh_deu_chay_test() {
  [
    ["dong-thoi-gian"],
    ["ky", "jura"],
    ["cung-thoi", "ho", "lua"],
    ["hoa-thach-song"],
    ["sach-do"],
    ["sach-do", "en"],
    ["de-doa"],
    ["uu-tien"],
    ["tuyet-chung-vn"],
    ["danh-sach", "tien-su"],
    ["cay"],
    ["xem", "t-rex"],
    ["tuyet-chung", "t-rex"],
  ]
  |> list.each(fn(args) {
    assert !string.starts_with(sinh_quyen.chay(args), "Không hiểu lệnh")
  })
}
