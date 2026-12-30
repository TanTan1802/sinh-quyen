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
  divideFloat,
} from "../gleam.mjs";
import * as $g from "../sinh_quyen/gillespie.mjs";
import { ThongKe } from "../sinh_quyen/gillespie.mjs";
import * as $ngau_so from "../sinh_quyen/ngau_so.mjs";
import * as $song_song from "../sinh_quyen/song_song.mjs";

export class DiTruyen extends $CustomType {
  constructor(gay_chet, ne_n, the_he, nhap_cu) {
    super();
    this.gay_chet = gay_chet;
    this.ne_n = ne_n;
    this.the_he = the_he;
    this.nhap_cu = nhap_cu;
  }
}
export const DiTruyen$DiTruyen = (gay_chet, ne_n, the_he, nhap_cu) =>
  new DiTruyen(gay_chet, ne_n, the_he, nhap_cu);
export const DiTruyen$isDiTruyen = (value) => value instanceof DiTruyen;
export const DiTruyen$DiTruyen$gay_chet = (value) => value.gay_chet;
export const DiTruyen$DiTruyen$0 = (value) => value.gay_chet;
export const DiTruyen$DiTruyen$ne_n = (value) => value.ne_n;
export const DiTruyen$DiTruyen$1 = (value) => value.ne_n;
export const DiTruyen$DiTruyen$the_he = (value) => value.the_he;
export const DiTruyen$DiTruyen$2 = (value) => value.the_he;
export const DiTruyen$DiTruyen$nhap_cu = (value) => value.nhap_cu;
export const DiTruyen$DiTruyen$3 = (value) => value.nhap_cu;

export class QuyDao extends $CustomType {
  constructor(diem, can_huyet, f_cuoi, tuyet_chung) {
    super();
    this.diem = diem;
    this.can_huyet = can_huyet;
    this.f_cuoi = f_cuoi;
    this.tuyet_chung = tuyet_chung;
  }
}
export const QuyDao$QuyDao = (diem, can_huyet, f_cuoi, tuyet_chung) =>
  new QuyDao(diem, can_huyet, f_cuoi, tuyet_chung);
export const QuyDao$isQuyDao = (value) => value instanceof QuyDao;
export const QuyDao$QuyDao$diem = (value) => value.diem;
export const QuyDao$QuyDao$0 = (value) => value.diem;
export const QuyDao$QuyDao$can_huyet = (value) => value.can_huyet;
export const QuyDao$QuyDao$1 = (value) => value.can_huyet;
export const QuyDao$QuyDao$f_cuoi = (value) => value.f_cuoi;
export const QuyDao$QuyDao$2 = (value) => value.f_cuoi;
export const QuyDao$QuyDao$tuyet_chung = (value) => value.tuyet_chung;
export const QuyDao$QuyDao$3 = (value) => value.tuyet_chung;

export class KetQua extends $CustomType {
  constructor(tk, f_con_song) {
    super();
    this.tk = tk;
    this.f_con_song = f_con_song;
  }
}
export const KetQua$KetQua = (tk, f_con_song) => new KetQua(tk, f_con_song);
export const KetQua$isKetQua = (value) => value instanceof KetQua;
export const KetQua$KetQua$tk = (value) => value.tk;
export const KetQua$KetQua$0 = (value) => value.tk;
export const KetQua$KetQua$f_con_song = (value) => value.f_con_song;
export const KetQua$KetQua$1 = (value) => value.f_con_song;

/**
 * Mặc định: B = 3 (Ralls, Ballou & Templeton 1988: trung vị khoảng 3,14
 * đương lượng gây chết cho sức sống con non ở 40 quần thể thú nuôi nhốt),
 * Nₑ/N = 0,5, thế hệ 5 năm, không nhập cư.
 */
export function mac_dinh() {
  return new DiTruyen(3.0, 0.5, 5.0, 0.0);
}

/**
 * Kích thước hiệu dụng ứng với n cá thể (ít nhất 1).
 */
export function ne(dt, n) {
  return $float.max(1.0, dt.ne_n * $int.to_float(n));
}

/**
 * Một thế hệ trôi qua với n cá thể.
 */
export function f_the_he(dt, n, f) {
  let mot = divideFloat(1.0, (2.0 * ne(dt, n)));
  let m = $float.min(
    1.0,
    divideFloat(dt.nhap_cu, $float.max(1.0, $int.to_float(n))),
  );
  return ((mot + ((1.0 - mot) * f)) * (1.0 - m)) * (1.0 - m);
}

/**
 * Một năm trôi qua: 1/g quãng đường của một thế hệ.
 */
export function f_sau_nam(dt, n, f) {
  return f + (divideFloat((f_the_he(dt, n, f) - f), $float.max(1.0, dt.the_he)));
}

/**
 * Hệ số nhân sức sinh khi cận huyết F.
 */
export function suc_sinh(dt, f) {
  return $float.exponential(0.0 - (dt.gay_chet * f));
}

/**
 * F kỳ vọng sau t năm nếu quần thể đứng yên ở n cá thể (tính lặp).
 */
export function f_on_dinh(dt, n, t) {
  return $int.range(
    0,
    $float.round($float.floor(t)),
    0.0,
    (f, _) => { return f_sau_nam(dt, n, f); },
  );
}

/**
 * F cân bằng khi có nhập cư, quần thể đứng yên ở n: điểm bất động của
 * f_the_he. Không nhập cư thì F → 1.
 */
export function f_can_bang(dt, n) {
  let mot = divideFloat(1.0, (2.0 * ne(dt, n)));
  let m = $float.min(
    1.0,
    divideFloat(dt.nhap_cu, $float.max(1.0, $int.to_float(n))),
  );
  let q = (1.0 - m) * (1.0 - m);
  let mau = 1.0 - (q * (1.0 - mot));
  let $ = mau <= 0.0;
  if ($) {
    return 1.0;
  } else {
    return divideFloat((q * mot), mau);
  }
}

/**
 * Ngưỡng F mà từ đó sức sinh b·e^(−BF) nhỏ hơn d: ln(b/d)/B.
 * Error khi không có ngưỡng (B = 0 hoặc d = 0).
 */
export function nguong_f(p, dt) {
  let $ = (dt.gay_chet > 0.0) && (p.d > 0.0);
  if ($) {
    let $1 = $float.logarithm(divideFloat(p.b, p.d));
    if ($1 instanceof Ok) {
      let x = $1[0];
      return new Ok($float.max(0.0, divideFloat(x, dt.gay_chet)));
    } else {
      return $1;
    }
  } else {
    return new Error(undefined);
  }
}

/**
 * Số cá thể quần thể còn giữ được khi cận huyết F (logistic, tất định).
 */
export function can_bang_n(p, dt, f) {
  let b = p.b * suc_sinh(dt, f);
  return $float.max(0.0, divideFloat((p.k * (b - p.d)), (p.b - p.d)));
}

function them(ghi, x, acc) {
  if (ghi) {
    return listPrepend(x, acc);
  } else {
    return acc;
  }
}

function lap(
  loop$p,
  loop$dt,
  loop$n,
  loop$f,
  loop$t,
  loop$b_nam,
  loop$het_nam,
  loop$nam,
  loop$ghi,
  loop$h,
  loop$acc_n,
  loop$acc_f
) {
  while (true) {
    let p = loop$p;
    let dt = loop$dt;
    let n = loop$n;
    let f = loop$f;
    let t = loop$t;
    let b_nam = loop$b_nam;
    let het_nam = loop$het_nam;
    let nam = loop$nam;
    let ghi = loop$ghi;
    let h = loop$h;
    let acc_n = loop$acc_n;
    let acc_f = loop$acc_f;
    let $ = n === 0;
    if ($) {
      return new QuyDao(
        $list.reverse(them(ghi, [t, 0], acc_n)),
        $list.reverse(acc_f),
        f,
        new Some(t),
      );
    } else {
      let lam = (b_nam * suc_sinh(dt, f)) * $int.to_float(n);
      let tong = lam + $g.ty_le_chet(p, n);
      let $1 = $ngau_so.mu(h, tong);
      let cho;
      let h$1;
      cho = $1[0];
      h$1 = $1[1];
      let t_moi = t + cho;
      let gioi_han = $float.min(het_nam, nam);
      let $2 = t_moi >= gioi_han;
      if ($2) {
        let f2 = f_sau_nam(dt, n, f);
        let acc_n$1 = them(ghi, [gioi_han, n], acc_n);
        let acc_f$1 = them(ghi, [gioi_han, f2], acc_f);
        let $3 = gioi_han >= nam;
        if ($3) {
          return new QuyDao(
            $list.reverse(acc_n$1),
            $list.reverse(acc_f$1),
            f2,
            new None(),
          );
        } else {
          let $4 = $g.sang_nam(p, n, h$1);
          let b2;
          let n2;
          let h$2;
          b2 = $4[0];
          n2 = $4[1];
          h$2 = $4[2];
          let _block;
          let $5 = n2 === n;
          if ($5) {
            _block = acc_n$1;
          } else {
            _block = them(ghi, [het_nam, n2], acc_n$1);
          }
          let acc_n$2 = _block;
          loop$p = p;
          loop$dt = dt;
          loop$n = n2;
          loop$f = f2;
          loop$t = het_nam;
          loop$b_nam = b2;
          loop$het_nam = het_nam + 1.0;
          loop$nam = nam;
          loop$ghi = ghi;
          loop$h = h$2;
          loop$acc_n = acc_n$2;
          loop$acc_f = acc_f$1;
        }
      } else {
        let $3 = $ngau_so.deu(h$1);
        let u;
        let h$2;
        u = $3[0];
        h$2 = $3[1];
        let _block;
        let $4 = (u * tong) < lam;
        if ($4) {
          _block = n + 1;
        } else {
          _block = n - 1;
        }
        let n2 = _block;
        loop$p = p;
        loop$dt = dt;
        loop$n = n2;
        loop$f = f;
        loop$t = t_moi;
        loop$b_nam = b_nam;
        loop$het_nam = het_nam;
        loop$nam = nam;
        loop$ghi = ghi;
        loop$h = h$2;
        loop$acc_n = acc_n;
        loop$acc_f = acc_f;
      }
    }
  }
}

/**
 * Một quỹ đạo, ghi lại mỗi năm để vẽ.
 */
export function quy_dao(p, dt, n0, nam, h) {
  let $ = $g.he_so_nam(p, h);
  let b0;
  let h$1;
  b0 = $[0];
  h$1 = $[1];
  return lap(
    p,
    dt,
    n0,
    0.0,
    0.0,
    b0,
    1.0,
    nam,
    true,
    h$1,
    toList([[0.0, n0]]),
    toList([[0.0, 0.0]]),
  );
}

/**
 * Chỉ chạy tới khi tuyệt chủng hoặc hết hạn, không ghi quỹ đạo.
 */
export function chay(p, dt, n0, nam, h) {
  let $ = $g.he_so_nam(p, h);
  let b0;
  let h$1;
  b0 = $[0];
  h$1 = $[1];
  return lap(
    p,
    dt,
    n0,
    0.0,
    0.0,
    b0,
    1.0,
    nam,
    false,
    h$1,
    toList([]),
    toList([]),
  );
}

export function nhieu_lan(p, dt, n0, nam, so_lan, h) {
  let _block;
  let _pipe = $song_song.lap(
    so_lan,
    (i) => {
      let q = chay(p, dt, n0, nam, $ngau_so.tach(h, i));
      return [q.tuyet_chung, q.f_cuoi];
    },
  );
  _block = $list.fold(
    _pipe,
    [toList([]), toList([])],
    (acc, q) => {
      let $1 = q[0];
      if ($1 instanceof Some) {
        let t = $1[0];
        return [listPrepend(t, acc[0]), acc[1]];
      } else {
        return [acc[0], listPrepend(q[1], acc[1])];
      }
    },
  );
  let $ = _block;
  let tg;
  let fs;
  tg = $[0];
  fs = $[1];
  return new KetQua(
    new ThongKe(so_lan, $list.length(tg), $list.sort(tg, $float.compare)),
    fs,
  );
}

export function trung_binh(xs) {
  if (xs instanceof $Empty) {
    return 0.0;
  } else {
    return divideFloat($float.sum(xs), $int.to_float($list.length(xs)));
  }
}
