//// Lệnh CLI `quan-the`: mô phỏng Lotka–Volterra cho một cặp mồi – kẻ săn.

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/string
import sinh_quyen/hien_thi.{so_2}
import sinh_quyen/loai.{type Loai}
import sinh_quyen/luoi_thuc_an as lta
import sinh_quyen/quan_the.{type Diem, type ThamSo, ThamSo}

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
      ThamSo(1.0, 0.1, 0.02, 0.5, None, 0.0),
      40.0,
      8.0,
      40.0,
    ),
    KichBan(
      "huou-sao",
      "ho",
      ThamSo(0.4, 0.05, 0.004, 0.2, None, 0.0),
      80.0,
      5.0,
      100.0,
    ),
    KichBan(
      "chau-chau",
      "ech-dong",
      ThamSo(2.0, 0.05, 0.01, 1.0, None, 0.0),
      150.0,
      30.0,
      20.0,
    ),
    KichBan(
      "ca-chep",
      "co-trang",
      ThamSo(0.8, 0.04, 0.01, 0.4, None, 0.0),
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
  pha            vẽ thêm biểu đồ pha (con mồi – kẻ săn)

Ví dụ:
  gleam run -- quan-the chuot-dong ran-rao
  gleam run -- quan-the huou-sao ho k=150
  gleam run -- quan-the chuot-dong ran-rao khai_thac=0.2
  gleam run -- quan-the chuot-dong ran-rao khai_thac=0.6"
}

// ── Đọc tùy chọn ─────────────────────────────────────────────────────

type TuyChon {
  TuyChon(kb: KichBan, pha: Bool)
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
        _ -> Error("Không hiểu tùy chọn '" <> arg <> "'.")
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
            ThamSo(1.0, 0.1, 0.02, 0.5, None, 0.0),
            40.0,
            8.0,
            40.0,
          ),
          "ℹ Chưa có kịch bản riêng cho cặp này, dùng tham số mặc định.\n",
        )
      }
      let #(kb0, ghi_chu) = mac_dinh
      case list.try_fold(tuy_chon, TuyChon(kb0, False), ap_tuy_chon) {
        Error(loi) -> "❌ " <> loi <> "\nXem các tùy chọn: gleam run -- quan-the"
        Ok(tc) -> ghi_chu <> bao_cao(moi, san, tc)
      }
    }
  }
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
      <> " · "
      <> int.to_string(float.round(kb.nam))
      <> " năm, RK4 dt=0.01",
    "",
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
      "  ⚖ Không có điểm cân bằng dương: kẻ săn không thể tồn tại lâu dài với các tham số này."
  }

  let chu_ky = case quan_the.chu_ky_do_duoc(kq.diem), p.k, p.khai_thac {
    Ok(t), None, 0.0 ->
      "  🔁 Chu kỳ dao động: ~"
      <> so_2(t)
      <> " năm (lý thuyết, khi dao động nhỏ: 2π/√(αγ) = "
      <> so_2(quan_the.chu_ky_ly_thuyet(p))
      <> ")"
    Ok(t), _, _ -> "  🔁 Chu kỳ dao động: ~" <> so_2(t) <> " năm"
    Error(Nil), _, _ ->
      "  🔁 Không thấy dao động tuần hoàn (quần thể hội tụ hoặc biến mất)."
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
      chu_ky,
    ],
    tuyet_chung,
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
    None, 0.0, None, None -> [
      "💡 Định lý về trung bình: trong mô hình cổ điển, trung bình theo thời gian của mỗi quần thể (qua trọn chu kỳ) đúng bằng điểm cân bằng, dù quần thể không bao giờ dừng ở đó.",
    ]
    _, _, _, _ -> []
  }
  let k = case p.k {
    Some(_) -> [
      "💡 Với sức chứa K, dao động tắt dần và hai quần thể hội tụ về điểm cân bằng: môi trường giới hạn làm hệ ổn định hơn.",
    ]
    None -> []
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
  list.flatten([co_ban, trung_binh, k, khai_thac])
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
  float.to_string(float.to_precision(x, 4))
}
