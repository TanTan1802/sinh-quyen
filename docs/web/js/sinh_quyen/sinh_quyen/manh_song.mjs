import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import * as $option from "../../gleam_stdlib/gleam/option.mjs";
import { None, Some } from "../../gleam_stdlib/gleam/option.mjs";
import {
  Ok,
  Error,
  toList,
  Empty as $Empty,
  prepend as listPrepend,
  CustomType as $CustomType,
  remainderInt,
  divideFloat,
  divideInt,
  isEqual,
} from "../gleam.mjs";
import * as $gillespie_san_moi from "../sinh_quyen/gillespie_san_moi.mjs";
import { CaHaiCon, MoiBungNo, MoiMatTruoc, SanMatTruoc } from "../sinh_quyen/gillespie_san_moi.mjs";
import * as $ngau_so from "../sinh_quyen/ngau_so.mjs";
import * as $qt from "../sinh_quyen/quan_the.mjs";
import * as $song_song from "../sinh_quyen/song_song.mjs";

export class CauHinh extends $CustomType {
  constructor(p, quy_mo, so_manh, di_cu_moi, di_cu_san) {
    super();
    this.p = p;
    this.quy_mo = quy_mo;
    this.so_manh = so_manh;
    this.di_cu_moi = di_cu_moi;
    this.di_cu_san = di_cu_san;
  }
}
export const CauHinh$CauHinh = (p, quy_mo, so_manh, di_cu_moi, di_cu_san) =>
  new CauHinh(p, quy_mo, so_manh, di_cu_moi, di_cu_san);
export const CauHinh$isCauHinh = (value) => value instanceof CauHinh;
export const CauHinh$CauHinh$p = (value) => value.p;
export const CauHinh$CauHinh$0 = (value) => value.p;
export const CauHinh$CauHinh$quy_mo = (value) => value.quy_mo;
export const CauHinh$CauHinh$1 = (value) => value.quy_mo;
export const CauHinh$CauHinh$so_manh = (value) => value.so_manh;
export const CauHinh$CauHinh$2 = (value) => value.so_manh;
export const CauHinh$CauHinh$di_cu_moi = (value) => value.di_cu_moi;
export const CauHinh$CauHinh$3 = (value) => value.di_cu_moi;
export const CauHinh$CauHinh$di_cu_san = (value) => value.di_cu_san;
export const CauHinh$CauHinh$4 = (value) => value.di_cu_san;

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

class Manh extends $CustomType {
  constructor(x, y, td, tong) {
    super();
    this.x = x;
    this.y = y;
    this.td = td;
    this.tong = tong;
  }
}

export class ThongKe extends $CustomType {
  constructor(so_lan, thoi_diem, moi_truoc, san_truoc, bung_no) {
    super();
    this.so_lan = so_lan;
    this.thoi_diem = thoi_diem;
    this.moi_truoc = moi_truoc;
    this.san_truoc = san_truoc;
    this.bung_no = bung_no;
  }
}
export const ThongKe$ThongKe = (so_lan, thoi_diem, moi_truoc, san_truoc, bung_no) =>
  new ThongKe(so_lan, thoi_diem, moi_truoc, san_truoc, bung_no);
export const ThongKe$isThongKe = (value) => value instanceof ThongKe;
export const ThongKe$ThongKe$so_lan = (value) => value.so_lan;
export const ThongKe$ThongKe$0 = (value) => value.so_lan;
export const ThongKe$ThongKe$thoi_diem = (value) => value.thoi_diem;
export const ThongKe$ThongKe$1 = (value) => value.thoi_diem;
export const ThongKe$ThongKe$moi_truoc = (value) => value.moi_truoc;
export const ThongKe$ThongKe$2 = (value) => value.moi_truoc;
export const ThongKe$ThongKe$san_truoc = (value) => value.san_truoc;
export const ThongKe$ThongKe$3 = (value) => value.san_truoc;
export const ThongKe$ThongKe$bung_no = (value) => value.bung_no;
export const ThongKe$ThongKe$4 = (value) => value.bung_no;

/**
 * Trạng thái ban đầu: mảnh 0 bắt đầu với (x0, y0), các mảnh khác lệch pha
 * dần theo một chu kỳ tất định, để không bắt đầu đồng bộ hoàn toàn.
 */
export function ban_dau(c, x0, y0, lech) {
  if (lech) {
    let chu_ky = $qt.chu_ky_ly_thuyet(c.p);
    let kq = $qt.mo_phong(c.p, x0, y0, chu_ky, 0.01, c.so_manh * 4);
    let ds = kq.diem;
    let n = $list.length(ds);
    let _pipe = $int.range(
      c.so_manh - 1,
      -1,
      toList([]),
      (acc, i) => { return listPrepend(i, acc); },
    );
    return $list.map(
      _pipe,
      (i) => {
        let j = divideInt(i * n, c.so_manh);
        let $ = (() => {
          let _pipe$1 = $list.drop(ds, j);
          return $list.first(_pipe$1);
        })();
        if ($ instanceof Ok) {
          let d = $[0];
          return [
            $int.max(1, $float.round(d.x * c.quy_mo)),
            $int.max(1, $float.round(d.y * c.quy_mo)),
          ];
        } else {
          return [
            $int.max(1, $float.round(x0 * c.quy_mo)),
            $int.max(1, $float.round(y0 * c.quy_mo)),
          ];
        }
      },
    );
  } else {
    return $list.repeat(
      [
        $int.max(1, $float.round(x0 * c.quy_mo)),
        $int.max(1, $float.round(y0 * c.quy_mo)),
      ],
      c.so_manh,
    );
  }
}

function manh(c, xn, yn) {
  let p = c.p;
  let om = c.quy_mo;
  let x = divideFloat($int.to_float(xn), om);
  let y = divideFloat($int.to_float(yn), om);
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
  let a = (om * p.alpha) * x;
  let b = om * ((chat + (p.khai_thac * x)) + ((p.beta * f) * y));
  let cc = ((om * p.delta) * f) * y;
  let d = (om * (p.gamma + p.khai_thac)) * y;
  let e = c.di_cu_moi * $int.to_float(xn);
  let g = c.di_cu_san * $int.to_float(yn);
  return new Manh(xn, yn, [a, b, cc, d, e, g], ((((a + b) + cc) + d) + e) + g);
}

function vao(c, s) {
  return $list.map(s, (m) => { return manh(c, m[0], m[1]); });
}

function ra(ms) {
  return $list.map(ms, (m) => { return [m.x, m.y]; });
}

function su_kien(td, u) {
  let a;
  let b;
  let c;
  let d;
  let e;
  a = td[0];
  b = td[1];
  c = td[2];
  d = td[3];
  e = td[4];
  let $ = u < a;
  let $1 = u < (a + b);
  let $2 = u < ((a + b) + c);
  let $3 = u < (((a + b) + c) + d);
  if ($) {
    return 0;
  } else if ($1) {
    return 1;
  } else if ($2) {
    return 2;
  } else if ($3) {
    return 3;
  } else {
    let $4 = u < ((((a + b) + c) + d) + e);
    if ($4) {
      return 4;
    } else {
      return 5;
    }
  }
}

/**
 * Tìm (mảnh, sự kiện) ứng với u ∈ [0, tổng).
 * 
 * @ignore
 */
function chon(loop$ms, loop$u, loop$i) {
  while (true) {
    let ms = loop$ms;
    let u = loop$u;
    let i = loop$i;
    if (ms instanceof $Empty) {
      return [$int.max(i - 1, 0), 0];
    } else {
      let m = ms.head;
      let con = ms.tail;
      let $ = (u < m.tong) || (isEqual(con, toList([])));
      if ($) {
        return [i, su_kien(m.td, u)];
      } else {
        loop$ms = con;
        loop$u = u - m.tong;
        loop$i = i + 1;
      }
    }
  }
}

function noi(loop$truoc, loop$sau) {
  while (true) {
    let truoc = loop$truoc;
    let sau = loop$sau;
    if (truoc instanceof $Empty) {
      return sau;
    } else {
      let m = truoc.head;
      let con = truoc.tail;
      loop$truoc = con;
      loop$sau = listPrepend(m, sau);
    }
  }
}

function doi_lap(
  loop$c,
  loop$ms,
  loop$k,
  loop$i,
  loop$dx,
  loop$dy,
  loop$j,
  loop$cuoi,
  loop$truoc
) {
  while (true) {
    let c = loop$c;
    let ms = loop$ms;
    let k = loop$k;
    let i = loop$i;
    let dx = loop$dx;
    let dy = loop$dy;
    let j = loop$j;
    let cuoi = loop$cuoi;
    let truoc = loop$truoc;
    if (ms instanceof $Empty) {
      return $list.reverse(truoc);
    } else {
      let m = ms.head;
      let con = ms.tail;
      let _block;
      let $ = k === i;
      let $1 = k === j;
      if ($) {
        _block = manh(c, m.x + dx, m.y + dy);
      } else if ($1) {
        _block = manh(c, m.x - dx, m.y - dy);
      } else {
        _block = m;
      }
      let m2 = _block;
      let $2 = k >= cuoi;
      if ($2) {
        return noi(truoc, listPrepend(m2, con));
      } else {
        loop$c = c;
        loop$ms = con;
        loop$k = k + 1;
        loop$i = i;
        loop$dx = dx;
        loop$dy = dy;
        loop$j = j;
        loop$cuoi = cuoi;
        loop$truoc = listPrepend(m2, truoc);
      }
    }
  }
}

/**
 * Đổi mảnh i (và mảnh j, nếu j ≥ 0) rồi tính lại tốc độ của riêng chúng.
 * Phần đuôi sau mảnh cuối cùng được đổi giữ nguyên, không dựng lại.
 * 
 * @ignore
 */
function doi(c, ms, i, dx, dy, j) {
  return doi_lap(c, ms, 0, i, dx, dy, j, $int.max(i, j), toList([]));
}

/**
 * Một bước Gillespie trên cả hệ.
 * 
 * @ignore
 */
function buoc(c, ms, h) {
  let tong_td = $list.fold(ms, 0.0, (a, m) => { return a + m.tong; });
  let $ = tong_td <= 0.0;
  if ($) {
    return new Error(undefined);
  } else {
    let $1 = $ngau_so.mu(h, tong_td);
    let cho;
    let h$1;
    cho = $1[0];
    h$1 = $1[1];
    let $2 = $ngau_so.deu(h$1);
    let u;
    let h$2;
    u = $2[0];
    h$2 = $2[1];
    let $3 = chon(ms, u * tong_td, 0);
    let i;
    let e;
    i = $3[0];
    e = $3[1];
    let _block;
    if (e === 0) {
      _block = [doi(c, ms, i, 1, 0, -1), h$2];
    } else if (e === 1) {
      _block = [doi(c, ms, i, -1, 0, -1), h$2];
    } else if (e === 2) {
      _block = [doi(c, ms, i, 0, 1, -1), h$2];
    } else if (e === 3) {
      _block = [doi(c, ms, i, 0, -1, -1), h$2];
    } else {
      let $5 = $ngau_so.deu(h$2);
      let v;
      let h$3;
      v = $5[0];
      h$3 = $5[1];
      let _block$1;
      let $6 = v < 0.5;
      if ($6) {
        _block$1 = remainderInt(((i + c.so_manh) - 1), c.so_manh);
      } else {
        _block$1 = remainderInt((i + 1), c.so_manh);
      }
      let j = _block$1;
      if (e === 4) {
        _block = [doi(c, ms, i, -1, 0, j), h$3];
      } else {
        _block = [doi(c, ms, i, 0, -1, j), h$3];
      }
    }
    let $4 = _block;
    let ms$1;
    let h$3;
    ms$1 = $4[0];
    h$3 = $4[1];
    return new Ok([cho, ms$1, h$3]);
  }
}

function ket_cuc_tai(c, ms, t) {
  let $ = $list.fold(ms, [0, 0], (a, m) => { return [a[0] + m.x, a[1] + m.y]; });
  let x;
  let y;
  x = $[0];
  y = $[1];
  if (x === 0) {
    return new Ok(new MoiMatTruoc(t));
  } else if (y === 0) {
    return new Ok(new SanMatTruoc(t));
  } else {
    let $1 = $int.to_float(x) > (($gillespie_san_moi.gioi_han * c.quy_mo) * $int.to_float(
      c.so_manh,
    ));
    if ($1) {
      return new Ok(new MoiBungNo(t));
    } else {
      return new Error(undefined);
    }
  }
}

function lap(loop$c, loop$ms, loop$t, loop$nam, loop$h) {
  while (true) {
    let c = loop$c;
    let ms = loop$ms;
    let t = loop$t;
    let nam = loop$nam;
    let h = loop$h;
    let $ = ket_cuc_tai(c, ms, t);
    if ($ instanceof Ok) {
      let kc = $[0];
      return kc;
    } else {
      let $1 = buoc(c, ms, h);
      if ($1 instanceof Ok) {
        let cho = $1[0][0];
        let ms2 = $1[0][1];
        let h$1 = $1[0][2];
        let $2 = (t + cho) >= nam;
        if ($2) {
          return new CaHaiCon();
        } else {
          loop$c = c;
          loop$ms = ms2;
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
 * Kết cục toàn cục: một loài mất khỏi MỌI mảnh.
 */
export function ket_cuc(c, s, nam, h) {
  return lap(c, vao(c, s), 0.0, nam, h);
}

function ghi_moc(loop$acc, loop$mau_ke, loop$den, loop$s, loop$buoc_mau) {
  while (true) {
    let acc = loop$acc;
    let mau_ke = loop$mau_ke;
    let den = loop$den;
    let s = loop$s;
    let buoc_mau = loop$buoc_mau;
    let $ = mau_ke < den;
    if ($) {
      loop$acc = listPrepend([mau_ke, s], acc);
      loop$mau_ke = mau_ke + buoc_mau;
      loop$den = den;
      loop$s = s;
      loop$buoc_mau = buoc_mau;
    } else {
      return [acc, mau_ke];
    }
  }
}

function lap_ghi(
  loop$c,
  loop$ms,
  loop$t,
  loop$nam,
  loop$buoc_mau,
  loop$mau_ke,
  loop$h,
  loop$acc
) {
  while (true) {
    let c = loop$c;
    let ms = loop$ms;
    let t = loop$t;
    let nam = loop$nam;
    let buoc_mau = loop$buoc_mau;
    let mau_ke = loop$mau_ke;
    let h = loop$h;
    let acc = loop$acc;
    let $ = ket_cuc_tai(c, ms, t);
    if ($ instanceof Ok) {
      let kc = $[0];
      return new QuyDao($list.reverse(listPrepend([t, ra(ms)], acc)), kc);
    } else {
      let $1 = buoc(c, ms, h);
      if ($1 instanceof Ok) {
        let cho = $1[0][0];
        let ms2 = $1[0][1];
        let h$1 = $1[0][2];
        let t2 = t + cho;
        let _block;
        let $3 = mau_ke < $float.min(t2, nam);
        if ($3) {
          _block = ghi_moc(acc, mau_ke, $float.min(t2, nam), ra(ms), buoc_mau);
        } else {
          _block = [acc, mau_ke];
        }
        let $2 = _block;
        let acc$1;
        let mau_ke$1;
        acc$1 = $2[0];
        mau_ke$1 = $2[1];
        let $4 = t2 >= nam;
        if ($4) {
          return new QuyDao(
            $list.reverse(listPrepend([nam, ra(ms)], acc$1)),
            new CaHaiCon(),
          );
        } else {
          loop$c = c;
          loop$ms = ms2;
          loop$t = t2;
          loop$nam = nam;
          loop$buoc_mau = buoc_mau;
          loop$mau_ke = mau_ke$1;
          loop$h = h$1;
          loop$acc = acc$1;
        }
      } else {
        return new QuyDao(
          $list.reverse(listPrepend([nam, ra(ms)], acc)),
          new CaHaiCon(),
        );
      }
    }
  }
}

/**
 * Một quỹ đạo, ghi trạng thái từng mảnh.
 */
export function quy_dao(c, s, nam, buoc_mau, h) {
  return lap_ghi(
    c,
    vao(c, s),
    0.0,
    nam,
    buoc_mau,
    buoc_mau,
    h,
    toList([[0.0, s]]),
  );
}

export function nhieu_lan(c, s, nam, so_lan, h) {
  let _block;
  let _pipe = $song_song.lap(
    so_lan,
    (i) => { return ket_cuc(c, s, nam, $ngau_so.tach(h, i)); },
  );
  _block = $list.fold(
    _pipe,
    [toList([]), 0, 0, 0],
    (acc, k) => {
      let tg;
      let m;
      let sn;
      let no;
      tg = acc[0];
      m = acc[1];
      sn = acc[2];
      no = acc[3];
      if (k instanceof CaHaiCon) {
        return acc;
      } else if (k instanceof MoiMatTruoc) {
        let t = k.nam;
        return [listPrepend(t, tg), m + 1, sn, no];
      } else if (k instanceof SanMatTruoc) {
        let t = k.nam;
        return [listPrepend(t, tg), m, sn + 1, no];
      } else {
        return [tg, m, sn, no + 1];
      }
    },
  );
  let $ = _block;
  let tg;
  let m;
  let sn;
  let no;
  tg = $[0];
  m = $[1];
  sn = $[2];
  no = $[3];
  return new ThongKe(so_lan, $list.sort(tg, $float.compare), m, sn, no);
}
