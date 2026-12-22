//// Lệnh CLI về lịch sử sự sống: dòng thời gian, các kỷ, cùng thời,
//// hóa thạch sống.

import gleam/float
import gleam/int
import gleam/list
import gleam/string
import sinh_quyen/dia_chat.{type Ky, CachNhau, CungThoi, dinh_dang}
import sinh_quyen/hien_thi
import sinh_quyen/loai.{type Loai, DaTuyetChung, HienDai, HoaThachSong}

fn khoang_chuoi(l: Loai) -> String {
  case l.nien_dai {
    DaTuyetChung(tu:, den:) ->
      dinh_dang(tu) <> " → " <> dinh_dang(den) <> " triệu năm trước"
    HoaThachSong(tu:, dong_doi:) ->
      dong_doi <> " có từ ~" <> dinh_dang(tu) <> " triệu năm trước"
    HienDai -> "hiện đại"
  }
}

fn tieu_de_ky(k: Ky) -> String {
  "━━ Kỷ "
  <> k.ten
  <> " · Đại "
  <> k.dai
  <> " · "
  <> dinh_dang(k.bat_dau)
  <> " – "
  <> dinh_dang(k.ket_thuc)
  <> " triệu năm trước  ⏰ "
  <> dia_chat.dong_ho_24h(k.bat_dau)
}

/// Dòng thời gian từ kỷ Cambri tới nay, xen kẽ các lần đại tuyệt chủng.
pub fn dong_thoi_gian(ds: List(Loai)) -> String {
  let mo_dau =
    "🕰  DÒNG THỜI GIAN SỰ SỐNG\n"
    <> "⏰ = nếu nén 538,8 triệu năm (từ đầu kỷ Cambri) vào 1 ngày 24 giờ\n"
  let than =
    dia_chat.cac_ky()
    |> list.map(fn(k) {
      let hoa_thach =
        ds
        |> list.filter(fn(l) {
          case l.nien_dai {
            DaTuyetChung(..) -> dia_chat.song_trong_ky(l, k)
            _ -> False
          }
        })
        |> list.map(fn(l) {
          "   🦴 "
          <> string.pad_end(l.ten, 36, " ")
          <> dinh_dang(dia_chat.khoang(l).0)
          <> " → "
          <> dinh_dang(dia_chat.khoang(l).1)
        })
      let xuat_hien =
        ds
        |> list.filter(fn(l) {
          case l.nien_dai {
            HoaThachSong(..) -> dia_chat.xuat_hien_trong_ky(l, k)
            _ -> False
          }
        })
        |> list.map(fn(l) {
          let assert HoaThachSong(dong_doi:, ..) = l.nien_dai
          "   🌱 Xuất hiện: " <> dong_doi <> " (nay còn: " <> l.ten <> ")"
        })
      let tham_hoa =
        dia_chat.dai_tuyet_chung()
        |> list.filter(fn(d) {
          d.thoi_diem >=. k.ket_thuc && d.thoi_diem <. k.bat_dau
        })
        |> list.map(fn(d) {
          "   ☄  ĐẠI TUYỆT CHỦNG "
          <> string.uppercase(d.ten)
          <> " ("
          <> dinh_dang(d.thoi_diem)
          <> " tr.n.t, ⏰ "
          <> dia_chat.dong_ho_24h(d.thoi_diem)
          <> "): "
          <> d.mo_ta
        })
      [tieu_de_ky(k), ..list.flatten([hoa_thach, xuat_hien, tham_hoa])]
      |> string.join("\n")
    })
    |> string.join("\n")
  let ket =
    "\n━━ Hôm nay ━━\n   🐾 "
    <> int.to_string(list.count(ds, loai.dang_song))
    <> " loài trong dữ liệu đang sống.\n"
    <> "   👣 Người hiện đại (Homo sapiens) xuất hiện khoảng 0,3 triệu năm trước, lúc ⏰ "
    <> dia_chat.dong_ho_24h(0.3)
    <> ", tức chưa tới 1 phút cuối cùng của ngày."
  mo_dau <> than <> ket
}

pub fn ky(ds: List(Loai), ma: String) -> String {
  case dia_chat.tim_ky(ma) {
    Error(Nil) ->
      "Không có kỷ '"
      <> ma
      <> "'. Chọn một trong: "
      <> {
        dia_chat.cac_ky()
        |> list.map(fn(k) { k.ma })
        |> string.join(", ")
      }
    Ok(k) -> {
      let song = list.filter(ds, dia_chat.song_trong_ky(_, k))
      let than = case song {
        [] -> "(Chưa có loài nào trong dữ liệu sống ở kỷ này.)"
        _ ->
          song
          |> list.map(fn(l) {
            hien_thi.bieu_tuong(l)
            <> " "
            <> string.pad_end(l.ten, 36, " ")
            <> khoang_chuoi(l)
          })
          |> string.join("\n")
      }
      tieu_de_ky(k) <> "\n" <> than
    }
  }
}

pub fn cung_thoi(a: Loai, b: Loai) -> String {
  let mo_ta = fn(l: Loai) { l.ten <> " (" <> khoang_chuoi(l) <> ")" }
  let dau = mo_ta(a) <> "\n" <> mo_ta(b) <> "\n\n"
  dau
  <> case dia_chat.cung_thoi(a, b) {
    CungThoi(tu: 0.0, den: 0.0) -> "✅ Cả hai đều đang sống hôm nay."
    CungThoi(tu:, den:) ->
      "✅ Có! Chúng (hoặc dòng dõi của chúng) cùng tồn tại trong khoảng "
      <> dinh_dang(tu)
      <> " → "
      <> dinh_dang(den)
      <> " triệu năm trước."
    // Loài hiện đại chỉ được tính "từ hôm nay" vì dữ liệu không ghi hóa thạch
    // của chúng; khi khoảng cách nhỏ hơn vài triệu năm thì không kết luận được.
    CachNhau(trieu_nam:)
      if trieu_nam <. 3.0 && { a.nien_dai == HienDai || b.nien_dai == HienDai }
    ->
      "❓ Chưa đủ dữ liệu: hai loài chỉ cách nhau khoảng "
      <> dinh_dang(trieu_nam)
      <> " triệu năm theo dữ liệu, nhưng dữ liệu không ghi niên đại hóa thạch của loài hiện đại (nhiều loài, như hổ, đã có từ vài triệu năm trước), nên có thể chúng từng gặp nhau."
    CachNhau(trieu_nam:) ->
      "❌ Không bao giờ gặp nhau. Hai loài cách nhau khoảng "
      <> dinh_dang(trieu_nam)
      <> " triệu năm."
  }
}

pub fn hoa_thach_song(ds: List(Loai)) -> String {
  "🌿 HÓA THẠCH SỐNG: những dòng dõi gần như không đổi qua hàng triệu năm\n\n"
  <> {
    ds
    |> list.filter(fn(l) {
      case l.nien_dai {
        HoaThachSong(..) -> True
        _ -> False
      }
    })
    |> list.sort(fn(a, b) {
      let #(ta, _) = dia_chat.khoang(a)
      let #(tb, _) = dia_chat.khoang(b)
      float.compare(tb, ta)
    })
    |> list.map(fn(l) {
      hien_thi.bieu_tuong(l)
      <> " "
      <> string.pad_end(l.ten, 26, " ")
      <> khoang_chuoi(l)
      <> " · "
      <> loai.tinh_trang_ma(l.tinh_trang)
    })
    |> string.join("\n")
  }
  <> "\n\nSống sót qua nhiều lần đại tuyệt chủng, nhưng nhiều loài nay lại bị đe dọa vì con người."
}
