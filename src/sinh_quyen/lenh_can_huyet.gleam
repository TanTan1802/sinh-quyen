//// Lệnh CLI `can-huyet`: suy thoái cận huyết, vòng xoáy tuyệt chủng và cứu
//// hộ di truyền. Tùy chọn sinh thái (n, k, b, d, mt, th, …) dùng chung với
//// `ngau-nhien`.

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None}
import gleam/result
import gleam/string
import sinh_quyen/bieu_do.{BieuDo, Chuoi, Mo, NetDut, Truc}
import sinh_quyen/can_huyet.{type DiTruyen, DiTruyen} as ch
import sinh_quyen/gillespie as g
import sinh_quyen/hien_thi
import sinh_quyen/lenh_ngau_nhien.{type TuyChon} as nn
import sinh_quyen/loai.{type Loai}
import sinh_quyen/ngau_so

pub fn huong_dan() -> String {
  "🧬 can-huyet: suy thoái cận huyết và vòng xoáy tuyệt chủng

Quần thể nhỏ mất dần độ dị hợp: mỗi thế hệ F tăng thêm 1/(2Nₑ) phần còn
lại. Cá thể cận huyết sinh ít hơn (sức sinh × e^(−B·F)), quần thể nhỏ đi,
F lại tăng nhanh hơn: vòng xoáy (Gilpin & Soulé 1986). Vài cá thể nhập cư
mỗi thế hệ mang gen mới vào có thể cắt vòng xoáy (cứu hộ di truyền).

  gleam run -- can-huyet [mã loài] [tùy chọn]

Tùy chọn di truyền:
  B=<số>      Số đương lượng gây chết cho sức sinh (mặc định 3; 0 = tắt)
  ne=<tỉ lệ>  Nₑ/N (mặc định 0.5; loài hoang dã trung bình khoảng 0.1)
  g=<năm>     Độ dài một thế hệ (mặc định 5)
  nhap=<số>   Số cá thể nhập cư mỗi thế hệ (mặc định 0)

Tùy chọn sinh thái như lệnh ngau-nhien: n= k= b= d= mt= th= thm= nam=
lan= hat= (xem: gleam run -- ngau-nhien tro-giup).

Ví dụ:
  gleam run -- can-huyet n=20 nam=200
  gleam run -- can-huyet vooc-cat-ba ne=0.2
  gleam run -- can-huyet n=30 nam=200 nhap=1"
}

pub fn doc(
  ds: List(Loai),
  args: List(String),
) -> Result(#(TuyChon, DiTruyen), String) {
  let #(dt_args, con) =
    list.partition(args, fn(a) {
      case string.split_once(a, "=") {
        Ok(#(k, _)) -> list.contains(["B", "ne", "g", "nhap"], k)
        Error(Nil) -> False
      }
    })
  use dt <- result.try(
    list.try_fold(dt_args, ch.mac_dinh(), fn(dt, a) {
      case string.split_once(a, "=") {
        Ok(#("B", v)) -> {
          use x <- result.map(khoang("B", v, 0.0, 30.0))
          DiTruyen(..dt, gay_chet: x)
        }
        Ok(#("ne", v)) -> {
          use x <- result.map(khoang("ne", v, 0.01, 1.0))
          DiTruyen(..dt, ne_n: x)
        }
        Ok(#("g", v)) -> {
          use x <- result.map(khoang("g", v, 1.0, 50.0))
          DiTruyen(..dt, the_he: x)
        }
        Ok(#("nhap", v)) -> {
          use x <- result.map(khoang("nhap", v, 0.0, 50.0))
          DiTruyen(..dt, nhap_cu: x)
        }
        _ -> Error("Không hiểu tùy chọn '" <> a <> "'.")
      }
    }),
  )
  use tc <- result.map(nn.doc(ds, con))
  #(tc, dt)
}

fn khoang(
  ten: String,
  v: String,
  tu: Float,
  den: Float,
) -> Result(Float, String) {
  let so = case float.parse(v) {
    Ok(f) -> Ok(f)
    Error(Nil) -> int.parse(v) |> result.map(int.to_float)
  }
  case so {
    Ok(x) if x >=. tu && x <=. den -> Ok(x)
    _ ->
      Error(
        "'"
        <> ten
        <> "' phải là số trong khoảng ["
        <> bieu_do.so_gon(tu)
        <> ", "
        <> bieu_do.so_gon(den)
        <> "].",
      )
  }
}

pub fn chay(ds: List(Loai), args: List(String)) -> String {
  case doc(ds, args) {
    Error(e) -> "❌ " <> e <> "\nXem hướng dẫn: gleam run -- can-huyet tro-giup"
    Ok(#(tc, dt)) -> bao_cao(tc, dt, hien_thi.co_mau())
  }
}

fn pt(x: Float) -> String {
  bieu_do.so_gon(int.to_float(float.round(x *. 1000.0)) /. 10.0) <> "%"
}

fn so2(x: Float) -> String {
  bieu_do.so_gon(int.to_float(float.round(x *. 100.0)) /. 100.0)
}

fn tieu_de(s: String, mau: Bool) -> String {
  case mau {
    True -> "\u{1b}[1m" <> s <> "\u{1b}[0m"
    False -> s
  }
}

/// Ba kịch bản so sánh: không cận huyết, có cận huyết, có cận huyết và
/// nhập cư (nếu người dùng chưa đặt nhập cư thì thử 1 cá thể / thế hệ).
pub fn kich_ban(dt: DiTruyen) -> List(#(String, DiTruyen)) {
  let nhap = case dt.nhap_cu >. 0.0 {
    True -> dt.nhap_cu
    False -> 1.0
  }
  [
    #("Không cận huyết (B = 0)", DiTruyen(..dt, gay_chet: 0.0, nhap_cu: 0.0)),
    #("Cận huyết, cô lập", DiTruyen(..dt, nhap_cu: 0.0)),
    #(
      "Cận huyết + " <> bieu_do.so_gon(nhap) <> " nhập cư/thế hệ",
      DiTruyen(..dt, nhap_cu: nhap),
    ),
  ]
}

pub fn bao_cao(tc: TuyChon, dt: DiTruyen, mau: Bool) -> String {
  let h = ngau_so.tao(tc.hat)
  let p = tc.p
  let qd =
    int.range(0, 12, [], fn(acc, i) {
      [ch.quy_dao(p, dt, tc.n, tc.nam, ngau_so.tach(h, 2000 + i)), ..acc]
    })
    |> list.reverse
  let so_mat = list.count(qd, fn(q) { q.tuyet_chung != None })
  let lon =
    list.fold(qd, int.to_float(tc.n), fn(m, q) {
      list.fold(q.diem, m, fn(m2, d) { float.max(m2, int.to_float(d.1)) })
    })
  let bd_n =
    BieuDo(
      tieu_de: "12 quỹ đạo có cận huyết · "
        <> int.to_string(so_mat)
        <> " lần chạm 0",
      ghi_chu: "Gillespie + cận huyết (hạt " <> int.to_string(tc.hat) <> ")",
      x: Truc("năm", 0.0, tc.nam, False),
      y: Truc("số cá thể", 0.0, bieu_do.tran_dep(float.max(lon, p.k)), False),
      chuoi: list.index_map(qd, fn(q, i) {
        Chuoi(
          case i {
            0 -> "Quỹ đạo"
            _ -> ""
          },
          1,
          Mo,
          False,
          list.map(q.diem, fn(d) { #(d.0, int.to_float(d.1)) }),
        )
      }),
      moc: [],
    )
  let ky_vong =
    int.range(0, float.round(tc.nam) + 1, [], fn(acc, t) {
      [#(int.to_float(t), ch.f_on_dinh(dt, tc.n, int.to_float(t))), ..acc]
    })
    |> list.reverse
  let bd_f =
    BieuDo(
      tieu_de: "Hệ số cận huyết F",
      ghi_chu: "Nₑ/N = "
        <> so2(dt.ne_n)
        <> " · thế hệ "
        <> bieu_do.so_gon(dt.the_he)
        <> " năm",
      x: Truc("năm", 0.0, tc.nam, False),
      y: Truc("F", 0.0, 1.0, False),
      chuoi: list.flatten([
        list.index_map(qd, fn(q, i) {
          Chuoi(
            case i {
              0 -> "Từng quỹ đạo"
              _ -> ""
            },
            1,
            Mo,
            False,
            q.can_huyet,
          )
        }),
        [
          Chuoi(
            "Nếu đứng yên ở N₀ = " <> int.to_string(tc.n),
            -1,
            NetDut,
            False,
            ky_vong,
          ),
        ],
      ]),
      moc: [],
    )
  let kq =
    list.index_map(kich_ban(dt), fn(kb, j) {
      #(
        kb.0,
        ch.nhieu_lan(p, kb.1, tc.n, tc.nam, tc.lan, ngau_so.tach(h, 3 + j)),
      )
    })
  let hang =
    list.map(kq, fn(c) {
      let #(ten, r) = c
      let #(thap, cao) = g.wilson(r.tk)
      "   "
      <> string.pad_end(ten, 32, " ")
      <> string.pad_start(pt(g.ty_le(r.tk)), 7, " ")
      <> "  ("
      <> pt(thap)
      <> " – "
      <> pt(cao)
      <> ")"
      <> case r.f_con_song {
        [] -> "   F: —"
        fs -> "   F trung bình " <> so2(ch.trung_binh(fs))
      }
    })
  let f_cb = ch.f_can_bang(DiTruyen(..dt, nhap_cu: 1.0), tc.n)
  list.flatten([
    [
      tieu_de("🧬 CẬN HUYẾT VÀ VÒNG XOÁY TUYỆT CHỦNG · " <> tc.ten, mau),
      "   N₀ = "
        <> int.to_string(tc.n)
        <> " · K = "
        <> bieu_do.so_gon(p.k)
        <> " · b = "
        <> bieu_do.so_gon(p.b)
        <> " · d = "
        <> bieu_do.so_gon(p.d)
        <> " · B = "
        <> bieu_do.so_gon(dt.gay_chet)
        <> " · Nₑ/N = "
        <> so2(dt.ne_n)
        <> " · thế hệ "
        <> bieu_do.so_gon(dt.the_he)
        <> " năm"
        <> case dt.nhap_cu >. 0.0 {
        True -> " · nhập cư " <> bieu_do.so_gon(dt.nhap_cu) <> "/thế hệ"
        False -> ""
      },
      "",
    ],
    bieu_do.ve_terminal(bd_n, 60, 12, mau),
    [""],
    bieu_do.ve_terminal(bd_f, 60, 10, mau),
    [
      "",
      tieu_de(
        "☠ TUYỆT CHỦNG TRONG "
          <> bieu_do.so_gon(tc.nam)
          <> " NĂM ("
          <> int.to_string(tc.lan)
          <> " lần mỗi kịch bản)",
        mau,
      ),
      ..hang
    ],
    [
      "",
      "💡 Đọc số:",
      "   • Sức sinh b·e^(−BF) tụt dưới tốc độ chết d khi F > "
        <> case ch.nguong_f(p, dt) {
        Ok(f) -> so2(f)
        Error(Nil) -> "∞"
      }
        <> ": từ đó quần thể tự suy giảm,",
      "     dù chưa gặp năm xấu nào. Trước ngưỡng đó, nó chỉ giữ được quanh",
      "     N* = K·(b·e^(−BF) − d)/(b − d), thấp dần khi F tăng.",
      "   • Một cá thể nhập cư mỗi thế hệ giữ F quanh "
        <> so2(f_cb)
        <> " (cô lập thì F tăng dần tới 1).",
      "     Mills & Allendorf (1996) coi một là mức tối thiểu, khuyên 1 đến 10.",
      "   • Cứu hộ di truyền có thật: báo Florida tăng gấp ba sau khi thả 8 cá",
      "     thể cái từ Texas năm 1995 (Johnson và cộng sự 2010).",
      "",
      "⚠ Tham số chung để minh họa. Nₑ/N, B và độ dài thế hệ khác nhiều giữa",
      "  các loài; mô hình bỏ qua đột biến và chọn lọc loại bỏ alen có hại.",
    ],
  ])
  |> string.join("\n")
}
