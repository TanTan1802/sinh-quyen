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
} from "../gleam.mjs";
import * as $gillespie_san_moi from "../sinh_quyen/gillespie_san_moi.mjs";
import { CaHaiCon, MoiBungNo, MoiMatTruoc, SanMatTruoc } from "../sinh_quyen/gillespie_san_moi.mjs";
import * as $l2 from "../sinh_quyen/luoi_2d.mjs";
import * as $ngau_so from "../sinh_quyen/ngau_so.mjs";
import * as $qt from "../sinh_quyen/quan_the.mjs";

export class CauHinh extends $CustomType {
  constructor(p, n, quy_mo, di_cu_moi, di_cu_san, dt) {
    super();
    this.p = p;
    this.n = n;
    this.quy_mo = quy_mo;
    this.di_cu_moi = di_cu_moi;
    this.di_cu_san = di_cu_san;
    this.dt = dt;
  }
}
export const CauHinh$CauHinh = (p, n, quy_mo, di_cu_moi, di_cu_san, dt) =>
  new CauHinh(p, n, quy_mo, di_cu_moi, di_cu_san, dt);
export const CauHinh$isCauHinh = (value) => value instanceof CauHinh;
export const CauHinh$CauHinh$p = (value) => value.p;
export const CauHinh$CauHinh$0 = (value) => value.p;
export const CauHinh$CauHinh$n = (value) => value.n;
export const CauHinh$CauHinh$1 = (value) => value.n;
export const CauHinh$CauHinh$quy_mo = (value) => value.quy_mo;
export const CauHinh$CauHinh$2 = (value) => value.quy_mo;
export const CauHinh$CauHinh$di_cu_moi = (value) => value.di_cu_moi;
export const CauHinh$CauHinh$3 = (value) => value.di_cu_moi;
export const CauHinh$CauHinh$di_cu_san = (value) => value.di_cu_san;
export const CauHinh$CauHinh$4 = (value) => value.di_cu_san;
export const CauHinh$CauHinh$dt = (value) => value.dt;
export const CauHinh$CauHinh$5 = (value) => value.dt;

export class KetQua extends $CustomType {
  constructor(can_bang, khung, chuoi, ket_cuc) {
    super();
    this.can_bang = can_bang;
    this.khung = khung;
    this.chuoi = chuoi;
    this.ket_cuc = ket_cuc;
  }
}
export const KetQua$KetQua = (can_bang, khung, chuoi, ket_cuc) =>
  new KetQua(can_bang, khung, chuoi, ket_cuc);
export const KetQua$isKetQua = (value) => value instanceof KetQua;
export const KetQua$KetQua$can_bang = (value) => value.can_bang;
export const KetQua$KetQua$0 = (value) => value.can_bang;
export const KetQua$KetQua$khung = (value) => value.khung;
export const KetQua$KetQua$1 = (value) => value.khung;
export const KetQua$KetQua$chuoi = (value) => value.chuoi;
export const KetQua$KetQua$2 = (value) => value.chuoi;
export const KetQua$KetQua$ket_cuc = (value) => value.ket_cuc;
export const KetQua$KetQua$3 = (value) => value.ket_cuc;

class O extends $CustomType {
  constructor(x, y, x_len, x_xuong, x_trai, x_phai, y_len, y_xuong, y_trai, y_phai) {
    super();
    this.x = x;
    this.y = y;
    this.x_len = x_len;
    this.x_xuong = x_xuong;
    this.x_trai = x_trai;
    this.x_phai = x_phai;
    this.y_len = y_len;
    this.y_xuong = y_xuong;
    this.y_trai = y_trai;
    this.y_phai = y_phai;
  }
}

const o_rong = /* @__PURE__ */ new O(0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

/**
 * Khởi đầu: mật độ của `luoi_2d.ban_dau` nhân Ω, làm tròn.
 */
export function ban_dau(c, kd) {
  let $ = $l2.ban_dau(new $l2.CauHinh(c.p, c.n, 0.0, 0.0, c.dt), kd);
  if ($ instanceof Ok) {
    let l = $[0];
    return new Ok(
      $list.map(
        l,
        (hang) => {
          return $list.map(
            hang,
            (o) => {
              return [
                $float.round(o[0] * c.quy_mo),
                $float.round(o[1] * c.quy_mo),
              ];
            },
          );
        },
      ),
    );
  } else {
    return $;
  }
}

/**
 * Mật độ (chia Ω), để vẽ và đếm lõi xoáy.
 */
export function mat_do(c, l) {
  return $list.map(
    l,
    (hang) => {
      return $list.map(
        hang,
        (o) => {
          return [
            divideFloat($int.to_float(o[0]), c.quy_mo),
            divideFloat($int.to_float(o[1]), c.quy_mo),
          ];
        },
      );
    },
  );
}

/**
 * Lõi xoáy sau khi làm mịn 3 × 3 (xem `luoi_2d.lam_min`).
 */
export function loi_xoay(c, l) {
  let $ = $qt.can_bang(c.p);
  if ($ instanceof Ok) {
    let cb = $[0];
    return $l2.loi_xoay($l2.lam_min(mat_do(c, l)), cb);
  } else {
    return [0, 0];
  }
}

function chia_lap(loop$k, loop$i, loop$j, loop$cuoi, loop$h, loop$acc) {
  while (true) {
    let k = loop$k;
    let i = loop$i;
    let j = loop$j;
    let cuoi = loop$cuoi;
    let h = loop$h;
    let acc = loop$acc;
    let $ = k <= 0;
    if ($) {
      return [acc, h];
    } else {
      let $1 = $ngau_so.deu(h);
      let u;
      let h$1;
      u = $1[0];
      h$1 = $1[1];
      let a;
      let b;
      let cc;
      let d;
      a = acc[0];
      b = acc[1];
      cc = acc[2];
      d = acc[3];
      let _block;
      let $2 = $float.truncate(u * 4.0);
      if ($2 === 0 && i > 0) {
        _block = [a + 1, b, cc, d];
      } else if ($2 === 1 && i < cuoi) {
        _block = [a, b + 1, cc, d];
      } else if ($2 === 2 && j > 0) {
        _block = [a, b, cc + 1, d];
      } else if ($2 === 3 && j < cuoi) {
        _block = [a, b, cc, d + 1];
      } else {
        _block = acc;
      }
      let acc$1 = _block;
      loop$k = k - 1;
      loop$i = i;
      loop$j = j;
      loop$cuoi = cuoi;
      loop$h = h$1;
      loop$acc = acc$1;
    }
  }
}

/**
 * Chia k con di cư cho bốn hướng (lên, xuống, trái, phải), mỗi con một
 * hướng đều nhau; hướng ra ngoài biên thì con đó ở lại.
 * 
 * @ignore
 */
function chia_huong(k, i, j, cuoi, h) {
  return chia_lap(k, i, j, cuoi, h, [0, 0, 0, 0]);
}

function mot_o(c, xn, yn, i, j, h) {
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
  let dt = c.dt;
  let $2 = $ngau_so.poisson(h, ((om * p.alpha) * x) * dt);
  let sx;
  let h$1;
  sx = $2[0];
  h$1 = $2[1];
  let $3 = $ngau_so.poisson(
    h$1,
    (om * ((chat + (p.khai_thac * x)) + ((p.beta * f) * y))) * dt,
  );
  let dx;
  let h$2;
  dx = $3[0];
  h$2 = $3[1];
  let $4 = $ngau_so.poisson(h$2, (((om * p.delta) * f) * y) * dt);
  let sy;
  let h$3;
  sy = $4[0];
  h$3 = $4[1];
  let $5 = $ngau_so.poisson(h$3, ((om * (p.gamma + p.khai_thac)) * y) * dt);
  let dy;
  let h$4;
  dy = $5[0];
  h$4 = $5[1];
  let x2 = (xn + sx) - $int.min(dx, xn);
  let y2 = (yn + sy) - $int.min(dy, yn);
  let cuoi = c.n - 1;
  let $6 = $ngau_so.poisson(h$4, (c.di_cu_moi * $int.to_float(xn)) * dt);
  let kx;
  let h$5;
  kx = $6[0];
  h$5 = $6[1];
  let $7 = $ngau_so.poisson(h$5, (c.di_cu_san * $int.to_float(yn)) * dt);
  let ky;
  let h$6;
  ky = $7[0];
  h$6 = $7[1];
  let $8 = chia_huong($int.min(kx, x2), i, j, cuoi, h$6);
  let xu;
  let xd;
  let xl;
  let xr;
  let h$7;
  h$7 = $8[1];
  xu = $8[0][0];
  xd = $8[0][1];
  xl = $8[0][2];
  xr = $8[0][3];
  let $9 = chia_huong($int.min(ky, y2), i, j, cuoi, h$7);
  let yu;
  let yd;
  let yl;
  let yr;
  let h$8;
  h$8 = $9[1];
  yu = $9[0][0];
  yd = $9[0][1];
  yl = $9[0][2];
  yr = $9[0][3];
  let x2$1 = (((x2 - xu) - xd) - xl) - xr;
  let y2$1 = (((y2 - yu) - yd) - yl) - yr;
  return [new O(x2$1, y2$1, xu, xd, xl, xr, yu, yd, yl, yr), h$8];
}

function tong(l) {
  return $list.fold(
    l,
    [0, 0],
    (a, hang) => {
      return $list.fold(
        hang,
        a,
        (a, o) => { return [a[0] + o[0], a[1] + o[1]]; },
      );
    },
  );
}

function ket_cuc_tai(c, l, t) {
  let $ = tong(l);
  let x;
  let y;
  x = $[0];
  y = $[1];
  let gioi_han = ($gillespie_san_moi.gioi_han * c.quy_mo) * $int.to_float(
    c.n * c.n,
  );
  if (x === 0) {
    return new Ok(new MoiMatTruoc(t));
  } else if (y === 0) {
    return new Ok(new SanMatTruoc(t));
  } else {
    let $1 = $int.to_float(x) > gioi_han;
    if ($1) {
      return new Ok(new MoiBungNo(t));
    } else {
      return new Error(undefined);
    }
  }
}

export function do_tai(c, l, t) {
  let $ = tong(l);
  let x;
  let y;
  x = $[0];
  y = $[1];
  let chia = c.quy_mo * $int.to_float(c.n * c.n);
  let _block;
  let $1 = (() => {
    let _pipe = $list.drop(l, globalThis.Math.trunc(c.n / 2));
    return $list.first(_pipe);
  })();
  if ($1 instanceof Ok) {
    let hang = $1[0];
    let $2 = (() => {
      let _pipe = $list.drop(hang, globalThis.Math.trunc(c.n / 2));
      return $list.first(_pipe);
    })();
    if ($2 instanceof Ok) {
      let o = $2[0];
      _block = o;
    } else {
      _block = [0, 0];
    }
  } else {
    _block = [0, 0];
  }
  let g = _block;
  return new $l2.Diem(
    t,
    divideFloat($int.to_float(x), chia),
    divideFloat($int.to_float(y), chia),
    divideFloat($int.to_float(g[0]), c.quy_mo),
    divideFloat($int.to_float(g[1]), c.quy_mo),
  );
}

function ghep_hang(loop$r, loop$t, loop$d, loop$trai, loop$acc) {
  while (true) {
    let r = loop$r;
    let t = loop$t;
    let d = loop$d;
    let trai = loop$trai;
    let acc = loop$acc;
    if (r instanceof $Empty) {
      return $list.reverse(acc);
    } else if (t instanceof $Empty) {
      return $list.reverse(acc);
    } else if (d instanceof $Empty) {
      return $list.reverse(acc);
    } else {
      let o = r.head;
      let con = r.tail;
      let ot = t.head;
      let t$1 = t.tail;
      let od = d.head;
      let d$1 = d.tail;
      let _block;
      if (con instanceof $Empty) {
        _block = o_rong;
      } else {
        let p = con.head;
        _block = p;
      }
      let op = _block;
      let x = (((o.x + ot.x_xuong) + od.x_len) + trai.x_phai) + op.x_trai;
      let y = (((o.y + ot.y_xuong) + od.y_len) + trai.y_phai) + op.y_trai;
      loop$r = con;
      loop$t = t$1;
      loop$d = d$1;
      loop$trai = o;
      loop$acc = listPrepend([x, y], acc);
    }
  }
}

function buoc(c, l, h) {
  let $ = $list.index_fold(
    l,
    [toList([]), h],
    (acc, hang, i) => {
      let ds;
      let h$1;
      ds = acc[0];
      h$1 = acc[1];
      let $1 = $list.index_fold(
        hang,
        [toList([]), h$1],
        (acc2, o, j) => {
          let r;
          let h$2;
          r = acc2[0];
          h$2 = acc2[1];
          let $2 = mot_o(c, o[0], o[1], i, j, h$2);
          let m;
          let h$3;
          m = $2[0];
          h$3 = $2[1];
          return [listPrepend(m, r), h$3];
        },
      );
      let r;
      let h$2;
      r = $1[0];
      h$2 = $1[1];
      return [listPrepend($list.reverse(r), ds), h$2];
    },
  );
  let o_rev;
  let h$1;
  o_rev = $[0];
  h$1 = $[1];
  let o = $list.reverse(o_rev);
  let rong = $list.repeat(o_rong, c.n);
  let _block;
  let _pipe = listPrepend(rong, o);
  _block = $list.take(_pipe, c.n);
  let tren = _block;
  let duoi = $list.append($list.drop(o, 1), toList([rong]));
  let _block$1;
  let _pipe$1 = $list.zip(o, $list.zip(tren, duoi));
  _block$1 = $list.map(
    _pipe$1,
    (b) => {
      let giua;
      let t;
      let d;
      giua = b[0];
      t = b[1][0];
      d = b[1][1];
      return ghep_hang(giua, t, d, o_rong, toList([]));
    },
  );
  let moi = _block$1;
  return [moi, h$1];
}

/**
 * Tiến `so_buoc` bước (không tự dừng khi mất loài; `chay` thì có).
 */
export function tien(loop$c, loop$l, loop$so_buoc, loop$h) {
  while (true) {
    let c = loop$c;
    let l = loop$l;
    let so_buoc = loop$so_buoc;
    let h = loop$h;
    let $ = so_buoc <= 0;
    if ($) {
      return [l, h];
    } else {
      let $1 = buoc(c, l, h);
      let l$1;
      let h$1;
      l$1 = $1[0];
      h$1 = $1[1];
      loop$c = c;
      loop$l = l$1;
      loop$so_buoc = so_buoc - 1;
      loop$h = h$1;
    }
  }
}

function lap(
  loop$c,
  loop$l,
  loop$k,
  loop$so_buoc,
  loop$moi_mau,
  loop$buoc_moc,
  loop$h,
  loop$khung,
  loop$chuoi,
  loop$cb
) {
  while (true) {
    let c = loop$c;
    let l = loop$l;
    let k = loop$k;
    let so_buoc = loop$so_buoc;
    let moi_mau = loop$moi_mau;
    let buoc_moc = loop$buoc_moc;
    let h = loop$h;
    let khung = loop$khung;
    let chuoi = loop$chuoi;
    let cb = loop$cb;
    let t = $int.to_float(k) * c.dt;
    let _block;
    let $ = $list.contains(buoc_moc, k);
    if ($) {
      _block = listPrepend([t, l], khung);
    } else {
      _block = khung;
    }
    let khung$1 = _block;
    let _block$1;
    let $1 = (remainderInt(k, moi_mau)) === 0;
    if ($1) {
      _block$1 = listPrepend(do_tai(c, l, t), chuoi);
    } else {
      _block$1 = chuoi;
    }
    let chuoi$1 = _block$1;
    let xong = (kc) => {
      return new KetQua(cb, $list.reverse(khung$1), $list.reverse(chuoi$1), kc);
    };
    let $2 = ket_cuc_tai(c, l, t);
    if ($2 instanceof Ok) {
      let kc = $2[0];
      return xong(kc);
    } else {
      let $3 = k >= so_buoc;
      if ($3) {
        return xong(new CaHaiCon());
      } else {
        let $4 = buoc(c, l, h);
        let l$1;
        let h$1;
        l$1 = $4[0];
        h$1 = $4[1];
        loop$c = c;
        loop$l = l$1;
        loop$k = k + 1;
        loop$so_buoc = so_buoc;
        loop$moi_mau = moi_mau;
        loop$buoc_moc = buoc_moc;
        loop$h = h$1;
        loop$khung = khung$1;
        loop$chuoi = chuoi$1;
        loop$cb = cb;
      }
    }
  }
}

/**
 * Chạy `nam` năm (hoặc tới khi một loài mất khỏi mọi ô).
 */
export function chay(c, l0, nam, buoc_mau, moc, h) {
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
  return lap(
    c,
    l0,
    0,
    so_buoc,
    moi_mau,
    buoc_moc,
    h,
    toList([]),
    toList([]),
    cb,
  );
}
