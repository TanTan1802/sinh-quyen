import gleam/dict
import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/set
import gleam/string
import gleeunit
import sinh_quyen
import sinh_quyen/bao_ton
import sinh_quyen/bieu_do as bd
import sinh_quyen/can_huyet as chy
import sinh_quyen/cau_truc as ct
import sinh_quyen/cay_phat_sinh as cps
import sinh_quyen/cong_sinh as cs
import sinh_quyen/dia_chat
import sinh_quyen/do_vui
import sinh_quyen/doc_du_lieu as ddl
import sinh_quyen/du_lieu
import sinh_quyen/du_lieu/anh
import sinh_quyen/du_lieu/bai_viet
import sinh_quyen/du_lieu/bao_ve_vn.{MucBaoVe}
import sinh_quyen/du_lieu/cho_an
import sinh_quyen/du_lieu/ed_cay
import sinh_quyen/gillespie as gil
import sinh_quyen/gillespie_san_moi as gsm
import sinh_quyen/hien_thi
import sinh_quyen/ho_sinh as hs
import sinh_quyen/lenh_bao_ton
import sinh_quyen/lenh_luoi_dong
import sinh_quyen/lenh_phan_ung
import sinh_quyen/lenh_quan_the
import sinh_quyen/loai
import sinh_quyen/luoi_2d as l2
import sinh_quyen/luoi_dong as ld
import sinh_quyen/luoi_ngau_nhien as lnn
import sinh_quyen/luoi_thuc_an as lta
import sinh_quyen/ma_tran as mt
import sinh_quyen/manh_song as msg
import sinh_quyen/ngau_so
import sinh_quyen/nguon_hut as nh
import sinh_quyen/on_dinh_luoi as od
import sinh_quyen/phan_loai
import sinh_quyen/phan_ung as pu
import sinh_quyen/quan_the.{ThamSo}
import sinh_quyen/so
import sinh_quyen/song_song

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

pub fn cay_co_ba_gioi_test() {
  let rung = phan_loai.dung_cay(du_lieu.tat_ca())
  assert list.map(rung, fn(n) { n.ten }) == ["Animalia", "Plantae", "Fungi"]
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

// ── Hệ sinh thái mới & giới Nấm ──────────────────────────────────────

pub fn nam_la_sinh_vat_phan_giai_test() {
  let nam =
    list.filter(du_lieu.tat_ca(), fn(l) { l.phan_loai.gioi == loai.Nam })
  assert list.length(nam) >= 5
  list.each(nam, fn(l) {
    assert l.che_do_an == loai.PhanGiai
    assert l.thuc_an == []
  })
}

pub fn cli_danh_sach_nam_test() {
  let ra = sinh_quyen.chay(["danh-sach", "nam"])
  assert string.contains(ra, "Nấm linh chi")
  assert !string.contains(ra, "Sao la")
}

pub fn bac_dinh_duong_he_moi_test() {
  // Báo gấm → voọc → nghiến; cá sấu nước mặn → khỉ đuôi dài → cua → đước.
  assert lta.bac_dinh_duong(luoi(), "bao-gam") == Ok(3.0)
  assert lta.bac_dinh_duong(luoi(), "ca-map-ho") == Ok(3.0)
  assert lta.bac_dinh_duong(luoi(), "cho-soi-lua") == Ok(3.0)
}

pub fn cac_he_sinh_thai_tach_roi_luoi_chinh_test() {
  // Không có chuỗi năng lượng nào nối hệ biển, rừng ngập mặn hay núi đá
  // vôi với đồng ruộng / rừng mưa.
  assert lta.chuoi(luoi(), "lua", "bao-gam") == Error(Nil)
  assert lta.chuoi(luoi(), "co-bien", "ho") == Error(Nil)
  assert lta.chuoi(luoi(), "sung", "ca-sau-nuoc-man") == Error(Nil)
  assert result_ok(lta.chuoi(luoi(), "duoc", "ca-sau-nuoc-man"))
}

fn result_ok(r: Result(a, b)) -> Bool {
  case r {
    Ok(_) -> True
    Error(_) -> False
  }
}

pub fn hai_cay_nuoi_rung_ngap_man_test() {
  // Có cả đước lẫn mắm, mất đước thì cua vẫn còn mắm để ăn.
  assert lta.tuyet_chung_day_chuyen(luoi(), "duoc") == []
  // Mất cua: các loài chỉ ăn cua chết theo, khỉ vẫn còn lá đước.
  let mat = lta.tuyet_chung_day_chuyen(luoi(), "cua-la-duoc")
  assert list.contains(mat, "co-thia")
  assert !list.contains(mat, "khi-duoi-dai")
}

pub fn he_moi_song_sot_trong_luoi_dong_test() {
  let ra = sinh_quyen.chay(["luoi-dong", "h=0.5", "c=0.5", "ag"])
  assert string.contains(ra, "Mọi loài cùng tồn tại")
  assert string.contains(ra, "Bò biển")
}

// ── Cộng sinh & thụ phấn ─────────────────────────────────────────────

pub fn quan_he_tro_toi_loai_co_that_test() {
  let mas = du_lieu.tat_ca() |> list.map(fn(l) { l.ma }) |> set.from_list()
  list.each(du_lieu.quan_he(), fn(q) {
    assert set.contains(mas, q.a)
    assert set.contains(mas, q.b)
    assert q.a != q.b
  })
}

pub fn phan_loai_quan_he_test() {
  let tim = fn(a, b) {
    let assert Ok(q) =
      list.find(du_lieu.quan_he(), fn(q) { q.a == a && q.b == b })
    cs.kieu(q)
  }
  assert tim("ong-sung", "sung") == cs.CongSinh
  assert tim("moi", "nam-moi") == cs.CongSinh
  assert tim("ong-mat", "sen") == cs.HopTac
  assert tim("co-trang", "trau") == cs.HoiSinh
  assert tim("ruoi-gia-ong", "lan-hai-hong") == cs.LoiDung
}

pub fn doi_tac_hai_chieu_test() {
  let qs = du_lieu.quan_he()
  let assert [d] =
    cs.doi_tac(qs, "ong-sung") |> list.filter(fn(d) { d.ma == "sung" })
  assert d.can && d.duoc_can
  let assert Ok(n) =
    cs.doi_tac(qs, "lan-hai-hong") |> list.find(fn(d) { d.ma == "nam-re-lan" })
  // Lan cần nấm, nấm không cần lan.
  assert n.can
  assert !n.duoc_can
}

pub fn mat_ong_sung_keo_theo_sung_test() {
  // Lưới thức ăn không thấy ong sung (không ai ăn nó), nhưng mất ong sung
  // thì sung không ra hạt, rồi kéo theo mọi loài chỉ ăn sung.
  assert lta.tuyet_chung_day_chuyen(luoi(), "ong-sung") == []
  let mat = cs.tuyet_chung_toan_dien(luoi(), du_lieu.quan_he(), "ong-sung")
  let assert [#("sung", cs.MatDoiTac(cs.ThuPhan, ["ong-sung"])), ..] = mat
  assert list.length(mat)
    == 1 + list.length(lta.tuyet_chung_day_chuyen(luoi(), "sung"))
  assert list.contains(list.map(mat, fn(x) { x.0 }), "sao-la")
}

pub fn mat_nam_moi_keo_theo_gau_cho_test() {
  // nấm mối → mối (cộng sinh bắt buộc) → gấu chó (chỉ ăn mối).
  let mat =
    cs.tuyet_chung_toan_dien(luoi(), du_lieu.quan_he(), "nam-moi")
    |> list.map(fn(x) { x.0 })
  assert mat == ["moi", "gau-cho"]
}

pub fn then_chot_cong_sinh_dung_dau_la_ong_sung_test() {
  let assert [#(dau, n, chi_an), ..] = cs.then_chot(luoi(), du_lieu.quan_he())
  assert dau == "ong-sung"
  assert chi_an == 0
  assert n == 6
}

pub fn mang_thu_phan_test() {
  let m = cs.mang_thu_phan(du_lieu.quan_he())
  let assert ["ong-mat", ..] = m.con
  let c = cs.do_ket_noi(m)
  assert c >. 0.0
  assert c <=. 1.0
  let n = cs.nodf(m)
  assert n >=. 0.0
  assert n <=. 100.0
  // Xóa hết loài thụ phấn thì mọi cây mồ côi.
  let assert Ok(#(_, cuoi)) = list.last(cs.suc_chiu_dung(m, m.con))
  assert cuoi == list.length(m.cay)
}

pub fn nodf_long_hoan_hao_test() {
  // Ma trận tam giác: mỗi loài chuyên hóa dùng tập con của loài đa năng hơn.
  let lk =
    set.from_list([
      #("c1", "p1"),
      #("c1", "p2"),
      #("c1", "p3"),
      #("c2", "p1"),
      #("c2", "p2"),
      #("c3", "p1"),
    ])
  let m = cs.Mang(["c1", "c2", "c3"], ["p1", "p2", "p3"], lk)
  assert cs.nodf(m) == 100.0
  // Hai cặp tách rời hoàn toàn: không lồng chút nào.
  let tach =
    cs.Mang(
      ["c1", "c2"],
      ["p1", "p2"],
      set.from_list([#("c1", "p1"), #("c2", "p2")]),
    )
  assert cs.nodf(tach) == 0.0
}

const cong_sinh_bat_buoc = hs.ThamSo(-0.1, 0.01, 0.05, -0.1, 0.01, 0.05, 1.0)

pub fn ho_sinh_bat_buoc_co_nguong_allee_test() {
  let cb = hs.can_bang(cong_sinh_bat_buoc)
  let noi = list.filter(cb, fn(c) { c.x >. 0.0 && c.y >. 0.0 })
  // x² − 70x + 200 = 0 → x = 35 ± √1025
  let assert [thap, cao] = noi
  assert float.loosely_equals(thap.x, 35.0 -. 32.0156, 0.01)
  assert thap.loai == hs.YenNgua
  assert float.loosely_equals(cao.x, 35.0 +. 32.0156, 0.01)
  assert cao.loai == hs.OnDinh
  let assert Ok(n) = hs.nguong(cong_sinh_bat_buoc, 200.0, 500.0)
  assert float.loosely_equals(n, thap.x, 0.05)
  // Dưới ngưỡng thì cả hai cùng mất, trên ngưỡng thì cùng sống.
  assert hs.cuoi(hs.mo_phong(cong_sinh_bat_buoc, 2.5, 2.5, 300.0, 0.05, 10))
    == #(0.0, 0.0)
  let #(x, y) =
    hs.cuoi(hs.mo_phong(cong_sinh_bat_buoc, 3.5, 3.5, 300.0, 0.05, 10))
  assert x >. 60.0
  assert y >. 60.0
}

pub fn ho_sinh_tuyen_tinh_bung_no_test() {
  let p = hs.ThamSo(0.5, 0.01, 0.05, 0.5, 0.01, 0.05, 0.0)
  assert hs.bung_no_ly_thuyet(p)
  assert hs.mo_phong(p, 20.0, 20.0, 200.0, 0.05, 10).bung_no
  // Có bão hòa thì hệ dừng lại ở một điểm hữu hạn, cao hơn K = 50.
  let p = hs.ThamSo(..p, h: 1.0)
  assert !hs.bung_no_ly_thuyet(p)
  let kq = hs.mo_phong(p, 20.0, 20.0, 300.0, 0.05, 10)
  assert !kq.bung_no
  let #(x, _) = hs.cuoi(kq)
  assert x >. 50.0
  assert x <. 200.0
}

pub fn ho_sinh_cli_test() {
  let chay = sinh_quyen.chay
  assert string.contains(
    chay(["ho-sinh", "sung", "ong-sung"]),
    "HIỆU ỨNG ALLEE",
  )
  assert string.contains(
    chay(["ho-sinh", "sung", "ong-sung", "x0=2", "y0=2"]),
    "☠ đã mất",
  )
  assert string.contains(chay(["ho-sinh", "sen", "ong-mat", "h=0"]), "BÙNG NỔ")
  assert string.contains(
    chay(["ho-sinh", "lan-hai-hong", "ruoi-gia-ong"]),
    "LỢI DỤNG",
  )
  assert string.contains(chay(["ho-sinh", "ho", "sung"]), "không có quan hệ")
  assert string.contains(
    chay(["ho-sinh", "sung", "ong-sung", "h=x"]),
    "không hợp lệ",
  )
}

pub fn cong_sinh_cli_test() {
  let chay = sinh_quyen.chay
  assert string.contains(chay(["cong-sinh"]), "Hội sinh (+/0)")
  assert string.contains(chay(["thu-phan"]), "NODF")
  assert string.contains(
    chay(["tuyet-chung", "ong-sung"]),
    "mất đối tác thụ phấn",
  )
  assert string.contains(chay(["xem", "sung"]), "Ong sung · thụ phấn")
  assert string.contains(chay(["then-chot"]), "đứng đầu là Ong sung")
}

// ── Hỗ sinh trong lưới động ──────────────────────────────────────────

fn he_ho_sinh(gamma: Float, h_m: Float) {
  ld.dung_ho_sinh(
    luoi(),
    ld.CauHinh(..ld.mac_dinh, ho_sinh: gamma, bao_hoa_ho_sinh: h_m),
    [],
    du_lieu.quan_he(),
  )
}

fn mat_khi_bo(he, bo: List(String), nam: Float) -> List(String) {
  let kq = ld.mo_phong(he, ld.khoi_dau(he, bo), nam, 0.1, 30)
  he
  |> list.index_map(fn(n, i) { #(n.ma, dict.has_key(kq.mat, i)) })
  |> list.filter(fn(c) { c.1 })
  |> list.map(fn(c) { c.0 })
  |> list.sort(string.compare)
}

pub fn ho_sinh_tat_thi_giu_nguyen_luoi_cu_test() {
  // γ = 0: bỏ qua mọi quan hệ hỗ sinh, hệ giống hệt lưới thức ăn thuần.
  let cu = ld.dung(luoi(), ld.mac_dinh, [])
  let moi = ld.dung_ho_sinh(luoi(), ld.mac_dinh, [], du_lieu.quan_he())
  assert moi == cu
}

pub fn ho_sinh_them_loai_vao_luoi_test() {
  let he = he_ho_sinh(1.0, 1.0)
  assert list.length(he) == list.length(ld.thanh_vien(luoi())) + 14
  let assert Ok(sung) = list.find(he, fn(n) { n.ma == "sung" })
  assert sung.can_doi_tac == ["ong-sung"]
  assert sung.r <. 0.0
  // Kịch bản gốc: chỉ ếch đồng bị loại (như lưới không có hỗ sinh).
  assert mat_khi_bo(he, [], 300.0) == ["ech-dong"]
}

pub fn ho_sinh_mat_ong_sung_keo_theo_sung_test() {
  // Không ai ăn ong sung, nhưng mất nó thì sung không ra hạt, rồi mọi loài
  // chỉ ăn sung chết đói. Chim và dơi phát tán hạt không cứu được sung.
  let he = he_ho_sinh(1.0, 1.0)
  let mat = mat_khi_bo(he, ["ong-sung"], 300.0)
  let tinh =
    cs.tuyet_chung_toan_dien(luoi(), du_lieu.quan_he(), "ong-sung")
    |> list.map(fn(x) { x.0 })
  list.each(tinh, fn(m) {
    assert list.contains(mat, m)
  })
  assert list.contains(mat, "sung")
}

pub fn ho_sinh_mat_nam_moi_keo_theo_moi_va_gau_cho_test() {
  // Mối cần nấm mối để tiêu hóa cỏ: còn cỏ mà mất nấm thì mối vẫn chết.
  let he = he_ho_sinh(1.0, 1.0)
  let mat = mat_khi_bo(he, ["nam-moi"], 300.0)
  assert list.contains(mat, "moi")
  assert list.contains(mat, "gau-cho")
}

pub fn ho_sinh_tuyen_tinh_bung_no_trong_luoi_test() {
  let he = he_ho_sinh(1.0, 0.0)
  let kq = ld.mo_phong(he, ld.khoi_dau(he, []), 300.0, 0.1, 30)
  let assert Some(t) = kq.bung_no
  assert t <. 10.0
  // Có bão hòa thì không nổ.
  let he = he_ho_sinh(1.0, 1.0)
  assert ld.mo_phong(he, ld.khoi_dau(he, []), 300.0, 0.1, 30).bung_no == None
}

pub fn ho_sinh_luoi_dong_cli_test() {
  let chay = sinh_quyen.chay
  let ra = chay(["luoi-dong", "hs=1"])
  assert string.contains(ra, "HỖ SINH TRONG LƯỚI")
  assert string.contains(ra, "76 loài")
  assert string.contains(chay(["luoi-dong", "hs=1", "hsh=0"]), "BÙNG NỔ")
  let bo = chay(["luoi-dong", "hs=1", "bo=ong-sung"])
  assert string.contains(bo, "mất đối tác bắt buộc")
  assert string.contains(chay(["luoi-dong", "bo=ong-sung"]), "Thêm hs=")
}

// ── Ổn định của lưới ─────────────────────────────────────────────────

fn gan_tuyet_doi(a: Float, b: Float, sai: Float) -> Bool {
  float.absolute_value(a -. b) <. sai
}

pub fn ma_tran_giai_he_test() {
  let assert Ok(x) = mt.giai([[2.0, 1.0], [1.0, 3.0]], [3.0, 5.0])
  assert list.all(list.zip(x, [0.8, 1.4]), fn(c) {
    gan_tuyet_doi(c.0, c.1, 1.0e-12)
  })
  // Cần đổi hàng (phần tử trụ đầu tiên bằng 0).
  let assert Ok(x) =
    mt.giai([[0.0, 1.0, 2.0], [1.0, 0.0, 1.0], [4.0, 1.0, 0.0]], [
      5.0,
      4.0,
      6.0,
    ])
  assert list.all(list.zip(x, [1.5, 0.0, 2.5]), fn(c) {
    gan_tuyet_doi(c.0, c.1, 1.0e-12)
  })
  assert mt.giai([[1.0, 2.0], [2.0, 4.0]], [1.0, 2.0]) == Error(Nil)
}

pub fn ma_tran_tri_rieng_phai_nhat_test() {
  // Cặp phức −1 ± 2i: phần thực −1 (lặp lũy thừa thẳng trên J sẽ cho |λ| = √5).
  assert gan_tuyet_doi(
    mt.phai_nhat([[-1.0, 2.0], [-2.0, -1.0]]).phan_thuc,
    -1.0,
    1.0e-6,
  )
  // λ = 1 và −3: phần thực lớn nhất là 1, dù |−3| lớn hơn.
  assert gan_tuyet_doi(
    mt.phai_nhat([[1.0, 0.0], [0.0, -3.0]]).phan_thuc,
    1.0,
    1.0e-6,
  )
  // Dao động gần như không tắt: −0.01 ± 5i.
  assert gan_tuyet_doi(
    mt.phai_nhat([[-0.01, 5.0], [-5.0, -0.01]]).phan_thuc,
    -0.01,
    1.0e-6,
  )
}

pub fn on_dinh_luoi_that_test() {
  let he = ld.dung(luoi(), ld.mac_dinh, [])
  let kq = ld.mo_phong(he, ld.khoi_dau(he, []), 300.0, 0.1, 30)
  let assert Ok(p) = od.phan_tich(he, ld.cuoi(kq))
  // Ếch đồng mất, 61 loài còn lại ở một cân bằng thật sự.
  assert list.length(p.song) == 61
  assert p.can_bang.sai_so <. 1.0e-9
  // Ổn định cục bộ và chống xâm nhập...
  assert p.noi.phan_thuc <. 0.0
  assert p.xam_nhap <. 0.0
  // ...dù tiêu chí May (1972) dự đoán không ổn định.
  assert od.may(p.thong_ke) >. 0.0
  // Săn mồi làm cặp (Jᵢⱼ, Jⱼᵢ) tương quan âm.
  assert p.thong_ke.rho <. 0.0
}

pub fn on_dinh_xao_tron_giu_cap_test() {
  let j = od.ngau_nhien(20, 0.3, 0.5, 1.0, 0.5, 3)
  let x = od.xao_tron(j, 99)
  assert x != j
  assert mt.duong_cheo(x) == mt.duong_cheo(j)
  let tong = fn(a: mt.MaTran) { a |> list.flatten |> float.sum }
  assert gan_tuyet_doi(tong(x), tong(j), 1.0e-9)
  assert gan_tuyet_doi(od.thong_ke(x).rho, od.thong_ke(j).rho, 1.0e-9)
}

pub fn on_dinh_dinh_luat_elip_test() {
  // Săn mồi thuần: ổn định, gần dự đoán; hỗ sinh thuần: mất ổn định.
  let do_ = fn(pm) {
    [1, 2, 3]
    |> list.map(fn(h) {
      mt.phai_nhat(od.ngau_nhien(50, 0.2, 0.5, 1.0, pm, h)).phan_thuc
    })
    |> float.sum
    |> fn(t) { t /. 3.0 }
  }
  let san = do_(0.0)
  let ho = do_(1.0)
  assert san <. 0.0
  assert ho >. 0.0
  assert gan_tuyet_doi(san, od.du_doan_ngau_nhien(50, 0.2, 0.5, 1.0, 0.0), 0.25)
  assert gan_tuyet_doi(ho, od.du_doan_ngau_nhien(50, 0.2, 0.5, 1.0, 1.0), 0.6)
}

pub fn on_dinh_cli_test() {
  let ra = sinh_quyen.chay(["on-dinh"])
  assert string.contains(ra, "PHỔ TRỊ RIÊNG ĐẦY ĐỦ")
  assert string.contains(ra, "định luật elip (Allesina & Tang 2012)")
  assert string.contains(ra, "61 loài cùng tồn tại")
  assert string.contains(ra, "ỔN ĐỊNH cục bộ")
  assert string.contains(ra, "dự đoán KHÔNG ổn định")
  assert string.contains(sinh_quyen.chay(["on-dinh", "x=1"]), "❌")
}

// ── Ngẫu nhiên: Gillespie ────────────────────────────────────────────

fn tham_so_gil(k: Float) -> gil.ThamSo {
  gil.ThamSo(
    b: 0.2,
    d: 0.12,
    k: k,
    moi_truong: 0.0,
    tham_hoa: 0.0,
    muc_tham_hoa: 0.5,
  )
}

pub fn ngau_so_lap_lai_duoc_test() {
  let #(a, h) = ngau_so.deu(ngau_so.tao(42))
  let #(b, _) = ngau_so.deu(h)
  let #(a2, _) = ngau_so.deu(ngau_so.tao(42))
  assert a == a2
  assert a != b
  assert a >. 0.0
  assert a <. 1.0
  // Trung bình của 2000 số đều ≈ 0.5.
  let #(tong, _) =
    list.fold(list.repeat(0, 2000), #(0.0, ngau_so.tao(7)), fn(acc, _) {
      let #(u, h) = ngau_so.deu(acc.1)
      #(acc.0 +. u, h)
    })
  assert gan_tuyet_doi(tong /. 2000.0, 0.5, 0.03)
}

pub fn gillespie_khop_cong_thuc_chinh_xac_test() {
  // K = 10: tuyệt chủng đủ nhanh để đo. Thời gian trung bình từ chuỗi
  // sinh – tử phải khớp mô phỏng (sai số chuẩn ≈ T/√400 ≈ 5%).
  let p = tham_so_gil(10.0)
  let t = gil.thoi_gian_trung_binh(p, 10)
  let st = gil.nhieu_lan(p, 10, 1.0e9, 400, ngau_so.tao(1))
  assert st.so_tuyet_chung == 400
  let tb = float.sum(st.thoi_diem) /. 400.0
  assert float.absolute_value(tb -. t) <. 0.15 *. t
  // T tăng theo hàm mũ của K.
  let t50 = gil.thoi_gian_trung_binh(tham_so_gil(50.0), 50)
  let t100 = gil.thoi_gian_trung_binh(tham_so_gil(100.0), 100)
  assert t50 >. 1000.0 *. t
  assert t100 >. 1.0e4 *. t50
}

pub fn gillespie_tham_hoa_test() {
  // Thảm họa chắc chắn mỗi năm, giết hết: tuyệt chủng đúng năm 1.
  let p = gil.ThamSo(..tham_so_gil(50.0), tham_hoa: 1.0, muc_tham_hoa: 1.0)
  let q = gil.quy_dao(p, 50, 10.0, 0.5, ngau_so.tao(3))
  assert q.tuyet_chung == Some(1.0)
  // Thảm họa 5%/năm làm tuyệt chủng thường xuyên hơn hẳn.
  let it = gil.nhieu_lan(tham_so_gil(20.0), 20, 100.0, 200, ngau_so.tao(5))
  let nhieu =
    gil.nhieu_lan(
      gil.ThamSo(..tham_so_gil(20.0), tham_hoa: 0.05),
      20,
      100.0,
      200,
      ngau_so.tao(5),
    )
  assert gil.ty_le(nhieu) >. gil.ty_le(it) +. 0.2
}

pub fn gillespie_quy_dao_test() {
  let q = gil.quy_dao(tham_so_gil(30.0), 30, 50.0, 1.0, ngau_so.tao(9))
  let assert [dau, ..] = q.diem
  assert dau == #(0.0, 30)
  let assert Ok(cuoi) = list.last(q.diem)
  let dung = case q.tuyet_chung {
    Some(t) -> cuoi == #(t, 0)
    None -> cuoi.0 == 50.0
  }
  assert dung
  // Khoảng tin cậy Wilson chứa tỉ lệ đo được.
  let st = gil.ThongKe(100, 30, [])
  let #(a, b) = gil.wilson(st)
  assert a <. 0.3
  assert b >. 0.3
}

// ── Biểu đồ ──────────────────────────────────────────────────────────

fn bd_mau() -> bd.BieuDo {
  bd.BieuDo(
    tieu_de: "Thử",
    ghi_chu: "",
    x: bd.Truc("x", 0.0, 10.0, False),
    y: bd.Truc("y", 0.0, 100.0, False),
    chuoi: [
      bd.Chuoi("a", 0, bd.Dam, True, [#(0.0, 0.0), #(10.0, 100.0)]),
      bd.Chuoi("b", 1, bd.NetDut, False, [#(0.0, 50.0), #(10.0, 50.0)]),
    ],
    moc: [#(95.0, "ngưỡng")],
  )
}

pub fn bieu_do_so_gon_test() {
  assert list.map(
      [0.95, 0.0012, -0.0025, 12.5, 1234.0, 25_000.0, 2.5e7],
      bd.so_gon,
    )
    == ["0.95", "0.0012", "−0.0025", "12.5", "1234", "25 000", "2.5e7"]
  assert list.map(bd.vach(bd.Truc("", 0.0, 1.0, False)), bd.so_gon)
    == ["0", "0.2", "0.4", "0.6", "0.8", "1"]
  assert bd.vach(bd.Truc("", 10.0, 500.0, True))
    == [10.0, 20.0, 50.0, 100.0, 200.0, 500.0]
  assert bd.tran_dep(94.5) == 100.0
}

pub fn bieu_do_terminal_test() {
  let dong = bd.ve_terminal(bd_mau(), 30, 8, False)
  // Tiêu đề + 8 hàng + trục + nhãn x + tên trục + chú giải.
  assert list.length(dong) == 1 + 8 + 4
  // Đường chéo từ góc dưới trái lên góc trên phải: có chấm braille ở hai đầu.
  let assert [_, tren, ..] = dong
  assert string.contains(tren, "100 ┤")
  assert !string.contains(string.concat(dong), "\u{1b}")
  assert string.contains(string.concat(dong), "━━ a")
  // Có màu thì mới có mã ANSI.
  assert string.contains(
    string.concat(bd.ve_terminal(bd_mau(), 30, 8, True)),
    "\u{1b}[",
  )
}

pub fn bieu_do_svg_test() {
  let c =
    bd.Cot(
      "Cột",
      "",
      "x",
      "y",
      bd.chia_khoang([1.0, 2.0, 2.5, 9.9], 0.0, 10.0, 5),
      1,
    )
  // 2.0 thuộc khoảng [2, 4).
  assert list.map(c.khoang, fn(k) { k.2 }) == [1, 2, 0, 0, 1]
  let s = bd.svg("Thử", [bd.Duong(bd_mau()), bd.Thanh(c)])
  assert string.starts_with(s, "<svg xmlns=\"http://www.w3.org/2000/svg\"")
  assert string.contains(s, "prefers-color-scheme: dark")
  assert string.contains(s, "<polyline class=\"dam c0\"")
  assert string.contains(s, "<polyline class=\"dut cx\"")
  // Ba cột khác 0, mỗi cột có chú thích khi rê chuột.
  assert list.length(string.split(s, "<path class=\"f1\"")) == 4
  assert string.contains(s, "<title>2–4: 2</title>")
}

pub fn ngau_nhien_cli_test() {
  let ra =
    sinh_quyen.chay(["ngau-nhien", "vuon-cao-vit", "n=20", "th=0.05", "lan=100"])
  assert string.contains(ra, "QUẦN THỂ NHỎ VÀ MAY RỦI · Vượn Cao vít")
  assert string.contains(ra, "NGUY CƠ TUYỆT CHỦNG")
  assert string.contains(ra, "MVP")
  assert string.contains(ra, "⣿")
    || string.contains(ra, "⡇")
    || string.contains(ra, "⠁")
  // Loài CR không có số liệu: N₀ = ngưỡng IUCN D.
  assert string.contains(
    sinh_quyen.chay(["ngau-nhien", "sao-la", "lan=20"]),
    "ngưỡng IUCN D",
  )
  assert string.contains(sinh_quyen.chay(["ngau-nhien", "d=0.3"]), "Cần d < b")
  assert string.contains(sinh_quyen.chay(["ngau-nhien", "khong-co"]), "❌")
  assert string.contains(sinh_quyen.chay(["ngau-nhien", "svg=a.png"]), "❌")
}

pub fn luu_svg_cli_test() {
  let ra =
    sinh_quyen.chay(["luoi-dong", "nam=50", "svg=build/kiem-thu/luoi.svg"])
  assert string.contains(ra, "Đã lưu ảnh: build/kiem-thu/luoi.svg")
}

// ── Bảo tồn & CLI ────────────────────────────────────────────────────

pub fn thong_ke_test() {
  let tk = bao_ton.thong_ke(du_lieu.tat_ca())
  assert tk.tong == tk.dong_vat + tk.thuc_vat + tk.nam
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

// ── Lotka–Volterra ───────────────────────────────────────────────────

const co_dien = ThamSo(
  alpha: 1.0,
  beta: 0.1,
  delta: 0.02,
  gamma: 0.5,
  k: None,
  khai_thac: 0.0,
  h: 0.0,
  x_n: 0.0,
  c: 0.0,
  ty_le: False,
)

fn gan(a: Float, b: Float, sai_so_tuong_doi: Float) -> Bool {
  float.absolute_value(a -. b) <=. sai_so_tuong_doi *. float.absolute_value(b)
}

pub fn rk4_bao_toan_nang_luong_test() {
  // V = δx − γ ln x + βy − α ln y phải gần như không đổi trên quỹ đạo.
  let kq = quan_the.mo_phong(co_dien, 40.0, 8.0, 40.0, 0.01, 400)
  let v0 = quan_the.dai_luong_bao_toan(co_dien, 40.0, 8.0)
  list.each(kq.diem, fn(d) {
    assert gan(quan_the.dai_luong_bao_toan(co_dien, d.x, d.y), v0, 1.0e-6)
  })
}

pub fn diem_can_bang_dung_yen_test() {
  let assert Ok(#(x, y)) = quan_the.can_bang(co_dien)
  assert x == 25.0
  assert y == 10.0
  let kq = quan_the.mo_phong(co_dien, x, y, 20.0, 0.01, 20)
  list.each(kq.diem, fn(d) {
    assert gan(d.x, x, 1.0e-9)
    assert gan(d.y, y, 1.0e-9)
  })
}

pub fn chu_ky_dao_dong_nho_khop_ly_thuyet_test() {
  // Xuất phát rất gần điểm cân bằng → chu kỳ ≈ 2π/√(αγ).
  let kq = quan_the.mo_phong(co_dien, 26.0, 10.0, 60.0, 0.01, 6000)
  let assert Ok(t) = quan_the.chu_ky_do_duoc(kq.diem)
  assert gan(t, quan_the.chu_ky_ly_thuyet(co_dien), 0.01)
}

pub fn trung_binh_bang_diem_can_bang_test() {
  // Định lý: trung bình theo thời gian = điểm cân bằng (mô hình cổ điển).
  let kq = quan_the.mo_phong(co_dien, 40.0, 8.0, 1000.0, 0.01, 100_000)
  let tk_x = quan_the.thong_ke(list.map(kq.diem, fn(d) { d.x }))
  let tk_y = quan_the.thong_ke(list.map(kq.diem, fn(d) { d.y }))
  assert gan(tk_x.trung_binh, 25.0, 0.01)
  assert gan(tk_y.trung_binh, 10.0, 0.01)
}

pub fn nguyen_ly_volterra_test() {
  let assert Ok(#(x0, y0)) = quan_the.can_bang(co_dien)
  let assert Ok(#(x1, y1)) =
    quan_the.can_bang(ThamSo(..co_dien, khai_thac: 0.2))
  assert x1 >. x0
  assert y1 <. y0
}

pub fn suc_chua_lam_he_hoi_tu_test() {
  let p = ThamSo(..co_dien, k: Some(100.0))
  let assert Ok(#(x, y)) = quan_the.can_bang(p)
  let kq = quan_the.mo_phong(p, 40.0, 8.0, 300.0, 0.01, 300)
  let assert Ok(cuoi) = list.last(kq.diem)
  assert gan(cuoi.x, x, 0.01)
  assert gan(cuoi.y, y, 0.01)
}

pub fn khai_thac_qua_muc_xoa_so_ke_san_test() {
  let p = ThamSo(..co_dien, khai_thac: 1.2)
  assert quan_the.can_bang(p) == Error(Nil)
  let kq = quan_the.mo_phong(p, 40.0, 8.0, 40.0, 0.01, 40)
  let assert Some(_) = kq.san_mat
  let assert Ok(cuoi) = list.last(kq.diem)
  assert cuoi.y == 0.0
}

pub fn kich_ban_la_cap_san_moi_that_test() {
  let l = luoi()
  lenh_quan_the.kich_ban()
  |> list.each(fn(k) {
    assert list.contains(lta.con_moi(l, k.ke_san), k.con_moi)
  })
}

pub fn quan_the_cli_test() {
  let chay = sinh_quyen.chay
  assert string.contains(
    chay(["quan-the", "chuot-dong", "ran-rao"]),
    "Điểm cân bằng: 25.00",
  )
  assert string.contains(chay(["quan-the", "lua", "ho"]), "không ăn")
  assert string.contains(
    chay(["quan-the", "chuot-dong", "ran-rao", "nam=abc"]),
    "phải là số",
  )
  assert string.contains(
    chay(["quan-the", "chuot-dong", "ran-rao", "beta=0"]),
    "phải lớn hơn 0",
  )
  assert string.contains(
    chay(["quan-the", "chuot-dong", "ran-rao", "pha", "k=80"]),
    "Biểu đồ pha",
  )
}

// ── Lotka–Volterra nhiều loài (lưới thức ăn động) ────────────────────

fn he_goc() {
  ld.dung(luoi(), ld.mac_dinh, [])
}

fn chi_so(he: List(ld.Nut), ma: String) -> Int {
  let assert Ok(#(_, i)) =
    he
    |> list.index_map(fn(n, i) { #(n.ma, i) })
    |> list.find(fn(c) { c.0 == ma })
  i
}

fn he_so(he: List(ld.Nut), i: String, j: String) -> Float {
  let assert Ok(hang) = list.drop(ld.ma_tran(he), chi_so(he, i)) |> list.first
  let jj = chi_so(he, j)
  hang
  |> list.filter(fn(c) { c.0 == jj })
  |> list.fold(0.0, fn(acc, c) { acc +. c.1 })
}

fn cuoi_cua(he, kq, ma) -> Float {
  let assert Ok(v) = list.drop(ld.cuoi(kq), chi_so(he, ma)) |> list.first
  v
}

pub fn thanh_vien_luoi_test() {
  let mas = ld.thanh_vien(luoi())
  // Loài có trong lưới phải ăn hoặc bị ăn; loài cô lập (lim xanh) bị loại.
  assert list.contains(mas, "sung")
  assert list.contains(mas, "ran-ho-mang-chua")
  assert !list.contains(mas, "lim-xanh")
  assert !list.contains(mas, "t-rex")
}

pub fn ma_tran_dung_dau_test() {
  let he = he_goc()
  // Mỗi cạnh "p ăn q": p được lợi (+), q bị hại (−), và p chỉ nhận được
  // ε phần năng lượng mà q mất (định luật bảo toàn năng lượng: ε < 1).
  list.each(he, fn(n) {
    list.each(lta.con_moi(luoi(), n.ma), fn(q) {
      let loi = he_so(he, n.ma, q)
      let hai = he_so(he, q, n.ma)
      assert loi >. 0.0
      assert hai <. 0.0
      assert gan(loi, 0.0 -. ld.mac_dinh.hieu_suat *. hai, 1.0e-9)
    })
    // Hệ số trên đường chéo: tự hạn chế, luôn âm.
    assert he_so(he, n.ma, n.ma) <. 0.0
  })
}

pub fn thuc_vat_tang_dong_vat_chet_doi_test() {
  list.each(he_goc(), fn(n) {
    case n.bac {
      1 -> {
        assert n.r >. 0.0
      }
      _ -> {
        assert n.r <. 0.0
      }
    }
  })
}

pub fn loai_bang_0_mai_bang_0_test() {
  let he = he_goc()
  let kq = ld.mo_phong(he, ld.khoi_dau(he, ["ho"]), 50.0, 0.1, 50)
  list.each(ld.chuoi(kq, chi_so(he, "ho")), fn(v) {
    assert v == 0.0
  })
}

pub fn he_goc_bi_chan_va_co_kim_tu_thap_test() {
  let he = he_goc()
  let kq = ld.mo_phong(he, ld.khoi_dau(he, []), 300.0, 0.1, 30)
  // Không loài nào bùng nổ: thực vật không vượt sức chứa K.
  list.each(kq.mau, fn(x) {
    list.each(x, fn(v) {
      assert v >=. 0.0
      assert v <=. ld.mac_dinh.k_thuc_vat
    })
  })
  // Kim tự tháp sinh khối: bậc càng cao, tổng sinh khối càng nhỏ.
  ld.kim_tu_thap(he, ld.cuoi(kq))
  |> list.window_by_2()
  |> list.each(fn(c) {
    assert c.0.1 >. c.1.1
  })
  // Phần lớn loài cùng tồn tại (chỉ vài loài bị loại trừ cạnh tranh).
  assert dict.size(kq.mat) <= 2
}

pub fn bo_sung_keo_theo_linh_truong_test() {
  let he = he_goc()
  let kq = ld.mo_phong(he, ld.khoi_dau(he, ["sung"]), 300.0, 0.1, 30)
  ["sao-la", "vooc-cat-ba", "cha-va-chan-nau", "vooc-mui-hech", "vuon-cao-vit"]
  |> list.each(fn(m) {
    assert dict.has_key(kq.mat, chi_so(he, m))
  })
  // Gấu ngựa còn ong mật để ăn nên sống sót.
  assert !dict.has_key(kq.mat, chi_so(he, "gau-ngua"))
}

pub fn san_ho_gay_thac_dinh_duong_test() {
  let goc_he = he_goc()
  let goc = ld.mo_phong(goc_he, ld.khoi_dau(goc_he, []), 300.0, 0.1, 30)
  let he = ld.dung(luoi(), ld.mac_dinh, [#("ho", 0.05)])
  let kq = ld.mo_phong(he, ld.khoi_dau(he, []), 300.0, 0.1, 30)
  // Hổ giảm → hươu sao tăng → cỏ tranh giảm.
  assert cuoi_cua(he, kq, "ho") <. cuoi_cua(goc_he, goc, "ho")
  assert cuoi_cua(he, kq, "huou-sao") >. cuoi_cua(goc_he, goc, "huou-sao")
  assert cuoi_cua(he, kq, "co-tranh") <. cuoi_cua(goc_he, goc, "co-tranh")
  // Báo hoa mai được giải phóng cạnh tranh.
  assert cuoi_cua(he, kq, "bao-hoa-mai") >. cuoi_cua(goc_he, goc, "bao-hoa-mai")
}

pub fn bo_dieu_hau_giai_phong_ran_rao_test() {
  let he = he_goc()
  let goc = ld.mo_phong(he, ld.khoi_dau(he, []), 300.0, 0.1, 30)
  let kq = ld.mo_phong(he, ld.khoi_dau(he, ["dieu-hau"]), 300.0, 0.1, 30)
  assert cuoi_cua(he, kq, "ran-rao") >. 1.5 *. cuoi_cua(he, goc, "ran-rao")
}

pub fn luoi_dong_cli_test() {
  let chay = sinh_quyen.chay
  assert string.contains(chay(["luoi-dong"]), "KIM TỰ THÁP")
  assert string.contains(chay(["luoi-dong", "san=ho:0.05"]), "THÁC DINH DƯỠNG")
  assert string.contains(
    chay(["luoi-dong", "bo=dieu-hau"]),
    "Giải phóng kẻ săn trung gian: Rắn ráo",
  )
  assert string.contains(
    chay(["luoi-dong", "bo=lim-xanh"]),
    "không nằm trong lưới",
  )
  assert string.contains(chay(["luoi-dong", "san=ho"]), "san=<mã>:<cường độ>")
}

pub fn so_2_giu_dau_am_test() {
  assert hien_thi.so_2(-0.5) == "-0.50"
  assert hien_thi.so_2(3.2) == "3.20"
  assert hien_thi.so_2(-12.345) == "-12.35"
  assert hien_thi.so_2(0.0) == "0.00"
}

// ── Phản ứng chức năng Holling loại II ───────────────────────────────

const holling = ThamSo(
  alpha: 1.0,
  beta: 0.1,
  delta: 0.02,
  gamma: 0.5,
  k: Some(100.0),
  khai_thac: 0.0,
  h: 0.2,
  x_n: 0.0,
  c: 0.0,
  ty_le: False,
)

pub fn luong_an_bao_hoa_test() {
  // f(x) = βx/(1+βhx) tăng dần nhưng không bao giờ vượt 1/h.
  let tran = 1.0 /. holling.h
  assert quan_the.luong_an(holling, 0.0) == 0.0
  assert quan_the.luong_an(holling, 10.0) <. quan_the.luong_an(holling, 100.0)
  assert quan_the.luong_an(holling, 1.0e6) <. tran
  assert gan(quan_the.luong_an(holling, 1.0e6), tran, 0.001)
  // h = 0 quay về loại I: f(x) = βx.
  assert quan_the.luong_an(co_dien, 30.0) == 3.0
}

pub fn holling_diem_can_bang_dung_yen_test() {
  let assert Ok(#(x, y)) = quan_the.can_bang(holling)
  assert gan(x, 50.0, 1.0e-9)
  assert gan(y, 10.0, 1.0e-9)
  let kq = quan_the.mo_phong(holling, x, y, 20.0, 0.01, 20)
  list.each(kq.diem, fn(d) {
    assert gan(d.x, x, 1.0e-6)
    assert gan(d.y, y, 1.0e-6)
  })
}

pub fn k_toi_han_test() {
  let assert Ok(kc) = quan_the.k_toi_han(holling)
  assert gan(kc, 150.0, 1.0e-9)
  assert quan_the.on_dinh(holling) == quan_the.HoiTu
  let assert quan_the.KhongOnDinh =
    quan_the.on_dinh(ThamSo(..holling, k: Some(200.0)))
}

fn bien_do(p: quan_the.ThamSo) -> Float {
  let kq = quan_the.mo_phong(p, 40.0, 8.0, 400.0, 0.01, 4000)
  let xs = kq.diem |> list.drop(3000) |> list.map(fn(d) { d.x })
  let tk = quan_the.thong_ke(xs)
  tk.lon_nhat -. tk.nho_nhat
}

pub fn nghich_ly_lam_giau_test() {
  // K < K_c: hội tụ (biên độ ~0). K > K_c: chu kỳ giới hạn.
  assert bien_do(ThamSo(..holling, k: Some(140.0))) <. 0.5
  assert bien_do(ThamSo(..holling, k: Some(180.0))) >. 50.0
}

pub fn holling_cli_test() {
  let chay = sinh_quyen.chay
  assert string.contains(
    chay(["quan-the", "chuot-dong", "ran-rao", "h=0.2", "k=100"]),
    "K_c = 150.00",
  )
  assert string.contains(
    chay(["quan-the", "chuot-dong", "ran-rao", "h=0.2", "quet-k"]),
    "BIỂU ĐỒ RẼ NHÁNH",
  )
  assert string.contains(
    chay(["quan-the", "chuot-dong", "ran-rao", "h=-1"]),
    "❌",
  )
}

fn he_holling(h: Float) {
  ld.dung(luoi(), ld.CauHinh(..ld.mac_dinh, thoi_gian_xu_ly: h), [])
}

pub fn luoi_holling_h0_trung_glv_test() {
  // h = 0 phải cho đúng kết quả GLV tuyến tính.
  let a = he_goc()
  let b = he_holling(0.0)
  let kq_a = ld.mo_phong(a, ld.khoi_dau(a, []), 50.0, 0.1, 10)
  let kq_b = ld.mo_phong(b, ld.khoi_dau(b, []), 50.0, 0.1, 10)
  assert ld.cuoi(kq_a) == ld.cuoi(kq_b)
}

pub fn luoi_holling_bao_hoa_lam_ke_san_doi_test() {
  // h càng lớn, kẻ săn ăn càng ít: thực vật nhiều lên, bậc trên giảm.
  let thap = he_holling(0.0)
  let cao = he_holling(1.0)
  let kq_thap = ld.mo_phong(thap, ld.khoi_dau(thap, []), 300.0, 0.1, 30)
  let kq_cao = ld.mo_phong(cao, ld.khoi_dau(cao, []), 300.0, 0.1, 30)
  let tong = fn(he, kq, b) {
    ld.kim_tu_thap(he, ld.cuoi(kq))
    |> list.key_find(b)
    |> fn(r) {
      let assert Ok(v) = r
      v
    }
  }
  assert tong(cao, kq_cao, 1) >. tong(thap, kq_thap, 1)
  assert tong(cao, kq_cao, 5) <. tong(thap, kq_thap, 5)
}

pub fn chet_doi_chac_chan_test() {
  // ε/h ≤ m: không loài ăn thịt nào sống nổi dù mồi vô hạn.
  assert lenh_luoi_dong.chet_doi_chac_chan(he_holling(0.0)) == []
  assert lenh_luoi_dong.chet_doi_chac_chan(he_holling(0.5)) == []
  let doi = lenh_luoi_dong.chet_doi_chac_chan(he_holling(5.0))
  assert list.any(doi, fn(n) { n.ma == "huou-sao" })
}

pub fn luoi_dong_holling_cli_test() {
  let chay = sinh_quyen.chay
  let ra = chay(["luoi-dong", "h=0.5"])
  assert string.contains(ra, "Holling II · h=0.5")
  assert string.contains(ra, "PHẢN ỨNG CHỨC NĂNG HOLLING II")
  assert string.contains(chay(["luoi-dong", "h=5"]), "chắc chắn suy giảm")
  assert string.contains(chay(["luoi-dong", "h=abc"]), "'h' phải là số")
}

// ── Phản ứng chức năng Holling loại III ──────────────────────────────

const holling_3 = ThamSo(..holling, h: 0.05, x_n: 20.0)

pub fn holling_3_chu_s_test() {
  let p = holling_3
  // Mồi hiếm: ăn ít hơn hẳn loại II (≈ βx²/xₙ), và tỉ lệ ăn f/x TĂNG dần.
  let loai_2 = ThamSo(..p, x_n: 0.0)
  assert quan_the.luong_an(p, 1.0) <. 0.1 *. quan_the.luong_an(loai_2, 1.0)
  assert quan_the.luong_an(p, 2.0) /. 2.0 >. quan_the.luong_an(p, 1.0)
  // Mồi rất đông: vẫn bão hòa ở 1/h như loại II.
  assert gan(quan_the.luong_an(p, 1.0e7), 1.0 /. p.h, 0.001)
  assert quan_the.loai_phan_ung(p) == quan_the.LoaiIII
  assert quan_the.loai_phan_ung(loai_2) == quan_the.LoaiII
  assert quan_the.loai_phan_ung(co_dien) == quan_the.LoaiI
}

pub fn do_dan_hoi_test() {
  // η = 1 (loại I), < 1 (loại II), > 1 ở đoạn tăng tốc của loại III.
  assert quan_the.do_dan_hoi(co_dien, 30.0) == 1.0
  assert quan_the.do_dan_hoi(holling, 30.0) <. 1.0
  assert quan_the.do_dan_hoi(holling_3, 5.0) >. 1.0
  // So với đạo hàm số: η = x·f′/f.
  let x = 37.0
  let d = 1.0e-4
  let so =
    {
      quan_the.phan_ung(holling_3, x +. d)
      -. quan_the.phan_ung(holling_3, x -. d)
    }
    /. { 2.0 *. d }
    *. x
    /. quan_the.phan_ung(holling_3, x)
  assert gan(quan_the.do_dan_hoi(holling_3, x), so, 1.0e-6)
}

pub fn holling_3_can_bang_dung_yen_test() {
  let p = ThamSo(..holling_3, k: Some(300.0))
  let assert Ok(#(x, y)) = quan_the.can_bang(p)
  let kq = quan_the.mo_phong(p, x, y, 20.0, 0.01, 20)
  list.each(kq.diem, fn(d) {
    assert gan(d.x, x, 1.0e-6)
    assert gan(d.y, y, 1.0e-6)
  })
}

pub fn holling_3_tang_k_toi_han_test() {
  // xₙ vừa phải: vẫn có K_c nhưng lớn hơn loại II (150), và khớp mô phỏng.
  let p = ThamSo(..holling, x_n: 20.0)
  let assert Ok(kc) = quan_the.k_toi_han(p)
  assert kc >. 200.0
  assert bien_do(ThamSo(..p, k: Some(kc *. 0.9))) <. 0.5
  assert bien_do(ThamSo(..p, k: Some(kc *. 1.2))) >. 20.0
  // Với xₙ = 0, công thức tổng quát cho lại K_c của loại II.
  let assert Ok(kc2) = quan_the.k_toi_han(ThamSo(..p, x_n: 0.0))
  assert gan(kc2, 150.0, 1.0e-9)
}

pub fn holling_3_xoa_nghich_ly_lam_giau_test() {
  // h = 0.05, xₙ = 20: η > 1 tại x*, không còn K tới hạn.
  assert quan_the.k_toi_han(holling_3) == Error(Nil)
  let giau = ThamSo(..holling_3, k: Some(1000.0))
  assert quan_the.on_dinh(giau) == quan_the.HoiTu
  assert bien_do(giau) <. 0.5
  // Cùng kẻ săn nhưng loại II thì mất ổn định.
  assert quan_the.on_dinh(ThamSo(..giau, x_n: 0.0)) == quan_the.KhongOnDinh
}

pub fn holling_3_cli_test() {
  let chay = sinh_quyen.chay
  let ra =
    chay(["quan-the", "chuot-dong", "ran-rao", "h=0.05", "xn=20", "k=1000"])
  assert string.contains(ra, "HOLLING LOẠI III")
  assert string.contains(ra, "Không có K tới hạn")
  assert string.contains(ra, "loại III (chữ S)")
  assert string.contains(
    chay(["quan-the", "chuot-dong", "ran-rao", "h=0.05", "xn=20", "quet-k"]),
    "XÓA NGHỊCH LÝ LÀM GIÀU",
  )
}

fn he_holling_3(h: Float, xn: Float) {
  ld.dung(
    luoi(),
    ld.CauHinh(..ld.mac_dinh, thoi_gian_xu_ly: h, nua_tim_kiem: xn),
    [],
  )
}

pub fn luoi_holling_3_cuu_ech_dong_test() {
  // Loại II: ếch đồng bị loại trừ cạnh tranh. Loại III: nó trú ẩn được.
  let ii = he_holling_3(0.5, 0.0)
  let kq_ii = ld.mo_phong(ii, ld.khoi_dau(ii, []), 300.0, 0.1, 30)
  assert dict.has_key(kq_ii.mat, chi_so(ii, "ech-dong"))
  let iii = he_holling_3(0.5, 0.5)
  let kq_iii = ld.mo_phong(iii, ld.khoi_dau(iii, []), 300.0, 0.1, 30)
  assert dict.is_empty(kq_iii.mat)
  let tru_an = lenh_luoi_dong.vung_tru_an(iii, ld.cuoi(kq_iii), 0.5)
  assert list.any(tru_an, fn(c) { { c.0 }.ma == "ech-dong" && c.1 <. 0.5 })
}

pub fn luoi_dong_holling_3_cli_test() {
  let chay = sinh_quyen.chay
  let ra = chay(["luoi-dong", "h=0.5", "xn=0.5"])
  assert string.contains(ra, "Holling III")
  assert string.contains(ra, "VÙNG TRÚ ẨN")
  assert string.contains(ra, "Mọi loài cùng tồn tại")
  assert string.contains(chay(["luoi-dong", "xn=-1"]), "'xn' phải là số")
}

// ── Phản ứng Beddington–DeAngelis ───────────────────────────────────

const bd = ThamSo(..holling, k: Some(300.0), c: 0.05)

pub fn bd_phan_ung_giam_theo_ke_san_test() {
  // y = 0: trùng phản ứng chỉ phụ thuộc mồi. Kẻ săn đông thì mỗi con ăn ít hơn.
  assert quan_the.phan_ung_bd(bd, 50.0, 0.0) == quan_the.phan_ung(bd, 50.0)
  assert quan_the.luong_an_bd(bd, 50.0, 10.0)
    <. quan_the.luong_an_bd(bd, 50.0, 0.0)
  assert quan_the.luong_an_bd(bd, 50.0, 30.0)
    <. quan_the.luong_an_bd(bd, 50.0, 10.0)
  // f = βx/(1 + βhx + cy): với x = 50, y = 20 thì 5/(1 + 1 + 1) = 5/3.
  assert gan(quan_the.luong_an_bd(bd, 50.0, 20.0), 5.0 /. 3.0, 1.0e-12)
}

pub fn bd_can_bang_dung_yen_test() {
  let assert Ok(#(x, y)) = quan_the.can_bang(bd)
  // Kẻ săn đứng yên: δ·f(x*, y*) = γ.
  assert gan(bd.delta *. quan_the.phan_ung_bd(bd, x, y), bd.gamma, 1.0e-9)
  let kq = quan_the.mo_phong(bd, x, y, 20.0, 0.01, 20)
  list.each(kq.diem, fn(d) {
    assert gan(d.x, x, 1.0e-6)
    assert gan(d.y, y, 1.0e-6)
  })
}

pub fn bd_x_sao_tang_theo_k_test() {
  // Khác loại I–III: x* phụ thuộc K.
  let x_tai = fn(k) {
    let assert Ok(#(x, _)) = quan_the.can_bang(ThamSo(..bd, k: Some(k)))
    x
  }
  assert x_tai(200.0) <. x_tai(300.0)
  assert x_tai(300.0) <. x_tai(600.0)
}

pub fn jacobi_khop_j11_khi_c_bang_0_test() {
  // c = 0: J₂₂ = 0 tại cân bằng nên vết Jacobi đúng bằng J₁₁.
  let p = ThamSo(..holling, k: Some(200.0))
  let assert Ok(#(vet, dinh_thuc)) = quan_the.jacobi(p)
  let assert Ok(j) = quan_the.j11(p)
  assert float.absolute_value(vet -. j) <. 1.0e-5
  assert dinh_thuc >. 0.0
}

pub fn bd_tang_k_toi_han_test() {
  let assert Ok(kc) = quan_the.k_toi_han(bd)
  assert kc >. 1000.0
  // Gần điểm Hopf dao động tắt rất chậm, nên so biên độ với x*.
  let duoi = ThamSo(..bd, k: Some(kc *. 0.8))
  let tren = ThamSo(..bd, k: Some(kc *. 1.2))
  let assert Ok(#(x_duoi, _)) = quan_the.can_bang(duoi)
  let assert Ok(#(x_tren, _)) = quan_the.can_bang(tren)
  assert bien_do(duoi) <. 0.05 *. x_duoi
  assert bien_do(tren) >. 0.5 *. x_tren
}

pub fn bd_xoa_nghich_ly_lam_giau_test() {
  let p = ThamSo(..bd, c: 0.1)
  assert quan_the.k_toi_han(p) == Error(Nil)
  let giau = ThamSo(..p, k: Some(1000.0))
  assert quan_the.on_dinh(giau) == quan_the.HoiTu
  assert bien_do(giau) <. 0.5
  assert quan_the.on_dinh(ThamSo(..giau, c: 0.0)) == quan_the.KhongOnDinh
}

pub fn bd_cli_test() {
  let chay = sinh_quyen.chay
  let ra =
    chay(["quan-the", "chuot-dong", "ran-rao", "h=0.2", "k=300", "c=0.1"])
  assert string.contains(ra, "BEDDINGTON–DeANGELIS")
  assert string.contains(ra, "mỗi con ăn ít hơn")
  assert string.contains(ra, "○ khi có y*")
  assert string.contains(
    chay(["quan-the", "chuot-dong", "ran-rao", "h=0.2", "c=0.1", "quet-k"]),
    "SỰ CẢN TRỞ GIỮA KẺ SĂN XÓA NGHỊCH LÝ LÀM GIÀU",
  )
  assert string.contains(
    chay(["quan-the", "chuot-dong", "ran-rao", "c=0.1"]),
    "Thử thêm k=300",
  )
}

fn he_bd(h: Float, c: Float) {
  ld.dung(
    luoi(),
    ld.CauHinh(..ld.mac_dinh, thoi_gian_xu_ly: h, can_tro_ke_san: c),
    [],
  )
}

pub fn luoi_bd_lam_cham_loai_tru_test() {
  // h = 0.5: ếch đồng bị loại năm ~168. Thêm c = 0.5: chưa loài nào mất sau 300 năm.
  let he = he_bd(0.5, 0.5)
  let kq = ld.mo_phong(he, ld.khoi_dau(he, []), 300.0, 0.1, 30)
  assert dict.is_empty(kq.mat)
  let mat = ld.mat_do_can_tro(he, ld.cuoi(kq))
  assert mat != []
  list.each(mat, fn(c) {
    assert c.1 >. 0.0
    assert c.1 <. 1.0
  })
  // c = 0 thì không mất gì.
  let goc = he_bd(0.5, 0.0)
  list.each(ld.mat_do_can_tro(goc, ld.khoi_dau(goc, [])), fn(c) {
    assert c.1 == 0.0
  })
}

pub fn luoi_dong_bd_cli_test() {
  let chay = sinh_quyen.chay
  let ra = chay(["luoi-dong", "h=0.5", "c=0.5"])
  assert string.contains(ra, "+ Beddington–DeAngelis · c=0.5")
  assert string.contains(ra, "KẺ SĂN CẢN TRỞ NHAU")
  assert string.contains(ra, "Mọi loài cùng tồn tại")
  assert string.contains(chay(["luoi-dong", "c=x"]), "'c' phải là số")
}

// ── Phản ứng tỉ lệ Arditi–Ginzburg ──────────────────────────────────

const ag = ThamSo(..holling, k: Some(300.0), c: 0.1, ty_le: True)

pub fn ag_chi_phu_thuoc_ti_le_test() {
  // Nhân đôi cả mồi lẫn kẻ săn thì lượng ăn mỗi kẻ săn không đổi.
  let a = quan_the.luong_an_bd(ag, 40.0, 10.0)
  assert gan(quan_the.luong_an_bd(ag, 80.0, 20.0), a, 1.0e-12)
  assert gan(quan_the.luong_an_bd(ag, 400.0, 100.0), a, 1.0e-12)
  // Beddington–DeAngelis thì khác: số hạng 1 phá vỡ tính thuần nhất.
  let bd = ThamSo(..ag, ty_le: False)
  assert quan_the.luong_an_bd(bd, 80.0, 20.0)
    >. quan_the.luong_an_bd(bd, 40.0, 10.0)
}

pub fn ag_can_bang_dang_dong_test() {
  // x* = K(1 − β(1 − c₀βh)/(cα)) = 300·(1 − 0.5) = 150, y* = r·x/(βc₀) = 30.
  let assert Ok(#(x, y)) = quan_the.can_bang(ag)
  assert gan(x, 150.0, 1.0e-9)
  assert gan(y, 30.0, 1.0e-9)
  let kq = quan_the.mo_phong(ag, x, y, 20.0, 0.01, 20)
  list.each(kq.diem, fn(d) {
    assert gan(d.x, x, 1.0e-6)
    assert gan(d.y, y, 1.0e-6)
  })
}

pub fn ag_bat_bien_theo_k_test() {
  // x*, y* tỉ lệ thuận với K; ổn định không đổi; không có K_c.
  let assert Ok(#(x1, y1)) = quan_the.can_bang(ag)
  let lon = ThamSo(..ag, k: Some(3000.0))
  let assert Ok(#(x2, y2)) = quan_the.can_bang(lon)
  assert gan(x2, 10.0 *. x1, 1.0e-9)
  assert gan(y2, 10.0 *. y1, 1.0e-9)
  assert quan_the.on_dinh(ag) == quan_the.HoiTu
  assert quan_the.on_dinh(lon) == quan_the.HoiTu
  assert quan_the.k_toi_han(ag) == Error(Nil)
  assert quan_the.can_bang(ThamSo(..ag, k: None)) == Error(Nil)
}

pub fn ag_holling_3_can_bang_test() {
  let p = ThamSo(..ag, x_n: 20.0)
  let assert Ok(#(x, y)) = quan_the.can_bang(p)
  assert gan(p.delta *. quan_the.phan_ung_bd(p, x, y), p.gamma, 1.0e-9)
  let kq = quan_the.mo_phong(p, x, y, 20.0, 0.01, 20)
  list.each(kq.diem, fn(d) {
    assert gan(d.x, x, 1.0e-6)
    assert gan(d.y, y, 1.0e-6)
  })
}

pub fn ag_tuyet_chung_tat_dinh_test() {
  // c < c_min = 0.05: không có cân bằng, kẻ săn ăn cạn mồi rồi chết theo.
  let p = ThamSo(..ag, c: 0.04)
  assert quan_the.can_bang(p) == Error(Nil)
  let kq = quan_the.mo_phong(p, 40.0, 8.0, 60.0, 0.01, 60)
  let assert Some(_) = kq.moi_mat
  let assert Some(_) = kq.san_mat
  // c = 0.06 nằm đúng điểm Hopf (vết = 0), c = 0.055 mất ổn định.
  assert quan_the.on_dinh(ThamSo(..ag, c: 0.06)) == quan_the.TrungTinh
  assert quan_the.on_dinh(ThamSo(..ag, c: 0.055)) == quan_the.KhongOnDinh
}

pub fn ag_cli_test() {
  let chay = sinh_quyen.chay
  let ra =
    chay(["quan-the", "chuot-dong", "ran-rao", "h=0.2", "c=0.1", "k=300", "ag"])
  assert string.contains(ra, "ARDITI–GINZBURG")
  assert string.contains(ra, "x*/K = 0.50 và y*/x* = 0.20")
  assert string.contains(
    chay(["quan-the", "chuot-dong", "ran-rao", "h=0.2", "c=0.04", "k=300", "ag"]),
    "TUYỆT CHỦNG TẤT ĐỊNH",
  )
  assert string.contains(
    chay(["quan-the", "chuot-dong", "ran-rao", "h=0.2", "c=0.1", "ag", "quet-k"]),
    "KHÔNG CÓ NGHỊCH LÝ LÀM GIÀU",
  )
  assert string.contains(
    chay(["quan-the", "chuot-dong", "ran-rao", "c=0.1", "k=300", "ag"]),
    "'ag' cần h > 0",
  )
  assert string.contains(
    chay(["quan-the", "chuot-dong", "ran-rao", "h=0.2", "k=300", "ag"]),
    "'ag' cần c > 0",
  )
}

fn he_ag(ty_le: Bool) {
  ld.dung(
    luoi(),
    ld.CauHinh(
      ..ld.mac_dinh,
      thoi_gian_xu_ly: 0.5,
      can_tro_ke_san: 0.5,
      ty_le: ty_le,
    ),
    [],
  )
}

pub fn luoi_ag_giu_ke_san_dau_bang_test() {
  // 1500 năm: Beddington–DeAngelis mất loài, Arditi–Ginzburg giữ đủ 35 loài.
  let a = he_ag(True)
  let kq_a = ld.mo_phong(a, ld.khoi_dau(a, []), 1500.0, 0.1, 30)
  assert dict.is_empty(kq_a.mat)
  let b = he_ag(False)
  let kq_b = ld.mo_phong(b, ld.khoi_dau(b, []), 1500.0, 0.1, 30)
  assert dict.has_key(kq_b.mat, chi_so(b, "ran-ho-mang-chua"))
  // Lý do: khi hiếm, rắn hổ mang chúa chỉ hồi phục được theo AG.
  let x = ld.cuoi(kq_a)
  let i = chi_so(a, "ran-ho-mang-chua")
  assert ld.tang_truong_khi_hiem(a, x, i) >. 0.0
  assert ld.tang_truong_khi_hiem(b, x, i) <. 0.0
}

pub fn luoi_dong_ag_cli_test() {
  let chay = sinh_quyen.chay
  let ra = chay(["luoi-dong", "h=0.5", "c=0.5", "ag"])
  assert string.contains(ra, "+ Arditi–Ginzburg · c=0.5")
  assert string.contains(ra, "Arditi–Ginzburg: 48/48")
  assert !string.contains(ra, "KẺ SĂN CẢN TRỞ NHAU")
  assert string.contains(chay(["luoi-dong", "h=0.5", "ag"]), "'ag' cần c > 0")
  assert string.contains(chay(["luoi-dong", "c=0.5", "ag"]), "'ag' cần h > 0")
}

// ── Gillespie cho cặp mồi – kẻ săn ───────────────────────────────────

fn lv_co_dien() -> quan_the.ThamSo {
  ThamSo(1.0, 0.1, 0.02, 0.5, None, 0.0, 0.0, 0.0, 0.0, False)
}

pub fn san_moi_ngau_nhien_chac_chan_mat_test() {
  // Chu kỳ tất định sống mãi, nhưng bản ngẫu nhiên lần nào cũng mất loài.
  let st = gsm.nhieu_lan(lv_co_dien(), 1.0, 40, 8, 400.0, 50, ngau_so.tao(1))
  assert gsm.so_mat(st) == 50
  assert st.bung_no == 0
  // Cùng hạt, cùng kết quả.
  let st2 = gsm.nhieu_lan(lv_co_dien(), 1.0, 40, 8, 400.0, 50, ngau_so.tao(1))
  assert st.moi_truoc == st2.moi_truoc
  assert list.length(st.moi_truoc) > list.length(st.san_truoc)
}

pub fn san_moi_ngau_nhien_suc_chua_test() {
  // Sức chứa K biến chu kỳ thành cân bằng hút: quần thể lớn gần như không mất.
  let p = ThamSo(..lv_co_dien(), k: Some(100.0))
  let st = gsm.nhieu_lan(p, 4.0, 160, 32, 200.0, 20, ngau_so.tao(3))
  assert gsm.so_mat(st) <= 5
  // Không có K: cùng quy mô thì mất nhiều hơn hẳn.
  let st0 = gsm.nhieu_lan(lv_co_dien(), 4.0, 160, 32, 200.0, 20, ngau_so.tao(3))
  assert gsm.so_mat(st0) >= 15
}

pub fn san_moi_quy_dao_test() {
  let qd = gsm.quy_dao(lv_co_dien(), 1.0, 40, 8, 400.0, 1.0, ngau_so.tao(1))
  let assert Ok(#(t, x, y)) = list.last(qd.diem)
  case qd.ket_cuc {
    gsm.MoiMatTruoc(tm) -> {
      assert x == 0
      assert t == tm
    }
    gsm.SanMatTruoc(tm) -> {
      assert y == 0
      assert t == tm
    }
    _ -> panic as "phải mất một loài trong 400 năm"
  }
  // Thời gian tăng dần.
  let ts = list.map(qd.diem, fn(d) { d.0 })
  assert list.sort(ts, float.compare) == ts
}

pub fn san_moi_bung_no_test() {
  // Holling II không có K: kẻ săn "no", con mồi thoát khỏi kiểm soát.
  let p = ThamSo(..lv_co_dien(), h: 0.2)
  let st = gsm.nhieu_lan(p, 1.0, 40, 8, 400.0, 50, ngau_so.tao(1))
  assert st.bung_no >= 40
  let assert gsm.MoiBungNo(_) =
    gsm.ket_cuc(p, 1.0, 40, 8, 400.0, ngau_so.tao(2))
}

pub fn san_moi_ngau_nhien_cli_test() {
  let ra =
    sinh_quyen.chay([
      "quan-the", "chuot-dong", "ran-rao", "ngau-nhien", "lan=20",
    ])
  assert string.contains(ra, "MỒI – KẺ SĂN NGẪU NHIÊN: Chuột đồng ← Rắn ráo")
  assert string.contains(ra, "Mặt phẳng pha")
  assert string.contains(ra, "CÀNG ĐÔNG CÀNG LÂU")
  assert string.contains(ra, "có sức chứa K = 4x* = 100")
  assert string.contains(
    sinh_quyen.chay([
      "quan-the", "chuot-dong", "ran-rao", "ngau-nhien", "quy-mo=99",
    ]),
    "'quy-mo' phải trong khoảng",
  )
}

// ── Nhiều mảnh sống (Huffaker) ───────────────────────────────────────

fn huffaker(di_cu: Float) -> msg.CauHinh {
  let p = ThamSo(..lv_co_dien(), k: Some(300.0), h: 0.2)
  msg.CauHinh(p, 0.5, 8, di_cu, di_cu)
}

pub fn manh_song_huffaker_test() {
  // Chia nhỏ và nối lại sống lâu hơn gộp chung.
  let c = huffaker(0.1)
  let s = msg.ban_dau(c, 40.0, 8.0, True)
  assert list.length(s) == 8
  let st = msg.nhieu_lan(c, s, 100.0, 10, ngau_so.tao(4))
  assert st.so_lan - list.length(st.thoi_diem) >= 6
  // Một mảnh lớn cùng tổng số cá thể (Ω = 8 × 0.5).
  let lon =
    gsm.nhieu_lan(huffaker(0.0).p, 4.0, 160, 32, 100.0, 10, ngau_so.tao(4))
  assert gsm.so_mat(lon) >= 9
  // Các mảnh tách biệt: cũng mất.
  let c0 = huffaker(0.0)
  let st0 =
    msg.nhieu_lan(
      c0,
      msg.ban_dau(c0, 40.0, 8.0, True),
      100.0,
      10,
      ngau_so.tao(4),
    )
  assert list.length(st0.thoi_diem) >= 9
}

pub fn manh_song_quy_dao_test() {
  let c = huffaker(0.3)
  let qd =
    msg.quy_dao(c, msg.ban_dau(c, 40.0, 8.0, True), 20.0, 1.0, ngau_so.tao(1))
  assert list.all(qd.diem, fn(d) {
    list.length(d.1) == 8 && list.all(d.1, fn(m) { m.0 >= 0 && m.1 >= 0 })
  })
  let ts = list.map(qd.diem, fn(d) { d.0 })
  assert list.sort(ts, float.compare) == ts
  // Không lệch pha: mọi mảnh bắt đầu giống nhau.
  let s = msg.ban_dau(c, 40.0, 8.0, False)
  assert list.unique(s) == [#(20, 4)]
}

pub fn ban_do_nhiet_test() {
  let b =
    bd.BanNhiet(
      "Thử",
      "ghi chú",
      bd.Truc("năm", 0.0, 10.0, False),
      "mảnh",
      ["a", "b"],
      [[0.0, 5.0, 10.0], [10.0, 0.0, 2.0]],
      10.0,
      0,
      "mồi",
    )
  let t = bd.nhiet_terminal(b, 6, False) |> string.join("\n")
  assert string.contains(t, "a │  ▓▓██")
  assert string.contains(t, "b │██  ▒▒")
  let s = bd.svg("Thử", [bd.Nhiet(b)])
  assert string.contains(s, "<rect class=\"f0\"")
  assert string.contains(s, "<title>b · năm")
}

pub fn manh_song_cli_test() {
  let ra =
    sinh_quyen.chay(["quan-the", "chuot-dong", "ran-rao", "manh-song", "lan=10"])
  assert string.contains(ra, "NHIỀU MẢNH SỐNG: Chuột đồng ← Rắn ráo")
  assert string.contains(ra, "Con mồi trên từng mảnh")
  assert string.contains(ra, "8 mảnh nối nhau")
  assert string.contains(ra, "Một mảnh lớn")
  assert string.contains(
    sinh_quyen.chay(["quan-the", "chuot-dong", "ran-rao", "manh-song", "manh=1"]),
    "'manh' phải trong khoảng",
  )
}

// ── Lưới 2 chiều ─────────────────────────────────────────────────────

fn luoi_cau_hinh(n: Int) -> l2.CauHinh {
  l2.CauHinh(ThamSo(..lv_co_dien(), k: Some(300.0), h: 0.2), n, 0.1, 0.1, 0.1)
}

pub fn luoi_2d_xoan_oc_test() {
  // Mặt sóng gãy cuộn thành đúng một cặp lõi xoáy ngược chiều.
  let c = luoi_cau_hinh(40)
  let assert Ok(l0) = l2.ban_dau(c, l2.GaySong)
  let kq = l2.chay(c, l0, 60.0, 0.5, [60.0])
  let assert [#(t, l)] = kq.khung
  assert t == 60.0
  assert l2.loi_xoay(l, kq.can_bang) == #(1, 1)
  // Pha ngẫu nhiên: nhiều lõi, số lõi thuận và nghịch gần bằng nhau.
  let assert Ok(l0) = l2.ban_dau(c, l2.NgauNhien(1))
  let #(a, b) = l2.loi_xoay(l0, kq.can_bang)
  assert a > 100
  assert int.absolute_value(a - b) <= a / 10
  // Một mảnh dao động mạnh hơn cả vùng nhiều lần.
  let nua = list.drop(kq.chuoi, list.length(kq.chuoi) / 2)
  let min_giua = list.fold(nua, 1.0e9, fn(m, d) { float.min(m, d.moi_giua) })
  let min_vung = list.fold(nua, 1.0e9, fn(m, d) { float.min(m, d.moi) })
  assert min_giua <. 5.0
  assert min_vung >. 50.0
}

pub fn luoi_2d_doi_xung_test() {
  let c = luoi_cau_hinh(20)
  // Cân bằng đều khắp nơi thì đứng yên (di cư không đổi gì).
  let assert Ok(cb) = quan_the.can_bang(c.p)
  let deu = list.repeat(list.repeat(cb, 20), 20)
  let kq = l2.chay(c, deu, 5.0, 1.0, [5.0])
  let assert [#(_, l)] = kq.khung
  assert list.all(list.flatten(l), fn(o) {
    float.absolute_value(o.0 -. cb.0) <. 1.0e-6
    && float.absolute_value(o.1 -. cb.1) <. 1.0e-6
  })
  // Xâm nhập ở giữa: đối xứng qua đường chéo (lưới = chuyển vị của nó).
  let assert Ok(l0) = l2.ban_dau(c, l2.MotDiem)
  let kq = l2.chay(c, l0, 20.0, 1.0, [20.0])
  let assert [#(_, l)] = kq.khung
  // (Thứ tự cộng bốn mảnh kề khác nhau nên chỉ bằng nhau tới sai số làm tròn.)
  assert list.all(
    list.zip(list.flatten(l), list.flatten(list.transpose(l))),
    fn(c) {
      float.absolute_value(c.0.0 -. c.1.0) <. 1.0e-9
      && float.absolute_value(c.0.1 -. c.1.1) <. 1.0e-9
    },
  )
  assert l2.o_tai(l, 0, 0).1 >. 0.0
}

pub fn luoi_2d_hinh_test() {
  let b =
    bd.BanLuoi(
      "Thử",
      "ghi chú",
      [#("năm 0", [[0.0, 10.0], [5.0, 10.0]])],
      10.0,
      0,
      "mồi",
    )
  let t = bd.luoi_terminal(b, 2, False) |> string.join("\n")
  assert string.contains(t, "│▒█│")
  let s = bd.svg("Thử", [bd.Luoi(b)])
  assert string.contains(s, "viewBox=\"0 0 2 2\"")
  assert string.contains(
    s,
    "<path d=\"M1 0h1v1h-1zM1 1h1v1h-1z\" fill-opacity=\"1.0\"/>",
  )
}

pub fn luoi_2d_cli_test() {
  let ra =
    sinh_quyen.chay(["quan-the", "chuot-dong", "ran-rao", "luoi", "n=30"])
  assert string.contains(ra, "LƯỚI 2 CHIỀU: Chuột đồng ← Rắn ráo")
  assert string.contains(ra, "LÕI XOÁY")
  assert string.contains(ra, "Trung bình vùng")
  assert string.contains(
    sinh_quyen.chay(["quan-the", "chuot-dong", "ran-rao", "luoi", "dau=xyz"]),
    "'dau' phải là",
  )
}

// ── Lưới 2 chiều ngẫu nhiên ──────────────────────────────────────────

pub fn poisson_test() {
  // Trung bình và phương sai đều bằng λ (cả nhánh Knuth lẫn nhánh chuẩn).
  list.each([0.5, 3.0, 50.0], fn(l) {
    let #(ds, _) =
      int.range(0, 4000, #([], ngau_so.tao(7)), fn(acc, _) {
        let #(ds, h) = acc
        let #(k, h) = ngau_so.poisson(h, l)
        #([int.to_float(k), ..ds], h)
      })
    let n = 4000.0
    let tb = list.fold(ds, 0.0, fn(a, x) { a +. x }) /. n
    let pv =
      list.fold(ds, 0.0, fn(a, x) { a +. { x -. tb } *. { x -. tb } }) /. n
    assert float.absolute_value(tb -. l) <. 0.08 *. l +. 0.05
    assert float.absolute_value(pv -. l) <. 0.15 *. l +. 0.1
  })
  assert ngau_so.poisson(ngau_so.tao(1), 0.0).0 == 0
}

pub fn luoi_ngau_nhien_di_cu_bao_toan_test() {
  // Không sinh, không chết: di cư chỉ chuyển cá thể, ở biên không mất ai.
  let p = ThamSo(..lv_co_dien(), alpha: 0.0, beta: 0.0, delta: 0.0, gamma: 0.0)
  let c = lnn.CauHinh(p, 6, 1.0, 2.0, 2.0, 0.1)
  let l0 =
    list.repeat(list.repeat(#(0, 0), 6), 5)
    |> list.append([[#(0, 0), #(0, 0), #(300, 40), #(0, 0), #(0, 0), #(0, 0)]])
  let kq = lnn.chay(c, l0, 20.0, 1.0, [20.0], ngau_so.tao(3))
  let assert [#(_, l)] = kq.khung
  let tong =
    list.fold(list.flatten(l), #(0, 0), fn(a, o) { #(a.0 + o.0, a.1 + o.1) })
  assert tong == #(300, 40)
  // Đã lan ra: ô góc đối diện có người tới.
  assert l2.o_tai(lnn.mat_do(c, l), 0, 0).0 >. 0.0
}

pub fn luoi_ngau_nhien_sinh_xoan_oc_test() {
  // Đồng bộ: tất định không có lõi nào; có nhiễu thì sinh ra lõi.
  let p = ThamSo(..lv_co_dien(), k: Some(300.0), h: 0.2)
  let c = lnn.CauHinh(p, 24, 1.0, 0.1, 0.1, 0.1)
  let assert Ok(l0) = lnn.ban_dau(c, l2.DongBo)
  let kq = lnn.chay(c, l0, 60.0, 1.0, [60.0], ngau_so.tao(1))
  assert kq.ket_cuc == gsm.CaHaiCon
  let assert [#(_, l)] = kq.khung
  let #(a, b) = lnn.loi_xoay(c, l)
  assert a + b >= 2
  let ct = l2.CauHinh(p, 24, 0.1, 0.1, 0.1)
  let assert Ok(t0) = l2.ban_dau(ct, l2.DongBo)
  let td = l2.chay(ct, t0, 60.0, 1.0, [60.0])
  let assert [#(_, lt)] = td.khung
  assert l2.loi_xoay(lt, td.can_bang) == #(0, 0)
  // Làm mịn một lưới đều thì vẫn đều.
  assert l2.lam_min([[#(2.0, 1.0), #(2.0, 1.0)], [#(2.0, 1.0), #(2.0, 1.0)]])
    == [[#(2.0, 1.0), #(2.0, 1.0)], [#(2.0, 1.0), #(2.0, 1.0)]]
}

pub fn luoi_ngau_nhien_cli_test() {
  let ra =
    sinh_quyen.chay([
      "quan-the", "chuot-dong", "ran-rao", "luoi", "ngau-nhien", "n=16",
    ])
  assert string.contains(ra, "LƯỚI 2 CHIỀU NGẪU NHIÊN: Chuột đồng ← Rắn ráo")
  assert string.contains(ra, "Có nhiễu   Tất định")
  assert string.contains(ra, "tau-leap")
}

// ── Mảnh nguồn – mảnh hút ────────────────────────────────────────────

pub fn nguon_hut_test() {
  let p = ThamSo(..lv_co_dien(), k: Some(300.0))
  let manh = nh.vong(10, 3, -0.5)
  let chay = fn(m) {
    let c = nh.CauHinh(p, manh, m, m, 0.05)
    nh.chay(c, nh.ban_dau(c), 200.0, 1.0)
  }
  // Không di cư: mảnh hút trống, mảnh nguồn ở cân bằng (x* = γ/δ = 25).
  let k0 = chay(0.0)
  let assert [#(x1, _), _, _, #(x4, y4), ..] = k0.trung_binh
  assert float.absolute_value(x1 -. 25.0) <. 0.1
  assert x4 <. 1.0e-6
  assert y4 <. 1.0e-6
  // Có di cư: mảnh hút có mồi, tổng mồi tăng, dòng di cư cân bằng.
  let k1 = chay(1.0)
  let assert [_, _, _, #(x4, _), ..] = k1.trung_binh
  assert x4 >. 5.0
  assert nh.tong(k1.trung_binh).0 >. nh.tong(k0.trung_binh).0
  let #(dx, dy) = nh.tong(k1.dong)
  assert float.absolute_value(dx) <. 1.0e-6
  assert float.absolute_value(dy) <. 1.0e-6
  // Nguồn xuất, hút nhập.
  let assert [#(d1, _), _, _, #(d4, _), ..] = k1.dong
  assert d1 >. 0.0
  assert d4 <. 0.0
  // Di cư rất mạnh: cả vùng như một mảnh trung bình (tự tăng âm), mồi cạn dần.
  assert nh.tong(chay(100.0).trung_binh).0 <. 1.0
}

pub fn nguon_hut_cli_test() {
  let ra = sinh_quyen.chay(["quan-the", "chuot-dong", "ran-rao", "nguon-hut"])
  assert string.contains(ra, "MẢNH NGUỒN – MẢNH HÚT: Chuột đồng ← Rắn ráo")
  assert string.contains(ra, "Phá hết 7 mảnh hút               115 (−12%)")
  assert string.contains(ra, "Phá 1 mảnh nguồn (ở rìa)         107 (−17%)")
  assert string.contains(ra, "cả hai mất (nguồn bị hút cạn)")
  assert string.contains(
    sinh_quyen.chay([
      "quan-the", "chuot-dong", "ran-rao", "nguon-hut", "nguon=10",
    ]),
    "Cần ít nhất một mảnh hút",
  )
}

// ── Ảnh thật và nguồn ────────────────────────────────────────────────

pub fn anh_nguon_test() {
  let ds = du_lieu.tat_ca()
  // Mỗi loài có một mục ảnh; ảnh nào cũng có tác giả, giấy phép Creative
  // Commons và trang gốc (điều kiện của các giấy phép CC BY).
  assert list.length(anh.tat_ca()) == list.length(ds)
  list.each(anh.tat_ca(), fn(a) {
    assert list.any(ds, fn(l) { l.ma == a.ma })
    assert string.starts_with(a.wiki, "https://en.wikipedia.org/wiki/")
    list.index_map(a.anh, fn(t, i) {
      let tep = case i {
        0 -> a.ma <> ".jpg"
        _ -> a.ma <> "-" <> int.to_string(i + 1) <> ".jpg"
      }
      assert t.tep == tep
      assert t.tac_gia != ""
      assert string.starts_with(t.trang, "https://www.inaturalist.org/photos/")
        || string.starts_with(t.trang, "https://commons.wikimedia.org/")
        || string.starts_with(t.trang, "https://n2t.net/ark:/65665/")
      assert list.contains(
        [
          "CC0", "CC BY", "CC BY-SA", "CC BY-NC", "CC BY-NC-SA", "CC BY 4.0",
          "CC BY-SA 4.0", "CC BY 2.0", "CC BY-SA 2.0", "CC BY-SA 3.0",
          "Public domain",
        ],
        t.giay_phep,
      )
      // Có giấy phép CC thì phải có đường dẫn tới giấy phép.
      assert t.giay_phep == "Public domain" || t.link_giay_phep != ""
    })
  })
  // Hóa thạch: ảnh mẫu vật thật ở bảo tàng (Wikimedia Commons), có chú thích mẫu.
  let assert Ok(meg) = anh.dai_dien("meganeura")
  assert string.contains(meg.tac_gia, "MNHN R51142")
  let assert Ok(gig) = anh.dai_dien("gigantopithecus")
  assert string.contains(gig.tac_gia, "bản đúc")
  // Hầu hết loài còn sống có ít nhất một ảnh thật.
  let co_anh =
    list.count(ds, fn(l) {
      loai.dang_song(l) && anh.dai_dien(l.ma) != Error(Nil)
    })
  assert co_anh >= 90
  let ra = sinh_quyen.chay(["xem", "ho"])
  assert string.contains(ra, "📷 ẢNH VÀ NGUỒN")
  assert string.contains(ra, "docs/anh/ho.jpg")
}

pub fn bai_viet_test() {
  // Loài nào cũng có bài viết, mỗi bài ít nhất 5 mục có nội dung.
  let ds = du_lieu.tat_ca()
  assert list.length(bai_viet.tat_ca()) == list.length(ds)
  list.each(ds, fn(l) {
    let assert Ok(b) = bai_viet.cua(l.ma)
    assert b.tom_tat != ""
    assert list.length(b.muc) >= 5
    list.each(b.muc, fn(m) {
      assert m.0 != ""
      assert string.length(m.1) >= 15
    })
  })
  let ra = sinh_quyen.chay(["xem", "sao-la"])
  assert string.contains(ra, "📖 BÀI VIẾT")
  assert string.contains(ra, "▸ Phân bố và sinh cảnh")
  // Ngắt dòng theo từ, mỗi dòng không quá độ rộng cho trước, kèm lề.
  assert sinh_quyen.ngat("một hai ba bốn năm", 7, "> ")
    == ["> một hai", "> ba bốn", "> năm"]
}

pub fn tim_trong_bai_test() {
  // "đá vôi" không nằm trong tên loài nào, nhưng có trong nhiều bài viết.
  let ra = sinh_quyen.chay(["tim", "đá", "vôi"])
  assert string.contains(ra, "📖 TRONG BÀI VIẾT")
  assert string.contains(ra, "(vuon-cao-vit)")
  // Tìm theo tên vẫn chạy như cũ, kèm phần bài viết nếu có.
  assert string.contains(sinh_quyen.chay(["tim", "sao la"]), "sao-la")
  assert sinh_quyen.chay(["tim", "zzzz"])
    == "Không tìm thấy loài nào khớp 'zzzz'."
  // Đoạn trích cắt theo từ, có dấu … ở chỗ cắt.
  assert sinh_quyen.trich("một hai ba bốn năm sáu", "ba", 5)
    == Ok("…hai ba bốn…")
  assert sinh_quyen.trich("Một hai", "một", 10) == Ok("Một hai")
  assert sinh_quyen.trich("một hai", "bảy", 10) == Error(Nil)
}

pub fn do_vui_test() {
  let ds = du_lieu.tat_ca()
  let de = do_vui.tao_de(ds, 1, 10)
  assert list.length(de) == 10
  list.each(de, fn(c) {
    // Bốn lựa chọn khác nhau, đáp án nằm trong số đó.
    assert list.length(c.chon) == 4
    assert list.length(list.unique(c.chon)) == 4
    assert c.dung >= 0
    assert c.dung < 4
    assert c.giai != ""
  })
  // Đáp án đúng thật: câu về lớp (dạng đầu tiên) khớp dữ liệu.
  let assert [c1, ..] = de
  let assert Ok(dung) = list.drop(c1.chon, c1.dung) |> list.first
  assert list.any(ds, fn(l) {
    string.contains(c1.hoi, "'" <> l.ten <> "'") && l.phan_loai.lop == dung
  })
  // Cùng hạt cùng đề; hạt khác thì đề khác.
  assert do_vui.tao_de(ds, 1, 10) == de
  assert do_vui.tao_de(ds, 2, 10) != de
  let ra = sinh_quyen.chay(["do-vui", "7"])
  assert string.contains(ra, "bộ đề số 7")
  assert string.contains(ra, "── ĐÁP ÁN ──")
  assert string.contains(ra, "10. ")
}

pub fn cung_thoi_loai_hien_dai_test() {
  // Hổ (hiện đại, không ghi hóa thạch) và voi ma mút: không kết luận được.
  let ra = sinh_quyen.chay(["cung-thoi", "ho", "voi-ma-mut"])
  assert string.contains(ra, "❓ Chưa đủ dữ liệu")
  // Cách xa hàng chục triệu năm thì vẫn kết luận được.
  assert string.contains(
    sinh_quyen.chay(["cung-thoi", "ho", "t-rex"]),
    "❌ Không bao giờ gặp nhau",
  )
}

pub fn can_huyet_di_truyen_test() {
  // Từ F = 0, một thế hệ với Nₑ = 10: F = 1/(2·10) = 0,05.
  let dt = chy.DiTruyen(gay_chet: 3.0, ne_n: 1.0, the_he: 1.0, nhap_cu: 0.0)
  assert float.absolute_value(chy.f_the_he(dt, 10, 0.0) -. 0.05) <. 1.0e-12
  // Thế hệ 5 năm: một năm đi 1/5 quãng đường.
  let dt5 = chy.DiTruyen(..dt, the_he: 5.0)
  assert float.absolute_value(chy.f_sau_nam(dt5, 10, 0.0) -. 0.01) <. 1.0e-12
  // Cô lập: F tăng dần về 1.
  assert chy.f_on_dinh(dt, 10, 200.0) >. 0.99
  // Có nhập cư: F cân bằng là điểm bất động, gần 1/(1 + 4·Nₑ·m) của Wright.
  let dtm = chy.DiTruyen(..dt, nhap_cu: 1.0)
  let f = chy.f_can_bang(dtm, 50)
  assert float.absolute_value(chy.f_the_he(dtm, 50, f) -. f) <. 1.0e-9
  assert float.absolute_value(f -. 1.0 /. 5.0) <. 0.02
  // Ngưỡng: b·e^(−BF) = d khi F = ln(b/d)/B.
  let p = gil.ThamSo(..tham_so_gil(50.0), b: 0.2, d: 0.1)
  let assert Ok(ng) = chy.nguong_f(p, dt)
  assert float.absolute_value(p.b *. chy.suc_sinh(dt, ng) -. p.d) <. 1.0e-9
  assert chy.nguong_f(p, chy.DiTruyen(..dt, gay_chet: 0.0)) == Error(Nil)
}

pub fn can_huyet_khop_gillespie_khi_b_bang_0_test() {
  // B = 0: cùng hạt thì rút đúng các số ngẫu nhiên như Gillespie gốc, nên
  // số lần và thời điểm tuyệt chủng phải trùng khớp.
  let p = gil.ThamSo(..tham_so_gil(15.0), tham_hoa: 0.05)
  let dt = chy.DiTruyen(..chy.mac_dinh(), gay_chet: 0.0)
  let goc = gil.nhieu_lan(p, 15, 100.0, 100, ngau_so.tao(4))
  let moi = chy.nhieu_lan(p, dt, 15, 100.0, 100, ngau_so.tao(4))
  assert moi.tk == goc
}

pub fn can_huyet_vong_xoay_test() {
  // Cận huyết làm tuyệt chủng thường xuyên hơn; nhập cư cứu bớt.
  let p = tham_so_gil(30.0)
  let dt = chy.mac_dinh()
  let h = ngau_so.tao(8)
  let khong =
    chy.nhieu_lan(p, chy.DiTruyen(..dt, gay_chet: 0.0), 30, 200.0, 100, h)
  let co = chy.nhieu_lan(p, dt, 30, 200.0, 100, h)
  let cuu =
    chy.nhieu_lan(p, chy.DiTruyen(..dt, nhap_cu: 3.0), 30, 200.0, 100, h)
  assert gil.ty_le(co.tk) >. gil.ty_le(khong.tk) +. 0.3
  assert gil.ty_le(cuu.tk) <. gil.ty_le(co.tk)
  // Quỹ đạo: F không giảm khi cô lập, điểm đầu đúng.
  let q = chy.quy_dao(p, dt, 30, 100.0, ngau_so.tao(2))
  let assert [dau, ..] = q.diem
  assert dau == #(0.0, 30)
  let fs = list.map(q.can_huyet, fn(c) { c.1 })
  assert fs == list.sort(fs, float.compare)
}

pub fn can_huyet_cli_test() {
  let ra = sinh_quyen.chay(["can-huyet", "n=20", "nam=100", "lan=50"])
  assert string.contains(ra, "CẬN HUYẾT VÀ VÒNG XOÁY TUYỆT CHỦNG")
  assert string.contains(ra, "Cận huyết, cô lập")
  assert string.contains(ra, "nhập cư/thế hệ")
  assert string.contains(sinh_quyen.chay(["can-huyet", "B=99"]), "❌")
  assert string.contains(sinh_quyen.chay(["can-huyet", "tro-giup"]), "nhap=")
  // Tùy chọn sinh thái vẫn được kiểm như ngau-nhien.
  assert string.contains(sinh_quyen.chay(["can-huyet", "d=0.3"]), "Cần d < b")
}

fn co_tri_rieng(pho: List(mt.Phuc), z: mt.Phuc) -> Bool {
  list.any(pho, fn(w) {
    gan_tuyet_doi(w.0, z.0, 1.0e-9) && gan_tuyet_doi(w.1, z.1, 1.0e-9)
  })
}

pub fn pho_ma_tran_biet_nghiem_test() {
  // Quay 90°: ±i.
  let p = mt.pho([[0.0, -1.0], [1.0, 0.0]])
  assert co_tri_rieng(p, #(0.0, 1.0))
  assert co_tri_rieng(p, #(0.0, -1.0))
  // Ma trận đồng hành của (x−1)(x−2)(x−3)(x−4)(x−5).
  let dh = [
    [15.0, -85.0, 225.0, -274.0, 120.0],
    [1.0, 0.0, 0.0, 0.0, 0.0],
    [0.0, 1.0, 0.0, 0.0, 0.0],
    [0.0, 0.0, 1.0, 0.0, 0.0],
    [0.0, 0.0, 0.0, 1.0, 0.0],
  ]
  let p = mt.pho(dh)
  assert list.length(p) == 5
  assert list.all([1.0, 2.0, 3.0, 4.0, 5.0], fn(x) {
    co_tri_rieng(p, #(x, 0.0))
  })
  // Hai khối quay: 1 ± 2i và −3 ± 5i, sắp theo phần thực giảm dần.
  let p =
    mt.pho([
      [1.0, -2.0, 0.0, 0.0],
      [2.0, 1.0, 0.0, 0.0],
      [0.0, 0.0, -3.0, 5.0],
      [0.0, 0.0, -5.0, -3.0],
    ])
  let assert [a, b, c, d] = p
  assert gan_tuyet_doi(a.0, 1.0, 1.0e-9) && gan_tuyet_doi(b.0, 1.0, 1.0e-9)
  assert gan_tuyet_doi(c.0, -3.0, 1.0e-9) && gan_tuyet_doi(d.0, -3.0, 1.0e-9)
  assert co_tri_rieng(p, #(-3.0, 5.0))
}

pub fn pho_ma_tran_ngau_nhien_test() {
  // Tổng trị riêng = vết, tổng bình phương = vết của J²: kiểm tra cả phổ.
  let j = od.ngau_nhien(30, 0.3, 0.5, 1.0, 0.3, 7)
  let p = mt.pho(j)
  assert list.length(p) == 30
  let vet = float.sum(mt.duong_cheo(j))
  assert gan_tuyet_doi(float.sum(list.map(p, fn(z) { z.0 })), vet, 1.0e-9)
  assert gan_tuyet_doi(float.sum(list.map(p, fn(z) { z.1 })), 0.0, 1.0e-9)
  let vet2 = float.sum(mt.duong_cheo(mt.nhan(j, j)))
  let tong2 = float.sum(list.map(p, fn(z) { z.0 *. z.0 -. z.1 *. z.1 }))
  assert gan_tuyet_doi(tong2, vet2, 1.0e-8)
  // Khớp trị riêng phải nhất tìm bằng lặp lũy thừa.
  let assert [dau, ..] = p
  assert gan_tuyet_doi(dau.0, { mt.phai_nhat(j) }.phan_thuc, 1.0e-3)
  // Hessenberg: dưới đường chéo phụ toàn 0.
  let h = mt.hessenberg(j)
  assert list.index_fold(h, True, fn(ok, hang, i) {
    ok
    && list.index_fold(hang, True, fn(ok2, x, k) {
      ok2 && { k >= i - 1 || x == 0.0 }
    })
  })
}

pub fn elip_tri_rieng_test() {
  // Săn mồi thuần: phần lớn trị riêng nằm trong elip dự đoán, elip cao hơn rộng.
  let t = od.thong_ke_ngau_nhien(50, 0.2, 0.5, 1.0, 0.0)
  let e = od.elip_pho(t)
  assert e.doc >. e.ngang
  let p = mt.pho(od.ngau_nhien(50, 0.2, 0.5, 1.0, 0.0, 11))
  assert od.ty_le_trong_elip(e, p) >. 0.9
  // Hỗ sinh thuần: elip bè ngang và có trị riêng ngoại lai lớn hơn mép elip.
  let e2 = od.elip_pho(od.thong_ke_ngau_nhien(50, 0.2, 0.5, 1.0, 1.0))
  assert e2.ngang >. e2.doc
  assert e2.ngoai_lai >. e2.tam +. e2.ngang
  let assert [dau, ..] = mt.pho(od.ngau_nhien(50, 0.2, 0.5, 1.0, 1.0, 11))
  assert dau.0 >. e2.tam +. e2.ngang
  // Đường viền khép kín.
  let vien = od.duong_elip(e, 8)
  assert list.first(vien) == list.last(vien) || list.length(vien) == 9
}

pub fn phai_nhat_qr_tri_rieng_sat_nhau_test() {
  // Hai trị riêng cách nhau 6·10⁻⁵ (như lưới thật có hỗ sinh): QR cho đúng
  // λ₁ và véc-tơ riêng (1, 0).
  let tr = mt.phai_nhat_qr([[-0.002389, 1.0], [0.0, -0.002452]])
  assert gan_tuyet_doi(tr.phan_thuc, -0.002389, 1.0e-12)
  let assert [v0, v1] = tr.vec
  assert gan_tuyet_doi(v0, 1.0, 1.0e-6)
  assert v1 <. 1.0e-3
  // λ₁ phức: vẫn đúng phần thực.
  assert gan_tuyet_doi(
    mt.phai_nhat_qr([[-1.0, 2.0], [-2.0, -1.0]]).phan_thuc,
    -1.0,
    1.0e-12,
  )
}

pub fn on_dinh_ngau_nhien_cli_test() {
  let ra = sinh_quyen.chay(["on-dinh", "ngau-nhien", "pm=1"])
  assert string.contains(ra, "λ₁ = 3.7395")
  assert string.contains(ra, "13 có phần thực dương")
  assert string.contains(ra, "ngoại lai dự đoán ≈ (S − 1)·μ − d = 2.9096")
  let ra = sinh_quyen.chay(["on-dinh", "ngau-nhien"])
  assert string.contains(ra, "✅ ổn định")
  assert string.contains(sinh_quyen.chay(["on-dinh", "ngau-nhien", "s=1"]), "❌")
  assert string.contains(sinh_quyen.chay(["on-dinh", "ngau-nhien", "x=1"]), "❌")
  assert string.contains(
    sinh_quyen.chay(["on-dinh", "ngau-nhien", "tro-giup"]),
    "Hessenberg",
  )
}

pub fn cau_truc_tao_mang_test() {
  let h = ngau_so.tao(3)
  let deu_co_doi_tac = fn(m: ct.Mang) {
    list.all(m.o, fn(hang) { list.any(hang, fn(x) { x }) })
    && list.all(list.transpose(m.o), fn(cot) { list.any(cot, fn(x) { x }) })
  }
  let ngau = ct.tao_mang(15, 15, 34, 3, ct.Long, 0.0, h)
  let long = ct.tao_mang(15, 15, 34, 3, ct.Long, 1.0, h)
  let mo_dun = ct.tao_mang(15, 15, 34, 3, ct.MoDun, 1.0, h)
  assert ct.so_lien_ket(ngau) == 34
  assert ct.so_lien_ket(long) == 34
  assert ct.so_lien_ket(mo_dun) == 34
  assert deu_co_doi_tac(ngau)
  assert deu_co_doi_tac(long)
  assert deu_co_doi_tac(mo_dun)
  assert ct.nodf(long) >. ct.nodf(ngau) +. 20.0
  assert ct.do_mo_dun(mo_dun) >. 0.6
  assert ct.do_mo_dun(ngau) <. 0.2
}

pub fn cau_truc_do_mo_dun_test() {
  // Hai khối đầy đủ trên đường chéo: Q = 1 − 1/k = 0,5.
  let m =
    ct.Mang(4, 4, 2, [
      [True, True, False, False],
      [True, True, False, False],
      [False, False, True, True],
      [False, False, True, True],
    ])
  assert gan_tuyet_doi(ct.do_mo_dun(m), 0.5, 1.0e-12)
  // Đầy đủ mọi ô: không có cấu trúc khối, Q = 0.
  let day = ct.Mang(4, 4, 2, list.repeat(list.repeat(True, 4), 4))
  assert gan_tuyet_doi(ct.do_mo_dun(day), 0.0, 1.0e-12)
}

pub fn cau_truc_dong_luc_test() {
  // Không liên kết: loài r > 0 sống ở r/c, đàn hồi đúng bằng r; loài r < 0 chết.
  let p = ct.mac_dinh(ct.HoSinh)
  let cd = ct.CongDong(ct.HoSinh, p, [[0.0]], [[0.0]], [0.2, -0.1])
  let kq = ct.chay(cd, 200.0)
  assert kq.so_song == 1
  let assert Ok(dh) = kq.dan_hoi
  assert gan_tuyet_doi(dh, 0.2, 1.0e-6)
  // Một cây, một động vật ăn nó: cùng tồn tại ở cân bằng ổn định.
  let ps = ct.mac_dinh(ct.SanMoi)
  let cd2 = ct.CongDong(ct.SanMoi, ps, [[1.0]], [[1.0]], [1.0, -0.2])
  let kq2 = ct.chay(cd2, 400.0)
  assert kq2.so_song == 2
  let assert Ok(dh2) = kq2.dan_hoi
  assert dh2 >. 0.0
}

pub fn cau_truc_long_giup_ho_sinh_test() {
  let tn = ct.ThiNghiem(..ct.thi_nghiem_mac_dinh(), lap: 4)
  let p = ct.mac_dinh(ct.HoSinh)
  let h = ngau_so.tao(1)
  let d0 = ct.diem(tn, ct.HoSinh, p, ct.Long, 0.0, h)
  let d1 = ct.diem(tn, ct.HoSinh, p, ct.Long, 1.0, h)
  assert d1.ben >. d0.ben +. 0.1
  let ps = ct.mac_dinh(ct.SanMoi)
  let s0 = ct.diem(tn, ct.SanMoi, ps, ct.Long, 0.0, h)
  let s1 = ct.diem(tn, ct.SanMoi, ps, ct.Long, 1.0, h)
  assert s1.ben <. s0.ben -. 0.2
}

pub fn cau_truc_cli_test() {
  let ra =
    sinh_quyen.chay([
      "cau-truc", "san-moi", "lap=2", "cay=6", "con=6", "c=0.4", "nam=100",
    ])
  assert string.contains(ra, "CẤU TRÚC MẠNG VÀ ỔN ĐỊNH · 6 cây × 6 động vật")
  assert string.contains(ra, "SĂN MỒI")
  assert !string.contains(ra, "HỖ SINH (+/+)")
  assert string.contains(ra, "Trục mô-đun")
  assert string.contains(sinh_quyen.chay(["cau-truc", "c=0.05"]), "❌")
  assert string.contains(sinh_quyen.chay(["cau-truc", "x"]), "❌")
  assert string.contains(
    sinh_quyen.chay(["cau-truc", "tro-giup"]),
    "Thébault & Fontaine",
  )
}

// ── Ước lượng phản ứng chức năng ─────────────────────────────────────

pub fn lambert_w_test() {
  // W(1) = Ω, hằng số omega.
  assert gan(pu.lambert_w_mu(0.0), 0.5671432904097838, 1.0e-12)
  // W(e) = 1; W(e^(1 + e)) = e.
  assert gan(pu.lambert_w_mu(1.0), 1.0, 1.0e-12)
  assert gan(
    pu.lambert_w_mu(1.0 +. 2.718281828459045),
    2.718281828459045,
    1.0e-12,
  )
  // L rất lớn: w + ln w = L, không tràn số.
  let w = pu.lambert_w_mu(800.0)
  assert gan(w +. mt.ln(w), 800.0, 1.0e-12)
}

pub fn rogers_nghiem_an_test() {
  // Nₑ phải thỏa Nₑ = N₀(1 − exp(a(Nₑh − T))).
  list.each(
    [#(0.06, 3.4, 30.0, 40.0), #(0.3, 1.3, 16.0, 12.0), #(2.0, 0.1, 5.0, 1.0)],
    fn(c) {
      let #(a, h, n0, t) = c
      let ne = pu.rogers(a, h, n0, t)
      let e = float.exponential(a *. { ne *. h -. t })
      assert gan(ne, n0 *. { 1.0 -. e }, 1.0e-10)
      assert ne >. 0.0
      assert ne <. n0
    },
  )
  // h → 0: về loại I có cạn mồi.
  assert gan(
    pu.rogers(0.1, 0.0, 10.0, 5.0),
    10.0 *. { 1.0 -. float.exponential(-0.5) },
    1.0e-12,
  )
}

pub fn nelder_mead_rosenbrock_test() {
  let f = fn(x) {
    let assert [a, b] = x
    { 1.0 -. a } *. { 1.0 -. a } +. 100.0 *. { b -. a *. a } *. { b -. a *. a }
  }
  let #(x, v) = pu.nelder_mead(f, [-1.2, 1.0], 0.5, 5000, 1.0e-16)
  let assert [a, b] = x
  assert float.absolute_value(a -. 1.0) <. 1.0e-3
  assert float.absolute_value(b -. 1.0) <. 2.0e-3
  assert v <. 1.0e-8
}

pub fn nll_nhi_thuc_test() {
  // Loại I với aT = ln 2 → p = ½. (4 con, ăn 2): −ln(6/16).
  let la = mt.ln(mt.ln(2.0))
  assert gan(
    pu.nll(pu.LoaiI, [la], [#(4, 2)], 1.0),
    0.0 -. mt.ln(6.0 /. 16.0),
    1.0e-12,
  )
  // 0 hoặc 1 con mồi: hệ số tổ hợp = 1 (bẫy int.range đếm ngược).
  assert gan(
    pu.nll(pu.LoaiI, [la], [#(1, 1), #(1, 0)], 1.0),
    2.0 *. mt.ln(2.0),
    1.0e-12,
  )
}

pub fn phan_ung_khop_gammarus_test() {
  // Đối chiếu scipy (Nelder–Mead + lambertw) trên cùng dữ liệu frair:
  // G. d. celticus, loại II: a = 0.05907, h = 5.612, −ln L = 249.064;
  // khoảng tin cậy Wald a [0.0443; 0.0787], h [4.84; 6.50].
  let assert [_, celticus] = cho_an.gammarus().nhom
  let k = pu.khop(pu.LoaiII, celticus.thi_nghiem, 40.0)
  let assert [a, h] = pu.tham_so(k)
  assert gan(a.gia_tri, 0.05907, 1.0e-3)
  assert gan(h.gia_tri, 5.612, 1.0e-3)
  assert gan(k.nll, 249.064, 1.0e-5)
  let assert Ok(d) = a.duoi
  let assert Ok(tr) = h.tren
  assert gan(d, 0.04433, 2.0e-3)
  assert gan(tr, 6.5023, 2.0e-3)
  // Xếp hạng AICc: loại II tốt nhất, loại I tệ nhất.
  let xh = pu.so_sanh(celticus.thi_nghiem, 40.0)
  let assert [dau, _, _, cuoi] = xh
  assert dau.khop.mo_hinh == pu.LoaiII
  assert cuoi.khop.mo_hinh == pu.LoaiI
  assert gan(dau.khop.aicc, 502.24, 1.0e-4)
  assert gan(list.fold(xh, 0.0, fn(s, x) { s +. x.trong_so }), 1.0, 1.0e-12)
}

pub fn phan_ung_bythotrephes_loai_iii_test() {
  // Mồi nhỏ: loại III thắng (scipy: AICc 84.50, b = 0.02835, h = 1.089);
  // loại II suy biến về loại I (−ln L bằng nhau).
  let assert [nho, ..] = cho_an.bythotrephes().nhom
  let xh = pu.so_sanh(nho.thi_nghiem, 12.0)
  let assert [dau, ..] = xh
  assert dau.khop.mo_hinh == pu.LoaiIII
  assert gan(dau.khop.aicc, 84.5, 1.0e-4)
  let assert [b, h] = pu.tham_so(dau.khop)
  assert gan(b.gia_tri, 0.02835, 2.0e-3)
  assert gan(h.gia_tri, 1.089, 2.0e-3)
  let assert Ok(i) = list.find(xh, fn(x) { x.khop.mo_hinh == pu.LoaiI })
  let assert Ok(ii) = list.find(xh, fn(x) { x.khop.mo_hinh == pu.LoaiII })
  assert float.absolute_value(i.khop.nll -. ii.khop.nll) <. 1.0e-3
  // Juliano: hệ số bậc một của hồi quy bậc ba dương.
  let assert Ok(j) = pu.juliano(nho.thi_nghiem)
  let assert [_, b1, ..] = j.he_so
  assert b1 >. 0.0
}

pub fn cho_an_du_lieu_test() {
  // Kích thước và tổng đúng như tệp .RData của frair.
  let assert [pulex, celticus] = cho_an.gammarus().nhom
  let tong = fn(n: cho_an.Nhom) {
    list.fold(n.thi_nghiem, #(0, 0), fn(s, d) { #(s.0 + d.0, s.1 + d.1) })
  }
  assert list.length(pulex.thi_nghiem) == 112
  assert tong(pulex) == #(1280, 654)
  assert tong(celticus) == #(1280, 489)
  let by = cho_an.bythotrephes().nhom
  assert list.map(by, fn(n) { list.length(n.thi_nghiem) }) == [24, 24, 24]
  assert list.map(by, fn(n) { { tong(n) }.1 }) == [98, 98, 103]
  list.each(cho_an.tat_ca(), fn(b) {
    list.each(b.nhom, fn(n) {
      assert list.all(n.thi_nghiem, fn(d) { d.1 >= 0 && d.1 <= d.0 })
    })
  })
}

pub fn phan_ung_cli_test() {
  let ra = sinh_quyen.chay(["phan-ung", "bythotrephes", "nhom=lon"])
  assert string.contains(ra, "PHẢN ỨNG CHỨC NĂNG TỪ THÍ NGHIỆM CHO ĂN")
  assert string.contains(ra, "mồi lớn")
  assert !string.contains(ra, "mồi nhỏ")
  assert string.contains(ra, "💡 Tốt nhất: Loại III (a = b·N₀) (w = 0.65).")
  assert string.contains(ra, "Barrios-O'Neill")
  assert string.contains(sinh_quyen.chay(["phan-ung", "nhom=xyz"]), "❌")
  assert string.contains(sinh_quyen.chay(["phan-ung", "x"]), "❌")
  assert string.contains(sinh_quyen.chay(["phan-ung", "tro-giup"]), "Juliano")
}

// ── Đọc dữ liệu CSV / JSON ───────────────────────────────────────────

pub fn csv_ngoac_kep_test() {
  // Ngoặc kép, "" bên trong, dấu phân cách và xuống dòng trong ô, CRLF.
  let assert Ok(d) =
    ddl.csv("a,b,c\r\n1,\"x, \"\"y\"\"\",3\n\"dòng\nhai\",,\n\n", ",")
  assert d == [["a", "b", "c"], ["1", "x, \"y\"", "3"], ["dòng\nhai", "", ""]]
  assert ddl.csv("a\n\"chưa đóng", ",") |> result_loi
  // BOM của Excel và dấu ; được tự nhận.
  assert ddl.doan_phan_cach("\u{FEFF}N0;an;nhom\n2;1;A") == ";"
  assert ddl.doan_phan_cach("\"a;b\",c\n") == ","
  assert ddl.doan_phan_cach("a\tb\tc") == "\t"
}

fn result_loi(r: Result(a, b)) -> Bool {
  case r {
    Ok(_) -> False
    Error(_) -> True
  }
}

pub fn csv_thi_nghiem_test() {
  let van_ban =
    "\u{FEFF}N0;an;con_song;nhom\n2;1;1;Ấu trùng\n4;2;2;Ấu trùng\n6;3;3;Ấu trùng\n8;3,0;5;Ấu trùng\n10;4;6;Ấu trùng\n"
  let assert Ok(b) = ddl.tu_csv(van_ban, "x.csv", 24.0)
  let assert [n] = b.nhom
  assert n.ma == "au-trung"
  assert n.ten == "Ấu trùng"
  assert n.thi_nghiem == [#(2, 1), #(4, 2), #(6, 3), #(8, 3), #(10, 4)]
  assert b.thoi_gian == 24.0
  // Lỗi chỉ rõ dòng.
  let loi = fn(v) {
    case ddl.tu_csv(v, "x", 1.0) {
      Error(e) -> e
      Ok(_) -> ""
    }
  }
  assert string.contains(loi("density,eaten\n2,1\n2,3\n"), "dòng 3")
  assert string.contains(loi("density,eaten,alive\n2,1,0\n"), "khác N₀")
  assert string.contains(loi("density,eaten\n2,x\n"), "không phải số nguyên")
  assert string.contains(loi("density,foo\n2,1\n"), "cột số bị ăn")
  assert string.contains(loi("density,eaten\n2,1\n4,1\n"), "ít nhất 5")
  assert string.contains(
    loi("density,eaten\n4,1\n4,1\n4,1\n4,1\n4,1\n"),
    "một mật độ",
  )
}

pub fn json_thi_nghiem_test() {
  let mang =
    "[{\"density\": 2, \"eaten\": 1, \"group\": 7}, {\"n0\": 4, \"an\": \"2\", \"group\": 7},
      {\"density\": 6, \"eaten\": 3.0, \"group\": 7}, {\"density\": 8, \"eaten\": 3, \"group\": 7},
      {\"density\": 10, \"eaten\": 4, \"alive\": 6, \"group\": 7}]"
  let assert Ok(b) = ddl.tu_json(mang, "x.json", Some(12.0))
  let assert [n] = b.nhom
  assert n.ten == "7"
  assert n.thi_nghiem == [#(2, 1), #(4, 2), #(6, 3), #(8, 3), #(10, 4)]
  // Mảng bản ghi cần T từ dòng lệnh.
  assert ddl.tu_json(mang, "x.json", None) |> result_loi
  let loi = fn(v) {
    case ddl.tu_json(v, "x", Some(1.0)) {
      Error(e) -> e
      Ok(_) -> ""
    }
  }
  assert string.contains(loi("[{\"density\": 2}]"), "trường eaten")
  assert string.contains(
    loi("[{\"density\": 2.5, \"eaten\": 1}]"),
    "[1].density",
  )
  assert string.contains(loi("{\"nhom\": 3}"), "cần mảng")
  assert string.contains(loi("{hỏng"), "JSON không hợp lệ")
}

pub fn xuat_doc_vong_tron_test() {
  // Ghi ra rồi đọc lại: dữ liệu y nguyên, ở cả CSV lẫn JSON.
  list.each(cho_an.tat_ca(), fn(b) {
    let tn = fn(bo: cho_an.BoDuLieu) {
      list.map(bo.nhom, fn(n) { #(n.ten, n.thi_nghiem) })
    }
    let assert Ok(c) = ddl.tu_csv(ddl.sang_csv(b), "x.csv", b.thoi_gian)
    assert tn(c) == tn(b)
    let assert Ok(j) = ddl.tu_json(ddl.sang_json(b), "x.json", None)
    assert tn(j) == tn(b)
    assert j.thoi_gian == b.thoi_gian
    assert j.nguon == b.nguon
    assert list.map(j.nhom, fn(n) { n.ma }) == list.map(b.nhom, fn(n) { n.ma })
  })
}

pub fn phan_ung_tep_test() {
  // Lệnh đọc tệp qua hàm đọc được truyền vào: không cần đĩa trong test.
  let tep = fn(p) {
    case p {
      "a.csv" -> Ok(ddl.sang_csv(cho_an.bythotrephes()))
      _ -> Error("ENOENT")
    }
  }
  let assert Ok(tc) = lenh_phan_ung.doc(["tep=a.csv", "T=12", "nhom=moi-lon"])
  let assert Ok(tc) = lenh_phan_ung.nap(tc, tep)
  let assert [b] = tc.bo
  assert list.map(b.nhom, fn(n) { n.ma }) == ["moi-nho", "moi-vua", "moi-lon"]
  let assert Ok(kq) = lenh_phan_ung.doc(["tep=a.csv", "T=12", "nhom=x"])
  assert lenh_phan_ung.nap(kq, tep) |> result_loi
  let assert Ok(kq) = lenh_phan_ung.doc(["tep=b.csv", "T=12"])
  assert lenh_phan_ung.nap(kq, tep) |> result_loi
  assert lenh_phan_ung.doc(["T=12"]) |> result_loi
  assert lenh_phan_ung.doc(["T=0", "tep=a.csv"]) |> result_loi
  assert lenh_phan_ung.doc(["xuat=a.csv"]) |> result_loi
  // T kiểu Việt: dấu phẩy thập phân.
  let assert Ok(t) = lenh_phan_ung.doc(["tep=a.csv", "T=12,5"])
  assert t.thoi_gian == Some(12.5)
}

// ── Cây phát sinh và ED thật ─────────────────────────────────────────

pub fn newick_doc_test() {
  let assert Ok(c) = cps.doc_newick("((A:1,B:1)nhan:2,C:3);")
  assert cps.ten_la(c) == ["A", "B", "C"]
  assert cps.so_la(c) == 3
  assert cps.tong_chieu_dai(c) == 7.0
  // Tên trong ngoặc đơn, số mũ, khoảng trắng, nhánh thiếu chiều dài.
  let assert Ok(c2) =
    cps.doc_newick(" ( 'a b':1e-05 , 'it''s':2.5E+1 , C ) ;\n")
  assert cps.ten_la(c2) == ["a b", "it's", "C"]
  assert cps.tong_chieu_dai(c2) == 0.00001 +. 25.0
  assert cps.doc_newick("(A:1,B:x);") |> result_loi
  assert cps.doc_newick("(A:1,B:2") |> result_loi
  assert cps.doc_newick("(A:1,B:2));") |> result_loi
}

pub fn ed_fair_proportion_test() {
  // Isaac và cộng sự 2007, hình 1: nhánh dài 2 trên (A, B) chia đôi.
  let assert Ok(c) = cps.doc_newick("((A:1,B:1):2,C:3);")
  let e = cps.ed(c)
  assert dict.get(e, "A") == Ok(2.0)
  assert dict.get(e, "B") == Ok(2.0)
  assert dict.get(e, "C") == Ok(3.0)
  // Tổng ED đúng bằng PD trên một cây lệch, nhiều tầng.
  let assert Ok(c3) =
    cps.doc_newick(
      "(((A:0.5,B:0.5):1.5,(C:1,(D:0.25,E:0.25):0.75):1):3,(F:2,G:2):2.5,H:4.5);",
    )
  let tong = dict.values(cps.ed(c3)) |> float.sum
  assert float.absolute_value(tong -. cps.tong_chieu_dai(c3)) <. 1.0e-12
  // H đứng riêng trên nhánh 4.5: ED = 4.5, khác biệt nhất.
  let kq = cps.ed_cua(c3, set.from_list(["H", "A"]))
  let assert Ok(#(ed_h, hang_h)) = dict.get(kq, "H")
  assert ed_h == 4.5
  assert hang_h == 7.0 /. 8.0
  let assert Ok(#(ed_a, _)) = dict.get(kq, "A")
  assert ed_a == 0.5 +. 1.5 /. 2.0 +. 3.0 /. 5.0
}

pub fn phan_vi_test() {
  // Như quantile(c(1, 2, 3, 4, 10), c(.025, .5, .975)) của R (type 7).
  let ds = [10.0, 1.0, 3.0, 2.0, 4.0]
  assert cps.phan_vi(ds, 0.5) == 3.0
  assert gan(cps.phan_vi(ds, 0.025), 1.1, 1.0e-12)
  assert gan(cps.phan_vi(ds, 0.975), 9.4, 1.0e-12)
}

pub fn ed_cay_du_lieu_test() {
  // Đối chiếu độc lập (Python, tính thẳng từ ma trận cạnh của tệp .rda,
  // không qua Newick): sao la trung vị 8.5974 [4.1581; 11.5084], tê tê Java
  // 12.5041, cá mập hổ 87.9340 [60.6247; 105.7658].
  let lay_ed = fn(ma) {
    let assert Ok(e) = list.find(ed_cay.tat_ca(), fn(e) { e.ma_loai == ma })
    e
  }
  let sl = lay_ed("sao-la")
  assert gan(sl.trung_vi, 8.5974, 1.0e-5)
  assert gan(sl.duoi, 4.1581, 1.0e-4)
  assert gan(sl.tren, 11.5084, 1.0e-4)
  assert gan(lay_ed("te-te").trung_vi, 12.5041, 1.0e-5)
  assert gan(lay_ed("ca-map-ho").tren, 105.7658, 1.0e-5)
  assert lay_ed("seu-dau-do").ten_tren_cay == "Grus_antigone"
  list.each(ed_cay.tat_ca(), fn(e) {
    assert e.duoi <=. e.trung_vi
    assert e.trung_vi <=. e.tren
    // Tách hai assert: Gleam 1.14 sinh JS `!a <= b` (thiếu ngoặc) cho
    // `assert x && a <=. b`.
    assert e.hang >=. 0.0
    assert e.hang <=. 1.0
    assert list.any(ed_cay.nguon(), fn(n) { n.ma == e.nguon })
  })
  // Mỗi loài đang sống nằm đúng một nơi: có ED, hoặc có lý do chưa có.
  list.each(du_lieu.dang_song(), fn(l) {
    let co = list.count(ed_cay.tat_ca(), fn(e) { e.ma_loai == l.ma })
    let khong = list.count(ed_cay.khong_co(), fn(x) { x.0 == l.ma })
    assert co + khong == 1
  })
}

pub fn edge_that_test() {
  let bang = bao_ton.xep_hang_edge_that(du_lieu.tat_ca())
  let assert [dau, ..] = bang
  assert dau.loai.ma == "bach-qua"
  list.window_by_2(bang)
  |> list.each(fn(c) {
    assert { c.0 }.diem >=. { c.1 }.diem
  })
  // Rùa và cá sấu có cây riêng (Thomson 2021, Oaks 2011); con số khớp với
  // một lần tính độc lập bằng Python trên cùng các tệp Newick.
  let assert Ok(rua) = list.find(bang, fn(e) { e.loai.ma == "rua-hoan-kiem" })
  assert rua.nguon.ma == "rua"
  assert rua.ed.trung_vi == 47.9728
  assert rua.ed.duoi == 37.9991
  assert rua.ed.tren == 58.8922
  assert string.contains(rua.ed.ghi_chu, "Rafetus euphraticus")
  let assert Ok(ca_sau) = list.find(bang, fn(e) { e.loai.ma == "ca-sau-xiem" })
  assert ca_sau.nguon.ma == "ca-sau"
  assert ca_sau.ed.trung_vi == 13.6354
  assert ca_sau.nguon.so_la == 23
  // Sam ba gai (lớp Merostomata) vẫn chưa có cây: nằm ngoài bảng, có lý do.
  assert list.any(bao_ton.ngoai_bang_edge(du_lieu.tat_ca()), fn(x) {
    { x.0 }.ma == "sam" && string.contains(x.1, "Merostomata")
  })
  assert bao_ton.spearman([#(1.0, 10.0), #(2.0, 20.0), #(3.0, 25.0)]) == 1.0
  assert bao_ton.spearman([#(1.0, 3.0), #(2.0, 2.0), #(3.0, 1.0)]) == -1.0
  let ra = sinh_quyen.chay(["uu-tien"])
  assert string.contains(ra, "Sao la: ED 8.60 triệu năm [4.16–11.5]")
  assert string.contains(ra, "Upham NS")
  assert string.contains(sinh_quyen.chay(["uu-tien", "tat-ca"]), " 64. ")
  assert string.contains(
    sinh_quyen.chay(["xem", "sao-la"]),
    "ED (tiến hóa)  : 8.60 triệu năm [4.16–11.5]",
  )
  let xem_rua = sinh_quyen.chay(["xem", "rua-hoan-kiem"])
  assert string.contains(xem_rua, "ED (tiến hóa)  : 48.0 triệu năm [38.0–58.9]")
  assert string.contains(xem_rua, "ED cao hơn thực tế")
  assert string.contains(ra, "ED của các loài này CAO HƠN THỰC TẾ")
  // Sam ba gai không có trên cây nào: `xem` không in dòng ED.
  assert !string.contains(sinh_quyen.chay(["xem", "sam"]), "ED (")
}

pub fn bao_ve_vn_du_lieu_test() {
  // Mỗi loài đang sống: có tên trong Phụ lục I, hoặc nằm trong danh sách không có.
  list.each(du_lieu.dang_song(), fn(l) {
    let co = list.count(bao_ve_vn.tat_ca(), fn(b) { b.ma_loai == l.ma })
    let khong = list.count(bao_ve_vn.khong_co(), fn(x) { x == l.ma })
    assert co + khong == 1
  })
  assert list.length(bao_ve_vn.tat_ca()) == 51
  // Đối chiếu bằng mắt với bản PDF Phụ lục I, Thông tư 85/2025/TT-BNNMT.
  let muc = fn(ma) {
    let assert Ok(b) = list.find(bao_ve_vn.tat_ca(), fn(b) { b.ma_loai == ma })
    b.muc
  }
  assert muc("sao-la")
    == [
      MucBaoVe(
        1,
        "Động vật",
        111,
        "Sao la",
        "Pseudoryx nghetinhensis",
        True,
        "IB",
        "",
        10,
      ),
    ]
  // Cá sấu: chỉ thuộc danh mục động vật rừng; rùa biển: chỉ thuộc danh mục ưu tiên.
  let assert [ca_sau] = muc("ca-sau-nuoc-man")
  assert ca_sau.uu_tien == False
  assert ca_sau.rung == "IB"
  let assert [doi_moi] = muc("doi-moi")
  assert doi_moi.uu_tien
  assert doi_moi.rung == ""
  // Sâm Ngọc Linh: Nhóm I nếu từ rừng tự nhiên, Nhóm II nếu trồng.
  let assert [tu_nhien, trong] = muc("sam-ngoc-linh")
  assert tu_nhien.nhom == 1
  assert tu_nhien.dieu_kien == "từ rừng tự nhiên"
  assert trong.nhom == 2
  assert trong.dieu_kien == "từ trồng cấy nhân tạo"
  let assert [lan] = muc("lan-hai-hong")
  assert lan.ten_viet == "Lan hài đỏ"
  assert lan.trang == 3
  let assert [tue] = muc("thien-tue")
  assert tue.ten_khoa_hoc == "Cycas pectinata"
  assert tue.rung == "IIA"
  // Giống lúa, giống lợn địa phương không tính là loài hoang dã có tên.
  assert list.contains(bao_ve_vn.khong_co(), "lua")
  assert list.contains(bao_ve_vn.khong_co(), "heo-rung")
  assert list.contains(bao_ve_vn.khong_co(), "bo-xam")
}

pub fn bao_ve_lenh_test() {
  let ds = du_lieu.tat_ca()
  let assert Ok(sam) = list.find(ds, fn(l) { l.ma == "sam-ngoc-linh" })
  let assert Ok(b) = bao_ton.bao_ve_vn(sam)
  assert bao_ton.nhom_bao_ve(b) == 1
  let assert [m, ..] = b.muc
  assert bao_ton.mo_ta_muc(m)
    == "Nhóm I · ưu tiên bảo vệ · IA (từ rừng tự nhiên)"
  let ra = lenh_bao_ton.bao_ve(ds)
  assert string.contains(
    ra,
    "  Sao la                      CR    X        IB     111     10",
  )
  assert string.contains(ra, "(Nhóm I: 38, Nhóm II: 13)")
  assert string.contains(ra, "Cá sấu nước mặn (LC)")
  assert string.contains(ra, "Bò xám (Kouprey) (CR)")
  let assert Ok(sao_la) = list.find(ds, fn(l) { l.ma == "sao-la" })
  assert lenh_bao_ton.dong_bao_ve(sao_la)
    == [
      "Bảo vệ VN      : Nhóm I · ưu tiên bảo vệ · IB, động vật mục 111 (TT 85/2025/TT-BNNMT)",
    ]
  // Loài tiền sử không có dòng bảo vệ.
  let assert Ok(tien_su) = list.find(ds, fn(l) { !loai.dang_song(l) })
  assert lenh_bao_ton.dong_bao_ve(tien_su) == []
}

// ── Hai nền biên dịch: JavaScript và Erlang ─────────────────────────

pub fn viet_so_hai_nen_test() {
  // BEAM viết 1.0e6 ở chỗ JavaScript viết 1000000.0: so.viet thống nhất lại.
  assert so.viet(1_000_000.0) == "1000000.0"
  assert so.viet(-250_000.0) == "-250000.0"
  assert so.viet(1_234_567.5) == "1234567.5"
  assert so.viet(0.00001) == "0.00001"
  assert so.viet(-0.0000125) == "-0.0000125"
  assert so.viet(0.05) == "0.05"
  assert so.viet(0.0) == "0.0"
  assert so.viet(1.0e-9) == "1.0e-9"
  assert so.viet(1.0e30) == "1.0e30"
}

pub fn khoang_tin_cay_cham_bien_test() {
  // h chạm biên 0: Hessian suy biến, nên không có khoảng tin cậy nào, thay vì
  // một khoảng do nhiễu làm tròn quyết định (từng khác nhau giữa hai nền).
  let ra = sinh_quyen.chay(["phan-ung", "bythotrephes"])
  assert string.contains(ra, "a = 0.0825 [—] · h → 0 (chạm biên: về loại I)")
}

pub fn json_loi_hai_nen_test() {
  assert result.is_ok(ddl.json(" [1, 2.5, null, \"đá\"] \n"))
  list.each(["", "[1, 2", "{\"a\": }", "[1] thừa", "\"\\q\""], fn(s) {
    let assert Error(e) = ddl.json(s)
    assert string.starts_with(e, "JSON không hợp lệ: ")
  })
}

pub fn song_song_test() {
  // Kết quả theo đúng thứ tự đầu vào dù việc dài ngắn khác nhau, kể cả khi
  // gọi lồng nhau.
  let nang = fn(i) { int.range(0, { 200 - i } * 50, i, fn(a, _) { a }) }
  assert song_song.lap(200, nang) == list.map(mt.day(0, 200), fn(i) { i })
  assert song_song.anh_xa([3, 1, 2], fn(n) { song_song.lap(n, fn(i) { i * n }) })
    == [[0, 3, 6], [0], [0, 2]]
  assert song_song.lap(0, fn(i) { i }) == []
}
