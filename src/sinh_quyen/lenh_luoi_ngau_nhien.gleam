//// `quan-the <mồi> <kẻ săn> luoi ngau-nhien`: lưới 2 chiều có nhiễu nhân
//// khẩu học. Câu hỏi: nhiễu phá vỡ sóng xoắn ốc, hay sinh ra chúng?

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/string
import sinh_quyen/bieu_do.{
  type Hinh, BanLuoi, BieuDo, Chuoi, Dam, Duong, Mo, Truc,
}
import sinh_quyen/gillespie_san_moi.{
  type KetCuc, CaHaiCon, MoiBungNo, MoiMatTruoc, SanMatTruoc,
}
import sinh_quyen/hien_thi
import sinh_quyen/luoi_2d.{type KhoiDau, DongBo, GaySong, MotDiem, NgauNhien} as l2
import sinh_quyen/luoi_ngau_nhien as lnn
import sinh_quyen/ngau_so
import sinh_quyen/quan_the.{type ThamSo}
import sinh_quyen/song_song

pub type CaiDat {
  CaiDat(
    ten_moi: String,
    ten_san: String,
    p: ThamSo,
    mac_dinh_kh: Bool,
    n: Int,
    di_cu: Float,
    khoi_dau: KhoiDau,
    nam: Float,
    quy_mo: Float,
    hat: Int,
    quet: Bool,
    svg: String,
  )
}

pub const n_mac_dinh = 40

pub const quy_mo_mac_dinh = 1.0

/// Bước tau-leap (năm). 0,05 cho kết quả thống kê tương tự, chậm gấp đôi.
pub const dt = 0.1

const luoi_quy_mo = [0.3, 1.0, 3.0, 10.0]

fn so(x: Float) -> String {
  bieu_do.so_gon(x)
}

fn so_nguyen(x: Float) -> String {
  bieu_do.so_gon(int.to_float(float.round(x)))
}

fn lam_tron(x: Float) -> Float {
  case x <. 10.0 {
    True -> int.to_float(float.round(x *. 10.0)) /. 10.0
    False -> int.to_float(float.round(x))
  }
}

fn tieu_de(s: String, mau: Bool) -> String {
  case mau {
    True -> "\u{1b}[1m" <> s <> "\u{1b}[0m"
    False -> s
  }
}

fn ten_khoi_dau(kd: KhoiDau) -> String {
  case kd {
    DongBo -> "mọi ô giống hệt nhau (đồng bộ)"
    GaySong -> "một mặt sóng bị cắt đứt"
    NgauNhien(_) -> "mỗi ô một pha ngẫu nhiên"
    MotDiem -> "mồi phủ kín, kẻ săn xâm nhập ở giữa"
  }
}

/// Một lần chạy: kết quả ngẫu nhiên và các số đo cần cho bảng.
type Lan {
  Lan(kq: lnn.KetQua, loi: List(#(Float, #(Int, Int))), dao_dong: Float)
}

/// max / min của trung bình vùng (mồi) ở nửa sau.
fn dao_dong(chuoi: List(l2.Diem)) -> Float {
  let nua = list.drop(chuoi, list.length(chuoi) / 2)
  let #(lo, hi) =
    list.fold(nua, #(1.0e300, 0.0), fn(a, d) {
      #(float.min(a.0, d.moi), float.max(a.1, d.moi))
    })
  case lo >. 0.0 {
    True -> hi /. lo
    False -> 1.0e9
  }
}

fn moc(c: CaiDat) -> List(Float) {
  [0.0, c.nam /. 3.0, c.nam *. 2.0 /. 3.0, c.nam]
}

fn chay_mot(c: CaiDat, om: Float, h: ngau_so.Hat) -> Result(Lan, Nil) {
  let ch = lnn.CauHinh(c.p, c.n, om, c.di_cu, c.di_cu, dt)
  case lnn.ban_dau(ch, c.khoi_dau) {
    Error(Nil) -> Error(Nil)
    Ok(l0) -> {
      let kq = lnn.chay(ch, l0, c.nam, c.nam /. 200.0, moc(c), h)
      let loi = list.map(kq.khung, fn(k) { #(k.0, lnn.loi_xoay(ch, k.1)) })
      Ok(Lan(kq, loi, dao_dong(kq.chuoi)))
    }
  }
}

pub fn bao_cao(c: CaiDat, mau: Bool) -> String {
  let h = ngau_so.tao(c.hat)
  let ct = l2.CauHinh(c.p, c.n, c.di_cu, c.di_cu, dt)
  case
    chay_mot(c, c.quy_mo, ngau_so.tach(h, 1000)),
    l2.ban_dau(ct, c.khoi_dau)
  {
    Ok(lan), Ok(l0) -> {
      let td = l2.chay(ct, l0, c.nam, c.nam /. 200.0, moc(c))
      bao_cao_kq(c, lan, td, h, mau)
    }
    _, _ ->
      "❌ Cặp này không có điểm cân bằng chung (kẻ săn không thể tồn tại), nên không có sóng."
  }
}

fn bao_cao_kq(
  c: CaiDat,
  lan: Lan,
  td: l2.KetQua,
  h: ngau_so.Hat,
  mau: Bool,
) -> String {
  let ch = lnn.CauHinh(c.p, c.n, c.quy_mo, c.di_cu, c.di_cu, dt)
  let tran = case c.p.k {
    Some(k) -> k *. 0.8
    None -> td.can_bang.0 *. 3.0
  }
  let anh =
    list.map(lan.kq.khung, fn(k) {
      #(
        "năm " <> so_nguyen(k.0),
        // Làm mịn 3 × 3 như khi đếm lõi xoáy: không thì nhiễu che mất sóng.
        list.map(l2.lam_min(lnn.mat_do(ch, k.1)), fn(hang) {
          list.map(hang, fn(o) { o.0 })
        }),
      )
    })
  let ban = fn(ds) {
    BanLuoi(
      tieu_de: c.ten_moi
        <> " trên lưới "
        <> int.to_string(c.n)
        <> " × "
        <> int.to_string(c.n)
        <> " ô, có nhiễu (Ω = "
        <> so(c.quy_mo)
        <> " mỗi ô)",
      ghi_chu: "Khởi đầu: "
        <> ten_khoi_dau(c.khoi_dau)
        <> " · di cư "
        <> so(c.di_cu)
        <> " · hạt "
        <> int.to_string(c.hat)
        <> " · trung bình 3 × 3 ô",
      khung: ds,
      tran: tran,
      mau: 0,
      ten: c.ten_moi,
    )
  }
  let loi_td =
    list.map(td.khung, fn(k) { #(k.0, l2.loi_xoay(k.1, td.can_bang)) })
  let dd_td = dao_dong(td.chuoi)
  let bd = hinh_chuoi(c, lan, td)
  let quet = case c.quet {
    True -> Ok(quet_quy_mo(c, h, dd_td))
    False -> Error(Nil)
  }
  let hinh: List(Hinh) =
    list.flatten([
      [bieu_do.Luoi(ban(anh)), Duong(bd)],
      case quet {
        Ok(#(b, _)) -> [Duong(b)]
        Error(Nil) -> []
      },
    ])
  let #(xs, ys) = td.can_bang
  list.flatten([
    [
      tieu_de(
        "🎲🌀 LƯỚI 2 CHIỀU NGẪU NHIÊN: " <> c.ten_moi <> " ← " <> c.ten_san,
        mau,
      ),
      "   "
        <> int.to_string(c.n)
        <> " × "
        <> int.to_string(c.n)
        <> " ô · Ω = "
        <> so(c.quy_mo)
        <> " mỗi ô (lúc cân bằng: "
        <> so(lam_tron(xs *. c.quy_mo))
        <> " mồi, "
        <> so(lam_tron(ys *. c.quy_mo))
        <> " kẻ săn một ô) · di cư "
        <> so(c.di_cu)
        <> " · "
        <> so_nguyen(c.nam)
        <> " năm",
      "   Mỗi ô: "
        <> case c.p.k {
        Some(k) -> "K = " <> so_nguyen(k)
        None -> "không có K"
      }
        <> ", h = "
        <> so(c.p.h)
        <> case c.mac_dinh_kh {
        True -> " (mặc định)"
        False -> ""
      }
        <> " · tau-leap, bước "
        <> so(dt)
        <> " năm · kết cục: "
        <> ket_cuc_chu(c, lan.kq.ket_cuc),
      "",
    ],
    bieu_do.luoi_terminal(
      ban(list.drop(anh, int.max(list.length(anh) - 2, 0))),
      36,
      mau,
    ),
    [
      "",
      tieu_de("🧭 LÕI XOÁY: CÓ NHIỄU SO VỚI KHÔNG NHIỄU (cùng khởi đầu)", mau),
      "   Năm     Có nhiễu   Tất định",
    ],
    list.map(list.zip(lan.loi, loi_td), fn(d) {
      let #(#(t, #(a, b)), #(_, #(a2, b2))) = d
      "   "
      <> string.pad_end(so_nguyen(t), 8, " ")
      <> string.pad_start(int.to_string(a + b), 8, " ")
      <> string.pad_start(int.to_string(a2 + b2), 11, " ")
    }),
    [""],
    bieu_do.ve_terminal(bd, 60, 10, mau),
    [
      "",
      tieu_de(
        "📏 CẢ VÙNG DAO ĐỘNG BAO NHIÊU (nửa sau, lớn nhất / nhỏ nhất)",
        mau,
      ),
      "   Có nhiễu:  trung bình vùng "
        <> c.ten_moi
        <> " "
        <> chu_dd(lan.dao_dong),
      "   Tất định:  trung bình vùng " <> c.ten_moi <> " " <> chu_dd(dd_td),
    ],
    case quet {
      Ok(#(b, dong)) ->
        list.flatten([
          ["", tieu_de("📈 NHIỄU BAO NHIÊU THÌ SAO? (quét Ω mỗi ô)", mau)],
          dong,
          [""],
          bieu_do.ve_terminal(b, 60, 10, mau),
        ])
      Error(Nil) -> [
        "",
        "   Thêm `quet` để thử Ω = 0,3 / 1 / 3 / 10 mỗi ô (khoảng một phút).",
      ]
    },
    giai_thich(c, lan, loi_td, dd_td),
    luu_svg(c, hinh),
  ])
  |> string.join("\n")
}

fn chu_dd(r: Float) -> String {
  case r >=. 1.0e8 {
    True -> "chạm 0"
    False -> "gấp " <> so(lam_tron(r)) <> " lần"
  }
}

fn ket_cuc_chu(c: CaiDat, kc: KetCuc) -> String {
  case kc {
    CaHaiCon -> "cả hai loài còn"
    MoiMatTruoc(t) -> c.ten_moi <> " mất khỏi mọi ô ở năm " <> so(lam_tron(t))
    SanMatTruoc(t) -> c.ten_san <> " mất khỏi mọi ô ở năm " <> so(lam_tron(t))
    MoiBungNo(t) -> c.ten_moi <> " bùng nổ ở năm " <> so(lam_tron(t))
  }
}

fn hinh_chuoi(c: CaiDat, lan: Lan, td: l2.KetQua) -> bieu_do.BieuDo {
  let lay = fn(ds: List(l2.Diem), chon: fn(l2.Diem) -> Float) {
    list.map(ds, fn(d) { #(d.nam, float.max(chon(d), 0.1)) })
  }
  let lon =
    list.fold(list.append(lan.kq.chuoi, td.chuoi), 1.0, fn(m, d) {
      float.max(m, float.max(d.moi_giua, d.moi))
    })
  let #(tu, den) = bieu_do.khoang_log(0.1, lon)
  BieuDo(
    tieu_de: "Trung bình cả vùng: có nhiễu so với không nhiễu",
    ghi_chu: c.ten_moi <> " · trục đứng thang log",
    x: Truc("năm", 0.0, c.nam, False),
    y: Truc("mật độ (thang log)", tu, den, True),
    chuoi: [
      Chuoi(
        "ô giữa, có nhiễu",
        0,
        Mo,
        False,
        lay(lan.kq.chuoi, fn(d) { d.moi_giua }),
      ),
      Chuoi("cả vùng, tất định", 1, Dam, False, lay(td.chuoi, fn(d) { d.moi })),
      Chuoi(
        "cả vùng, có nhiễu",
        0,
        Dam,
        False,
        lay(lan.kq.chuoi, fn(d) { d.moi }),
      ),
    ],
    moc: [],
  )
}

/// Quét Ω: lõi xoáy ở năm cuối và độ dao động của cả vùng.
fn quet_quy_mo(
  c: CaiDat,
  h: ngau_so.Hat,
  dd_td: Float,
) -> #(bieu_do.BieuDo, List(String)) {
  let kq =
    list.index_map(luoi_quy_mo, fn(om, i) { #(om, ngau_so.tach(h, 2000 + i)) })
    |> song_song.anh_xa(fn(d) { #(d.0, chay_mot(c, d.0, d.1)) })
  let dong = [
    "   Ω mỗi ô   Lõi xoáy cuối   Cả vùng dao động   Kết cục",
    ..list.map(kq, fn(d) {
      case d.1 {
        Ok(lan) -> {
          let loi = case list.last(lan.loi) {
            Ok(#(_, #(a, b))) -> int.to_string(a + b)
            Error(Nil) -> "—"
          }
          "   "
          <> string.pad_end(so(d.0), 10, " ")
          <> string.pad_end(loi, 16, " ")
          <> string.pad_end(chu_dd(lan.dao_dong), 19, " ")
          <> ket_cuc_chu(c, lan.kq.ket_cuc)
        }
        Error(Nil) -> "   " <> so(d.0) <> "   —"
      }
    })
  ]
  let diem =
    list.filter_map(kq, fn(d) {
      case d.1 {
        Ok(lan) if lan.dao_dong <. 1.0e8 -> Ok(#(d.0, lan.dao_dong))
        _ -> Error(Nil)
      }
    })
  let lon = list.fold(diem, dd_td, fn(m, d) { float.max(m, d.1) })
  let #(tu, den) = bieu_do.khoang_log(1.0, lon)
  let bd =
    BieuDo(
      tieu_de: "Nhiễu càng lớn (Ω càng nhỏ), cả vùng càng êm",
      ghi_chu: "Lớn nhất / nhỏ nhất của trung bình vùng ở nửa sau · "
        <> int.to_string(c.n)
        <> " × "
        <> int.to_string(c.n)
        <> " ô",
      x: Truc("Ω mỗi ô (thang log)", 0.3, 10.0, True),
      y: Truc("cả vùng dao động (lần, thang log)", tu, den, True),
      chuoi: [Chuoi("có nhiễu", 0, Dam, True, diem)],
      moc: [#(dd_td, "không nhiễu: gấp " <> so(lam_tron(dd_td)) <> " lần")],
    )
  #(bd, dong)
}

fn giai_thich(
  c: CaiDat,
  lan: Lan,
  loi_td: List(#(Float, #(Int, Int))),
  dd_td: Float,
) -> List(String) {
  let cuoi = fn(ds: List(#(Float, #(Int, Int)))) {
    case list.last(ds) {
      Ok(#(_, #(a, b))) -> a + b
      Error(Nil) -> 0
    }
  }
  let ln = cuoi(lan.loi)
  let lt = cuoi(loi_td)
  let o_day = case c.khoi_dau, ln > lt {
    DongBo, True -> [
      "   • Ở đây: không nhiễu thì "
        <> int.to_string(lt)
        <> " lõi mãi mãi; có nhiễu thì "
        <> int.to_string(ln)
        <> " lõi ở năm "
        <> so_nguyen(c.nam)
        <> ". Nhiễu SINH RA xoắn ốc,",
      "     và cả vùng êm hơn: dao động "
        <> chu_dd(lan.dao_dong)
        <> " so với "
        <> chu_dd(dd_td)
        <> ".",
    ]
    _, True -> [
      "   • Ở đây: không nhiễu giữ "
        <> int.to_string(lt)
        <> " lõi; có nhiễu thì thành "
        <> int.to_string(ln)
        <> " lõi ở năm "
        <> so_nguyen(c.nam)
        <> ". Nhiễu PHÁ VỠ cặp xoắn ốc",
      "     thành nhiều mảnh sóng nhỏ. Thử dau=dong: từ đồng bộ, nhiễu lại sinh ra xoắn ốc.",
    ]
    _, False -> [
      "   • Ở đây: nhiễu chưa đổi được hình ảnh ("
      <> int.to_string(ln)
      <> " lõi so với "
      <> int.to_string(lt)
      <> "). Thử Ω nhỏ hơn (quy-mo=) hoặc thêm `quet`.",
    ]
  }
  list.flatten([
    [
      "",
      tieu_de("💡 NHIỄU LÀM GÌ VỚI SÓNG", False),
      "   • Nhiễu làm vài ô lệch nhịp với ô bên cạnh; di cư kéo lệch đó thành mặt",
      "     sóng. Mặt sóng bị nhiễu cắt đứt thì hai đầu đứt cuộn thành cặp xoắn ốc.",
      "   • Vì thế nhiễu vừa PHÁ VỠ xoắn ốc lớn (cắt chúng thành nhiều mảnh nhỏ),",
      "     vừa SINH RA xoắn ốc từ một vùng đang dao động đồng bộ.",
      "   • Ω nhỏ (ít cá thể mỗi ô): nhiễu mạnh, sóng vụn và hỗn loạn, cả vùng gần",
      "     như phẳng. Ω lớn: nhiễu yếu, hình dạng tất định giữ được lâu hơn.",
      "   • Từng ô vẫn thường mất hết mồi hoặc kẻ săn; ô bên cạnh tái định cư.",
      "     Đây là bản 2 chiều của thí nghiệm Huffaker (`manh-song`).",
    ],
    o_day,
    [
      "   • Cách tính: tau-leap (Gillespie 2001) với bước "
        <> so(dt)
        <> " năm; mỗi bước, số lần sinh,",
      "     chết, di cư ở mỗi ô là một số Poisson. Gillespie chính xác phải dò cả",
      "     lưới cho mỗi sự kiện nên quá chậm; bước 0,05 năm cho kết quả tương tự.",
    ],
  ])
}

fn luu_svg(c: CaiDat, hinh: List(Hinh)) -> List(String) {
  case c.svg {
    "" -> [
      "",
      "🖼  Thêm svg=<tệp>.svg để lưu ảnh lưới và biểu đồ (tự đổi màu sáng / tối).",
    ]
    tep ->
      case
        hien_thi.ghi_tep(
          tep,
          bieu_do.svg(
            "Lưới 2 chiều ngẫu nhiên · " <> c.ten_moi <> " ← " <> c.ten_san,
            hinh,
          ),
        )
      {
        Ok(Nil) -> ["", "🖼  Đã lưu ảnh: " <> tep]
        Error(e) -> ["", "❌ Không lưu được ảnh: " <> e]
      }
  }
}
