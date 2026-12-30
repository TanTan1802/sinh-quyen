//// Nhiều mảnh sống (metapopulation): cặp mồi – kẻ săn Gillespie trên M mảnh
//// xếp thành vòng, cá thể di cư sang mảnh bên cạnh.
////
//// Huffaker (1958) nuôi ve ăn cam và ve săn mồi trên những quả cam: một quả
//// thì hai loài mất sau vài tuần; nhiều quả nối với nhau bằng đường đi khó
//// khăn thì dao động kéo dài nhiều tháng. Lý do: mồi bị xóa ở mảnh này vẫn
//// còn ở mảnh khác, và tái định cư mảnh trống trước khi kẻ săn tìm tới.
//// Điều đó cần các mảnh dao động LỆCH PHA nhau:
//// - di cư quá ít: mỗi mảnh tự mất, không ai tái định cư;
//// - di cư quá nhiều: các mảnh đồng bộ, cả hệ thành một mảnh lớn;
//// - ở giữa: các mảnh lệch pha, cục bộ mất rồi lại có, toàn cục tồn tại.
////
//// Trong mỗi mảnh i, bốn sự kiện của `gillespie_san_moi` cộng hai sự kiện
//// di cư: một con mồi rời mảnh với tốc độ m_x·Xᵢ, một kẻ săn với m_y·Yᵢ,
//// sang mảnh i − 1 hoặc i + 1 (vòng), mỗi bên xác suất 1/2.

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import sinh_quyen/gillespie_san_moi.{
  type KetCuc, CaHaiCon, MoiBungNo, MoiMatTruoc, SanMatTruoc,
}
import sinh_quyen/ngau_so.{type Hat}
import sinh_quyen/quan_the.{type ThamSo} as qt
import sinh_quyen/song_song

pub type CauHinh {
  CauHinh(
    p: ThamSo,
    /// Quy mô Ω của MỖI mảnh (cá thể trên một đơn vị mật độ).
    quy_mo: Float,
    so_manh: Int,
    /// Tốc độ di cư mỗi cá thể mỗi năm (mồi, kẻ săn).
    di_cu_moi: Float,
    di_cu_san: Float,
  )
}

/// Số (mồi, kẻ săn) của từng mảnh.
pub type TrangThai =
  List(#(Int, Int))

pub type QuyDao {
  QuyDao(
    /// (năm, trạng thái từng mảnh) lấy mẫu mỗi `buoc_mau` năm, cộng điểm cuối.
    diem: List(#(Float, TrangThai)),
    ket_cuc: KetCuc,
  )
}

/// Trạng thái ban đầu: mảnh 0 bắt đầu với (x0, y0), các mảnh khác lệch pha
/// dần theo một chu kỳ tất định, để không bắt đầu đồng bộ hoàn toàn.
pub fn ban_dau(c: CauHinh, x0: Float, y0: Float, lech: Bool) -> TrangThai {
  case lech {
    False ->
      list.repeat(
        #(
          int.max(1, float.round(x0 *. c.quy_mo)),
          int.max(1, float.round(y0 *. c.quy_mo)),
        ),
        c.so_manh,
      )
    True -> {
      // Chạy tất định một chu kỳ, lấy M điểm cách đều làm điểm xuất phát.
      // Chu kỳ của dao động nhỏ quanh cân bằng (đúng với mô hình cổ điển,
      // gần đúng với các mô hình khác: chỉ dùng để rải pha).
      let chu_ky = qt.chu_ky_ly_thuyet(c.p)
      let kq = qt.mo_phong(c.p, x0, y0, chu_ky, 0.01, c.so_manh * 4)
      let ds = kq.diem
      let n = list.length(ds)
      int.range(c.so_manh - 1, -1, [], fn(acc, i) { [i, ..acc] })
      |> list.map(fn(i) {
        let j = i * n / c.so_manh
        case list.drop(ds, j) |> list.first {
          Ok(d) -> #(
            int.max(1, float.round(d.x *. c.quy_mo)),
            int.max(1, float.round(d.y *. c.quy_mo)),
          )
          Error(Nil) -> #(
            int.max(1, float.round(x0 *. c.quy_mo)),
            int.max(1, float.round(y0 *. c.quy_mo)),
          )
        }
      })
    }
  }
}

// ── Trạng thái bên trong: mỗi mảnh nhớ sẵn các tốc độ của nó ─────────
//
// Mỗi sự kiện chỉ đổi một hoặc hai mảnh, nên chỉ tính lại tốc độ của
// những mảnh đó. Các mảnh khác giữ nguyên tốc độ đã tính.

type Manh {
  Manh(
    x: Int,
    y: Int,
    /// mồi sinh, mồi chết, săn sinh, săn chết, mồi di cư, săn di cư
    td: #(Float, Float, Float, Float, Float, Float),
    tong: Float,
  )
}

fn manh(c: CauHinh, xn: Int, yn: Int) -> Manh {
  let p = c.p
  let om = c.quy_mo
  let x = int.to_float(xn) /. om
  let y = int.to_float(yn) /. om
  let f = case xn > 0 && yn > 0 {
    True -> qt.phan_ung_bd(p, x, y)
    False -> 0.0
  }
  let chat = case p.k {
    Some(k) -> p.alpha *. x *. x /. k
    None -> 0.0
  }
  let a = om *. p.alpha *. x
  let b = om *. { chat +. p.khai_thac *. x +. p.beta *. f *. y }
  let cc = om *. p.delta *. f *. y
  let d = om *. { p.gamma +. p.khai_thac } *. y
  let e = c.di_cu_moi *. int.to_float(xn)
  let g = c.di_cu_san *. int.to_float(yn)
  Manh(xn, yn, #(a, b, cc, d, e, g), a +. b +. cc +. d +. e +. g)
}

fn vao(c: CauHinh, s: TrangThai) -> List(Manh) {
  list.map(s, fn(m) { manh(c, m.0, m.1) })
}

fn ra(ms: List(Manh)) -> TrangThai {
  list.map(ms, fn(m) { #(m.x, m.y) })
}

/// Tìm (mảnh, sự kiện) ứng với u ∈ [0, tổng).
fn chon(ms: List(Manh), u: Float, i: Int) -> #(Int, Int) {
  case ms {
    [] -> #(int.max(i - 1, 0), 0)
    [m, ..con] ->
      case u <. m.tong || con == [] {
        True -> #(i, su_kien(m.td, u))
        False -> chon(con, u -. m.tong, i + 1)
      }
  }
}

fn su_kien(td: #(Float, Float, Float, Float, Float, Float), u: Float) -> Int {
  let #(a, b, c, d, e, _) = td
  case u <. a, u <. a +. b, u <. a +. b +. c, u <. a +. b +. c +. d {
    True, _, _, _ -> 0
    _, True, _, _ -> 1
    _, _, True, _ -> 2
    _, _, _, True -> 3
    _, _, _, _ ->
      case u <. a +. b +. c +. d +. e {
        True -> 4
        False -> 5
      }
  }
}

/// Đổi mảnh i (và mảnh j, nếu j ≥ 0) rồi tính lại tốc độ của riêng chúng.
/// Phần đuôi sau mảnh cuối cùng được đổi giữ nguyên, không dựng lại.
fn doi(
  c: CauHinh,
  ms: List(Manh),
  i: Int,
  dx: Int,
  dy: Int,
  j: Int,
) -> List(Manh) {
  doi_lap(c, ms, 0, i, dx, dy, j, int.max(i, j), [])
}

fn doi_lap(
  c: CauHinh,
  ms: List(Manh),
  k: Int,
  i: Int,
  dx: Int,
  dy: Int,
  j: Int,
  cuoi: Int,
  truoc: List(Manh),
) -> List(Manh) {
  case ms {
    [] -> list.reverse(truoc)
    [m, ..con] -> {
      let m2 = case k == i, k == j {
        True, _ -> manh(c, m.x + dx, m.y + dy)
        _, True -> manh(c, m.x - dx, m.y - dy)
        _, _ -> m
      }
      case k >= cuoi {
        True -> noi(truoc, [m2, ..con])
        False -> doi_lap(c, con, k + 1, i, dx, dy, j, cuoi, [m2, ..truoc])
      }
    }
  }
}

fn noi(truoc: List(Manh), sau: List(Manh)) -> List(Manh) {
  case truoc {
    [] -> sau
    [m, ..con] -> noi(con, [m, ..sau])
  }
}

/// Một bước Gillespie trên cả hệ.
fn buoc(
  c: CauHinh,
  ms: List(Manh),
  h: Hat,
) -> Result(#(Float, List(Manh), Hat), Nil) {
  let tong_td = list.fold(ms, 0.0, fn(a, m) { a +. m.tong })
  case tong_td <=. 0.0 {
    True -> Error(Nil)
    False -> {
      let #(cho, h) = ngau_so.mu(h, tong_td)
      let #(u, h) = ngau_so.deu(h)
      let #(i, e) = chon(ms, u *. tong_td, 0)
      let #(ms, h) = case e {
        0 -> #(doi(c, ms, i, 1, 0, -1), h)
        1 -> #(doi(c, ms, i, -1, 0, -1), h)
        2 -> #(doi(c, ms, i, 0, 1, -1), h)
        3 -> #(doi(c, ms, i, 0, -1, -1), h)
        _ -> {
          let #(v, h) = ngau_so.deu(h)
          let j = case v <. 0.5 {
            True -> { i + c.so_manh - 1 } % c.so_manh
            False -> { i + 1 } % c.so_manh
          }
          case e {
            4 -> #(doi(c, ms, i, -1, 0, j), h)
            _ -> #(doi(c, ms, i, 0, -1, j), h)
          }
        }
      }
      Ok(#(cho, ms, h))
    }
  }
}

fn ket_cuc_tai(c: CauHinh, ms: List(Manh), t: Float) -> Result(KetCuc, Nil) {
  let #(x, y) = list.fold(ms, #(0, 0), fn(a, m) { #(a.0 + m.x, a.1 + m.y) })
  case x, y {
    0, _ -> Ok(MoiMatTruoc(t))
    _, 0 -> Ok(SanMatTruoc(t))
    _, _ ->
      case
        int.to_float(x)
        >. gillespie_san_moi.gioi_han *. c.quy_mo *. int.to_float(c.so_manh)
      {
        True -> Ok(MoiBungNo(t))
        False -> Error(Nil)
      }
  }
}

/// Kết cục toàn cục: một loài mất khỏi MỌI mảnh.
pub fn ket_cuc(c: CauHinh, s: TrangThai, nam: Float, h: Hat) -> KetCuc {
  lap(c, vao(c, s), 0.0, nam, h)
}

fn lap(c: CauHinh, ms: List(Manh), t: Float, nam: Float, h: Hat) -> KetCuc {
  case ket_cuc_tai(c, ms, t) {
    Ok(kc) -> kc
    Error(Nil) ->
      case buoc(c, ms, h) {
        Error(Nil) -> CaHaiCon
        Ok(#(cho, ms2, h)) ->
          case t +. cho >=. nam {
            True -> CaHaiCon
            False -> lap(c, ms2, t +. cho, nam, h)
          }
      }
  }
}

/// Một quỹ đạo, ghi trạng thái từng mảnh.
pub fn quy_dao(
  c: CauHinh,
  s: TrangThai,
  nam: Float,
  buoc_mau: Float,
  h: Hat,
) -> QuyDao {
  lap_ghi(c, vao(c, s), 0.0, nam, buoc_mau, buoc_mau, h, [#(0.0, s)])
}

fn lap_ghi(
  c: CauHinh,
  ms: List(Manh),
  t: Float,
  nam: Float,
  buoc_mau: Float,
  mau_ke: Float,
  h: Hat,
  acc: List(#(Float, TrangThai)),
) -> QuyDao {
  case ket_cuc_tai(c, ms, t) {
    Ok(kc) -> QuyDao(list.reverse([#(t, ra(ms)), ..acc]), kc)
    Error(Nil) ->
      case buoc(c, ms, h) {
        Error(Nil) -> QuyDao(list.reverse([#(nam, ra(ms)), ..acc]), CaHaiCon)
        Ok(#(cho, ms2, h)) -> {
          let t2 = t +. cho
          let #(acc, mau_ke) = case mau_ke <. float.min(t2, nam) {
            True -> ghi_moc(acc, mau_ke, float.min(t2, nam), ra(ms), buoc_mau)
            False -> #(acc, mau_ke)
          }
          case t2 >=. nam {
            True -> QuyDao(list.reverse([#(nam, ra(ms)), ..acc]), CaHaiCon)
            False -> lap_ghi(c, ms2, t2, nam, buoc_mau, mau_ke, h, acc)
          }
        }
      }
  }
}

fn ghi_moc(
  acc: List(#(Float, TrangThai)),
  mau_ke: Float,
  den: Float,
  s: TrangThai,
  buoc_mau: Float,
) -> #(List(#(Float, TrangThai)), Float) {
  case mau_ke <. den {
    False -> #(acc, mau_ke)
    True -> ghi_moc([#(mau_ke, s), ..acc], mau_ke +. buoc_mau, den, s, buoc_mau)
  }
}

pub type ThongKe {
  ThongKe(
    so_lan: Int,
    /// Năm mất loài đầu tiên (toàn cục), đã sắp xếp.
    thoi_diem: List(Float),
    moi_truoc: Int,
    san_truoc: Int,
    bung_no: Int,
  )
}

pub fn nhieu_lan(
  c: CauHinh,
  s: TrangThai,
  nam: Float,
  so_lan: Int,
  h: Hat,
) -> ThongKe {
  let #(tg, m, sn, no) =
    song_song.lap(so_lan, fn(i) { ket_cuc(c, s, nam, ngau_so.tach(h, i)) })
    |> list.fold(#([], 0, 0, 0), fn(acc, k) {
      let #(tg, m, sn, no) = acc
      case k {
        CaHaiCon -> acc
        MoiMatTruoc(t) -> #([t, ..tg], m + 1, sn, no)
        SanMatTruoc(t) -> #([t, ..tg], m, sn + 1, no)
        MoiBungNo(_) -> #(tg, m, sn, no + 1)
      }
    })
  ThongKe(so_lan, list.sort(tg, float.compare), m, sn, no)
}
