import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import * as $option from "../../gleam_stdlib/gleam/option.mjs";
import { None, Some } from "../../gleam_stdlib/gleam/option.mjs";
import {
  Ok,
  Error,
  toList,
  prepend as listPrepend,
  CustomType as $CustomType,
  divideFloat,
} from "../gleam.mjs";
import * as $ngau_so from "../sinh_quyen/ngau_so.mjs";
import * as $qt from "../sinh_quyen/quan_the.mjs";
import * as $song_song from "../sinh_quyen/song_song.mjs";

export class CaHaiCon extends $CustomType {}
export const KetCuc$CaHaiCon = () => new CaHaiCon();
export const KetCuc$isCaHaiCon = (value) => value instanceof CaHaiCon;

/**
 * Con mồi mất trước (kẻ săn chắc chắn chết đói theo sau).
 */
export class MoiMatTruoc extends $CustomType {
  constructor(nam) {
    super();
    this.nam = nam;
  }
}
export const KetCuc$MoiMatTruoc = (nam) => new MoiMatTruoc(nam);
export const KetCuc$isMoiMatTruoc = (value) => value instanceof MoiMatTruoc;
export const KetCuc$MoiMatTruoc$nam = (value) => value.nam;
export const KetCuc$MoiMatTruoc$0 = (value) => value.nam;

/**
 * Kẻ săn mất trước (con mồi được giải phóng).
 */
export class SanMatTruoc extends $CustomType {
  constructor(nam) {
    super();
    this.nam = nam;
  }
}
export const KetCuc$SanMatTruoc = (nam) => new SanMatTruoc(nam);
export const KetCuc$isSanMatTruoc = (value) => value instanceof SanMatTruoc;
export const KetCuc$SanMatTruoc$nam = (value) => value.nam;
export const KetCuc$SanMatTruoc$0 = (value) => value.nam;

/**
 * Con mồi vượt `gioi_han` mật độ khi kẻ săn vẫn còn: kẻ săn đã "no"
 * (Holling II không có K) và không còn kìm được mồi. Dừng mô phỏng ở đây.
 */
export class MoiBungNo extends $CustomType {
  constructor(nam) {
    super();
    this.nam = nam;
  }
}
export const KetCuc$MoiBungNo = (nam) => new MoiBungNo(nam);
export const KetCuc$isMoiBungNo = (value) => value instanceof MoiBungNo;
export const KetCuc$MoiBungNo$nam = (value) => value.nam;
export const KetCuc$MoiBungNo$0 = (value) => value.nam;

export class QuyDao extends $CustomType {
  constructor(diem, ket_cuc) {
    super();
    this.diem = diem;
    this.ket_cuc = ket_cuc;
  }
}
export const QuyDao$QuyDao = (diem, ket_cuc) => new QuyDao(diem, ket_cuc);
export const QuyDao$isQuyDao = (value) => value instanceof QuyDao;
export const QuyDao$QuyDao$diem = (value) => value.diem;
export const QuyDao$QuyDao$0 = (value) => value.diem;
export const QuyDao$QuyDao$ket_cuc = (value) => value.ket_cuc;
export const QuyDao$QuyDao$1 = (value) => value.ket_cuc;

export class ThongKe extends $CustomType {
  constructor(so_lan, moi_truoc, san_truoc, bung_no) {
    super();
    this.so_lan = so_lan;
    this.moi_truoc = moi_truoc;
    this.san_truoc = san_truoc;
    this.bung_no = bung_no;
  }
}
export const ThongKe$ThongKe = (so_lan, moi_truoc, san_truoc, bung_no) =>
  new ThongKe(so_lan, moi_truoc, san_truoc, bung_no);
export const ThongKe$isThongKe = (value) => value instanceof ThongKe;
export const ThongKe$ThongKe$so_lan = (value) => value.so_lan;
export const ThongKe$ThongKe$0 = (value) => value.so_lan;
export const ThongKe$ThongKe$moi_truoc = (value) => value.moi_truoc;
export const ThongKe$ThongKe$1 = (value) => value.moi_truoc;
export const ThongKe$ThongKe$san_truoc = (value) => value.san_truoc;
export const ThongKe$ThongKe$2 = (value) => value.san_truoc;
export const ThongKe$ThongKe$bung_no = (value) => value.bung_no;
export const ThongKe$ThongKe$3 = (value) => value.bung_no;

/**
 * Mật độ con mồi coi như đã thoát khỏi sự kiểm soát của kẻ săn.
 */
export const gioi_han = 5000.0;

/**
 * Bốn tốc độ (mồi sinh, mồi chết, kẻ săn sinh, kẻ săn chết).
 * 
 * @ignore
 */
function toc_do(p, quy_mo, xn, yn) {
  let x = divideFloat($int.to_float(xn), quy_mo);
  let y = divideFloat($int.to_float(yn), quy_mo);
  let _block;
  let $ = (xn > 0) && (yn > 0);
  if ($) {
    _block = $qt.phan_ung_bd(p, x, y);
  } else {
    _block = 0.0;
  }
  let f = _block;
  let _block$1;
  let $1 = p.k;
  if ($1 instanceof Some) {
    let k = $1[0];
    _block$1 = divideFloat(((p.alpha * x) * x), k);
  } else {
    _block$1 = 0.0;
  }
  let chat = _block$1;
  return [
    (quy_mo * p.alpha) * x,
    quy_mo * ((chat + (p.khai_thac * x)) + ((p.beta * f) * y)),
    ((quy_mo * p.delta) * f) * y,
    (quy_mo * (p.gamma + p.khai_thac)) * y,
  ];
}

/**
 * Một bước Gillespie: thời gian chờ và trạng thái mới. `Error` nếu không
 * còn sự kiện nào có thể xảy ra.
 * 
 * @ignore
 */
function buoc(p, quy_mo, x, y, h) {
  let $ = toc_do(p, quy_mo, x, y);
  let a;
  let b;
  let c;
  let d;
  a = $[0];
  b = $[1];
  c = $[2];
  d = $[3];
  let tong = ((a + b) + c) + d;
  let $1 = tong <= 0.0;
  if ($1) {
    return new Error(undefined);
  } else {
    let $2 = $ngau_so.mu(h, tong);
    let cho;
    let h$1;
    cho = $2[0];
    h$1 = $2[1];
    let $3 = $ngau_so.deu(h$1);
    let u;
    let h$2;
    u = $3[0];
    h$2 = $3[1];
    let u$1 = u * tong;
    let _block;
    let $5 = u$1 < a;
    let $6 = u$1 < (a + b);
    let $7 = u$1 < ((a + b) + c);
    if ($5) {
      _block = [x + 1, y];
    } else if ($6) {
      _block = [x - 1, y];
    } else if ($7) {
      _block = [x, y + 1];
    } else {
      _block = [x, y - 1];
    }
    let $4 = _block;
    let x$1;
    let y$1;
    x$1 = $4[0];
    y$1 = $4[1];
    return new Ok([cho, x$1, y$1, h$2]);
  }
}

function ghi_moc(loop$acc, loop$mau_ke, loop$den, loop$x, loop$y, loop$buoc_mau) {
  while (true) {
    let acc = loop$acc;
    let mau_ke = loop$mau_ke;
    let den = loop$den;
    let x = loop$x;
    let y = loop$y;
    let buoc_mau = loop$buoc_mau;
    let $ = mau_ke < den;
    if ($) {
      loop$acc = listPrepend([mau_ke, x, y], acc);
      loop$mau_ke = mau_ke + buoc_mau;
      loop$den = den;
      loop$x = x;
      loop$y = y;
      loop$buoc_mau = buoc_mau;
    } else {
      return [acc, mau_ke];
    }
  }
}

/**
 * Số lần có ít nhất một loài mất.
 */
export function so_mat(t) {
  return $list.length(t.moi_truoc) + $list.length(t.san_truoc);
}

/**
 * Tất cả các năm mất loài đầu tiên, đã sắp xếp.
 */
export function thoi_diem(t) {
  let _pipe = $list.append(t.moi_truoc, t.san_truoc);
  return $list.sort(_pipe, $float.compare);
}

function ket_cuc_tai(quy_mo, x, y, t) {
  if (x === 0) {
    return new Ok(new MoiMatTruoc(t));
  } else if (y === 0) {
    return new Ok(new SanMatTruoc(t));
  } else {
    let $ = $int.to_float(x) > (gioi_han * quy_mo);
    if ($) {
      return new Ok(new MoiBungNo(t));
    } else {
      return new Error(undefined);
    }
  }
}

function lap_ghi(
  loop$p,
  loop$quy_mo,
  loop$x,
  loop$y,
  loop$t,
  loop$nam,
  loop$buoc_mau,
  loop$mau_ke,
  loop$h,
  loop$acc
) {
  while (true) {
    let p = loop$p;
    let quy_mo = loop$quy_mo;
    let x = loop$x;
    let y = loop$y;
    let t = loop$t;
    let nam = loop$nam;
    let buoc_mau = loop$buoc_mau;
    let mau_ke = loop$mau_ke;
    let h = loop$h;
    let acc = loop$acc;
    let $ = ket_cuc_tai(quy_mo, x, y, t);
    if ($ instanceof Ok) {
      let kc = $[0];
      return new QuyDao($list.reverse(listPrepend([t, x, y], acc)), kc);
    } else {
      let $1 = buoc(p, quy_mo, x, y, h);
      if ($1 instanceof Ok) {
        let cho = $1[0][0];
        let x2 = $1[0][1];
        let y2 = $1[0][2];
        let h$1 = $1[0][3];
        let t2 = t + cho;
        let $2 = ghi_moc(acc, mau_ke, $float.min(t2, nam), x, y, buoc_mau);
        let acc$1;
        let mau_ke$1;
        acc$1 = $2[0];
        mau_ke$1 = $2[1];
        let $3 = t2 >= nam;
        if ($3) {
          return new QuyDao(
            $list.reverse(listPrepend([nam, x, y], acc$1)),
            new CaHaiCon(),
          );
        } else {
          loop$p = p;
          loop$quy_mo = quy_mo;
          loop$x = x2;
          loop$y = y2;
          loop$t = t2;
          loop$nam = nam;
          loop$buoc_mau = buoc_mau;
          loop$mau_ke = mau_ke$1;
          loop$h = h$1;
          loop$acc = acc$1;
        }
      } else {
        return new QuyDao(
          $list.reverse(listPrepend([nam, x, y], acc)),
          new CaHaiCon(),
        );
      }
    }
  }
}

/**
 * Một quỹ đạo, ghi lại để vẽ. Dừng khi một loài mất.
 */
export function quy_dao(p, quy_mo, x0, y0, nam, buoc_mau, h) {
  return lap_ghi(
    p,
    quy_mo,
    x0,
    y0,
    0.0,
    nam,
    buoc_mau,
    buoc_mau,
    h,
    toList([[0.0, x0, y0]]),
  );
}

function lap(loop$p, loop$quy_mo, loop$x, loop$y, loop$t, loop$nam, loop$h) {
  while (true) {
    let p = loop$p;
    let quy_mo = loop$quy_mo;
    let x = loop$x;
    let y = loop$y;
    let t = loop$t;
    let nam = loop$nam;
    let h = loop$h;
    let $ = ket_cuc_tai(quy_mo, x, y, t);
    if ($ instanceof Ok) {
      let kc = $[0];
      return kc;
    } else {
      let $1 = buoc(p, quy_mo, x, y, h);
      if ($1 instanceof Ok) {
        let cho = $1[0][0];
        let x2 = $1[0][1];
        let y2 = $1[0][2];
        let h$1 = $1[0][3];
        let $2 = (t + cho) >= nam;
        if ($2) {
          return new CaHaiCon();
        } else {
          loop$p = p;
          loop$quy_mo = quy_mo;
          loop$x = x2;
          loop$y = y2;
          loop$t = t + cho;
          loop$nam = nam;
          loop$h = h$1;
        }
      } else {
        return new CaHaiCon();
      }
    }
  }
}

/**
 * Chỉ cần biết kết cục (nhanh hơn, không ghi quỹ đạo).
 */
export function ket_cuc(p, quy_mo, x0, y0, nam, h) {
  return lap(p, quy_mo, x0, y0, 0.0, nam, h);
}

export function nhieu_lan(p, quy_mo, x0, y0, nam, so_lan, h) {
  let _block;
  let _pipe = $song_song.lap(
    so_lan,
    (i) => { return ket_cuc(p, quy_mo, x0, y0, nam, $ngau_so.tach(h, i)); },
  );
  _block = $list.fold(
    _pipe,
    [toList([]), toList([]), 0],
    (acc, k) => {
      let moi;
      let san;
      let no;
      moi = acc[0];
      san = acc[1];
      no = acc[2];
      if (k instanceof CaHaiCon) {
        return acc;
      } else if (k instanceof MoiMatTruoc) {
        let t = k.nam;
        return [listPrepend(t, moi), san, no];
      } else if (k instanceof SanMatTruoc) {
        let t = k.nam;
        return [moi, listPrepend(t, san), no];
      } else {
        return [moi, san, no + 1];
      }
    },
  );
  let $ = _block;
  let moi;
  let san;
  let no;
  moi = $[0];
  san = $[1];
  no = $[2];
  return new ThongKe(
    so_lan,
    $list.sort(moi, $float.compare),
    $list.sort(san, $float.compare),
    no,
  );
}
