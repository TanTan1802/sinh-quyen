//// Cặp mồi – kẻ săn với yếu tố ngẫu nhiên: thuật toán Gillespie cho mô
//// hình Lotka–Volterra (và các phản ứng chức năng của `quan_the`).
////
//// Mô hình tất định cổ điển có các chu kỳ khép kín: hai loài dao động mãi,
//// không bao giờ chạm 0. Nhưng mỗi lần sinh, mỗi lần bị ăn là một sự kiện
//// rời rạc. Các bước ngẫu nhiên đẩy quỹ đạo sang những chu kỳ khác, và vì
//// không có lực nào kéo nó về, nó đi lang thang (một bước ngẫu nhiên trên
//// đại lượng bảo toàn V), cho đến khi một chu kỳ đủ rộng chạm trục: một
//// loài mất. Tuyệt chủng không phải "có thể", mà là CHẮC CHẮN, chỉ còn câu
//// hỏi bao lâu.
////
//// Với hệ số quy mô Ω (số cá thể trên một đơn vị mật độ), x = X/Ω,
//// y = Y/Ω. Bốn sự kiện, mỗi cái có tốc độ bằng Ω × số hạng tương ứng
//// trong phương trình của `quan_the`:
////   mồi sinh       X → X + 1    Ω·α·x
////   mồi chết       X → X − 1    Ω·(α·x²/K + e·x + β·f(x, y)·y)
////   kẻ săn sinh    Y → Y + 1    Ω·δ·f(x, y)·y
////   kẻ săn chết    Y → Y − 1    Ω·(γ + e)·y
//// Trung bình của chuỗi này đúng bằng hệ phương trình tất định, và khi
//// Ω → ∞ quỹ đạo ngẫu nhiên tiến về quỹ đạo tất định (Kurtz 1970).

import gleam/float
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import sinh_quyen/ngau_so.{type Hat}
import sinh_quyen/quan_the.{type ThamSo} as qt
import sinh_quyen/song_song

pub type KetCuc {
  /// Cả hai loài còn sống khi hết thời gian mô phỏng.
  CaHaiCon
  /// Con mồi mất trước (kẻ săn chắc chắn chết đói theo sau).
  MoiMatTruoc(nam: Float)
  /// Kẻ săn mất trước (con mồi được giải phóng).
  SanMatTruoc(nam: Float)
  /// Con mồi vượt `gioi_han` mật độ khi kẻ săn vẫn còn: kẻ săn đã "no"
  /// (Holling II không có K) và không còn kìm được mồi. Dừng mô phỏng ở đây.
  MoiBungNo(nam: Float)
}

/// Mật độ con mồi coi như đã thoát khỏi sự kiểm soát của kẻ săn.
pub const gioi_han = 5000.0

pub type QuyDao {
  QuyDao(
    /// (năm, số mồi, số kẻ săn) lấy mẫu mỗi `buoc_mau` năm, cộng điểm cuối.
    diem: List(#(Float, Int, Int)),
    ket_cuc: KetCuc,
  )
}

/// Bốn tốc độ (mồi sinh, mồi chết, kẻ săn sinh, kẻ săn chết).
fn toc_do(
  p: ThamSo,
  quy_mo: Float,
  xn: Int,
  yn: Int,
) -> #(Float, Float, Float, Float) {
  let x = int.to_float(xn) /. quy_mo
  let y = int.to_float(yn) /. quy_mo
  let f = case xn > 0 && yn > 0 {
    True -> qt.phan_ung_bd(p, x, y)
    False -> 0.0
  }
  let chat = case p.k {
    Some(k) -> p.alpha *. x *. x /. k
    None -> 0.0
  }
  #(
    quy_mo *. p.alpha *. x,
    quy_mo *. { chat +. p.khai_thac *. x +. p.beta *. f *. y },
    quy_mo *. p.delta *. f *. y,
    quy_mo *. { p.gamma +. p.khai_thac } *. y,
  )
}

/// Một bước Gillespie: thời gian chờ và trạng thái mới. `Error` nếu không
/// còn sự kiện nào có thể xảy ra.
fn buoc(
  p: ThamSo,
  quy_mo: Float,
  x: Int,
  y: Int,
  h: Hat,
) -> Result(#(Float, Int, Int, Hat), Nil) {
  let #(a, b, c, d) = toc_do(p, quy_mo, x, y)
  let tong = a +. b +. c +. d
  case tong <=. 0.0 {
    True -> Error(Nil)
    False -> {
      let #(cho, h) = ngau_so.mu(h, tong)
      let #(u, h) = ngau_so.deu(h)
      let u = u *. tong
      let #(x, y) = case u <. a, u <. a +. b, u <. a +. b +. c {
        True, _, _ -> #(x + 1, y)
        False, True, _ -> #(x - 1, y)
        False, False, True -> #(x, y + 1)
        False, False, False -> #(x, y - 1)
      }
      Ok(#(cho, x, y, h))
    }
  }
}

fn ket_cuc_tai(quy_mo: Float, x: Int, y: Int, t: Float) -> Result(KetCuc, Nil) {
  case x, y {
    0, _ -> Ok(MoiMatTruoc(t))
    _, 0 -> Ok(SanMatTruoc(t))
    _, _ ->
      case int.to_float(x) >. gioi_han *. quy_mo {
        True -> Ok(MoiBungNo(t))
        False -> Error(Nil)
      }
  }
}

/// Một quỹ đạo, ghi lại để vẽ. Dừng khi một loài mất.
pub fn quy_dao(
  p: ThamSo,
  quy_mo: Float,
  x0: Int,
  y0: Int,
  nam: Float,
  buoc_mau: Float,
  h: Hat,
) -> QuyDao {
  lap_ghi(p, quy_mo, x0, y0, 0.0, nam, buoc_mau, buoc_mau, h, [#(0.0, x0, y0)])
}

fn lap_ghi(
  p: ThamSo,
  quy_mo: Float,
  x: Int,
  y: Int,
  t: Float,
  nam: Float,
  buoc_mau: Float,
  mau_ke: Float,
  h: Hat,
  acc: List(#(Float, Int, Int)),
) -> QuyDao {
  case ket_cuc_tai(quy_mo, x, y, t) {
    Ok(kc) -> QuyDao(list.reverse([#(t, x, y), ..acc]), kc)
    Error(Nil) ->
      case buoc(p, quy_mo, x, y, h) {
        Error(Nil) -> QuyDao(list.reverse([#(nam, x, y), ..acc]), CaHaiCon)
        Ok(#(cho, x2, y2, h)) -> {
          let t2 = t +. cho
          // Ghi trạng thái (cũ) tại mọi mốc lấy mẫu mà bước chờ đi qua.
          let #(acc, mau_ke) =
            ghi_moc(acc, mau_ke, float.min(t2, nam), x, y, buoc_mau)
          case t2 >=. nam {
            True -> QuyDao(list.reverse([#(nam, x, y), ..acc]), CaHaiCon)
            False ->
              lap_ghi(p, quy_mo, x2, y2, t2, nam, buoc_mau, mau_ke, h, acc)
          }
        }
      }
  }
}

fn ghi_moc(
  acc: List(#(Float, Int, Int)),
  mau_ke: Float,
  den: Float,
  x: Int,
  y: Int,
  buoc_mau: Float,
) -> #(List(#(Float, Int, Int)), Float) {
  case mau_ke <. den {
    False -> #(acc, mau_ke)
    True ->
      ghi_moc([#(mau_ke, x, y), ..acc], mau_ke +. buoc_mau, den, x, y, buoc_mau)
  }
}

/// Chỉ cần biết kết cục (nhanh hơn, không ghi quỹ đạo).
pub fn ket_cuc(
  p: ThamSo,
  quy_mo: Float,
  x0: Int,
  y0: Int,
  nam: Float,
  h: Hat,
) -> KetCuc {
  lap(p, quy_mo, x0, y0, 0.0, nam, h)
}

fn lap(
  p: ThamSo,
  quy_mo: Float,
  x: Int,
  y: Int,
  t: Float,
  nam: Float,
  h: Hat,
) -> KetCuc {
  case ket_cuc_tai(quy_mo, x, y, t) {
    Ok(kc) -> kc
    Error(Nil) ->
      case buoc(p, quy_mo, x, y, h) {
        Error(Nil) -> CaHaiCon
        Ok(#(cho, x2, y2, h)) ->
          case t +. cho >=. nam {
            True -> CaHaiCon
            False -> lap(p, quy_mo, x2, y2, t +. cho, nam, h)
          }
      }
  }
}

pub type ThongKe {
  ThongKe(
    so_lan: Int,
    /// Năm con mồi mất trước, đã sắp xếp.
    moi_truoc: List(Float),
    /// Năm kẻ săn mất trước, đã sắp xếp.
    san_truoc: List(Float),
    /// Số lần con mồi bùng nổ (cả hai còn, nhưng kẻ săn hết kìm được mồi).
    bung_no: Int,
  )
}

pub fn nhieu_lan(
  p: ThamSo,
  quy_mo: Float,
  x0: Int,
  y0: Int,
  nam: Float,
  so_lan: Int,
  h: Hat,
) -> ThongKe {
  let #(moi, san, no) =
    song_song.lap(so_lan, fn(i) {
      ket_cuc(p, quy_mo, x0, y0, nam, ngau_so.tach(h, i))
    })
    |> list.fold(#([], [], 0), fn(acc, k) {
      let #(moi, san, no) = acc
      case k {
        CaHaiCon -> acc
        MoiMatTruoc(t) -> #([t, ..moi], san, no)
        SanMatTruoc(t) -> #(moi, [t, ..san], no)
        MoiBungNo(_) -> #(moi, san, no + 1)
      }
    })
  ThongKe(
    so_lan,
    list.sort(moi, float.compare),
    list.sort(san, float.compare),
    no,
  )
}

/// Số lần có ít nhất một loài mất.
pub fn so_mat(t: ThongKe) -> Int {
  list.length(t.moi_truoc) + list.length(t.san_truoc)
}

/// Tất cả các năm mất loài đầu tiên, đã sắp xếp.
pub fn thoi_diem(t: ThongKe) -> List(Float) {
  list.append(t.moi_truoc, t.san_truoc) |> list.sort(float.compare)
}
