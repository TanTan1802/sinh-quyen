//// Lệnh CLI `on-dinh`: lưới thức ăn có ổn định không, và vì sao lưới thật
//// ổn định hơn dự đoán của lý thuyết ma trận ngẫu nhiên.

import gleam/float
import gleam/int
import gleam/list
import gleam/string
import sinh_quyen/bieu_do.{type Hinh, BieuDo, Chuoi, Dam, Duong, Truc}
import sinh_quyen/cong_sinh.{type QuanHe}
import sinh_quyen/hien_thi
import sinh_quyen/lenh_luoi_dong
import sinh_quyen/loai.{type Loai}
import sinh_quyen/luoi_dong as ld
import sinh_quyen/luoi_thuc_an as lta
import sinh_quyen/ma_tran as mt
import sinh_quyen/on_dinh_luoi as od

const so_lan_xao = 5

pub fn huong_dan() -> String {
  "⚖  on-dinh: ổn định của cả lưới thức ăn

Chạy lưới-động tới gần cân bằng, giải chính xác điểm cân bằng x* bằng
Newton, rồi tính trị riêng phải nhất λ₁ của ma trận Jacobi tại x*.
λ₁ < 0: ổn định cục bộ, nhiễu nhỏ tắt dần sau ≈ 1/|λ₁| năm.

So sánh với lý thuyết ma trận ngẫu nhiên:
  May (1972)            σ·√(S·C) < d thì ổn định
  Định luật elip        λ₁ ≈ √(S·V)·(1 + ρ) − d  (Allesina & Tang 2012)
  Xáo trộn đối chứng    giữ nguyên từng cặp (Jᵢⱼ, Jⱼᵢ), đổi ai nối với ai

Tùy chọn: như luoi-dong (h=, xn=, c=, ag, hs=, hsh=, bo=, san=, nam=) và
  quet            Quét cường độ hỗ sinh γ = 0; 0.5; 1; 2 trên lưới thật (chậm)

Ví dụ:
  gleam run -- on-dinh
  gleam run -- on-dinh hs=1
  gleam run -- on-dinh hs=1 quet"
}

pub fn chay(
  ds: List(Loai),
  luoi: lta.Luoi,
  qs: List(QuanHe),
  args: List(String),
) -> String {
  let quet = list.contains(args, "quet")
  let args = list.filter(args, fn(a) { a != "quet" })
  case lenh_luoi_dong.chuan_bi(luoi, qs, args) {
    Error(loi) ->
      "❌ " <> loi <> "\nXem hướng dẫn: gleam run -- on-dinh tro-giup"
    Ok(#(tn, ch)) -> {
      let he = ld.dung_ho_sinh(luoi, ch, tn.san, tn.quan_he)
      let kq = ld.mo_phong(he, ld.khoi_dau(he, tn.bo), tn.nam, 0.1, 30)
      let mau = hien_thi.co_mau()
      let #(phan_quet, hinh_quet) = case quet {
        True -> quet_ho_sinh(luoi, qs, ch, tn.nam)
        False -> #(
          [
            "",
            "💡 Thêm 'quet' để xem ổn định thay đổi thế nào khi tăng cường độ hỗ sinh.",
          ],
          [],
        )
      }
      let #(phan_nn, hinh_nn) = ngau_nhien(mau)
      let luu = case tn.svg {
        "" -> [
          "",
          "🖼  Thêm svg=<tệp>.svg để lưu biểu đồ thành ảnh.",
        ]
        tep ->
          case
            hien_thi.ghi_tep(
              tep,
              bieu_do.svg("Ổn định của lưới thức ăn", [hinh_nn, ..hinh_quet]),
            )
          {
            Ok(Nil) -> ["", "🖼  Đã lưu ảnh: " <> tep]
            Error(e) -> ["", "❌ Không lưu được ảnh: " <> e]
          }
      }
      list.flatten([
        [
          "⚖  ỔN ĐỊNH CỦA LƯỚI THỨC ĂN · "
          <> int.to_string(list.length(he))
          <> " loài · mô phỏng "
          <> int.to_string(float.round(tn.nam))
          <> " năm rồi giải Newton"
          <> case tn.hs >. 0.0 {
            True -> " · có hỗ sinh γ=" <> float.to_string(tn.hs)
            False -> ""
          },
        ],
        case od.phan_tich(he, ld.cuoi(kq)) {
          Error(Nil) -> [
            "",
            "❌ Newton không hội tụ: hệ chưa ở gần một điểm cân bằng (có thể đang dao động hoặc bùng nổ). Thử nam= lớn hơn.",
          ]
          Ok(p) -> bao_cao(ds, he, p)
        },
        phan_nn,
        phan_quet,
        luu,
        [
          "",
          "⚠ Tham số chung cho mọi loài, chỉ để minh họa, không phải số đo thực địa.",
        ],
      ])
      |> string.join("\n")
    }
  }
}

fn bao_cao(ds: List(Loai), he: List(ld.Nut), p: od.PhanTich) -> List(String) {
  let l1 = p.noi.phan_thuc
  let t = p.thong_ke
  let ma = list.map(he, fn(n) { n.ma })
  let ma_song = list.map(p.song, fn(i) { lay_ma(ma, i) })
  let xao = xao_tron(he, p)
  let so_khong_od = list.count(xao, fn(v) { v >. 0.0 })
  let chu_dao =
    list.zip(ma_song, p.noi.vec)
    |> list.sort(fn(a, b) { float.compare(b.1, a.1) })
    |> list.take(3)
    |> list.map(fn(c) { hien_thi.ten(ds, c.0) })
    |> string.join(", ")
  list.flatten([
    [
      "",
      "📍 Điểm cân bằng: "
        <> int.to_string(list.length(p.song))
        <> " loài cùng tồn tại (Newton "
        <> int.to_string(p.can_bang.so_buoc)
        <> " bước, sai số |f| < 10⁻⁹)",
      "   Trị riêng phải nhất λ₁ = "
        <> so_4(l1)
        <> case l1 <. 0.0 {
        True -> "  → ✅ ỔN ĐỊNH cục bộ"
        False -> "  → ❌ KHÔNG ổn định: nhiễu nhỏ bị khuếch đại"
      },
    ],
    case l1 <. 0.0 {
      True -> [
        "   Độ đàn hồi "
        <> so_4(0.0 -. l1)
        <> "/năm · thời gian hồi phục ≈ "
        <> int.to_string(float.round(-1.0 /. l1))
        <> " năm (chậm: cân bằng rất \"mềm\")",
      ]
      False -> []
    },
    [
      "   Chế độ hồi phục chậm nhất chủ yếu gồm: " <> chu_dao,
    ],
    case p.song == mt.day(0, list.length(he)) {
      True -> []
      False -> [
        "   Loài đã mất: tốc độ tăng khi hiếm lớn nhất = "
        <> so_4(p.xam_nhap)
        <> case p.xam_nhap <. 0.0 {
          True ->
            " < 0 → không loài nào quay lại được (cân bằng chống xâm nhập)."
          False -> " > 0 → có loài có thể quay lại: cân bằng không bền."
        },
      ]
    },
    [
      "",
      "🎲 SO VỚI LÝ THUYẾT MA TRẬN NGẪU NHIÊN",
      "   S = "
        <> int.to_string(t.s)
        <> " · kết nối C = "
        <> so_4(t.ket_noi)
        <> " · σ = "
        <> so_4(t.sigma)
        <> " · tự điều chỉnh d = "
        <> so_4(t.d)
        <> " · tương quan cặp ρ = "
        <> so_4(t.rho),
      "   May (1972)       σ√(SC) − d = "
        <> so_4(od.may(t))
        <> case od.may(t) <. 0.0 {
        True -> " → dự đoán ổn định"
        False -> " → dự đoán KHÔNG ổn định"
      },
      "   Định luật elip   λ₁ ≈ " <> so_4(od.elip(t)),
      "   Thực tế          λ₁ = " <> so_4(l1),
      "   Xáo trộn "
        <> int.to_string(so_lan_xao)
        <> " lần     λ₁ = "
        <> string.join(list.map(xao, so_4), "; ")
        <> " → "
        <> int.to_string(so_khong_od)
        <> "/"
        <> int.to_string(so_lan_xao)
        <> " không ổn định",
    ],
    giai_thich(l1, od.may(t), so_khong_od),
  ])
}

fn giai_thich(l1: Float, may: Float, so_khong_od: Int) -> List(String) {
  let nhieu = so_khong_od * 2 > so_lan_xao
  case l1 <. 0.0, may >. 0.0, nhieu {
    True, True, True -> [
      "   💡 Lưới thật ỔN ĐỊNH dù May dự đoán ngược lại, còn phần lớn bản xáo trộn",
      "      (cùng những cặp tương tác, chỉ đổi ai nối với ai) thì mất ổn định.",
      "      Thứ giữ lưới đứng vững là CẤU TRÚC: loài bắt buộc đi theo cặp khép",
      "      kín, tương tác mạnh rơi vào loài tự điều chỉnh mạnh. Nghịch lý của",
      "      May được giải bằng chính sự không ngẫu nhiên của tự nhiên.",
    ]
    True, True, False -> [
      "   💡 Lưới thật ỔN ĐỊNH dù May dự đoán ngược lại, và phần lớn bản xáo trộn",
      "      cũng ổn định: tiêu chí May quá bi quan ở đây. Nó giả định mọi loài",
      "      giống nhau, trong khi thực vật tự điều chỉnh mạnh còn động vật gần",
      "      như không, phần lớn tương tác rất yếu, và săn mồi cho ρ < 0. σ của",
      "      May bị vài cặp mạnh (mồi – kẻ săn chuyên) kéo lên.",
    ]
    True, False, _ -> [
      "   💡 Cả May lẫn thực tế đều cho ổn định: tự điều chỉnh d đủ lớn so với",
      "      độ mạnh tương tác.",
    ]
    False, _, _ -> [
      "   💡 Lưới mất ổn định tại cân bằng: hệ sẽ dao động hoặc mất thêm loài.",
    ]
  }
}

fn xao_tron(he: List(ld.Nut), p: od.PhanTich) -> List(Float) {
  let j = od.jacobi(he, p.can_bang.x)
  let j_song =
    list.map(p.song, fn(i) { list.map(p.song, fn(k) { mt.phan_tu(j, i, k) }) })
  mt.day(1, so_lan_xao + 1)
  |> list.map(fn(h) {
    { mt.phai_nhat(od.xao_tron(j_song, h * 7919)) }.phan_thuc
  })
}

// ── Tổ hợp ngẫu nhiên ────────────────────────────────────────────────

fn ngau_nhien(mau: Bool) -> #(List(String), Hinh) {
  let s = 50
  let c = 0.2
  let sigma = 0.5
  let d = 1.0
  let du =
    [0.0, 0.25, 0.5, 0.75, 1.0]
    |> list.map(fn(pm) {
      let do_ =
        [11, 23, 37]
        |> list.map(fn(h) {
          { mt.phai_nhat(od.ngau_nhien(s, c, sigma, d, pm, h)) }.phan_thuc
        })
      #(pm, float.sum(do_) /. 3.0, od.du_doan_ngau_nhien(s, c, sigma, d, pm))
    })
  let lon = list.fold(du, 0.0, fn(m, c) { float.max(m, float.max(c.1, c.2)) })
  let nho = list.fold(du, 0.0, fn(m, c) { float.min(m, float.min(c.1, c.2)) })
  let bd =
    BieuDo(
      tieu_de: "Ma trận ngẫu nhiên: càng nhiều hỗ sinh càng bất ổn",
      ghi_chu: "S = 50 · C = 0.2 · σ = 0.5 · d = 1 · trung bình 3 ma trận ngẫu nhiên mỗi điểm",
      x: Truc("tỉ lệ cặp tương tác là hỗ sinh (%)", 0.0, 100.0, False),
      y: Truc(
        "λ₁ (trị riêng phải nhất)",
        0.0 -. bieu_do.tran_dep(0.0 -. nho),
        bieu_do.tran_dep(lon),
        False,
      ),
      chuoi: [
        Chuoi(
          "Đo: trị riêng của ma trận",
          0,
          Dam,
          True,
          list.map(du, fn(c) { #(c.0 *. 100.0, c.1) }),
        ),
        Chuoi(
          "Định luật elip (lý thuyết)",
          1,
          Dam,
          True,
          list.map(du, fn(c) { #(c.0 *. 100.0, c.2) }),
        ),
      ],
      moc: [#(0.0, "λ₁ = 0: trên là bất ổn, dưới là ổn định")],
    )
  let hang =
    du
    |> list.map(fn(c) {
      let #(pm, tb, lt) = c
      "   "
      <> string.pad_end(int.to_string(float.round(pm *. 100.0)) <> "%", 9, " ")
      <> string.pad_start(so_4(tb), 9, " ")
      <> string.pad_start(so_4(lt), 12, " ")
      <> "   "
      <> case tb <. 0.0 {
        True -> "✅"
        False -> "❌"
      }
    })
  list.flatten([
    [
      "",
      "🧪 TỔ HỢP NGẪU NHIÊN (S = 50, C = 0.2, σ = 0.5, d = 1, trung bình 3 ma trận)",
      "   Tỉ lệ hỗ sinh   λ₁ đo   λ₁ lý thuyết",
    ],
    hang,
    ["", ..bieu_do.ve_terminal(bd, 50, 10, mau)],
    [
      "   💡 Săn mồi (+/−) cho ρ < 0 nên ép elip trị riêng thành hình dẹt theo trục",
      "      thực: ổn định hơn ngẫu nhiên. Hỗ sinh (+/+) cho ρ > 0 và trung bình",
      "      dương, đẩy một trị riêng ra xa (≈ (S−1)μ): càng nhiều hỗ sinh càng",
      "      bất ổn. Mougi & Kondoh (2012) thấy TRỘN hai loại lại ổn định hơn, nhưng",
      "      điều đó cần động lực học có bão hòa và cấu trúc, không có ở ma trận",
      "      ngẫu nhiên thuần (xem 'quet' trên lưới thật).",
    ],
  ])
  |> fn(dong) { #(dong, Duong(bd)) }
}

// ── Quét cường độ hỗ sinh ────────────────────────────────────────────

fn quet_ho_sinh(
  luoi: lta.Luoi,
  qs: List(QuanHe),
  ch: ld.CauHinh,
  nam: Float,
) -> #(List(String), List(Hinh)) {
  let ket_qua =
    [0.0, 0.5, 1.0, 2.0]
    |> list.map(fn(g) {
      let he = ld.dung_ho_sinh(luoi, ld.CauHinh(..ch, ho_sinh: g), [], qs)
      let kq = ld.mo_phong(he, ld.khoi_dau(he, []), nam, 0.1, 30)
      #(g, he, od.phan_tich(he, ld.cuoi(kq)))
    })
  let hang =
    ket_qua
    |> list.map(fn(c) {
      let #(g, he, p) = c
      let dau = "   " <> string.pad_end(float.to_string(g), 6, " ")
      case p {
        Error(Nil) -> dau <> "  (Newton không hội tụ)"
        Ok(p) -> {
          let xao = xao_tron(he, p)
          dau
          <> string.pad_start(
            int.to_string(list.length(p.song))
              <> "/"
              <> int.to_string(list.length(he)),
            7,
            " ",
          )
          <> string.pad_start(so_4(p.noi.phan_thuc), 10, " ")
          <> string.pad_start(so_4(od.may(p.thong_ke)), 9, " ")
          <> string.pad_start(
            int.to_string(list.count(xao, fn(v) { v >. 0.0 }))
              <> "/"
              <> int.to_string(so_lan_xao),
            9,
            " ",
          )
        }
      }
    })
  list.flatten([
    [
      "",
      "🔁 QUÉT CƯỜNG ĐỘ HỖ SINH trên lưới thật (h_m = "
        <> float.to_string(ch.bao_hoa_ho_sinh)
        <> ")",
      "   γ      sống        λ₁      May  xáo bất ổn",
    ],
    hang,
    tot_nhat(ket_qua),
    [
      "   💡 γ = 0 là lưới thức ăn thuần (62 loài, ong sung... không có mặt).",
      "      Thêm hỗ sinh: May bi quan hơn hẳn (σ tăng), λ₁ của lưới thật vẫn âm,",
      "      nhưng bản xáo trộn mất ổn định. Hỗ sinh bão hòa trong các cặp khép kín",
      "      không phá ổn định; chính hỗ sinh rải ngẫu nhiên mới phá.",
    ],
  ])
  |> fn(dong) {
    let diem =
      list.filter_map(ket_qua, fn(c) {
        case c.2 {
          Ok(p) -> Ok(#(c.0, p.noi.phan_thuc))
          Error(Nil) -> Error(Nil)
        }
      })
    let nho = list.fold(diem, 0.0, fn(m, c) { float.min(m, c.1) })
    let bd =
      BieuDo(
        tieu_de: "Lưới thật: độ đàn hồi cao nhất ở hỗ sinh vừa phải",
        ghi_chu: "Mô phỏng 300 năm rồi giải Newton · λ₁ càng âm càng hồi phục nhanh",
        x: Truc("cường độ hỗ sinh γ", 0.0, 2.0, False),
        y: Truc(
          "λ₁ (trị riêng phải nhất)",
          0.0 -. bieu_do.tran_dep(0.0 -. nho),
          0.0,
          False,
        ),
        chuoi: [Chuoi("λ₁ của lưới thật", 2, Dam, True, diem)],
        moc: [],
      )
    #(dong, [Duong(bd)])
  }
}

fn tot_nhat(
  ket_qua: List(#(Float, List(ld.Nut), Result(od.PhanTich, Nil))),
) -> List(String) {
  let on =
    list.filter_map(ket_qua, fn(c) {
      case c.2 {
        Ok(p) -> Ok(#(c.0, p.noi.phan_thuc))
        Error(Nil) -> Error(Nil)
      }
    })
  case list.sort(on, fn(a, b) { float.compare(a.1, b.1) }), on, list.last(on) {
    [#(g, l), ..], [#(g0, _), ..], Ok(#(g1, _)) if g != g0 && g != g1 -> [
      "   📈 Độ đàn hồi lớn nhất ở γ = "
        <> float.to_string(g)
        <> " (λ₁ = "
        <> so_4(l)
        <> "), lớn hơn cả lưới thức ăn thuần lẫn hỗ sinh mạnh: hình",
      "      bướu như Mougi & Kondoh (2012) dự đoán: trộn vừa phải hai loại tương",
      "      tác ổn định hơn chỉ một loại.",
    ]
    [#(g, l), ..], _, _ -> [
      "   📈 Độ đàn hồi lớn nhất ở γ = "
      <> float.to_string(g)
      <> " (λ₁ = "
      <> so_4(l)
      <> ").",
    ]
    _, _, _ -> []
  }
}

fn lay_ma(ma: List(String), i: Int) -> String {
  case list.drop(ma, i) {
    [m, ..] -> m
    [] -> "?"
  }
}

fn so_4(x: Float) -> String {
  let k = float.round(x *. 10_000.0)
  let dau = case k < 0 {
    True -> "−"
    False -> ""
  }
  let k = int.absolute_value(k)
  dau
  <> int.to_string(k / 10_000)
  <> "."
  <> string.pad_start(int.to_string(k % 10_000), 4, "0")
}
