import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import * as $option from "../../gleam_stdlib/gleam/option.mjs";
import { None, Some } from "../../gleam_stdlib/gleam/option.mjs";
import {
  Ok,
  toList,
  prepend as listPrepend,
  CustomType as $CustomType,
  divideFloat,
} from "../gleam.mjs";
import * as $ngau_so from "../sinh_quyen/ngau_so.mjs";
import * as $song_song from "../sinh_quyen/song_song.mjs";

export class ThamSo extends $CustomType {
  constructor(b, d, k, moi_truong, tham_hoa, muc_tham_hoa) {
    super();
    this.b = b;
    this.d = d;
    this.k = k;
    this.moi_truong = moi_truong;
    this.tham_hoa = tham_hoa;
    this.muc_tham_hoa = muc_tham_hoa;
  }
}
export const ThamSo$ThamSo = (b, d, k, moi_truong, tham_hoa, muc_tham_hoa) =>
  new ThamSo(b, d, k, moi_truong, tham_hoa, muc_tham_hoa);
export const ThamSo$isThamSo = (value) => value instanceof ThamSo;
export const ThamSo$ThamSo$b = (value) => value.b;
export const ThamSo$ThamSo$0 = (value) => value.b;
export const ThamSo$ThamSo$d = (value) => value.d;
export const ThamSo$ThamSo$1 = (value) => value.d;
export const ThamSo$ThamSo$k = (value) => value.k;
export const ThamSo$ThamSo$2 = (value) => value.k;
export const ThamSo$ThamSo$moi_truong = (value) => value.moi_truong;
export const ThamSo$ThamSo$3 = (value) => value.moi_truong;
export const ThamSo$ThamSo$tham_hoa = (value) => value.tham_hoa;
export const ThamSo$ThamSo$4 = (value) => value.tham_hoa;
export const ThamSo$ThamSo$muc_tham_hoa = (value) => value.muc_tham_hoa;
export const ThamSo$ThamSo$5 = (value) => value.muc_tham_hoa;

export class QuyDao extends $CustomType {
  constructor(diem, tuyet_chung) {
    super();
    this.diem = diem;
    this.tuyet_chung = tuyet_chung;
  }
}
export const QuyDao$QuyDao = (diem, tuyet_chung) =>
  new QuyDao(diem, tuyet_chung);
export const QuyDao$isQuyDao = (value) => value instanceof QuyDao;
export const QuyDao$QuyDao$diem = (value) => value.diem;
export const QuyDao$QuyDao$0 = (value) => value.diem;
export const QuyDao$QuyDao$tuyet_chung = (value) => value.tuyet_chung;
export const QuyDao$QuyDao$1 = (value) => value.tuyet_chung;

export class ThongKe extends $CustomType {
  constructor(so_lan, so_tuyet_chung, thoi_diem) {
    super();
    this.so_lan = so_lan;
    this.so_tuyet_chung = so_tuyet_chung;
    this.thoi_diem = thoi_diem;
  }
}
export const ThongKe$ThongKe = (so_lan, so_tuyet_chung, thoi_diem) =>
  new ThongKe(so_lan, so_tuyet_chung, thoi_diem);
export const ThongKe$isThongKe = (value) => value instanceof ThongKe;
export const ThongKe$ThongKe$so_lan = (value) => value.so_lan;
export const ThongKe$ThongKe$0 = (value) => value.so_lan;
export const ThongKe$ThongKe$so_tuyet_chung = (value) => value.so_tuyet_chung;
export const ThongKe$ThongKe$1 = (value) => value.so_tuyet_chung;
export const ThongKe$ThongKe$thoi_diem = (value) => value.thoi_diem;
export const ThongKe$ThongKe$2 = (value) => value.thoi_diem;

export function r(p) {
  return p.b - p.d;
}

function ty_le_sinh(b_nam, n) {
  return b_nam * $int.to_float(n);
}

/**
 * Tốc độ chết của cả quần thể khi có n cá thể: (d + (b − d)·n/K)·n.
 */
export function ty_le_chet(p, n) {
  let x = $int.to_float(n);
  return (p.d + (divideFloat(((p.b - p.d) * x), p.k))) * x;
}

export function tat_dinh(p) {
  return (p.moi_truong <= 0.0) && (p.tham_hoa <= 0.0);
}

/**
 * Hệ số sinh của một năm: b, hoặc b·exp(σZ − σ²/2) khi có môi trường.
 */
export function he_so_nam(p, h) {
  let $ = p.moi_truong > 0.0;
  if ($) {
    let $1 = $ngau_so.chuan(h);
    let z;
    let h$1;
    z = $1[0];
    h$1 = $1[1];
    let s = p.moi_truong;
    return [p.b * $float.exponential((s * z) - (((s * s)) / 2.0)), h$1];
  } else {
    return [p.b, h];
  }
}

/**
 * Số lần thành công trong n phép thử xác suất q.
 * 
 * @ignore
 */
function nhi_thuc(loop$n, loop$q, loop$h, loop$dem) {
  while (true) {
    let n = loop$n;
    let q = loop$q;
    let h = loop$h;
    let dem = loop$dem;
    if (n === 0) {
      return [dem, h];
    } else {
      let $ = $ngau_so.deu(h);
      let u;
      let h$1;
      u = $[0];
      h$1 = $[1];
      let $1 = u < q;
      if ($1) {
        loop$n = n - 1;
        loop$q = q;
        loop$h = h$1;
        loop$dem = dem + 1;
      } else {
        loop$n = n - 1;
        loop$q = q;
        loop$h = h$1;
        loop$dem = dem;
      }
    }
  }
}

/**
 * Sang năm mới: rút hệ số sinh của năm, và có thể có thảm họa.
 */
export function sang_nam(p, n, h) {
  let $ = he_so_nam(p, h);
  let b;
  let h$1;
  b = $[0];
  h$1 = $[1];
  let $1 = p.tham_hoa > 0.0;
  if ($1) {
    let $2 = $ngau_so.deu(h$1);
    let u;
    let h$2;
    u = $2[0];
    h$2 = $2[1];
    let $3 = u < p.tham_hoa;
    if ($3) {
      let $4 = nhi_thuc(n, 1.0 - p.muc_tham_hoa, h$2, 0);
      let con;
      let h$3;
      con = $4[0];
      h$3 = $4[1];
      return [b, con, h$3];
    } else {
      return [b, n, h$2];
    }
  } else {
    return [b, n, h$1];
  }
}

function ghi_mau(loop$acc, loop$n, loop$mau_ke, loop$den, loop$buoc) {
  while (true) {
    let acc = loop$acc;
    let n = loop$n;
    let mau_ke = loop$mau_ke;
    let den = loop$den;
    let buoc = loop$buoc;
    let $ = mau_ke < den;
    if ($) {
      loop$acc = listPrepend([mau_ke, n], acc);
      loop$n = n;
      loop$mau_ke = mau_ke + buoc;
      loop$den = den;
      loop$buoc = buoc;
    } else {
      return [acc, mau_ke];
    }
  }
}

function lap_ghi(
  loop$p,
  loop$n,
  loop$t,
  loop$b_nam,
  loop$het_nam,
  loop$nam,
  loop$buoc_mau,
  loop$mau_ke,
  loop$h,
  loop$acc
) {
  while (true) {
    let p = loop$p;
    let n = loop$n;
    let t = loop$t;
    let b_nam = loop$b_nam;
    let het_nam = loop$het_nam;
    let nam = loop$nam;
    let buoc_mau = loop$buoc_mau;
    let mau_ke = loop$mau_ke;
    let h = loop$h;
    let acc = loop$acc;
    let $ = n === 0;
    if ($) {
      return new QuyDao($list.reverse(listPrepend([t, 0], acc)), new Some(t));
    } else {
      let lam = ty_le_sinh(b_nam, n);
      let tong = lam + ty_le_chet(p, n);
      let $1 = $ngau_so.mu(h, tong);
      let cho;
      let h$1;
      cho = $1[0];
      h$1 = $1[1];
      let t_moi = t + cho;
      let gioi_han = $float.min(het_nam, nam);
      let $2 = ghi_mau(acc, n, mau_ke, $float.min(t_moi, gioi_han), buoc_mau);
      let acc$1;
      let mau_ke$1;
      acc$1 = $2[0];
      mau_ke$1 = $2[1];
      let $3 = t_moi >= gioi_han;
      if ($3) {
        let $4 = gioi_han >= nam;
        if ($4) {
          return new QuyDao(
            $list.reverse(listPrepend([nam, n], acc$1)),
            new None(),
          );
        } else {
          let $5 = sang_nam(p, n, h$1);
          let b2;
          let n2;
          let h$2;
          b2 = $5[0];
          n2 = $5[1];
          h$2 = $5[2];
          let _block;
          let $6 = n2 === n;
          if ($6) {
            _block = acc$1;
          } else {
            _block = listPrepend(
              [het_nam, n2],
              listPrepend([het_nam, n], acc$1),
            );
          }
          let acc$2 = _block;
          loop$p = p;
          loop$n = n2;
          loop$t = het_nam;
          loop$b_nam = b2;
          loop$het_nam = het_nam + 1.0;
          loop$nam = nam;
          loop$buoc_mau = buoc_mau;
          loop$mau_ke = mau_ke$1;
          loop$h = h$2;
          loop$acc = acc$2;
        }
      } else {
        let $4 = $ngau_so.deu(h$1);
        let u;
        let h$2;
        u = $4[0];
        h$2 = $4[1];
        let _block;
        let $5 = (u * tong) < lam;
        if ($5) {
          _block = n + 1;
        } else {
          _block = n - 1;
        }
        let n2 = _block;
        loop$p = p;
        loop$n = n2;
        loop$t = t_moi;
        loop$b_nam = b_nam;
        loop$het_nam = het_nam;
        loop$nam = nam;
        loop$buoc_mau = buoc_mau;
        loop$mau_ke = mau_ke$1;
        loop$h = h$2;
        loop$acc = acc$1;
      }
    }
  }
}

/**
 * Một quỹ đạo, ghi lại để vẽ.
 */
export function quy_dao(p, n0, nam, buoc_mau, h) {
  let $ = he_so_nam(p, h);
  let b0;
  let h$1;
  b0 = $[0];
  h$1 = $[1];
  return lap_ghi(
    p,
    n0,
    0.0,
    b0,
    1.0,
    nam,
    buoc_mau,
    buoc_mau,
    h$1,
    toList([[0.0, n0]]),
  );
}

function lap(loop$p, loop$n, loop$t, loop$b_nam, loop$het_nam, loop$nam, loop$h) {
  while (true) {
    let p = loop$p;
    let n = loop$n;
    let t = loop$t;
    let b_nam = loop$b_nam;
    let het_nam = loop$het_nam;
    let nam = loop$nam;
    let h = loop$h;
    let $ = n === 0;
    if ($) {
      return new Some(t);
    } else {
      let lam = ty_le_sinh(b_nam, n);
      let tong = lam + ty_le_chet(p, n);
      let $1 = $ngau_so.mu(h, tong);
      let cho;
      let h$1;
      cho = $1[0];
      h$1 = $1[1];
      let t_moi = t + cho;
      let gioi_han = $float.min(het_nam, nam);
      let $2 = t_moi >= gioi_han;
      if ($2) {
        let $3 = gioi_han >= nam;
        if ($3) {
          return new None();
        } else {
          let $4 = sang_nam(p, n, h$1);
          let b2;
          let n$1;
          let h$2;
          b2 = $4[0];
          n$1 = $4[1];
          h$2 = $4[2];
          loop$p = p;
          loop$n = n$1;
          loop$t = het_nam;
          loop$b_nam = b2;
          loop$het_nam = het_nam + 1.0;
          loop$nam = nam;
          loop$h = h$2;
        }
      } else {
        let $3 = $ngau_so.deu(h$1);
        let u;
        let h$2;
        u = $3[0];
        h$2 = $3[1];
        let $4 = (u * tong) < lam;
        if ($4) {
          loop$p = p;
          loop$n = n + 1;
          loop$t = t_moi;
          loop$b_nam = b_nam;
          loop$het_nam = het_nam;
          loop$nam = nam;
          loop$h = h$2;
        } else {
          loop$p = p;
          loop$n = n - 1;
          loop$t = t_moi;
          loop$b_nam = b_nam;
          loop$het_nam = het_nam;
          loop$nam = nam;
          loop$h = h$2;
        }
      }
    }
  }
}

/**
 * Chỉ chạy tới khi tuyệt chủng hoặc hết `nam` năm (nhanh, không ghi).
 */
export function tuyet_chung(p, n0, nam, h) {
  let $ = he_so_nam(p, h);
  let b0;
  let h$1;
  b0 = $[0];
  h$1 = $[1];
  return lap(p, n0, 0.0, b0, 1.0, nam, h$1);
}

export function nhieu_lan(p, n0, nam, so_lan, h) {
  let _block;
  let _pipe = $song_song.lap(
    so_lan,
    (i) => { return tuyet_chung(p, n0, nam, $ngau_so.tach(h, i)); },
  );
  _block = $list.filter_map(
    _pipe,
    (_capture) => { return $option.to_result(_capture, undefined); },
  );
  let tg = _block;
  return new ThongKe(so_lan, $list.length(tg), $list.sort(tg, $float.compare));
}

export function ty_le(t) {
  return divideFloat(
    $int.to_float(t.so_tuyet_chung),
    $int.to_float($int.max(t.so_lan, 1))
  );
}

function can(x) {
  let $ = $float.square_root($float.max(x, 0.0));
  if ($ instanceof Ok) {
    let v = $[0];
    return v;
  } else {
    return 0.0;
  }
}

/**
 * Khoảng tin cậy 95% Wilson cho tỉ lệ tuyệt chủng.
 */
export function wilson(t) {
  let n = $int.to_float($int.max(t.so_lan, 1));
  let p = ty_le(t);
  let z = 1.96;
  let mau = 1.0 + (divideFloat((z * z), n));
  let tam = divideFloat((p + (divideFloat((z * z), (2.0 * n)))), mau);
  let r$1 = divideFloat(
    (z * can(
      divideFloat(((p * (1.0 - p)) + (divideFloat((z * z), (4.0 * n)))), n),
    )),
    mau
  );
  return [$float.max(0.0, tam - r$1), $float.min(1.0, tam + r$1)];
}

/**
 * Thời gian trung bình tới tuyệt chủng, CHÍNH XÁC, cho chuỗi sinh – tử
 * không có ngẫu nhiên môi trường.
 *
 * Gọi Dₙ = Tₙ − Tₙ₋₁. Từ trạng thái n, phương trình lùi cho
 * μₙ·Dₙ = 1 + λₙ·Dₙ₊₁, nên Dₙ = 1/μₙ + (λₙ/μₙ)·Dₙ₊₁. Trên K vài lần thì
 * λ/μ < 1 rất xa, Dₙ ≈ 0: đặt D_M = 0 rồi tính lùi. T(n₀) = Σₙ≤n₀ Dₙ.
 */
export function thoi_gian_trung_binh(p, n0) {
  let tran = $int.max(4 * $float.round(p.k), n0 + 200);
  let ds = $int.range(
    tran,
    0,
    [toList([]), 0.0],
    (acc, n) => {
      let ds;
      let d_sau;
      ds = acc[0];
      d_sau = acc[1];
      let mu_n = ty_le_chet(p, n);
      let d = (divideFloat(1.0, mu_n)) + ((divideFloat(ty_le_sinh(p.b, n), mu_n)) * d_sau);
      return [listPrepend(d, ds), d];
    },
  )[0];
  let _pipe = ds;
  let _pipe$1 = $list.take(_pipe, n0);
  return $float.sum(_pipe$1);
}

/**
 * Đường logistic tất định n(t) = K / (1 + (K/n₀ − 1)·e^(−rt)).
 */
export function logistic(p, n0, t) {
  let n0$1 = $int.to_float(n0);
  return divideFloat(
    p.k,
    (1.0 + (((divideFloat(p.k, n0$1)) - 1.0) * $float.exponential(
      0.0 - (r(p) * t),
    )))
  );
}
