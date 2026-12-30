//// Lệnh CLI `cau-truc`: cấu trúc lồng / mô-đun và ổn định của mạng hỗ sinh
//// và lưới săn mồi (Thébault & Fontaine 2010).

import gleam/float
import gleam/int
import gleam/list
import gleam/result
import gleam/string
import sinh_quyen/bieu_do.{type Hinh, BieuDo, Chuoi, Dam, Duong, Truc}
import sinh_quyen/cau_truc.{
  type Diem, type Mang, type ThiNghiem, type TuongTac, HoSinh, Long, MoDun,
  SanMoi, ThiNghiem,
} as ct
import sinh_quyen/hien_thi
import sinh_quyen/ngau_so
import sinh_quyen/so

pub fn huong_dan() -> String {
  "🕸  cau-truc: cấu trúc mạng và ổn định (Thébault & Fontaine 2010)

Mạng hai phía cây × động vật, cùng số loài và cùng số liên kết, chỉ đổi
cách sắp liên kết theo hai trục, độ cấu trúc t từ 0 (ngẫu nhiên) tới 1:
  lồng    loài chuyên hóa dùng tập con đối tác của loài đa năng (NODF)
  mô-đun  liên kết dồn trong các khối (độ mô-đun Q của Barber 2007)
Trên mỗi mạng chạy Lotka–Volterra với Holling II, hỗ sinh (+/+) hoặc săn
mồi (+/−), rồi đo độ bền (tỉ lệ loài sống) và độ đàn hồi (−Re λ₁ tại cân
bằng, phổ QR). Mọi điểm dùng chung bộ tham số loài: chỉ cấu trúc khác.

  gleam run -- cau-truc [ho-sinh | san-moi] [tùy chọn]

Tùy chọn:
  cay=15     số loài cây (4–40)
  con=15     số loài động vật (4–40)
  c=0.15     độ kết nối C = L / (cây × con)
  khoi=3     số mô-đun (2–6)
  lap=8      số mạng mỗi điểm
  nam=300    số năm mô phỏng trước khi giải cân bằng
  hat=1      hạt giống
  ket-noi    quét thêm độ kết nối C = 0.1 … 0.4 trên mạng ngẫu nhiên
  svg=<tệp>  lưu biểu đồ thành ảnh

Ví dụ:
  gleam run -- cau-truc
  gleam run -- cau-truc ho-sinh ket-noi
  gleam run -- cau-truc san-moi khoi=5 lap=12"
}

pub type TuyChon {
  TuyChon(
    tn: ThiNghiem,
    tuong_tac: List(TuongTac),
    hat: Int,
    ket_noi: Bool,
    svg: String,
  )
}

pub fn doc(args: List(String)) -> Result(TuyChon, String) {
  let goc =
    TuyChon(
      tn: ct.thi_nghiem_mac_dinh(),
      tuong_tac: [HoSinh, SanMoi],
      hat: 1,
      ket_noi: False,
      svg: "",
    )
  list.try_fold(args, goc, fn(tc, a) {
    let tn = tc.tn
    case a, string.split_once(a, "=") {
      "ho-sinh", _ -> Ok(TuyChon(..tc, tuong_tac: [HoSinh]))
      "san-moi", _ -> Ok(TuyChon(..tc, tuong_tac: [SanMoi]))
      "ket-noi", _ -> Ok(TuyChon(..tc, ket_noi: True))
      _, Ok(#("cay", v)) -> {
        use x <- result.map(so_nguyen("cay", v, 4, 40))
        TuyChon(..tc, tn: ThiNghiem(..tn, so_cay: x))
      }
      _, Ok(#("con", v)) -> {
        use x <- result.map(so_nguyen("con", v, 4, 40))
        TuyChon(..tc, tn: ThiNghiem(..tn, so_con: x))
      }
      _, Ok(#("c", v)) -> {
        use x <- result.map(khoang("c", v, 0.05, 0.8))
        TuyChon(..tc, tn: ThiNghiem(..tn, ket_noi: x))
      }
      _, Ok(#("khoi", v)) -> {
        use x <- result.map(so_nguyen("khoi", v, 2, 6))
        TuyChon(..tc, tn: ThiNghiem(..tn, so_khoi: x))
      }
      _, Ok(#("lap", v)) -> {
        use x <- result.map(so_nguyen("lap", v, 1, 100))
        TuyChon(..tc, tn: ThiNghiem(..tn, lap: x))
      }
      _, Ok(#("nam", v)) -> {
        use x <- result.map(khoang("nam", v, 10.0, 5000.0))
        TuyChon(..tc, tn: ThiNghiem(..tn, nam: x))
      }
      _, Ok(#("hat", v)) -> {
        use x <- result.map(so_nguyen("hat", v, 1, 2_000_000_000))
        TuyChon(..tc, hat: x)
      }
      _, Ok(#("svg", v)) -> Ok(TuyChon(..tc, svg: v))
      _, _ -> Error("Không hiểu tùy chọn '" <> a <> "'.")
    }
  })
  |> result.try(fn(tc) {
    case ct.so_lk(tc.tn) < tc.tn.so_cay + tc.tn.so_con - 1 {
      True ->
        Error(
          "c quá nhỏ: cần ít nhất cây + con − 1 = "
          <> int.to_string(tc.tn.so_cay + tc.tn.so_con - 1)
          <> " liên kết để mỗi loài có một đối tác.",
        )
      False -> Ok(tc)
    }
  })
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

fn so_nguyen(ten: String, v: String, tu: Int, den: Int) -> Result(Int, String) {
  case int.parse(v) {
    Ok(x) if x >= tu && x <= den -> Ok(x)
    _ ->
      Error(
        "'"
        <> ten
        <> "' phải là số nguyên từ "
        <> int.to_string(tu)
        <> " đến "
        <> int.to_string(den)
        <> ".",
      )
  }
}

pub const cac_t = [0.0, 0.25, 0.5, 0.75, 1.0]

pub const cac_c = [0.1, 0.15, 0.2, 0.3, 0.4]

/// Hạt của từng loại tương tác: hỗ sinh 1, săn mồi 2 (tach từ hạt gốc).
pub fn hat_cua(tt: TuongTac, hat: Int) -> ngau_so.Hat {
  ngau_so.tach(ngau_so.tao(hat), case tt {
    HoSinh -> 1
    SanMoi -> 2
  })
}

pub fn chay(args: List(String)) -> String {
  case doc(args) {
    Error(e) -> "❌ " <> e <> "\nXem hướng dẫn: gleam run -- cau-truc tro-giup"
    Ok(tc) -> bao_cao(tc, hien_thi.co_mau())
  }
}

fn bao_cao(tc: TuyChon, mau: Bool) -> String {
  let tn = tc.tn
  let phan = list.map(tc.tuong_tac, fn(tt) { phan_tuong_tac(tc, tt, mau) })
  let hinh = list.flat_map(phan, fn(p) { p.1 })
  let luu = case tc.svg {
    "" -> ["", "🖼  Thêm svg=<tệp>.svg để lưu biểu đồ thành ảnh."]
    tep ->
      case
        hien_thi.ghi_tep(tep, bieu_do.svg("Cấu trúc mạng và ổn định", hinh))
      {
        Ok(Nil) -> ["", "🖼  Đã lưu ảnh: " <> tep]
        Error(e) -> ["", "❌ Không lưu được ảnh: " <> e]
      }
  }
  list.flatten([
    [
      "🕸  CẤU TRÚC MẠNG VÀ ỔN ĐỊNH · "
        <> int.to_string(tn.so_cay)
        <> " cây × "
        <> int.to_string(tn.so_con)
        <> " động vật · "
        <> int.to_string(ct.so_lk(tn))
        <> " liên kết (C = "
        <> bieu_do.so_gon(tn.ket_noi)
        <> ") · "
        <> int.to_string(tn.so_khoi)
        <> " mô-đun · "
        <> int.to_string(tn.lap)
        <> " mạng mỗi điểm · hạt "
        <> int.to_string(tc.hat),
      "",
    ],
    vi_du(tn, tc.hat),
    list.flat_map(phan, fn(p) { p.0 }),
    luu,
    [
      "",
      "⚠ Mạng và tham số giả định, chọn trước khi xem kết quả (độ bền khoảng 70–75% ở mạng",
      "  ngẫu nhiên), không phải dữ liệu thực địa.",
    ],
  ])
  |> string.join("\n")
}

/// Ba mạng mẫu cùng hạt: ngẫu nhiên, lồng hoàn hảo, mô-đun hoàn hảo.
fn vi_du(tn: ThiNghiem, hat: Int) -> List(String) {
  let h = ngau_so.tach(ngau_so.tao(hat), 99)
  let tao = fn(truc, t) {
    ct.tao_mang(tn.so_cay, tn.so_con, ct.so_lk(tn), tn.so_khoi, truc, t, h)
  }
  let mang = [
    #("Ngẫu nhiên (t = 0)", tao(Long, 0.0)),
    #("Lồng (t = 1)", tao(Long, 1.0)),
    #("Mô-đun (t = 1)", tao(MoDun, 1.0)),
  ]
  case tn.so_con <= 20 {
    False -> []
    True -> {
      let rong = tn.so_con * 2 + 2
      let tieu_de =
        mang
        |> list.map(fn(c) { string.pad_end(c.0, rong, " ") })
        |> string.concat
      let chi_so =
        mang
        |> list.map(fn(c) {
          string.pad_end(
            "NODF " <> so_0(ct.nodf(c.1)) <> " · Q " <> so_2(ct.do_mo_dun(c.1)),
            rong,
            " ",
          )
        })
        |> string.concat
      let hang =
        mt_day(tn.so_cay)
        |> list.map(fn(i) {
          mang
          |> list.map(fn(c) { string.pad_end(ve_hang(c.1, i), rong, " ") })
          |> string.concat
          |> string.trim_end
        })
      list.flatten([
        ["   Hàng: cây · cột: động vật · ■ có tương tác"],
        ["   " <> tieu_de, "   " <> chi_so],
        list.map(hang, fn(s) { "   " <> s }),
        [""],
      ])
    }
  }
}

fn mt_day(n: Int) -> List(Int) {
  int.range(n - 1, -1, [], fn(acc, i) { [i, ..acc] })
}

fn ve_hang(m: Mang, i: Int) -> String {
  let assert [hang, ..] = list.drop(m.o, i)
  hang
  |> list.map(fn(x) {
    case x {
      True -> "■ "
      False -> "· "
    }
  })
  |> string.concat
}

fn phan_tuong_tac(
  tc: TuyChon,
  tt: TuongTac,
  mau: Bool,
) -> #(List(String), List(Hinh)) {
  let tn = tc.tn
  let p = ct.mac_dinh(tt)
  let h = hat_cua(tt, tc.hat)
  let long = ct.quet(tn, tt, p, Long, cac_t, h)
  let mo_dun = ct.quet(tn, tt, p, MoDun, cac_t, h)
  let ten = case tt {
    HoSinh -> "🌸 HỖ SINH (+/+): thụ phấn, phát tán hạt"
    SanMoi -> "🐛 SĂN MỒI (+/−): động vật ăn thực vật"
  }
  let mo_ta = case tt {
    HoSinh ->
      "   r ~ Đều(−0,4; 0,2): phần lớn loài cần đối tác mới tăng được · lợi ích Σaᵢⱼxⱼ/(1 + h·Σaᵢⱼxⱼ)"
    SanMoi ->
      "   cây r ~ Đều(0,85; 1,15) · động vật chết 0,1–0,4/năm nếu không ăn · Holling II, hiệu suất 0,5"
  }
  let bd_ben =
    BieuDo(
      tieu_de: case tt {
        HoSinh -> "Hỗ sinh: độ bền theo độ cấu trúc"
        SanMoi -> "Săn mồi: độ bền theo độ cấu trúc"
      },
      ghi_chu: int.to_string(tn.so_cay)
        <> " × "
        <> int.to_string(tn.so_con)
        <> " loài · "
        <> int.to_string(ct.so_lk(tn))
        <> " liên kết · trung bình "
        <> int.to_string(tn.lap)
        <> " mạng mỗi điểm · t = 0 là cùng một mạng ngẫu nhiên",
      x: Truc("độ cấu trúc t (0 = ngẫu nhiên, 1 = hoàn hảo)", 0.0, 1.0, False),
      y: Truc("độ bền: % loài còn sống", 0.0, 100.0, False),
      chuoi: [
        Chuoi(
          "Lồng",
          0,
          Dam,
          True,
          list.map(long, fn(d) { #(d.t, d.ben *. 100.0) }),
        ),
        Chuoi(
          "Mô-đun",
          1,
          Dam,
          True,
          list.map(mo_dun, fn(d) { #(d.t, d.ben *. 100.0) }),
        ),
      ],
      moc: [],
    )
  let dh = fn(ds: List(Diem)) {
    list.filter_map(ds, fn(d) { d.dan_hoi |> result.map(fn(v) { #(d.t, v) }) })
  }
  let tran =
    list.fold(list.append(dh(long), dh(mo_dun)), 1.0e-6, fn(m, c) {
      float.max(m, c.1)
    })
  let bd_dh =
    BieuDo(
      tieu_de: case tt {
        HoSinh -> "Hỗ sinh: độ đàn hồi theo độ cấu trúc"
        SanMoi -> "Săn mồi: độ đàn hồi theo độ cấu trúc"
      },
      ghi_chu: "−Re λ₁ tại cân bằng (càng lớn càng hồi phục nhanh) · trung bình các mạng có cân bằng ổn định",
      x: Truc("độ cấu trúc t (0 = ngẫu nhiên, 1 = hoàn hảo)", 0.0, 1.0, False),
      y: Truc("độ đàn hồi −Re λ₁ (/năm)", 0.0, bieu_do.tran_dep(tran), False),
      chuoi: [
        Chuoi("Lồng", 0, Dam, True, dh(long)),
        Chuoi("Mô-đun", 1, Dam, True, dh(mo_dun)),
      ],
      moc: [],
    )
  let #(phan_c, hinh_c) = case tc.ket_noi {
    False -> #([], [])
    True -> quet_ket_noi(tn, tt, p, h, mau)
  }
  #(
    list.flatten([
      ["", ten, mo_ta, ""],
      bang("Trục lồng", long, tn.lap),
      [""],
      bang("Trục mô-đun", mo_dun, tn.lap),
      ["", ..bieu_do.ve_terminal(bd_ben, 50, 10, mau)],
      ["", ..bieu_do.ve_terminal(bd_dh, 50, 8, mau)],
      ["", ..nhan_xet(tt, long, mo_dun)],
      phan_c,
    ]),
    [Duong(bd_ben), Duong(bd_dh), ..hinh_c],
  )
}

fn bang(ten: String, ds: List(Diem), lap: Int) -> List(String) {
  [
    "   "
      <> ten
      <> "     t    NODF      Q    độ bền (± SE)   đàn hồi   cân bằng",
    ..list.map(ds, fn(d) {
      "   "
      <> string.repeat(" ", string.length(ten))
      <> string.pad_start(so_2(d.t), 6, " ")
      <> string.pad_start(so_0(d.nodf), 8, " ")
      <> string.pad_start(so_2(d.q), 7, " ")
      <> string.pad_start(so_phan_tram(d.ben), 10, " ")
      <> string.pad_end(" ± " <> so_diem(d.ben_ss), 9, " ")
      <> string.pad_start(
        case d.dan_hoi {
          Ok(v) -> so_4(v)
          Error(Nil) -> "—"
        },
        10,
        " ",
      )
      <> string.pad_start(
        int.to_string(d.so_can_bang) <> "/" <> int.to_string(lap),
        11,
        " ",
      )
    })
  ]
}

/// Chênh lệch độ bền từ t = 0 tới t = 1 và ngưỡng nhiễu 2·SE của hiệu.
pub type ChenhLech {
  Tang(Float)
  Giam(Float)
  TrongNhieu(Float, Float)
}

pub fn chenh_lech(ds: List(Diem)) -> ChenhLech {
  case ds, list.last(ds) {
    [dau, ..], Ok(cuoi) -> {
      let d = cuoi.ben -. dau.ben
      let nguong =
        2.0
        *. {
          float.square_root(
            dau.ben_ss *. dau.ben_ss +. cuoi.ben_ss *. cuoi.ben_ss,
          )
          |> result.unwrap(0.0)
        }
      case d >. nguong, d <. 0.0 -. nguong {
        True, _ -> Tang(d)
        _, True -> Giam(0.0 -. d)
        _, _ -> TrongNhieu(d, nguong)
      }
    }
    _, _ -> TrongNhieu(0.0, 0.0)
  }
}

fn dan_hoi_doi(ds: List(Diem)) -> Result(Float, Nil) {
  case ds, list.last(ds) {
    [dau, ..], Ok(cuoi) -> {
      use a <- result.try(dau.dan_hoi)
      use b <- result.map(cuoi.dan_hoi)
      b -. a
    }
    _, _ -> Error(Nil)
  }
}

/// Nhận xét theo đúng số liệu, đối chiếu với Thébault & Fontaine (2010):
/// mạng hỗ sinh ổn định hơn khi lồng và kết nối nhiều; lưới săn mồi ổn định
/// hơn khi chia khối và kết nối ít.
fn nhan_xet(tt: TuongTac, long: List(Diem), mo_dun: List(Diem)) -> List(String) {
  let mo_ta = fn(ten: String, c: ChenhLech) {
    ten
    <> case c {
      Tang(d) -> " làm độ bền TĂNG " <> so_diem_pt(d)
      Giam(d) -> " làm độ bền GIẢM " <> so_diem_pt(d)
      TrongNhieu(d, n) ->
        " đổi độ bền "
        <> so_diem_pt_dau(d)
        <> ", trong mức nhiễu ±"
        <> so_diem_pt(n)
    }
  }
  let cl = chenh_lech(long)
  let cm = chenh_lech(mo_dun)
  let dau = [
    "   💡 Từ ngẫu nhiên tới hoàn hảo (nhiễu = 2 sai số chuẩn):",
    "      " <> mo_ta("cấu trúc lồng", cl) <> ",",
    "      " <> mo_ta("cấu trúc mô-đun", cm) <> ".",
  ]
  let giai = case tt, cl, cm {
    HoSinh, Tang(_), _ -> [
      "      Khớp Thébault & Fontaine (2010): mạng hỗ sinh bền hơn khi lồng. Loài",
      "      chuyên hóa bám vào lõi các loài đa năng, lõi này nuôi nhau nên ít khi",
      "      sụp; ở mạng mô-đun, một khối mất vài loài là cả khối kéo nhau đi.",
    ]
    SanMoi, Giam(_), Tang(_) -> [
      "      Khớp Thébault & Fontaine (2010) về độ bền: lưới săn mồi bền hơn khi chia",
      "      khối, kém bền khi lồng. Mạng lồng dồn mọi kẻ ăn vào vài cây đa năng,",
      "      cây đó bị ăn kiệt rồi kéo theo các loài chuyên hóa.",
    ]
    SanMoi, Giam(_), _ -> [
      "      Khớp một nửa Thébault & Fontaine (2010): cấu trúc lồng hại lưới săn mồi",
      "      rất rõ (mọi kẻ ăn dồn vào vài cây đa năng, cây bị ăn kiệt rồi kéo theo",
      "      các loài chuyên hóa). Còn lợi ích của mô-đun thì không thấy: độ bền",
      "      đứng yên trong mức nhiễu (tăng lap= để thu hẹp nhiễu).",
    ]
    _, _, _ -> [
      "      Khác với Thébault & Fontaine (2010) ở thiết lập này: thử tham số khác",
      "      (c=, khoi=, lap=) để xem kết luận có vững không.",
    ]
  }
  let dan_hoi = case tt, dan_hoi_doi(mo_dun) {
    SanMoi, Ok(d) if d <. 0.0 -> [
      "      Độ đàn hồi có xu hướng giảm theo mô-đun ("
        <> so_4_dau(d)
        <> "/năm), ngược với Thébault & Fontaine:",
      "      các khối gần như tách rời, nhiễu trong một khối lan sang khối khác rất",
      "      chậm, nên chế độ hồi phục chậm nhất càng chậm.",
    ]
    _, _ -> []
  }
  list.flatten([dau, giai, dan_hoi])
}

fn quet_ket_noi(
  tn: ThiNghiem,
  tt: TuongTac,
  p: ct.ThamSo,
  h: ngau_so.Hat,
  mau: Bool,
) -> #(List(String), List(Hinh)) {
  let ds =
    cac_c
    |> list.filter(fn(c) {
      ct.so_lk(ThiNghiem(..tn, ket_noi: c)) >= tn.so_cay + tn.so_con - 1
    })
    |> list.map(fn(c) {
      #(c, ct.diem(ThiNghiem(..tn, ket_noi: c), tt, p, Long, 0.0, h))
    })
  let bd =
    BieuDo(
      tieu_de: case tt {
        HoSinh -> "Hỗ sinh: độ bền theo độ kết nối"
        SanMoi -> "Săn mồi: độ bền theo độ kết nối"
      },
      ghi_chu: "mạng ngẫu nhiên (t = 0)",
      x: Truc("độ kết nối C", 0.0, 0.4, False),
      y: Truc("độ bền: % loài còn sống", 0.0, 100.0, False),
      chuoi: [
        Chuoi(
          "Ngẫu nhiên",
          2,
          Dam,
          True,
          list.map(ds, fn(c) { #(c.0, { c.1 }.ben *. 100.0) }),
        ),
      ],
      moc: [],
    )
  #(
    list.flatten([
      ["", "   Độ kết nối (mạng ngẫu nhiên)     C    độ bền   đàn hồi"],
      list.map(ds, fn(c) {
        let #(cc, d) = c
        "                                "
        <> string.pad_start(so_2(cc), 6, " ")
        <> string.pad_start(so_phan_tram(d.ben), 10, " ")
        <> string.pad_start(
          case d.dan_hoi {
            Ok(v) -> so_4(v)
            Error(Nil) -> "—"
          },
          10,
          " ",
        )
      }),
      ["", ..bieu_do.ve_terminal(bd, 50, 8, mau)],
      nhan_xet_ket_noi(tt, ds),
    ]),
    [Duong(bd)],
  )
}

fn nhan_xet_ket_noi(tt: TuongTac, ds: List(#(Float, Diem))) -> List(String) {
  case ds, list.last(ds) {
    [#(c0, d0), ..], Ok(#(c1, d1)) -> {
      let d = d1.ben -. d0.ben
      let nguong =
        2.0
        *. {
          float.square_root(d0.ben_ss *. d0.ben_ss +. d1.ben_ss *. d1.ben_ss)
          |> result.unwrap(0.0)
        }
      let chieu = case d >. nguong, d <. 0.0 -. nguong {
        True, _ -> 1
        _, True -> -1
        _, _ -> 0
      }
      let ky_vong = case tt {
        HoSinh -> 1
        SanMoi -> -1
      }
      [
        "",
        "   💡 Từ C = "
          <> bieu_do.so_gon(c0)
          <> " tới "
          <> bieu_do.so_gon(c1)
          <> ", độ bền "
          <> case chieu {
          1 -> "TĂNG " <> so_diem_pt(d)
          -1 -> "GIẢM " <> so_diem_pt(0.0 -. d)
          _ -> "đổi " <> so_diem_pt_dau(d) <> ", trong mức nhiễu"
        }
          <> case chieu == ky_vong, tt {
          True, HoSinh ->
            ": khớp Thébault & Fontaine (hỗ sinh ổn định hơn khi kết nối nhiều)."
          True, SanMoi ->
            ": khớp Thébault & Fontaine (săn mồi ổn định hơn khi kết nối ít)."
          False, _ -> ": khác với Thébault & Fontaine ở thiết lập này."
        },
      ]
    }
    _, _ -> []
  }
}

fn so_0(x: Float) -> String {
  int.to_string(float.round(x))
}

fn so_2(x: Float) -> String {
  let v = int.to_float(float.round(x *. 100.0)) /. 100.0
  so.viet(v)
  |> fn(s) {
    case string.split_once(s, ".") {
      Ok(#(a, b)) -> a <> "." <> string.pad_end(b, 2, "0")
      Error(Nil) -> s <> ".00"
    }
  }
  |> string.replace("-", "−")
}

fn so_4(x: Float) -> String {
  bieu_do.so_gon(int.to_float(float.round(x *. 10_000.0)) /. 10_000.0)
}

fn so_phan_tram(x: Float) -> String {
  bieu_do.so_gon(int.to_float(float.round(x *. 1000.0)) /. 10.0) <> "%"
}

fn so_diem_pt_dau(x: Float) -> String {
  case x <. 0.0 {
    True -> "−" <> so_diem_pt(0.0 -. x)
    False -> "+" <> so_diem_pt(x)
  }
}

fn so_4_dau(x: Float) -> String {
  case x <. 0.0 {
    True -> "−" <> so_4(0.0 -. x)
    False -> "+" <> so_4(x)
  }
}

fn so_diem(x: Float) -> String {
  let v = float.round(x *. 1000.0)
  int.to_string(v / 10) <> "." <> int.to_string(v % 10)
}

fn so_diem_pt(x: Float) -> String {
  bieu_do.so_gon(int.to_float(float.round(x *. 1000.0)) /. 10.0) <> " điểm %"
}
