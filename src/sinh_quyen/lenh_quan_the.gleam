//// Lệnh CLI `quan-the`: mô phỏng Lotka–Volterra cho một cặp mồi – kẻ săn.

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/string
import sinh_quyen/hien_thi.{so_2}
import sinh_quyen/lenh_luoi_2d
import sinh_quyen/lenh_luoi_ngau_nhien
import sinh_quyen/lenh_manh_song
import sinh_quyen/lenh_nguon_hut
import sinh_quyen/lenh_san_moi_ngau_nhien
import sinh_quyen/loai.{type Loai}
import sinh_quyen/luoi_thuc_an as lta
import sinh_quyen/quan_the.{type Diem, type ThamSo, ThamSo}
import sinh_quyen/so

pub type KichBan {
  KichBan(
    con_moi: String,
    ke_san: String,
    tham_so: ThamSo,
    x0: Float,
    y0: Float,
    nam: Float,
  )
}

/// Tham số MINH HỌA, chọn để thấy rõ dao động trong vài chu kỳ.
/// Chúng không phải số đo thực địa.
pub fn kich_ban() -> List(KichBan) {
  [
    KichBan(
      "chuot-dong",
      "ran-rao",
      ThamSo(1.0, 0.1, 0.02, 0.5, None, 0.0, 0.0, 0.0, 0.0, False),
      40.0,
      8.0,
      40.0,
    ),
    KichBan(
      "huou-sao",
      "ho",
      ThamSo(0.4, 0.05, 0.004, 0.2, None, 0.0, 0.0, 0.0, 0.0, False),
      80.0,
      5.0,
      100.0,
    ),
    KichBan(
      "chau-chau",
      "ech-dong",
      ThamSo(2.0, 0.05, 0.01, 1.0, None, 0.0, 0.0, 0.0, 0.0, False),
      150.0,
      30.0,
      20.0,
    ),
    KichBan(
      "ca-chep",
      "co-trang",
      ThamSo(0.8, 0.04, 0.01, 0.4, None, 0.0, 0.0, 0.0, 0.0, False),
      60.0,
      15.0,
      50.0,
    ),
  ]
}

pub fn huong_dan(ds: List(Loai)) -> String {
  "🐇🦊 MÔ PHỎNG QUẦN THỂ LOTKA–VOLTERRA

Cách dùng: gleam run -- quan-the <con-mồi> <kẻ-săn> [tùy chọn...]

Kịch bản có sẵn:
" <> {
    kich_ban()
    |> list.map(fn(k) {
      "  "
      <> string.pad_end(k.con_moi <> " " <> k.ke_san, 22, " ")
      <> hien_thi.ten(ds, k.con_moi)
      <> " ← "
      <> hien_thi.ten(ds, k.ke_san)
    })
    |> string.join("\n")
  } <> "

Tùy chọn (dạng khóa=giá-trị):
  nam=60         số năm mô phỏng
  x0=40 y0=8     số lượng ban đầu (con mồi, kẻ săn)
  k=200          sức chứa môi trường của con mồi (mô hình logistic)
  khai_thac=0.1  con người khai thác/săn bắt CẢ HAI loài với cường độ này
  alpha= beta= delta= gamma=   ghi đè tham số mô hình
  h=0.2          thời gian xử lý mỗi con mồi: Holling loại II (kẻ săn biết 'no')
  xn=20          mật độ mồi để kẻ săn đạt nửa hiệu quả tìm kiếm: Holling loại III
                 (mồi hiếm thì khó tìm, có nơi trú ẩn; đường phản ứng hình chữ S)
  c=0.1          kẻ săn cản trở lẫn nhau: Beddington–DeAngelis
                 (kẻ săn đông thì tranh giành, mỗi con ăn ít hơn)
  ag             phản ứng tỉ lệ Arditi–Ginzburg: lượng ăn chỉ phụ thuộc x/y
                 (cần c > 0, h > 0, k=; bỏ số hạng 1 trong mẫu Beddington–DeAngelis)
  pha            vẽ thêm biểu đồ pha (con mồi – kẻ săn)
  quet-k         quét sức chứa K, vẽ biểu đồ rẽ nhánh (cần h > 0, xn > 0 hoặc c > 0)
  ngau-nhien     bản ngẫu nhiên (Gillespie): mỗi lần sinh, mỗi lần bị ăn là một sự
                 kiện rời rạc; chạy gấp 10 lần số năm, đếm số lần mất loài
    quy-mo=2       số cá thể trên một đơn vị mật độ (mặc định 1: x0=40 là 40 con)
    lan=200        số lần mô phỏng · hat=1 hạt giống · svg=<tệp>.svg lưu ảnh
  manh-song      nhiều mảnh sống nối nhau bằng di cư (thí nghiệm Huffaker 1958)
    manh=8         số mảnh (xếp thành vòng) · di-cu=0.1 tốc độ di cư / cá thể / năm
    quy-mo=0.5     quy mô MỖI mảnh · lan=20 · quet: quét tốc độ di cư (chậm)
    Không đặt k=, h= thì dùng K = 300, h = 0.2: mỗi mảnh dao động mạnh rồi sụp
  luoi           lưới N × N mảnh (tất định): sóng tròn, sóng xoắn ốc, lõi xoáy
    n=60           cạnh lưới [10, 120] · di-cu=0.1 · svg=<tệp>.svg
    dau=xoay       khởi đầu: xoay (mặt sóng gãy), ngau-nhien (dùng hat=), diem, dong
    ngau-nhien     thêm nhiễu (tau-leap): n=40, quy-mo=1 mỗi ô · quet: quét Ω (~1 phút)
  nguon-hut      mảnh nguồn và mảnh hút (Pulliam 1988): phá mảnh nào thì mất nhiều nhất
    manh=10        số mảnh (vòng) · nguon=3 số mảnh nguồn · di-cu=1
    hut=0.5        ở mảnh hút, mồi tự giảm hut·α mỗi năm · không đặt k= thì K = 300

Ví dụ:
  gleam run -- quan-the chuot-dong ran-rao
  gleam run -- quan-the huou-sao ho k=150
  gleam run -- quan-the chuot-dong ran-rao khai_thac=0.2
  gleam run -- quan-the chuot-dong ran-rao khai_thac=0.6

Ngẫu nhiên: chu kỳ tất định sống mãi, bản ngẫu nhiên thì không:
  gleam run -- quan-the chuot-dong ran-rao ngau-nhien
  gleam run -- quan-the chuot-dong ran-rao ngau-nhien quy-mo=4
  gleam run -- quan-the chuot-dong ran-rao ngau-nhien k=100      (xoắn về cân bằng: sống lâu hơn nhiều)

Nhiều mảnh sống: chia nhỏ và nối lại sống lâu hơn gộp chung:
  gleam run -- quan-the chuot-dong ran-rao manh-song
  gleam run -- quan-the chuot-dong ran-rao manh-song di-cu=0       (các mảnh tách biệt)
  gleam run -- quan-the chuot-dong ran-rao manh-song quet

Lưới 2 chiều: sóng xoắn ốc:
  gleam run -- quan-the chuot-dong ran-rao luoi
  gleam run -- quan-the chuot-dong ran-rao luoi dau=ngau-nhien
  gleam run -- quan-the chuot-dong ran-rao luoi ngau-nhien         (nhiễu phá vỡ xoắn ốc)
  gleam run -- quan-the chuot-dong ran-rao luoi ngau-nhien dau=dong (nhiễu sinh ra xoắn ốc)

Mảnh nguồn – mảnh hút: đông chưa chắc đã quan trọng:
  gleam run -- quan-the chuot-dong ran-rao nguon-hut
  gleam run -- quan-the chuot-dong ran-rao nguon-hut hut=1 nguon=2

Nghịch lý làm giàu (Holling II + sức chứa K):
  gleam run -- quan-the chuot-dong ran-rao h=0.2 k=100 pha   (ổn định)
  gleam run -- quan-the chuot-dong ran-rao h=0.2 k=300 pha   (dao động)
  gleam run -- quan-the chuot-dong ran-rao h=0.2 quet-k     (biểu đồ rẽ nhánh)

Holling III xóa nghịch lý làm giàu:
  gleam run -- quan-the chuot-dong ran-rao h=0.05 k=1000 pha          (loại II: dao động, sụp đổ)
  gleam run -- quan-the chuot-dong ran-rao h=0.05 xn=20 k=1000 pha    (loại III: ổn định)
  gleam run -- quan-the chuot-dong ran-rao h=0.05 xn=20 quet-k

Beddington–DeAngelis: kẻ săn tự giới hạn:
  gleam run -- quan-the chuot-dong ran-rao h=0.2 k=300 c=0.1 pha
  gleam run -- quan-the chuot-dong ran-rao h=0.2 c=0.1 quet-k

Arditi–Ginzburg: phụ thuộc tỉ lệ mồi/kẻ săn:
  gleam run -- quan-the chuot-dong ran-rao h=0.2 c=0.1 k=300 ag pha
  gleam run -- quan-the chuot-dong ran-rao h=0.2 c=0.1 ag quet-k
  gleam run -- quan-the chuot-dong ran-rao h=0.2 c=0.055 ag quet-k   (sụp đổ ở mọi K)
  gleam run -- quan-the chuot-dong ran-rao h=0.2 c=0.04 k=300 ag     (cùng tuyệt chủng)"
}

// ── Đọc tùy chọn ─────────────────────────────────────────────────────

type TuyChon {
  TuyChon(
    kb: KichBan,
    pha: Bool,
    quet_k: Bool,
    ngau_nhien: Bool,
    manh_song: Bool,
    luoi: Bool,
    nguon_hut: Bool,
    /// Số mảnh nguồn và độ "hút" của mảnh hút (nguon-hut); âm: mặc định.
    so_nguon: Int,
    hut: Float,
    /// Cạnh lưới (luoi) và cách khởi đầu.
    n: Int,
    dau: String,
    so_manh: Int,
    di_cu: Float,
    quet: Bool,
    /// Âm: dùng mặc định của chế độ (1 cho ngau-nhien, 0.5 cho manh-song).
    quy_mo: Float,
    lan: Int,
    hat: Int,
    svg: String,
  )
}

fn doc_so(s: String) -> Result(Float, Nil) {
  case float.parse(s) {
    Ok(f) -> Ok(f)
    Error(Nil) -> int.parse(s) |> result.map(int.to_float)
  }
}

fn ap_tuy_chon(tc: TuyChon, arg: String) -> Result(TuyChon, String) {
  let kb = tc.kb
  let p = kb.tham_so
  case string.split_once(arg, "=") {
    Error(Nil) ->
      case arg {
        "pha" -> Ok(TuyChon(..tc, pha: True))
        "quet-k" -> Ok(TuyChon(..tc, quet_k: True))
        "ngau-nhien" -> Ok(TuyChon(..tc, ngau_nhien: True))
        "manh-song" -> Ok(TuyChon(..tc, manh_song: True))
        "luoi" -> Ok(TuyChon(..tc, luoi: True))
        "nguon-hut" -> Ok(TuyChon(..tc, nguon_hut: True))
        "quet" -> Ok(TuyChon(..tc, quet: True))
        "ag" ->
          Ok(
            TuyChon(..tc, kb: KichBan(..kb, tham_so: ThamSo(..p, ty_le: True))),
          )
        _ -> Error("Không hiểu tùy chọn '" <> arg <> "'.")
      }
    Ok(#("dau", d)) ->
      case lenh_luoi_2d.doc_khoi_dau(d, 1) {
        Ok(_) -> Ok(TuyChon(..tc, dau: d))
        Error(e) -> Error(e)
      }
    Ok(#("svg", tep)) ->
      case string.ends_with(tep, ".svg") {
        True -> Ok(TuyChon(..tc, svg: tep))
        False -> Error("Tên tệp ảnh phải kết thúc bằng .svg")
      }
    Ok(#(khoa, gia_tri)) ->
      case doc_so(gia_tri) {
        Error(Nil) ->
          Error(
            "Giá trị của '"
            <> khoa
            <> "' phải là số, nhận được '"
            <> gia_tri
            <> "'.",
          )
        Ok(v) if v <. 0.0 -> Error("'" <> khoa <> "' không được âm.")
        Ok(v) -> {
          let doi = fn(p2) { Ok(TuyChon(..tc, kb: KichBan(..kb, tham_so: p2))) }
          case khoa {
            "nam" if v >. 0.0 && v <=. 1000.0 ->
              Ok(TuyChon(..tc, kb: KichBan(..kb, nam: v)))
            "nam" -> Error("'nam' phải trong khoảng (0, 1000].")
            "quy-mo" if v >=. 0.1 && v <=. 50.0 -> Ok(TuyChon(..tc, quy_mo: v))
            "quy-mo" -> Error("'quy-mo' phải trong khoảng [0.1, 50].")
            "lan" if v >=. 10.0 && v <=. 5000.0 ->
              Ok(TuyChon(..tc, lan: float.round(v)))
            "lan" -> Error("'lan' phải trong khoảng [10, 5000].")
            "hat" -> Ok(TuyChon(..tc, hat: float.round(v)))
            "manh" if v >=. 2.0 && v <=. 30.0 ->
              Ok(TuyChon(..tc, so_manh: float.round(v)))
            "manh" -> Error("'manh' phải trong khoảng [2, 30].")
            "nguon" if v >=. 1.0 && v <=. 29.0 ->
              Ok(TuyChon(..tc, so_nguon: float.round(v)))
            "nguon" -> Error("'nguon' phải trong khoảng [1, 29].")
            "hut" if v <=. 5.0 -> Ok(TuyChon(..tc, hut: v))
            "hut" -> Error("'hut' phải trong khoảng [0, 5].")
            "n" if v >=. 10.0 && v <=. 120.0 ->
              Ok(TuyChon(..tc, n: float.round(v)))
            "n" -> Error("'n' phải trong khoảng [10, 120].")
            "di-cu" if v <=. 10.0 -> Ok(TuyChon(..tc, di_cu: v))
            "di-cu" -> Error("'di-cu' phải trong khoảng [0, 10].")
            "x0" -> Ok(TuyChon(..tc, kb: KichBan(..kb, x0: v)))
            "y0" -> Ok(TuyChon(..tc, kb: KichBan(..kb, y0: v)))
            "k" if v >. 0.0 -> doi(ThamSo(..p, k: Some(v)))
            "k" -> Error("'k' phải lớn hơn 0.")
            "khai_thac" -> doi(ThamSo(..p, khai_thac: v))
            "alpha" -> doi(ThamSo(..p, alpha: v))
            // β, δ = 0 nghĩa là hai loài không tương tác, và khi tính điểm
            // cân bằng sẽ phải chia cho 0 (Gleam trả 0.0 thay vì báo lỗi).
            "beta" | "delta" if v == 0.0 ->
              Error("'" <> khoa <> "' phải lớn hơn 0.")
            "beta" -> doi(ThamSo(..p, beta: v))
            "delta" -> doi(ThamSo(..p, delta: v))
            "gamma" -> doi(ThamSo(..p, gamma: v))
            "h" -> doi(ThamSo(..p, h: v))
            "xn" -> doi(ThamSo(..p, x_n: v))
            "c" -> doi(ThamSo(..p, c: v))
            _ -> Error("Không có tùy chọn '" <> khoa <> "'.")
          }
        }
      }
  }
}

// ── Lệnh chính ───────────────────────────────────────────────────────

pub fn chay(
  ds: List(Loai),
  luoi: lta.Luoi,
  moi: Loai,
  san: Loai,
  tuy_chon: List(String),
) -> String {
  case list.contains(lta.con_moi(luoi, san.ma), moi.ma) {
    False ->
      "❌ Trong dữ liệu, "
      <> san.ten
      <> " không ăn "
      <> moi.ten
      <> ". Mô hình Lotka–Volterra cần một cặp kẻ săn – con mồi thật.\n"
      <> "Con mồi của "
      <> san.ten
      <> ": "
      <> hien_thi.danh_ten(ds, lta.con_moi(luoi, san.ma))
    True -> {
      let mac_dinh = case
        list.find(kich_ban(), fn(k) {
          k.con_moi == moi.ma && k.ke_san == san.ma
        })
      {
        Ok(k) -> #(k, "")
        Error(Nil) -> #(
          KichBan(
            moi.ma,
            san.ma,
            ThamSo(1.0, 0.1, 0.02, 0.5, None, 0.0, 0.0, 0.0, 0.0, False),
            40.0,
            8.0,
            40.0,
          ),
          "ℹ Chưa có kịch bản riêng cho cặp này, dùng tham số mặc định.\n",
        )
      }
      let #(kb0, ghi_chu) = mac_dinh
      case
        list.try_fold(
          tuy_chon,
          TuyChon(
            kb0,
            False,
            False,
            False,
            False,
            False,
            False,
            -1,
            -1.0,
            -1,
            "",
            -1,
            -1.0,
            False,
            -1.0,
            -1,
            1,
            "",
          ),
          ap_tuy_chon,
        )
        |> result.try(kiem_ag)
      {
        Error(loi) -> "❌ " <> loi <> "\nXem các tùy chọn: gleam run -- quan-the"
        Ok(TuyChon(nguon_hut: True, ..) as tc) -> {
          let #(p, mac_dinh) = lenh_nguon_hut.mac_dinh_k(tc.kb.tham_so)
          let so_manh = so_mac_dinh(tc.so_manh, lenh_nguon_hut.so_manh_mac_dinh)
          case so_mac_dinh(tc.so_nguon, lenh_nguon_hut.so_nguon_mac_dinh) {
            sn if sn >= so_manh ->
              "❌ Cần ít nhất một mảnh hút: 'nguon' phải nhỏ hơn số mảnh ("
              <> int.to_string(so_manh)
              <> ")."
            sn ->
              ghi_chu
              <> lenh_nguon_hut.bao_cao(
                lenh_nguon_hut.CaiDat(
                  ten_moi: moi.ten,
                  ten_san: san.ten,
                  p: p,
                  mac_dinh_k: mac_dinh,
                  so_manh: so_manh,
                  so_nguon: sn,
                  hut: mac_dinh_so(tc.hut, lenh_nguon_hut.hut_mac_dinh),
                  di_cu: mac_dinh_so(tc.di_cu, lenh_nguon_hut.di_cu_mac_dinh),
                  nam: tc.kb.nam *. 10.0,
                  svg: tc.svg,
                ),
                hien_thi.co_mau(),
              )
          }
        }
        Ok(TuyChon(luoi: True, ngau_nhien: True, ..) as tc) -> {
          let #(p, mac_dinh) = kh_mac_dinh(tc.kb.tham_so)
          let assert Ok(kd) =
            lenh_luoi_2d.doc_khoi_dau(chu_mac_dinh(tc.dau, "xoay"), tc.hat)
          ghi_chu
          <> lenh_luoi_ngau_nhien.bao_cao(
            lenh_luoi_ngau_nhien.CaiDat(
              ten_moi: moi.ten,
              ten_san: san.ten,
              p: p,
              mac_dinh_kh: mac_dinh,
              n: so_mac_dinh(tc.n, lenh_luoi_ngau_nhien.n_mac_dinh),
              di_cu: mac_dinh_so(tc.di_cu, 0.1),
              khoi_dau: kd,
              nam: tc.kb.nam *. 2.5,
              quy_mo: mac_dinh_so(
                tc.quy_mo,
                lenh_luoi_ngau_nhien.quy_mo_mac_dinh,
              ),
              hat: tc.hat,
              quet: tc.quet,
              svg: tc.svg,
            ),
            hien_thi.co_mau(),
          )
        }
        Ok(TuyChon(luoi: True, ..) as tc) -> {
          let #(p, mac_dinh) = kh_mac_dinh(tc.kb.tham_so)
          let assert Ok(kd) =
            lenh_luoi_2d.doc_khoi_dau(chu_mac_dinh(tc.dau, "xoay"), tc.hat)
          ghi_chu
          <> lenh_luoi_2d.bao_cao(
            lenh_luoi_2d.CaiDat(
              ten_moi: moi.ten,
              ten_san: san.ten,
              p: p,
              mac_dinh_kh: mac_dinh,
              n: so_mac_dinh(tc.n, lenh_luoi_2d.n_mac_dinh),
              di_cu: mac_dinh_so(tc.di_cu, 0.1),
              khoi_dau: kd,
              nam: tc.kb.nam *. 2.5,
              svg: tc.svg,
            ),
            hien_thi.co_mau(),
          )
        }
        Ok(TuyChon(manh_song: True, ..) as tc) -> {
          let #(p, mac_dinh) = kh_mac_dinh(tc.kb.tham_so)
          ghi_chu
          <> lenh_manh_song.bao_cao(
            lenh_manh_song.CaiDat(
              ten_moi: moi.ten,
              ten_san: san.ten,
              p: p,
              mac_dinh_kh: mac_dinh,
              x0: tc.kb.x0,
              y0: tc.kb.y0,
              nam: tc.kb.nam *. 2.5,
              quy_mo: mac_dinh_so(tc.quy_mo, 0.5),
              so_manh: so_mac_dinh(tc.so_manh, 8),
              di_cu: mac_dinh_so(tc.di_cu, 0.1),
              lan: float.round(mac_dinh_so(int.to_float(tc.lan), 20.0)),
              hat: tc.hat,
              quet: tc.quet,
              svg: tc.svg,
            ),
            hien_thi.co_mau(),
          )
        }
        Ok(TuyChon(ngau_nhien: True, ..) as tc) ->
          ghi_chu
          <> lenh_san_moi_ngau_nhien.bao_cao(
            lenh_san_moi_ngau_nhien.CaiDat(
              ten_moi: moi.ten,
              ten_san: san.ten,
              p: tc.kb.tham_so,
              x0: tc.kb.x0,
              y0: tc.kb.y0,
              nam: tc.kb.nam,
              quy_mo: mac_dinh_so(tc.quy_mo, 1.0),
              lan: float.round(mac_dinh_so(int.to_float(tc.lan), 200.0)),
              hat: tc.hat,
              svg: tc.svg,
            ),
            hien_thi.co_mau(),
          )
        Ok(TuyChon(quet_k: True, ..) as tc) ->
          ghi_chu <> quet_k(moi, san, tc.kb)
        Ok(tc) -> ghi_chu <> bao_cao(moi, san, tc)
      }
    }
  }
}

/// Không đặt k=, h= thì dùng K, h làm mỗi mảnh dao động mạnh.
fn kh_mac_dinh(p: ThamSo) -> #(ThamSo, Bool) {
  case p.k == None && p.h == 0.0 {
    True -> #(
      ThamSo(
        ..p,
        k: Some(lenh_manh_song.k_mac_dinh),
        h: lenh_manh_song.h_mac_dinh,
      ),
      True,
    )
    False -> #(p, False)
  }
}

fn so_mac_dinh(v: Int, md: Int) -> Int {
  case v < 0 {
    True -> md
    False -> v
  }
}

fn chu_mac_dinh(v: String, md: String) -> String {
  case v {
    "" -> md
    _ -> v
  }
}

fn mac_dinh_so(v: Float, md: Float) -> Float {
  case v <. 0.0 {
    True -> md
    False -> v
  }
}

/// Arditi–Ginzburg cần c > 0 (hệ số tỉ lệ) và h > 0: không có thời gian xử
/// lý thì lượng ăn β·x/(c·y) → ∞ khi y → 0, tức một kẻ săn đơn độc ăn
/// vô hạn. Đây là điểm yếu nổi tiếng của mô hình phụ thuộc tỉ lệ.
fn kiem_ag(tc: TuyChon) -> Result(TuyChon, String) {
  let p = tc.kb.tham_so
  case p.ty_le, p.c >. 0.0, p.h >. 0.0 {
    False, _, _ | True, True, True -> Ok(tc)
    True, False, _ ->
      Error(
        "'ag' cần c > 0: lượng ăn là β·x/(c·y + β·h·x), c = 0 thì không còn phụ thuộc kẻ săn. Thử thêm c=0.1.",
      )
    True, True, False ->
      Error(
        "'ag' cần h > 0: không có thời gian xử lý thì lượng ăn β·x/(c·y) → ∞ khi y → 0, tức một kẻ săn đơn độc ăn vô hạn. Thử thêm h=0.2.",
      )
  }
}

/// Ngưỡng c dưới đó kẻ săn Arditi–Ginzburg quá hiệu quả, không còn cân
/// bằng dương (với xₙ = 0): c_min = β(1 − c₀βh)/(α − e).
fn c_toi_thieu_ag(p: ThamSo) -> Float {
  let c0 = { p.gamma +. p.khai_thac } /. p.delta
  p.beta *. { 1.0 -. c0 *. p.beta *. p.h } /. { p.alpha -. p.khai_thac }
}

fn bao_cao(moi: Loai, san: Loai, tc: TuyChon) -> String {
  let kb = tc.kb
  let p = kb.tham_so
  let kq = quan_the.mo_phong(p, kb.x0, kb.y0, kb.nam, 0.01, 600)
  let xs = list.map(kq.diem, fn(d) { d.x })
  let ys = list.map(kq.diem, fn(d) { d.y })
  let tk_x = quan_the.thong_ke(xs)
  let tk_y = quan_the.thong_ke(ys)

  let tieu_de = [
    "🐇🦊 LOTKA–VOLTERRA: "
      <> moi.ten
      <> " (con mồi) ← "
      <> san.ten
      <> " (kẻ săn)",
    "α="
      <> so_gon(p.alpha)
      <> "  β="
      <> so_gon(p.beta)
      <> "  δ="
      <> so_gon(p.delta)
      <> "  γ="
      <> so_gon(p.gamma)
      <> case p.k {
      Some(k) -> "  K=" <> so_2(k)
      None -> "  K=∞ (cổ điển)"
    }
      <> "  khai thác="
      <> so_gon(p.khai_thac)
      <> "  h="
      <> so_gon(p.h)
      <> case p.x_n >. 0.0 {
      True -> "  xₙ=" <> so_gon(p.x_n)
      False -> ""
    }
      <> case p.c >. 0.0 {
      True -> "  c=" <> so_gon(p.c)
      False -> ""
    }
      <> " · "
      <> int.to_string(float.round(kb.nam))
      <> " năm, RK4 dt=0.01",
    case quan_the.loai_phan_ung(p) {
      quan_the.LoaiIII ->
        "Phản ứng chức năng: HOLLING LOẠI III (chữ S). Mồi hiếm thì kẻ săn khó tìm, đạt nửa hiệu quả khi có "
        <> so_2(p.x_n)
        <> " con mồi"
        <> case p.h >. 0.0 {
          True -> ", ăn tối đa 1/h = " <> so_2(1.0 /. p.h) <> " con mồi/năm"
          False -> ", không có thời gian xử lý nên không bão hòa"
        }
      quan_the.LoaiII ->
        "Phản ứng chức năng: HOLLING LOẠI II. Mỗi kẻ săn ăn tối đa 1/h = "
        <> so_2(1.0 /. p.h)
        <> " con mồi/năm (mô hình Rosenzweig–MacArthur)"
      quan_the.LoaiI ->
        "Phản ứng chức năng: Holling loại I, ăn tỷ lệ thuận với lượng mồi, không bao giờ no (h=0)"
    },
    ..case p.ty_le, p.c >. 0.0 {
      True, _ -> [
        "  + ARDITI–GINZBURG (c="
          <> so_gon(p.c)
          <> "): f = β·s·x / (c·y + β·h·s·x) = g(x/y). Lượng ăn chỉ phụ thuộc TỈ LỆ mồi trên kẻ săn",
        "",
      ]
      False, True -> [
        "  + BEDDINGTON–DeANGELIS (c="
          <> so_gon(p.c)
          <> "): f = β·s·x / (1 + β·h·s·x + c·y). Kẻ săn đông thì cản trở nhau, mỗi con ăn ít hơn",
        "",
      ]
      False, False -> [""]
    }
  ]

  let thong_ke_dong = fn(ten, tk: quan_the.ThongKe) {
    "  "
    <> string.pad_end(ten, 22, " ")
    <> "nhỏ nhất "
    <> string.pad_start(so_2(tk.nho_nhat), 8, " ")
    <> " · lớn nhất "
    <> string.pad_start(so_2(tk.lon_nhat), 8, " ")
    <> " · trung bình "
    <> string.pad_start(so_2(tk.trung_binh), 8, " ")
    <> " · cuối "
    <> string.pad_start(so_2(tk.cuoi), 8, " ")
  }

  let can_bang = case quan_the.can_bang(p) {
    Ok(#(x, y)) ->
      "  ⚖ Điểm cân bằng: "
      <> so_2(x)
      <> " "
      <> moi.ten
      <> ", "
      <> so_2(y)
      <> " "
      <> san.ten
    Error(Nil) ->
      case p.ty_le, p.c >. 0.0, p.k {
        True, _, None ->
          "  ⚖ Arditi–Ginzburg không có K thì không có cân bằng hữu hạn: mô hình không có thang đo riêng nên quần thể không bị chặn và có thể tăng theo hàm mũ. Thử thêm k=300."
        True, _, Some(_) ->
          "  ⚖ Không có cân bằng dương: c = "
          <> so_gon(p.c)
          <> " nhỏ hơn ngưỡng c_min = "
          <> so_2(c_toi_thieu_ag(p))
          <> ". Kẻ săn quá hiệu quả, ăn cạn con mồi rồi chết đói theo: TUYỆT CHỦNG TẤT ĐỊNH của cả hai loài."
        False, True, None ->
          "  ⚖ Không có điểm cân bằng dương: kẻ săn cản trở nhau quá mạnh nên không kìm nổi con mồi, mà không có sức chứa K thì con mồi tăng vô hạn. Thử thêm k=300."
        _, _, _ ->
          "  ⚖ Không có điểm cân bằng dương: kẻ săn không thể tồn tại lâu dài với các tham số này."
      }
  }

  let chu_ky = case quan_the.chu_ky_do_duoc(kq.diem), p.k, p.khai_thac {
    Ok(t), None, 0.0 if p.h == 0.0 && p.x_n == 0.0 && p.c == 0.0 ->
      "  🔁 Chu kỳ dao động: ~"
      <> so_2(t)
      <> " năm (lý thuyết, khi dao động nhỏ: 2π/√(αγ) = "
      <> so_2(quan_the.chu_ky_ly_thuyet(p))
      <> ")"
    Ok(t), _, _ -> "  🔁 Chu kỳ dao động: ~" <> so_2(t) <> " năm"
    Error(Nil), _, _ ->
      "  🔁 Không thấy dao động tuần hoàn (quần thể hội tụ hoặc biến mất)."
  }

  let on_dinh = case quan_the.on_dinh(p) {
    quan_the.TrungTinh ->
      "  🎯 Cân bằng ổn định TRUNG TÍNH: quỹ đạo khép kín, biên độ phụ thuộc điểm xuất phát."
    quan_the.HoiTu ->
      "  🎯 Cân bằng ỔN ĐỊNH: dao động tắt dần, hai quần thể hội tụ về điểm cân bằng."
    quan_the.KhongOnDinh ->
      case p.k {
        Some(_) ->
          "  🎯 Cân bằng KHÔNG ỔN ĐỊNH: "
          <> case quan_the.dinh_buou(p) {
            Ok(b) -> "x* nằm bên trái đỉnh bướu (x_bướu = " <> so_2(b) <> ")"
            Error(Nil) ->
              case p.c >. 0.0 {
                True -> "vết ma trận Jacobi > 0 tại (x*, y*)"
                False -> "J₁₁ > 0 tại x*"
              }
          }
          <> case kq.moi_mat, kq.san_mat {
            None, None ->
              ", nên hệ rơi vào CHU KỲ GIỚI HẠN, tức dao động tự duy trì."
            _, _ ->
              ". Dao động mạnh tới mức quần thể tụt xuống dưới 1 cá thể và SỤP ĐỔ trước khi kịp ổn định trên chu kỳ giới hạn."
          }
        None ->
          "  🎯 Cân bằng KHÔNG ỔN ĐỊNH: không có sức chứa K kìm con mồi, nên dao động ngày càng lớn."
      }
    quan_the.KhongCanBang -> "  🎯 Không có điểm cân bằng để xét ổn định."
  }
  let k_toi_han = case quan_the.k_toi_han(p), quan_the.loai_phan_ung(p) {
    Ok(k), _ -> [
      "  📐 Sức chứa tới hạn K_c = "
      <> so_2(k)
      <> ": K < K_c thì ổn định, K > K_c thì dao động (rẽ nhánh Hopf).",
    ]
    Error(Nil), loai ->
      case
        result.is_ok(quan_the.can_bang(p)),
        quan_the.on_dinh(ThamSo(..p, k: Some(1.0e6))),
        p.c >. 0.0,
        loai
      {
        True, _, True, _ if p.ty_le -> [
          "  📐 Không có K tới hạn: với Arditi–Ginzburg, đổi biến x = K·X, y = K·Y thì K biến mất khỏi phương trình. Ổn định KHÔNG phụ thuộc K: không có nghịch lý làm giàu.",
        ]
        True, quan_the.HoiTu, True, _ -> [
          "  📐 Không có K tới hạn: sự cản trở giữa kẻ săn giữ hệ ổn định với MỌI sức chứa K.",
        ]
        True, quan_the.HoiTu, False, quan_the.LoaiIII -> [
          "  📐 Không có K tới hạn: phản ứng chữ S giữ hệ ổn định với MỌI sức chứa K.",
        ]
        _, _, _, _ -> []
      }
  }
  let can_tro = case p.c >. 0.0, quan_the.can_bang(p) {
    True, Ok(#(x, y)) if p.ty_le -> {
      let assert Some(k) = p.k
      [
        "  📏 x*/K = "
          <> so_2(x /. k)
          <> " và y*/x* = "
          <> so_2(y /. x)
          <> ": KHÔNG đổi theo K. Thêm thức ăn cho con mồi thì cả hai loài tăng cùng tỉ lệ.",
        "  🍽 Mỗi kẻ săn ăn "
          <> so_2(quan_the.luong_an_bd(p, x, y))
          <> " con mồi/năm, chỉ phụ thuộc x/y = "
          <> so_2(x /. y)
          <> " con mồi mỗi kẻ săn.",
      ]
    }
    True, Ok(#(x, y)) -> {
      let giam = 1.0 -. quan_the.phan_ung_bd(p, x, y) /. quan_the.phan_ung(p, x)
      [
        "  🤼 Tại cân bằng có "
        <> so_2(y)
        <> " kẻ săn cùng tranh mồi: mỗi con ăn ít hơn "
        <> so_2(giam *. 100.0)
        <> "% so với khi săn một mình.",
      ]
    }
    _, _ -> []
  }
  // Với c > 0, ổn định còn phụ thuộc y*, nên η không còn là tiêu chí đủ.
  let dan_hoi = case
    quan_the.loai_phan_ung(p),
    quan_the.can_bang(ThamSo(..p, k: None)),
    p.c >. 0.0
  {
    quan_the.LoaiI, _, _ | _, Error(Nil), _ | _, _, True -> []
    _, Ok(#(x, _)), False -> {
      let eta = quan_the.do_dan_hoi(p, x)
      [
        "  📊 Độ đàn hồi của phản ứng tại x*: η = "
        <> so_2(eta)
        <> case eta >. 1.0 {
          True ->
            " > 1: kẻ săn đang ở đoạn TĂNG TỐC của chữ S, ăn tỉ lệ nhiều hơn khi mồi đông, nên kìm mồi lại (ổn định hóa)."
          False ->
            " < 1: kẻ săn đang ở đoạn BÃO HÒA, mồi càng đông thì tỉ lệ bị ăn càng giảm (xu hướng gây bất ổn khi K lớn)."
        },
      ]
    }
  }

  let tuyet_chung =
    [
      option.map(kq.moi_mat, fn(t) { #(moi.ten, t) }),
      option.map(kq.san_mat, fn(t) { #(san.ten, t) }),
    ]
    |> option.values()
    |> list.map(fn(c) {
      "  ☠ "
      <> c.0
      <> " giảm dưới 1 cá thể ở năm thứ "
      <> so_2(c.1)
      <> ": TUYỆT CHỦNG CỤC BỘ."
    })

  let nhan_xet = nhan_xet(p, kq, moi, san)

  list.flatten([
    tieu_de,
    ve_thoi_gian(kq.diem, kb.nam),
    [
      "",
      thong_ke_dong("C " <> moi.ten, tk_x),
      thong_ke_dong("S " <> san.ten, tk_y),
      can_bang,
      on_dinh,
      ..list.flatten([dan_hoi, can_tro, k_toi_han, [chu_ky]])
    ],
    tuyet_chung,
    case quan_the.loai_phan_ung(p), p.c >. 0.0 {
      quan_the.LoaiI, False -> []
      quan_the.LoaiI, True | quan_the.LoaiII, _ -> [
        "",
        ..ve_phan_ung(p, tk_x.lon_nhat)
      ]
      // Chữ S chỉ lộ rõ khi trục ngang đủ rộng để thấy cả đoạn bão hòa.
      quan_the.LoaiIII, _ -> {
        let bao_hoa = case p.h >. 0.0 {
          True -> 2.0 /. { p.beta *. p.h }
          False -> 0.0
        }
        let max_x =
          tk_x.lon_nhat |> float.max(bao_hoa) |> float.max(5.0 *. p.x_n)
        ["", ..ve_phan_ung(p, max_x)]
      }
    },
    case tc.pha {
      True -> ["", ..ve_pha(kq.diem)]
      False -> []
    },
    ["", ..nhan_xet],
    [
      "",
      "⚠ Tham số chỉ để minh họa, không đo ngoài thực địa. Lotka–Volterra là mô hình đơn giản nhất: bỏ qua tuổi, mùa, các loài khác và tính ngẫu nhiên.",
    ],
  ])
  |> string.join("\n")
}

fn nhan_xet(
  p: ThamSo,
  kq: quan_the.KetQua,
  moi: Loai,
  san: Loai,
) -> List(String) {
  let co_ban = [
    "💡 Đỉnh của "
    <> san.ten
    <> " luôn đến SAU đỉnh của "
    <> moi.ten
    <> ": thức ăn nhiều thì kẻ săn sinh sôi, kẻ săn nhiều thì con mồi giảm, rồi kẻ săn đói và giảm theo.",
  ]
  let trung_binh = case p.k, p.khai_thac, kq.moi_mat, kq.san_mat {
    None, 0.0, None, None if p.h == 0.0 && p.x_n == 0.0 && p.c == 0.0 -> [
      "💡 Định lý về trung bình: trong mô hình cổ điển, trung bình theo thời gian của mỗi quần thể (qua trọn chu kỳ) đúng bằng điểm cân bằng, dù quần thể không bao giờ dừng ở đó.",
    ]
    _, _, _, _ -> []
  }
  let k = case p.k, quan_the.on_dinh(p) {
    Some(_), quan_the.HoiTu -> [
      "💡 Với sức chứa K, dao động tắt dần và hai quần thể hội tụ về điểm cân bằng: môi trường giới hạn làm hệ ổn định hơn.",
    ]
    Some(_), quan_the.KhongOnDinh -> [
      "💡 NGHỊCH LÝ LÀM GIÀU (Rosenzweig, 1971): tăng sức chứa K, tức là cho con mồi NHIỀU thức ăn hơn, lại làm hệ MẤT ổn định. Dao động biên độ lớn kéo quần thể xuống rất thấp ở đáy chu kỳ, dễ dẫn tới tuyệt chủng. Thử giảm k= xuống dưới K_c để so sánh.",
    ]
    _, _ -> []
  }
  let holling = case quan_the.loai_phan_ung(p) {
    quan_the.LoaiII -> [
      "💡 Kẻ săn 'no' khi mồi nhiều: lượng ăn bị giới hạn bởi thời gian xử lý mỗi con mồi. Vì vậy kẻ săn không kìm được con mồi khi mồi bùng nổ, và hệ dễ dao động hơn Holling loại I.",
    ]
    quan_the.LoaiIII -> [
      "💡 Holling loại III: khi mồi hiếm, kẻ săn khó tìm (mồi trốn vào nơi trú ẩn, kẻ săn chưa 'học' cách săn hoặc chuyển sang mồi khác). Áp lực săn giảm mạnh ở mật độ thấp nên con mồi có 'vùng an toàn', khó bị săn tới tuyệt chủng. Đó là lý do loại III làm hệ ổn định hơn loại II.",
    ]
    quan_the.LoaiI -> []
  }
  let bd = case p.ty_le, p.c >. 0.0 {
    True, _ -> [
      "💡 Arditi–Ginzburg (1989): kẻ săn không 'đếm' con mồi mà chia nhau con mồi. Lượng ăn chỉ phụ thuộc TỈ LỆ x/y, như khi kẻ săn phải tìm kiếm và cạnh tranh trên cùng một vùng. Hợp với kẻ săn sống theo đàn, ký sinh, hay hệ sinh thái ở thang thời gian dài.",
      "   Hệ quả: (1) không có nghịch lý làm giàu, K chỉ phóng to cả hệ. (2) Kẻ săn quá hiệu quả (c < c_min = "
        <> so_2(c_toi_thieu_ag(p))
        <> ") có thể xóa sổ CẢ HAI loài, điều mô hình chỉ phụ thuộc mồi không làm được.",
      "   Tranh luận lớn trong sinh thái học thập niên 1990: tự nhiên giống phụ thuộc mồi (Holling) hay phụ thuộc tỉ lệ (AG)? Beddington–DeAngelis nằm giữa hai cực. So sánh: bỏ 'ag' khỏi lệnh này.",
    ]
    False, True -> [
      "💡 Beddington–DeAngelis: kẻ săn càng đông càng cản trở nhau (tranh mồi, giữ lãnh thổ, xua đuổi), nên chúng TỰ GIỚI HẠN số lượng trước khi ăn cạn con mồi. Đây là một cơ chế ổn định quan trọng: K tới hạn tăng lên hoặc biến mất hẳn.",
      "   Khác loại I–III: điểm cân bằng x* giờ phụ thuộc cả K. Thêm thức ăn cho con mồi thì CẢ HAI loài đều tăng.",
    ]
    False, False -> []
  }
  let khai_thac = case p.khai_thac >. 0.0, kq.san_mat, quan_the.can_bang(p) {
    True, Some(_), Error(Nil) -> [
      "💡 Khai thác vượt sức chịu của kẻ săn (không còn điểm cân bằng dương), nên kẻ săn bị xóa sổ. Đây là cơ chế khiến nhiều loài săn mồi lớn như hổ biến mất khỏi Việt Nam."
      <> case kq.moi_mat {
        Some(_) ->
          " Ở đây e ≥ α, nên ngay cả con mồi cũng chết nhanh hơn tốc độ sinh sản: cả hệ sụp đổ."
        None -> ""
      },
    ]
    True, Some(_), Ok(_) -> [
      "💡 Về lý thuyết vẫn còn điểm cân bằng, nhưng khai thác làm điểm đó thấp xuống. Biên độ dao động lớn kéo quần thể kẻ săn xuống dưới 1 cá thể và nó không hồi phục được. Quần thể nhỏ rất dễ bị xóa sổ, dù 'trung bình' trông vẫn ổn.",
    ]
    True, None, _ -> [
      "💡 NGUYÊN LÝ VOLTERRA: khai thác đều cả hai loài làm con mồi TĂNG (x* = (γ+e)/δ) còn kẻ săn GIẢM (y* = (α−e)/β). Volterra dùng ý này để giải thích vì sao tỷ lệ cá săn mồi ở Địa Trung Hải tăng khi nghề cá ngừng trong Thế chiến I.",
    ]
    False, _, _ -> []
  }
  list.flatten([co_ban, trung_binh, holling, bd, k, khai_thac])
}

// ── Biểu đồ ASCII ────────────────────────────────────────────────────

const rong = 72

const cao = 16

/// Biểu đồ theo thời gian: C = con mồi, S = kẻ săn, # = trùng nhau.
fn ve_thoi_gian(diem: List(Diem), nam: Float) -> List(String) {
  let cot = lay_mau(diem, rong)
  let max_x = list.fold(cot, 1.0, fn(m, d) { float.max(m, d.x) })
  let max_y = list.fold(cot, 1.0, fn(m, d) { float.max(m, d.y) })
  // Kẻ săn thường ít hơn con mồi nhiều lần. Nếu chênh quá 4 lần thì vẽ kẻ
  // săn theo thang riêng, để vẫn thấy được dao động của nó.
  let thang_rieng = max_y *. 4.0 <. max_x
  let max_chung = float.max(max_x, max_y)
  let thang_x = max_chung
  let thang_y = case thang_rieng {
    True -> max_y
    False -> max_chung
  }
  let hang = fn(v: Float, thang: Float) {
    float.round(v /. thang *. int.to_float(cao - 1))
  }
  let dong =
    day(cao - 1, 0)
    |> list.map(fn(r) {
      let nhan = case r == cao - 1, r == 0 {
        True, _ -> string.pad_start(int.to_string(float.round(thang_x)), 6, " ")
        _, True -> string.pad_start("0", 6, " ")
        _, _ -> "      "
      }
      let ky_tu =
        cot
        |> list.map(fn(d) {
          case hang(d.x, thang_x) == r, hang(d.y, thang_y) == r {
            True, True -> "#"
            True, False -> "C"
            False, True -> "S"
            False, False -> " "
          }
        })
        |> string.concat()
      nhan <> " │" <> ky_tu
    })
  let truc = "       └" <> string.repeat("─", rong)
  let nhan_truc =
    "        0"
    <> string.repeat(" ", rong - 12)
    <> int.to_string(float.round(nam))
    <> " năm"
  let chu_thich = case thang_rieng {
    True -> [
      "        C = con mồi (thang trái) · S = kẻ săn, vẽ theo thang riêng: đỉnh khung = "
      <> so_2(max_y),
    ]
    False -> ["        C = con mồi · S = kẻ săn · # = trùng nhau"]
  }
  list.flatten([dong, [truc, nhan_truc], chu_thich])
}

// ── Quét sức chứa K: biểu đồ rẽ nhánh ──────────────────────────────

pub type MucQuet {
  MucQuet(k: Float, nho: Float, lon: Float, sup_do: Bool, on_dinh: Bool)
}

/// Với mỗi K, mô phỏng 300 năm, bỏ nửa đầu (giai đoạn chuyển tiếp) rồi ghi
/// khoảng dao động [nhỏ nhất, lớn nhất] của con mồi ở nửa sau.
pub fn quet(
  p: ThamSo,
  x0: Float,
  y0: Float,
  cac_k: List(Float),
) -> List(MucQuet) {
  list.map(cac_k, fn(k) {
    let pk = ThamSo(..p, k: Some(k))
    let kq = quan_the.mo_phong(pk, x0, y0, 300.0, 0.01, 600)
    let nua_sau = list.drop(kq.diem, list.length(kq.diem) / 2)
    let tk = quan_the.thong_ke(list.map(nua_sau, fn(d) { d.x }))
    MucQuet(
      k:,
      nho: tk.nho_nhat,
      lon: tk.lon_nhat,
      sup_do: option.is_some(kq.moi_mat) || option.is_some(kq.san_mat),
      on_dinh: quan_the.on_dinh(pk) == quan_the.HoiTu,
    )
  })
}

fn ten_loai(p: ThamSo) -> String {
  case p.ty_le, p.c >. 0.0 {
    True, _ ->
      ten_loai(ThamSo(..p, c: 0.0, ty_le: False))
      <> " + Arditi–Ginzburg c="
      <> so_gon(p.c)
    False, True ->
      ten_loai(ThamSo(..p, c: 0.0))
      <> " + Beddington–DeAngelis c="
      <> so_gon(p.c)
    False, False -> ten_loai_mot(p)
  }
}

fn ten_loai_mot(p: ThamSo) -> String {
  case quan_the.loai_phan_ung(p) {
    quan_the.LoaiI -> "Holling I"
    quan_the.LoaiII -> "Holling II, h=" <> so_gon(p.h)
    quan_the.LoaiIII ->
      "Holling III, h=" <> so_gon(p.h) <> ", xₙ=" <> so_gon(p.x_n)
  }
}

/// Khoảng K cần quét: quanh K_c nếu có. Với loại III hoặc
/// Beddington–DeAngelis không có K_c thì dùng K_c của chính kẻ săn đó nếu
/// là loại II thuần (xₙ = 0, c = 0), để so sánh.
fn moc_quet(p: ThamSo) -> Result(#(Float, Bool), Nil) {
  case
    quan_the.k_toi_han(p),
    quan_the.loai_phan_ung(p) == quan_the.LoaiIII || p.c >. 0.0
  {
    Ok(kc), _ -> Ok(#(kc, True))
    Error(Nil), True ->
      case quan_the.k_toi_han(ThamSo(..p, x_n: 0.0, c: 0.0, ty_le: False)) {
        Ok(kc) -> Ok(#(kc, False))
        Error(Nil) ->
          case quan_the.can_bang(ThamSo(..p, k: None)) {
            Ok(#(x, _)) -> Ok(#(x *. 4.0, False))
            Error(Nil) -> Error(Nil)
          }
      }
    Error(Nil), False -> Error(Nil)
  }
}

fn quet_k(moi: Loai, san: Loai, kb: KichBan) -> String {
  let p = kb.tham_so
  case moc_quet(p) {
    Error(Nil) ->
      "❌ quet-k cần Holling loại II (h > 0), III (xn > 0) hoặc phụ thuộc kẻ săn (c > 0, ag) và một điểm cân bằng hợp lệ. Thử thêm h=0.2."
    Ok(#(kc, co_kc)) -> {
      let cac_k =
        day(0, 15)
        |> list.map(fn(i) {
          let buoc = case co_kc {
            True -> 0.1
            False -> 0.25
          }
          kc *. { 0.5 +. int.to_float(i) *. buoc }
        })
      let muc = quet(p, kb.x0, kb.y0, cac_k)
      // Với Beddington–DeAngelis, x* đổi theo K: lấy x* tại K = K_c.
      let p_moc = case p.c >. 0.0 {
        True -> ThamSo(..p, k: Some(kc))
        False -> p
      }
      let x_sao = case quan_the.can_bang(p_moc) {
        Ok(#(x, _)) -> x
        Error(Nil) -> 0.0
      }
      let max = list.fold(muc, x_sao *. 2.0, fn(m, x) { float.max(m, x.lon) })
      let w = 50
      let cot = fn(v: Float) {
        int.clamp(float.round(v /. max *. int.to_float(w - 1)), 0, w - 1)
      }
      let dong =
        list.map(muc, fn(m) {
          let a = cot(m.nho)
          let b = cot(m.lon)
          let thanh =
            day(0, w - 1)
            |> list.map(fn(c) {
              case m.sup_do, c >= a && c <= b, c == cot(x_sao) {
                True, _, _ -> "×"
                False, True, _ ->
                  case a == b {
                    True -> "●"
                    False -> "█"
                  }
                False, False, True -> "┊"
                False, False, False -> " "
              }
            })
            |> string.concat()
          let nhan = case m.sup_do, m.on_dinh {
            True, _ -> "☠ sụp đổ"
            False, True -> "ổn định"
            False, False -> "chu kỳ " <> so_2(m.nho) <> "–" <> so_2(m.lon)
          }
          string.pad_start(so_2(m.k), 8, " ")
          <> case m.k <. kc || !co_kc {
            True -> " │"
            False -> " ┃"
          }
          <> thanh
          <> "│ "
          <> nhan
        })
      list.flatten([
        [
          "📈 BIỂU ĐỒ RẼ NHÁNH: "
            <> moi.ten
            <> " theo sức chứa K ("
            <> san.ten
            <> " là kẻ săn, "
            <> ten_loai(p)
            <> ")",
          "   Mỗi hàng là một giá trị K. Thanh █ là khoảng dao động của "
            <> moi.ten
            <> " sau 150 năm chuyển tiếp.",
          "   ● = hội tụ về một điểm · ┊ = x* = "
            <> so_2(x_sao)
            <> case p.c >. 0.0 {
            True -> " (tại K = " <> so_2(kc) <> ")"
            False -> ""
          }
            <> " · × = quần thể sụp đổ",
          "",
          "       K  0" <> string.repeat(" ", w - 2) <> so_2(max),
        ],
        dong,
        case co_kc {
          False -> [
            "",
            case p.ty_le, quan_the.on_dinh(ThamSo(..p, k: Some(kc))) {
              True, quan_the.KhongOnDinh ->
                "📐 Không có K tới hạn: với Arditi–Ginzburg, cân bằng KHÔNG ỔN ĐỊNH ở mọi K, vì ổn định chỉ phụ thuộc c chứ không phụ thuộc K. Quỹ đạo thường bị hút về gốc (0, 0): cả hai loài cùng tuyệt chủng. Thử tăng c."
              True, quan_the.TrungTinh ->
                "📐 Không có K tới hạn: c nằm đúng ở điểm rẽ nhánh Hopf (vết Jacobi = 0) với mọi K."
              _, _ ->
                "📐 Không có K tới hạn: hệ ổn định trên TOÀN BỘ khoảng K đã quét."
            },
            "   Khoảng K này lấy quanh K_c = "
              <> so_2(kc)
              <> " của cùng kẻ săn nếu dùng loại II thuần (xn=0 c=0)."
              <> case quan_the.on_dinh(ThamSo(..p, k: Some(kc))) {
              quan_the.HoiTu ->
                " Ở đó loại II đã dao động, còn ở đây hệ vẫn hội tụ."
              _ -> ""
            },
            ..case p.ty_le, p.c >. 0.0 {
              True, _ -> [
                "💡 ARDITI–GINZBURG KHÔNG CÓ NGHỊCH LÝ LÀM GIÀU: K chỉ phóng to cả hệ, x* và y* tăng tỉ lệ thuận với K, còn tính ổn định giữ nguyên.",
                "   Mỗi hàng có cùng hình dạng, chỉ khác thang. Ngoại lệ duy nhất là ngưỡng 1 cá thể: K nhỏ thì đáy chu kỳ dễ chạm ngưỡng nên dễ sụp đổ hơn. So sánh: bỏ 'ag' (Beddington–DeAngelis) hoặc c=0 (loại II).",
              ]
              False, True -> [
                "💡 SỰ CẢN TRỞ GIỮA KẺ SĂN XÓA NGHỊCH LÝ LÀM GIÀU: thêm thức ăn cho con mồi thì kẻ săn tăng, nhưng càng đông chúng càng tranh giành nhau, nên không thể ăn cạn con mồi. Dao động không tự khuếch đại.",
                "   Khác loại II: x* TĂNG theo K, vì kẻ săn không kìm con mồi chặt như trước. So sánh: thêm c=0 vào lệnh này.",
              ]
              False, False -> [
                "💡 HOLLING III XÓA NGHỊCH LÝ LÀM GIÀU: khi mồi hiếm, kẻ săn khó tìm nên áp lực săn giảm mạnh. Con mồi không thể bị đẩy xuống đáy chu kỳ, nên dao động không tự khuếch đại.",
                "   Đúng khi η = x·f′/f > 1 tại x*. So sánh: thêm xn=0 vào lệnh này.",
              ]
            }
          ]
          True -> [
            "",
            "📐 K_c = "
              <> so_2(kc)
              <> " (đường ┃ bắt đầu từ đây). Dưới K_c hệ hội tụ, trên K_c hệ dao động, và K càng lớn thì biên độ càng rộng, đáy chu kỳ càng sát 0.",
            "💡 NGHỊCH LÝ LÀM GIÀU: thêm thức ăn cho con mồi (tăng K) không làm hệ 'khỏe' hơn mà làm nó bất ổn và dễ sụp đổ. Bài học cho bảo tồn: bón phân, cho ăn bổ sung hay làm phú dưỡng hồ ao có thể gây mất cân bằng hệ sinh thái.",
            case p.c >. 0.0 {
              True ->
                "   Với Beddington–DeAngelis, x* TĂNG theo K (┊ là x* tại K = K_c), nên K_c lớn hơn loại II thuần. So sánh: thêm c=0."
              False ->
                "   Điểm cân bằng x* KHÔNG đổi theo K: thêm thức ăn cho con mồi rốt cuộc chỉ nuôi thêm kẻ săn (y* tăng)."
            },
          ]
        },
      ])
      |> string.join("\n")
    }
  }
}

/// Đồ thị phản ứng chức năng: lượng mồi một kẻ săn ăn được theo lượng mồi
/// có sẵn. Loại I là đường thẳng, loại II cong rồi bão hòa ở 1/h.
fn ve_phan_ung(p: ThamSo, max_x: Float) -> List(String) {
  let w = 48
  let h = 10
  let loai_1 = ThamSo(..p, h: 0.0, x_n: 0.0, c: 0.0, ty_le: False)
  // ● luôn là phản ứng chỉ phụ thuộc mồi (một kẻ săn đơn độc theo Holling).
  let p_moi = ThamSo(..p, c: 0.0, ty_le: False)
  // Với Beddington–DeAngelis: đường thứ hai là lượng ăn khi có y* kẻ săn.
  let y_sao = case p.c >. 0.0, quan_the.can_bang(p) {
    True, Ok(#(_, y)) -> Ok(y)
    _, _ -> Error(Nil)
  }
  let co_tran = p.h >. 0.0
  let tran = case co_tran {
    True -> 1.0 /. p.h
    False -> -1.0
  }
  let max_y = case co_tran {
    True -> float.max(quan_the.luong_an(p_moi, max_x) *. 1.25, tran *. 1.05)
    False -> quan_the.luong_an(p_moi, max_x) *. 1.25
  }

  let hang = fn(v: Float) { float.round(v /. max_y *. int.to_float(h - 1)) }
  let hang_tran = hang(tran)
  let tren_duong_bd = fn(x, r) {
    case y_sao {
      Ok(y) -> hang(quan_the.luong_an_bd(p, x, y)) == r
      Error(Nil) -> False
    }
  }
  let dong =
    day(h - 1, 0)
    |> list.map(fn(r) {
      "  │"
      <> {
        day(0, w - 1)
        |> list.map(fn(c) {
          let x = int.to_float(c) /. int.to_float(w - 1) *. max_x
          case
            hang(quan_the.luong_an(p_moi, x)) == r,
            tren_duong_bd(x, r),
            hang(quan_the.luong_an(loai_1, x)) == r,
            co_tran && r == hang_tran
          {
            True, _, _, _ -> "●"
            False, True, _, _ -> "○"
            False, False, True, _ -> "·"
            False, False, False, True -> "┄"
            False, False, False, False -> " "
          }
        })
        |> string.concat()
      }
    })
  [
    "  Phản ứng chức năng: ● "
      <> case quan_the.loai_phan_ung(p) {
      quan_the.LoaiIII -> "loại III (chữ S)"
      quan_the.LoaiII -> "loại II (bão hòa)"
      quan_the.LoaiI -> "một kẻ săn"
    }
      <> case y_sao {
      Ok(y) ->
        case p.ty_le {
          True -> " · ○ Arditi–Ginzburg khi có y* = " <> so_2(y) <> " kẻ săn"
          False -> " · ○ khi có y* = " <> so_2(y) <> " kẻ săn tranh nhau"
        }
      Error(Nil) -> ""
    }
      <> " · loại I (thẳng)"
      <> case co_tran {
      True -> " ┄ mức trần 1/h = " <> so_2(tran)
      False -> ""
    },
    "  ↑ con mồi bị ăn / kẻ săn / năm",
    ..list.append(dong, [
      "  └"
      <> string.repeat("─", w)
      <> "→ lượng con mồi (0 → "
      <> so_2(max_x)
      <> ")",
    ])
  ]
}

/// Biểu đồ pha: trục ngang = con mồi, trục dọc = kẻ săn. Mô hình cổ điển
/// cho một vòng khép kín; có K thì thành đường xoắn ốc vào trong.
fn ve_pha(diem: List(Diem)) -> List(String) {
  let w = 48
  let h = 14
  let xs = list.map(diem, fn(d) { d.x })
  let ys = list.map(diem, fn(d) { d.y })
  let tk_x = quan_the.thong_ke(xs)
  let tk_y = quan_the.thong_ke(ys)
  // Co giãn theo [nhỏ nhất, lớn nhất] để quỹ đạo phủ kín khung.
  let chieu = fn(v: Float, tk: quan_the.ThongKe, n: Int) {
    let khoang = float.max(tk.lon_nhat -. tk.nho_nhat, 1.0e-9)
    float.round({ v -. tk.nho_nhat } /. khoang *. int.to_float(n - 1))
  }
  let o = list.map(diem, fn(d) { #(chieu(d.x, tk_x, w), chieu(d.y, tk_y, h)) })
  let dau = case o {
    [d, ..] -> d
    [] -> #(-1, -1)
  }
  let dong =
    day(h - 1, 0)
    |> list.map(fn(r) {
      "  │"
      <> {
        day(0, w - 1)
        |> list.map(fn(c) {
          case #(c, r) == dau, list.contains(o, #(c, r)) {
            True, _ -> "●"
            False, True -> "·"
            False, False -> " "
          }
        })
        |> string.concat()
      }
    })
  [
    "  Biểu đồ pha (● = điểm xuất phát)",
    "  ↑ kẻ săn (" <> so_2(tk_y.nho_nhat) <> " → " <> so_2(tk_y.lon_nhat) <> ")",
    ..list.append(dong, [
      "  └"
      <> string.repeat("─", w)
      <> "→ con mồi ("
      <> so_2(tk_x.nho_nhat)
      <> " → "
      <> so_2(tk_x.lon_nhat)
      <> ")",
    ])
  ]
}

/// Chọn đúng `n` điểm cách đều từ danh sách.
fn lay_mau(diem: List(Diem), n: Int) -> List(Diem) {
  let tong = list.length(diem)
  case tong <= n {
    True -> diem
    False -> {
      let mang = list.index_map(diem, fn(d, i) { #(i, d) })
      day(0, n - 1)
      |> list.filter_map(fn(j) {
        let idx = j * { tong - 1 } / { n - 1 }
        list.key_find(mang, idx)
      })
    }
  }
}

/// Dãy số nguyên từ `tu` tới `den`, tính cả hai đầu (tăng hoặc giảm).
fn day(tu: Int, den: Int) -> List(Int) {
  let buoc = case tu <= den {
    True -> 1
    False -> -1
  }
  int.range(from: tu, to: den + buoc, with: [], run: list.prepend)
  |> list.reverse()
}

/// Tham số nhỏ như 0.004 vẫn hiện đủ chữ số có nghĩa.
fn so_gon(x: Float) -> String {
  so.viet(float.to_precision(x, 4))
}
