import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import * as $option from "../../gleam_stdlib/gleam/option.mjs";
import { None, Some } from "../../gleam_stdlib/gleam/option.mjs";
import {
  Ok,
  toList,
  Empty as $Empty,
  prepend as listPrepend,
  CustomType as $CustomType,
  remainderInt,
  divideFloat,
} from "../gleam.mjs";
import * as $ngau_so from "../sinh_quyen/ngau_so.mjs";
import * as $qt from "../sinh_quyen/quan_the.mjs";
import { atan2 } from "../sinh_quyen_ffi.mjs";

export class GaySong extends $CustomType {}
export const KhoiDau$GaySong = () => new GaySong();
export const KhoiDau$isGaySong = (value) => value instanceof GaySong;

/**
 * Mỗi mảnh một pha ngẫu nhiên: nhiều xoắn ốc nhỏ va nhau.
 */
export class NgauNhien extends $CustomType {
  constructor(hat) {
    super();
    this.hat = hat;
  }
}
export const KhoiDau$NgauNhien = (hat) => new NgauNhien(hat);
export const KhoiDau$isNgauNhien = (value) => value instanceof NgauNhien;
export const KhoiDau$NgauNhien$hat = (value) => value.hat;
export const KhoiDau$NgauNhien$0 = (value) => value.hat;

export class MotDiem extends $CustomType {}
export const KhoiDau$MotDiem = () => new MotDiem();
export const KhoiDau$isMotDiem = (value) => value instanceof MotDiem;

export class DongBo extends $CustomType {}
export const KhoiDau$DongBo = () => new DongBo();
export const KhoiDau$isDongBo = (value) => value instanceof DongBo;

export class CauHinh extends $CustomType {
  constructor(p, n, di_cu_moi, di_cu_san, dt) {
    super();
    this.p = p;
    this.n = n;
    this.di_cu_moi = di_cu_moi;
    this.di_cu_san = di_cu_san;
    this.dt = dt;
  }
}
export const CauHinh$CauHinh = (p, n, di_cu_moi, di_cu_san, dt) =>
  new CauHinh(p, n, di_cu_moi, di_cu_san, dt);
export const CauHinh$isCauHinh = (value) => value instanceof CauHinh;
export const CauHinh$CauHinh$p = (value) => value.p;
export const CauHinh$CauHinh$0 = (value) => value.p;
export const CauHinh$CauHinh$n = (value) => value.n;
export const CauHinh$CauHinh$1 = (value) => value.n;
export const CauHinh$CauHinh$di_cu_moi = (value) => value.di_cu_moi;
export const CauHinh$CauHinh$2 = (value) => value.di_cu_moi;
export const CauHinh$CauHinh$di_cu_san = (value) => value.di_cu_san;
export const CauHinh$CauHinh$3 = (value) => value.di_cu_san;
export const CauHinh$CauHinh$dt = (value) => value.dt;
export const CauHinh$CauHinh$4 = (value) => value.dt;

export class Diem extends $CustomType {
  constructor(nam, moi, san, moi_giua, san_giua) {
    super();
    this.nam = nam;
    this.moi = moi;
    this.san = san;
    this.moi_giua = moi_giua;
    this.san_giua = san_giua;
  }
}
export const Diem$Diem = (nam, moi, san, moi_giua, san_giua) =>
  new Diem(nam, moi, san, moi_giua, san_giua);
export const Diem$isDiem = (value) => value instanceof Diem;
export const Diem$Diem$nam = (value) => value.nam;
export const Diem$Diem$0 = (value) => value.nam;
export const Diem$Diem$moi = (value) => value.moi;
export const Diem$Diem$1 = (value) => value.moi;
export const Diem$Diem$san = (value) => value.san;
export const Diem$Diem$2 = (value) => value.san;
export const Diem$Diem$moi_giua = (value) => value.moi_giua;
export const Diem$Diem$3 = (value) => value.moi_giua;
export const Diem$Diem$san_giua = (value) => value.san_giua;
export const Diem$Diem$4 = (value) => value.san_giua;

export class KetQua extends $CustomType {
  constructor(can_bang, khung, chuoi) {
    super();
    this.can_bang = can_bang;
    this.khung = khung;
    this.chuoi = chuoi;
  }
}
export const KetQua$KetQua = (can_bang, khung, chuoi) =>
  new KetQua(can_bang, khung, chuoi);
export const KetQua$isKetQua = (value) => value instanceof KetQua;
export const KetQua$KetQua$can_bang = (value) => value.can_bang;
export const KetQua$KetQua$0 = (value) => value.can_bang;
export const KetQua$KetQua$khung = (value) => value.khung;
export const KetQua$KetQua$1 = (value) => value.khung;
export const KetQua$KetQua$chuoi = (value) => value.chuoi;
export const KetQua$KetQua$2 = (value) => value.chuoi;

function hat_cua(kd) {
  if (kd instanceof NgauNhien) {
    let h = kd.hat;
    return h;
  } else {
    return 1;
  }
}

export function ban_dau(c, kd) {
  let $ = $qt.can_bang(c.p);
  if ($ instanceof Ok) {
    let xs = $[0][0];
    let ys = $[0][1];
    let n = c.n;
    let nf = $int.to_float(n);
    let giua = $int.to_float(n - 1) / 2.0;
    let ban_kinh = $float.max(2.0, nf / 20.0);
    let _block;
    let $1 = c.p.k;
    if ($1 instanceof Some) {
      let k = $1[0];
      _block = $float.min(3.0 * xs, 0.9 * k);
    } else {
      _block = 3.0 * xs;
    }
    let moi_day = _block;
    let duong = (v) => { return $float.max(v, 0.0); };
    let $2 = $int.range(
      0,
      n,
      [toList([]), $ngau_so.tao(hat_cua(kd))],
      (acc, i) => {
        let hang;
        let h;
        hang = acc[0];
        h = acc[1];
        let $3 = $int.range(
          0,
          n,
          [toList([]), h],
          (acc2, j) => {
            let o;
            let h$1;
            o = acc2[0];
            h$1 = acc2[1];
            let a = divideFloat($int.to_float(j), nf);
            let b = divideFloat($int.to_float(i), nf);
            let _block$1;
            if (kd instanceof GaySong) {
              let s = a - (0.1 * b);
              _block$1 = [
                [
                  duong(xs * (1.0 - ((3.2 * (s - 0.25)) * (s - 0.75)))),
                  duong(ys * ((1.0 + (0.6 * (a - 0.45))) + (0.6 * (b - 0.5)))),
                ],
                h$1,
              ];
            } else if (kd instanceof NgauNhien) {
              let $5 = $ngau_so.deu(h$1);
              let u;
              let h$2;
              u = $5[0];
              h$2 = $5[1];
              let $6 = $ngau_so.deu(h$2);
              let v;
              let h$3;
              v = $6[0];
              h$3 = $6[1];
              _block$1 = [[xs * (0.5 + u), ys * (0.5 + v)], h$3];
            } else if (kd instanceof MotDiem) {
              let di = $int.to_float(i) - giua;
              let dj = $int.to_float(j) - giua;
              let trong = ((di * di) + (dj * dj)) <= (ban_kinh * ban_kinh);
              _block$1 = [
                [
                  moi_day,
                  (() => {
                    if (trong) {
                      return ys;
                    } else {
                      return 0.0;
                    }
                  })(),
                ],
                h$1,
              ];
            } else {
              _block$1 = [[2.0 * xs, 0.5 * ys], h$1];
            }
            let $4 = _block$1;
            let cap;
            let h$2;
            cap = $4[0];
            h$2 = $4[1];
            return [listPrepend(cap, o), h$2];
          },
        );
        let o;
        let h$1;
        o = $3[0];
        h$1 = $3[1];
        return [listPrepend($list.reverse(o), hang), h$1];
      },
    );
    let hang;
    hang = $2[0];
    return new Ok($list.reverse(hang));
  } else {
    return $;
  }
}

function phan_ung(c, l) {
  return $list.map(
    l,
    (hang) => {
      return $list.map(
        hang,
        (o) => {
          let $ = $qt.buoc_rk4(c.p, o[0], o[1], c.dt);
          let x;
          let y;
          x = $[0];
          y = $[1];
          return [$float.max(x, 0.0), $float.max(y, 0.0)];
        },
      );
    },
  );
}

function cuoi(l, mac_dinh) {
  let $ = $list.last(l);
  if ($ instanceof Ok) {
    let v = $[0];
    return v;
  } else {
    return mac_dinh;
  }
}

function mot_hang(loop$r, loop$u, loop$d, loop$trai, loop$dm, loop$ds, loop$acc) {
  while (true) {
    let r = loop$r;
    let u = loop$u;
    let d = loop$d;
    let trai = loop$trai;
    let dm = loop$dm;
    let ds = loop$ds;
    let acc = loop$acc;
    if (r instanceof $Empty) {
      return $list.reverse(acc);
    } else if (u instanceof $Empty) {
      return $list.reverse(acc);
    } else if (d instanceof $Empty) {
      return $list.reverse(acc);
    } else {
      let o = r.head;
      let con = r.tail;
      let ou = u.head;
      let u$1 = u.tail;
      let od = d.head;
      let d$1 = d.tail;
      let _block;
      if (trai instanceof Some) {
        let t = trai[0];
        _block = t;
      } else {
        _block = o;
      }
      let ot = _block;
      let _block$1;
      if (con instanceof $Empty) {
        _block$1 = o;
      } else {
        let p = con.head;
        _block$1 = p;
      }
      let op = _block$1;
      let lx = (((ou[0] + od[0]) + ot[0]) + op[0]) - (4.0 * o[0]);
      let ly = (((ou[1] + od[1]) + ot[1]) + op[1]) - (4.0 * o[1]);
      let moi = [
        $float.max(o[0] + (dm * lx), 0.0),
        $float.max(o[1] + (ds * ly), 0.0),
      ];
      loop$r = con;
      loop$u = u$1;
      loop$d = d$1;
      loop$trai = new Some(o);
      loop$dm = dm;
      loop$ds = ds;
      loop$acc = listPrepend(moi, acc);
    }
  }
}

function di_cu_hang(loop$l, loop$tren, loop$duoi, loop$dm, loop$ds, loop$acc) {
  while (true) {
    let l = loop$l;
    let tren = loop$tren;
    let duoi = loop$duoi;
    let dm = loop$dm;
    let ds = loop$ds;
    let acc = loop$acc;
    if (l instanceof $Empty) {
      return $list.reverse(acc);
    } else if (tren instanceof $Empty) {
      return $list.reverse(acc);
    } else if (duoi instanceof $Empty) {
      return $list.reverse(acc);
    } else {
      let r = l.head;
      let l$1 = l.tail;
      let u = tren.head;
      let tren$1 = tren.tail;
      let d = duoi.head;
      let duoi$1 = duoi.tail;
      loop$l = l$1;
      loop$tren = tren$1;
      loop$duoi = duoi$1;
      loop$dm = dm;
      loop$ds = ds;
      loop$acc = listPrepend(
        mot_hang(r, u, d, new None(), dm, ds, toList([])),
        acc,
      );
    }
  }
}

/**
 * Một bước di cư Euler: mỗi mảnh nhận dm·(tổng chênh lệch với mảnh kề).
 * 
 * @ignore
 */
function di_cu(l, dm, ds) {
  if (l instanceof $Empty) {
    return l;
  } else {
    let dau = l.head;
    let _block;
    let _pipe = listPrepend(dau, l);
    _block = $list.take(_pipe, $list.length(l));
    let tren = _block;
    let duoi = $list.append($list.drop(l, 1), toList([cuoi(l, dau)]));
    return di_cu_hang(l, tren, duoi, dm, ds, toList([]));
  }
}

function buoc(c, l) {
  let l$1 = phan_ung(c, l);
  let lon = $float.max(c.di_cu_moi, c.di_cu_san) * c.dt;
  let so_buoc = $int.max(1, $float.round($float.ceiling(lon / 0.2)));
  let k = ((divideFloat(c.dt, $int.to_float(so_buoc)))) / 4.0;
  return $int.range(
    0,
    so_buoc,
    l$1,
    (l, _) => { return di_cu(l, c.di_cu_moi * k, c.di_cu_san * k); },
  );
}

export function o_tai(l, i, j) {
  let $ = (() => {
    let _pipe = $list.drop(l, i);
    return $list.first(_pipe);
  })();
  if ($ instanceof Ok) {
    let hang = $[0];
    let $1 = (() => {
      let _pipe = $list.drop(hang, j);
      return $list.first(_pipe);
    })();
    if ($1 instanceof Ok) {
      let o = $1[0];
      return o;
    } else {
      return [0.0, 0.0];
    }
  } else {
    return [0.0, 0.0];
  }
}

function do_diem(c, l, t) {
  let $ = $list.fold(
    l,
    [0.0, 0.0],
    (a, hang) => {
      return $list.fold(
        hang,
        a,
        (a, o) => { return [a[0] + o[0], a[1] + o[1]]; },
      );
    },
  );
  let sx;
  let sy;
  sx = $[0];
  sy = $[1];
  let so_o = $int.to_float(c.n * c.n);
  let g = o_tai(
    l,
    globalThis.Math.trunc(c.n / 2),
    globalThis.Math.trunc(c.n / 2),
  );
  return new Diem(t, divideFloat(sx, so_o), divideFloat(sy, so_o), g[0], g[1]);
}

/**
 * Chạy `nam` năm. Ghi chuỗi trung bình mỗi `buoc_mau` năm và lưới đầy đủ
 * tại các năm trong `moc` (làm tròn về bước gần nhất).
 */
export function chay(c, l0, nam, buoc_mau, moc) {
  let _block;
  let $ = $qt.can_bang(c.p);
  if ($ instanceof Ok) {
    let v = $[0];
    _block = v;
  } else {
    _block = [0.0, 0.0];
  }
  let cb = _block;
  let so_buoc = $float.round(divideFloat(nam, c.dt));
  let moi_mau = $int.max(1, $float.round(divideFloat(buoc_mau, c.dt)));
  let buoc_moc = $list.map(
    moc,
    (t) => { return $int.clamp($float.round(divideFloat(t, c.dt)), 0, so_buoc); },
  );
  let $1 = $int.range(
    0,
    so_buoc + 1,
    [l0, toList([]), toList([])],
    (acc, k) => {
      let l;
      let khung;
      let chuoi;
      l = acc[0];
      khung = acc[1];
      chuoi = acc[2];
      let t = $int.to_float(k) * c.dt;
      let _block$1;
      let $2 = $list.contains(buoc_moc, k);
      if ($2) {
        _block$1 = listPrepend([t, l], khung);
      } else {
        _block$1 = khung;
      }
      let khung$1 = _block$1;
      let _block$2;
      let $3 = (remainderInt(k, moi_mau)) === 0;
      if ($3) {
        _block$2 = listPrepend(do_diem(c, l, t), chuoi);
      } else {
        _block$2 = chuoi;
      }
      let chuoi$1 = _block$2;
      let $4 = k === so_buoc;
      if ($4) {
        return [l, khung$1, chuoi$1];
      } else {
        return [buoc(c, l), khung$1, chuoi$1];
      }
    },
  );
  let l;
  let khung;
  let chuoi;
  l = $1[0];
  khung = $1[1];
  chuoi = $1[2];
  
  return new KetQua(cb, $list.reverse(khung), $list.reverse(chuoi));
}

function cong3(hang) {
  let rong = [0.0, 0.0, 0.0];
  let _block;
  let _pipe = listPrepend(rong, hang);
  _block = $list.take(_pipe, $list.length(hang));
  let trai = _block;
  let phai = $list.append($list.drop(hang, 1), toList([rong]));
  let _pipe$1 = $list.zip(hang, $list.zip(trai, phai));
  return $list.map(
    _pipe$1,
    (o) => {
      let a;
      let b;
      let c;
      a = o[0];
      b = o[1][0];
      c = o[1][1];
      return [(a[0] + b[0]) + c[0], (a[1] + b[1]) + c[1], (a[2] + b[2]) + c[2]];
    },
  );
}

/**
 * Trung bình 3 × 3 quanh mỗi mảnh (ở biên chỉ lấy các mảnh có thật).
 * Dùng trước khi đếm lõi xoáy trên lưới ngẫu nhiên: số cá thể nhỏ làm pha
 * của từng mảnh nhảy lung tung, sinh ra lõi giả.
 */
export function lam_min(l) {
  let ngang = $list.map(
    l,
    (hang) => {
      return cong3($list.map(hang, (o) => { return [o[0], o[1], 1.0]; }));
    },
  );
  let _block;
  if (ngang instanceof $Empty) {
    _block = ngang;
  } else {
    let d = ngang.head;
    _block = $list.map(d, (_) => { return [0.0, 0.0, 0.0]; });
  }
  let rong = _block;
  let _block$1;
  let _pipe = listPrepend(rong, ngang);
  _block$1 = $list.take(_pipe, $list.length(ngang));
  let tren = _block$1;
  let duoi = $list.append($list.drop(ngang, 1), toList([rong]));
  let _pipe$1 = $list.zip(ngang, $list.zip(tren, duoi));
  return $list.map(
    _pipe$1,
    (b) => {
      let giua;
      let t;
      let d;
      giua = b[0];
      t = b[1][0];
      d = b[1][1];
      let _pipe$2 = $list.zip(giua, $list.zip(t, d));
      return $list.map(
        _pipe$2,
        (o) => {
          let a;
          let b$1;
          let c;
          a = o[0];
          b$1 = o[1][0];
          c = o[1][1];
          let n = (a[2] + b$1[2]) + c[2];
          return [
            divideFloat(((a[0] + b$1[0]) + c[0]), n),
            divideFloat(((a[1] + b$1[1]) + c[1]), n),
          ];
        },
      );
    },
  );
}

/**
 * Hiệu góc b − a đưa về (−π, π].
 * 
 * @ignore
 */
function lech(a, b) {
  let pi = 3.141592653589793;
  let d = b - a;
  let $ = d > pi;
  let $1 = d <= (0.0 - pi);
  if ($) {
    return d - (2.0 * pi);
  } else if ($1) {
    return d + (2.0 * pi);
  } else {
    return d;
  }
}

/**
 * Số lõi xoáy: những ô 2 × 2 mà pha (góc quanh điểm cân bằng trong mặt
 * phẳng mồi – kẻ săn) quay trọn một vòng khi đi quanh bốn góc.
 * Trả về (số lõi quay thuận, số lõi quay nghịch).
 */
export function loi_xoay(l, can_bang) {
  let xs;
  let ys;
  xs = can_bang[0];
  ys = can_bang[1];
  let pha = $list.map(
    l,
    (hang) => {
      return $list.map(
        hang,
        (o) => {
          return atan2(
            (divideFloat(o[1], $float.max(ys, 1e-9))) - 1.0,
            (divideFloat(o[0], $float.max(xs, 1e-9))) - 1.0,
          );
        },
      );
    },
  );
  let _pipe = $list.window_by_2(pha);
  return $list.fold(
    _pipe,
    [0, 0],
    (acc, cap) => {
      let tren;
      let duoi;
      tren = cap[0];
      duoi = cap[1];
      let _pipe$1 = $list.zip($list.window_by_2(tren), $list.window_by_2(duoi));
      return $list.fold(
        _pipe$1,
        acc,
        (acc, o) => {
          let a;
          let b;
          let d;
          let cc;
          a = o[0][0];
          b = o[0][1];
          d = o[1][0];
          cc = o[1][1];
          let vong = ((lech(a, b) + lech(b, cc)) + lech(cc, d)) + lech(d, a);
          let $ = vong > 3.14159;
          let $1 = vong < -3.14159;
          if ($) {
            return [acc[0] + 1, acc[1]];
          } else if ($1) {
            return [acc[0], acc[1] + 1];
          } else {
            return acc;
          }
        },
      );
    },
  );
}

/**
 * Tiến `so_buoc` bước (mỗi bước `c.dt` năm). Giống hệt các bước của `chay`.
 */
export function tien(c, l, so_buoc) {
  return $int.range(0, so_buoc, l, (l, _) => { return buoc(c, l); });
}

/**
 * Trung bình cả lưới và mảnh giữa tại năm `t`.
 */
export function do_tai(c, l, t) {
  return do_diem(c, l, t);
}
