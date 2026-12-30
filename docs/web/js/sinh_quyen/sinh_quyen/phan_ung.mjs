import * as $bool from "../../gleam_stdlib/gleam/bool.mjs";
import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import * as $result from "../../gleam_stdlib/gleam/result.mjs";
import {
  Ok,
  Error,
  toList,
  Empty as $Empty,
  prepend as listPrepend,
  CustomType as $CustomType,
  makeError,
  divideFloat,
} from "../gleam.mjs";
import * as $mt from "../sinh_quyen/ma_tran.mjs";
import * as $song_song from "../sinh_quyen/song_song.mjs";
import { exp } from "../sinh_quyen_ffi.mjs";

const FILEPATH = "src/sinh_quyen/phan_ung.gleam";

export class LoaiI extends $CustomType {}
export const MoHinh$LoaiI = () => new LoaiI();
export const MoHinh$isLoaiI = (value) => value instanceof LoaiI;

export class LoaiII extends $CustomType {}
export const MoHinh$LoaiII = () => new LoaiII();
export const MoHinh$isLoaiII = (value) => value instanceof LoaiII;

export class LoaiIII extends $CustomType {}
export const MoHinh$LoaiIII = () => new LoaiIII();
export const MoHinh$isLoaiIII = (value) => value instanceof LoaiIII;

export class LuyThua extends $CustomType {}
export const MoHinh$LuyThua = () => new LuyThua();
export const MoHinh$isLuyThua = (value) => value instanceof LuyThua;

export class Khop extends $CustomType {
  constructor(mo_hinh, theta, nll, k, n, aic, aicc, sai_so) {
    super();
    this.mo_hinh = mo_hinh;
    this.theta = theta;
    this.nll = nll;
    this.k = k;
    this.n = n;
    this.aic = aic;
    this.aicc = aicc;
    this.sai_so = sai_so;
  }
}
export const Khop$Khop = (mo_hinh, theta, nll, k, n, aic, aicc, sai_so) =>
  new Khop(mo_hinh, theta, nll, k, n, aic, aicc, sai_so);
export const Khop$isKhop = (value) => value instanceof Khop;
export const Khop$Khop$mo_hinh = (value) => value.mo_hinh;
export const Khop$Khop$0 = (value) => value.mo_hinh;
export const Khop$Khop$theta = (value) => value.theta;
export const Khop$Khop$1 = (value) => value.theta;
export const Khop$Khop$nll = (value) => value.nll;
export const Khop$Khop$2 = (value) => value.nll;
export const Khop$Khop$k = (value) => value.k;
export const Khop$Khop$3 = (value) => value.k;
export const Khop$Khop$n = (value) => value.n;
export const Khop$Khop$4 = (value) => value.n;
export const Khop$Khop$aic = (value) => value.aic;
export const Khop$Khop$5 = (value) => value.aic;
export const Khop$Khop$aicc = (value) => value.aicc;
export const Khop$Khop$6 = (value) => value.aicc;
export const Khop$Khop$sai_so = (value) => value.sai_so;
export const Khop$Khop$7 = (value) => value.sai_so;

export class ThamSo extends $CustomType {
  constructor(ten, gia_tri, duoi, tren) {
    super();
    this.ten = ten;
    this.gia_tri = gia_tri;
    this.duoi = duoi;
    this.tren = tren;
  }
}
export const ThamSo$ThamSo = (ten, gia_tri, duoi, tren) =>
  new ThamSo(ten, gia_tri, duoi, tren);
export const ThamSo$isThamSo = (value) => value instanceof ThamSo;
export const ThamSo$ThamSo$ten = (value) => value.ten;
export const ThamSo$ThamSo$0 = (value) => value.ten;
export const ThamSo$ThamSo$gia_tri = (value) => value.gia_tri;
export const ThamSo$ThamSo$1 = (value) => value.gia_tri;
export const ThamSo$ThamSo$duoi = (value) => value.duoi;
export const ThamSo$ThamSo$2 = (value) => value.duoi;
export const ThamSo$ThamSo$tren = (value) => value.tren;
export const ThamSo$ThamSo$3 = (value) => value.tren;

export class XepHang extends $CustomType {
  constructor(khop, delta, trong_so) {
    super();
    this.khop = khop;
    this.delta = delta;
    this.trong_so = trong_so;
  }
}
export const XepHang$XepHang = (khop, delta, trong_so) =>
  new XepHang(khop, delta, trong_so);
export const XepHang$isXepHang = (value) => value instanceof XepHang;
export const XepHang$XepHang$khop = (value) => value.khop;
export const XepHang$XepHang$0 = (value) => value.khop;
export const XepHang$XepHang$delta = (value) => value.delta;
export const XepHang$XepHang$1 = (value) => value.delta;
export const XepHang$XepHang$trong_so = (value) => value.trong_so;
export const XepHang$XepHang$2 = (value) => value.trong_so;

export class Juliano extends $CustomType {
  constructor(he_so, sai_so, doc_bac_mot, doc_bac_mot_ss) {
    super();
    this.he_so = he_so;
    this.sai_so = sai_so;
    this.doc_bac_mot = doc_bac_mot;
    this.doc_bac_mot_ss = doc_bac_mot_ss;
  }
}
export const Juliano$Juliano = (he_so, sai_so, doc_bac_mot, doc_bac_mot_ss) =>
  new Juliano(he_so, sai_so, doc_bac_mot, doc_bac_mot_ss);
export const Juliano$isJuliano = (value) => value instanceof Juliano;
export const Juliano$Juliano$he_so = (value) => value.he_so;
export const Juliano$Juliano$0 = (value) => value.he_so;
export const Juliano$Juliano$sai_so = (value) => value.sai_so;
export const Juliano$Juliano$1 = (value) => value.sai_so;
export const Juliano$Juliano$doc_bac_mot = (value) => value.doc_bac_mot;
export const Juliano$Juliano$2 = (value) => value.doc_bac_mot;
export const Juliano$Juliano$doc_bac_mot_ss = (value) => value.doc_bac_mot_ss;
export const Juliano$Juliano$3 = (value) => value.doc_bac_mot_ss;

function ln(x) {
  return $mt.ln(x);
}

function halley(loop$x, loop$w, loop$lan) {
  while (true) {
    let x = loop$x;
    let w = loop$w;
    let lan = loop$lan;
    let ew = exp(w);
    let f = (w * ew) - x;
    let moi = w - (divideFloat(
      f,
      ((ew * (w + 1.0)) - (divideFloat(((w + 2.0) * f), ((2.0 * w) + 2.0))))
    ));
    let $ = (lan >= 40) || ($float.absolute_value(moi - w) <= (1e-15 * $float.max(
      1.0,
      $float.absolute_value(moi),
    )));
    if ($) {
      return moi;
    } else {
      loop$x = x;
      loop$w = moi;
      loop$lan = lan + 1;
    }
  }
}

function newton_log(loop$l, loop$w, loop$lan) {
  while (true) {
    let l = loop$l;
    let w = loop$w;
    let lan = loop$lan;
    let moi = w - (divideFloat(((w + ln(w)) - l), (1.0 + (divideFloat(1.0, w)))));
    let moi$1 = $float.max(moi, 1e-300);
    let $ = (lan >= 60) || ($float.absolute_value(moi$1 - w) <= (1e-15 * moi$1));
    if ($) {
      return moi$1;
    } else {
      loop$l = l;
      loop$w = moi$1;
      loop$lan = lan + 1;
    }
  }
}

/**
 * W₀(e^L): nhánh chính của hàm Lambert tại e^L, tính trên thang log để
 * không tràn số khi L lớn. Newton–Halley trên w·eʷ = x (L nhỏ) hoặc
 * w + ln w = L (L lớn).
 */
export function lambert_w_mu(l) {
  let $ = l < 1.0;
  if ($) {
    let x = exp(l);
    let w0 = ln(1.0 + x);
    return halley(x, w0, 0);
  } else {
    return newton_log(l, l - ln(l), 0);
  }
}

/**
 * Số mồi bị ăn kỳ vọng theo Rogers (loại II, mồi không thay).
 */
export function rogers(a, h, n0, t) {
  let $ = ((a * h) * n0) < 1e-12;
  if ($) {
    return n0 * (1.0 - exp(0.0 - (a * t)));
  } else {
    let l = ln((a * h) * n0) - (a * (t - (h * n0)));
    return n0 - (divideFloat(lambert_w_mu(l), (a * h)));
  }
}

export function cac_mo_hinh() {
  return toList([new LoaiI(), new LoaiII(), new LoaiIII(), new LuyThua()]);
}

export function ten(m) {
  if (m instanceof LoaiI) {
    return "Loại I";
  } else if (m instanceof LoaiII) {
    return "Loại II (Rogers)";
  } else if (m instanceof LoaiIII) {
    return "Loại III (a = b·N₀)";
  } else {
    return "Lũy thừa (a = b·N₀^q)";
  }
}

/**
 * Số tham số tự do.
 */
export function so_tham_so(m) {
  if (m instanceof LoaiI) {
    return 1;
  } else if (m instanceof LoaiII) {
    return 2;
  } else if (m instanceof LoaiIII) {
    return 2;
  } else {
    return 3;
  }
}

function mu(x, q) {
  return exp(q * ln(x));
}

/**
 * Số mồi bị ăn kỳ vọng. θ trên thang tối ưu: log a, log b, log h; q giữ nguyên.
 */
export function du_doan(m, theta, n0, t) {
  if (theta instanceof $Empty) {
    return 0.0;
  } else if (m instanceof LoaiI) {
    let la = theta.head;
    return n0 * (1.0 - exp(0.0 - (exp(la) * t)));
  } else if (m instanceof LoaiII) {
    let $ = theta.tail;
    if ($ instanceof $Empty) {
      return 0.0;
    } else {
      let la = theta.head;
      let lh = $.head;
      return rogers(exp(la), exp(lh), n0, t);
    }
  } else if (m instanceof LoaiIII) {
    let $ = theta.tail;
    if ($ instanceof $Empty) {
      return 0.0;
    } else {
      let lb = theta.head;
      let lh = $.head;
      return rogers(exp(lb) * n0, exp(lh), n0, t);
    }
  } else {
    let $ = theta.tail;
    if ($ instanceof $Empty) {
      return 0.0;
    } else {
      let $1 = $.tail;
      if ($1 instanceof $Empty) {
        return 0.0;
      } else {
        let lb = theta.head;
        let q = $.head;
        let lh = $1.head;
        return rogers(exp(lb) * mu(n0, q), exp(lh), n0, t);
      }
    }
  }
}

/**
 * ln n!. Chú ý: int.range đếm NGƯỢC khi điểm đầu > điểm cuối, nên phải
 * chặn n < 2 (0! = 1! = 1).
 * 
 * @ignore
 */
function ln_giai_thua(n) {
  let $ = n < 2;
  if ($) {
    return 0.0;
  } else {
    return $int.range(
      2,
      n + 1,
      0.0,
      (s, k) => { return s + ln($int.to_float(k)); },
    );
  }
}

/**
 * −ln L nhị thức, kể cả hằng số ln C(N₀, y) như dbinom(log = TRUE) của R.
 */
export function nll(m, theta, du_lieu, t) {
  return $list.fold(
    du_lieu,
    0.0,
    (s, d) => {
      let n;
      let y;
      n = d[0];
      y = d[1];
      let nf = $int.to_float(n);
      let p = $float.clamp(
        divideFloat(du_doan(m, theta, nf, t), nf),
        1e-12,
        1.0 - 1e-12,
      );
      let c = (ln_giai_thua(n) - ln_giai_thua(y)) - ln_giai_thua(n - y);
      return s - ((c + ($int.to_float(y) * ln(p))) + ($int.to_float(n - y) * ln(
        1.0 - p,
      )));
    },
  );
}

function lap_nm(loop$f, loop$dinh, loop$con, loop$tol) {
  while (true) {
    let f = loop$f;
    let dinh = loop$dinh;
    let con = loop$con;
    let tol = loop$tol;
    let dinh$1 = $list.sort(
      dinh,
      (a, b) => { return $float.compare(a[1], b[1]); },
    );
    let tot;
    if (dinh$1 instanceof $Empty) {
      throw makeError(
        "let_assert",
        FILEPATH,
        "sinh_quyen/phan_ung",
        199,
        "lap_nm",
        "Pattern match failed, no pattern matched the value.",
        {
          value: dinh$1,
          start: 6409,
          end: 6436,
          pattern_start: 6420,
          pattern_end: 6429
        }
      )
    } else {
      tot = dinh$1.head;
    }
    let $ = $list.last(dinh$1);
    let te;
    if ($ instanceof Ok) {
      te = $[0];
    } else {
      throw makeError(
        "let_assert",
        FILEPATH,
        "sinh_quyen/phan_ung",
        200,
        "lap_nm",
        "Pattern match failed, no pattern matched the value.",
        {
          value: $,
          start: 6439,
          end: 6474,
          pattern_start: 6450,
          pattern_end: 6456
        }
      )
    }
    let $1 = (con <= 0) || ((te[1] - tot[1]) < tol);
    if ($1) {
      return tot;
    } else {
      let n = $list.length(dinh$1) - 1;
      let tru_te = $list.take(dinh$1, n);
      let _block;
      let _pipe = $list.fold(
        tru_te,
        $list.repeat(0.0, n),
        (s, d) => { return $list.map2(s, d[0], (a, b) => { return a + b; }); },
      );
      _block = $list.map(
        _pipe,
        (v) => { return divideFloat(v, $int.to_float(n)); },
      );
      let tam = _block;
      let diem = (he_so) => {
        let x = $list.map2(
          tam,
          te[0],
          (c, w) => { return c + (he_so * (c - w)); },
        );
        return [x, f(x)];
      };
      let $2 = $list.last(tru_te);
      let nhi;
      if ($2 instanceof Ok) {
        nhi = $2[0];
      } else {
        throw makeError(
          "let_assert",
          FILEPATH,
          "sinh_quyen/phan_ung",
          215,
          "lap_nm",
          "Pattern match failed, no pattern matched the value.",
          {
            value: $2,
            start: 6953,
            end: 6991,
            pattern_start: 6964,
            pattern_end: 6971
          }
        )
      }
      let phan_xa = diem(1.0);
      let _block$1;
      let $3 = phan_xa[1] < tot[1];
      if ($3) {
        let gian = diem(2.0);
        let $4 = gian[1] < phan_xa[1];
        if ($4) {
          _block$1 = new Ok(gian);
        } else {
          _block$1 = new Ok(phan_xa);
        }
      } else {
        let $4 = phan_xa[1] < nhi[1];
        if ($4) {
          _block$1 = new Ok(phan_xa);
        } else {
          let _block$2;
          let $5 = phan_xa[1] < te[1];
          if ($5) {
            _block$2 = diem(0.5);
          } else {
            _block$2 = diem(-0.5);
          }
          let co = _block$2;
          let $6 = co[1] < $float.min(phan_xa[1], te[1]);
          if ($6) {
            _block$1 = new Ok(co);
          } else {
            _block$1 = new Error(undefined);
          }
        }
      }
      let moi = _block$1;
      if (moi instanceof Ok) {
        let d = moi[0];
        loop$f = f;
        loop$dinh = $list.append(tru_te, toList([d]));
        loop$con = con - 1;
        loop$tol = tol;
      } else {
        let co_lai = $list.map(
          dinh$1,
          (d) => {
            let x = $list.map2(
              tot[0],
              d[0],
              (a, b) => { return a + (0.5 * (b - a)); },
            );
            return [x, f(x)];
          },
        );
        loop$f = f;
        loop$dinh = co_lai;
        loop$con = con - 1;
        loop$tol = tol;
      }
    }
  }
}

/**
 * Cực tiểu hóa f bằng phương pháp đơn hình Nelder–Mead (hệ số chuẩn 1, 2,
 * ½, ½). Dừng khi độ chênh f trên đơn hình < tol hoặc hết `so_vong`.
 */
export function nelder_mead(f, x0, buoc, so_vong, tol) {
  let n = $list.length(x0);
  let _block;
  let _pipe = listPrepend(
    x0,
    $list.map(
      $mt.day(0, n),
      (i) => {
        return $list.index_map(
          x0,
          (v, k) => {
            let $ = k === i;
            if ($) {
              return v + buoc;
            } else {
              return v;
            }
          },
        );
      },
    ),
  );
  _block = $list.map(_pipe, (x) => { return [x, f(x)]; });
  let dinh = _block;
  return lap_nm(f, dinh, so_vong, tol);
}

function diem_xuat_phat(m, du_lieu, t) {
  let _block;
  let _pipe = $list.fold(du_lieu, 1, (m, d) => { return $int.max(m, d[0]); });
  _block = $int.to_float(_pipe);
  let n_lon = _block;
  let _block$1;
  let _pipe$1 = $list.fold(du_lieu, 1, (m, d) => { return $int.max(m, d[1]); });
  _block$1 = $int.to_float(_pipe$1);
  let an_lon = _block$1;
  let _block$2;
  let _pipe$2 = toList([
    divideFloat(0.1, t),
    divideFloat(1.0, t),
    divideFloat(10.0, t),
  ]);
  _block$2 = $list.map(_pipe$2, ln);
  let cac_a = _block$2;
  let _block$3;
  let _pipe$3 = toList([divideFloat((0.1 * t), an_lon), divideFloat(t, an_lon)]);
  _block$3 = $list.map(_pipe$3, ln);
  let cac_h = _block$3;
  if (m instanceof LoaiI) {
    return $list.map(cac_a, (a) => { return toList([a]); });
  } else if (m instanceof LoaiII) {
    return $list.flat_map(
      cac_a,
      (a) => { return $list.map(cac_h, (h) => { return toList([a, h]); }); },
    );
  } else if (m instanceof LoaiIII) {
    return $list.flat_map(
      cac_a,
      (a) => {
        return $list.map(
          cac_h,
          (h) => { return toList([a - ln(n_lon / 2.0), h]); },
        );
      },
    );
  } else {
    return $list.flat_map(
      cac_a,
      (a) => {
        return $list.flat_map(
          cac_h,
          (h) => {
            return $list.map(
              toList([0.0, 1.0]),
              (q) => { return toList([a - (q * ln(n_lon / 2.0)), q, h]); },
            );
          },
        );
      },
    );
  }
}

/**
 * √diag(H⁻¹) với H là Hessian của −ln L (sai phân trung tâm).
 * 
 * @ignore
 */
function sai_so_hessian(f, x) {
  let n = $list.length(x);
  let e = 0.0001;
  let doi = (v, i, d) => {
    return $list.index_map(
      v,
      (a, k) => {
        let $ = k === i;
        if ($) {
          return a + d;
        } else {
          return a;
        }
      },
    );
  };
  let _block;
  let _pipe = $mt.day(0, n);
  _block = $list.map(
    _pipe,
    (i) => {
      let _pipe$1 = $mt.day(0, n);
      return $list.map(
        _pipe$1,
        (j) => {
          let pp = f(doi(doi(x, i, e), j, e));
          let pm = f(doi(doi(x, i, e), j, 0.0 - e));
          let mp = f(doi(doi(x, i, 0.0 - e), j, e));
          let mm = f(doi(doi(x, i, 0.0 - e), j, 0.0 - e));
          return divideFloat((((pp - pm) - mp) + mm), ((4.0 * e) * e));
        },
      );
    },
  );
  let h = _block;
  let nhieu = 1e-7 * (1.0 + $float.absolute_value(f(x)));
  return $bool.guard(
    $list.any(
      $mt.day(0, n),
      (i) => { return $float.absolute_value($mt.phan_tu(h, i, i)) < nhieu; },
    ),
    new Error(undefined),
    () => {
      let _pipe$1 = $mt.day(0, n);
      return $list.try_map(
        _pipe$1,
        (i) => {
          let ei = $list.index_map(
            x,
            (_, k) => {
              let $ = k === i;
              if ($) {
                return 1.0;
              } else {
                return 0.0;
              }
            },
          );
          return $result.try$(
            $mt.giai(h, ei),
            (cot) => {
              let v = $mt.phan_tu(toList([cot]), 0, i);
              let $ = v > 0.0;
              if ($) {
                return new Ok(
                  (() => {
                    let _pipe$2 = $float.square_root(v);
                    return $result.unwrap(_pipe$2, 0.0);
                  })(),
                );
              } else {
                return new Error(undefined);
              }
            },
          );
        },
      );
    },
  );
}

export function khop(m, du_lieu, t) {
  let f = (theta) => {
    if (theta instanceof $Empty) {
      return nll(m, theta, du_lieu, t);
    } else {
      let $ = theta.tail;
      if ($ instanceof $Empty) {
        return nll(m, theta, du_lieu, t);
      } else if (m instanceof LuyThua) {
        let q = $.head;
        if ((q < -2.0) || (q > 4.0)) {
          return 1e30;
        } else {
          return nll(m, theta, du_lieu, t);
        }
      } else {
        return nll(m, theta, du_lieu, t);
      }
    }
  };
  let _block;
  let _pipe = diem_xuat_phat(m, du_lieu, t);
  let _pipe$1 = $list.map(
    _pipe,
    (x0) => { return nelder_mead(f, x0, 0.5, 600, 1e-10); },
  );
  _block = $list.fold(
    _pipe$1,
    [toList([]), 1e300],
    (m, c) => {
      let $1 = c[1] < m[1];
      if ($1) {
        return c;
      } else {
        return m;
      }
    },
  );
  let $ = _block;
  let tot;
  tot = $[0];
  let $1 = nelder_mead(f, tot, 0.1, 800, 1e-12);
  let theta;
  let gia_tri;
  theta = $1[0];
  gia_tri = $1[1];
  let k = so_tham_so(m);
  let n = $list.length(du_lieu);
  let aic = (2.0 * gia_tri) + (2.0 * $int.to_float(k));
  return new Khop(
    m,
    theta,
    gia_tri,
    k,
    n,
    aic,
    aic + (divideFloat(
      (2.0 * $int.to_float(k * (k + 1))),
      $int.to_float($int.max((n - k) - 1, 1))
    )),
    sai_so_hessian(f, theta),
  );
}

export function tham_so(k) {
  let ss = (i) => {
    let _pipe = k.sai_so;
    return $result.try$(
      _pipe,
      (s) => {
        let _pipe$1 = $list.drop(s, i);
        return $list.first(_pipe$1);
      },
    );
  };
  let log_ts = (ten, i) => {
    let $ = $list.drop(k.theta, i);
    let v;
    if ($ instanceof $Empty) {
      throw makeError(
        "let_assert",
        FILEPATH,
        "sinh_quyen/phan_ung",
        410,
        "tham_so",
        "Pattern match failed, no pattern matched the value.",
        {
          value: $,
          start: 12641,
          end: 12683,
          pattern_start: 12652,
          pattern_end: 12659
        }
      )
    } else {
      v = $.head;
    }
    return new ThamSo(
      ten,
      exp(v),
      (() => {
        let _pipe = ss(i);
        return $result.map(_pipe, (s) => { return exp(v - (1.96 * s)); });
      })(),
      (() => {
        let _pipe = ss(i);
        return $result.map(_pipe, (s) => { return exp(v + (1.96 * s)); });
      })(),
    );
  };
  let thang_ts = (ten, i) => {
    let $ = $list.drop(k.theta, i);
    let v;
    if ($ instanceof $Empty) {
      throw makeError(
        "let_assert",
        FILEPATH,
        "sinh_quyen/phan_ung",
        419,
        "tham_so",
        "Pattern match failed, no pattern matched the value.",
        {
          value: $,
          start: 12881,
          end: 12923,
          pattern_start: 12892,
          pattern_end: 12899
        }
      )
    } else {
      v = $.head;
    }
    return new ThamSo(
      ten,
      v,
      (() => {
        let _pipe = ss(i);
        return $result.map(_pipe, (s) => { return v - (1.96 * s); });
      })(),
      (() => {
        let _pipe = ss(i);
        return $result.map(_pipe, (s) => { return v + (1.96 * s); });
      })(),
    );
  };
  let $ = k.mo_hinh;
  if ($ instanceof LoaiI) {
    return toList([log_ts("a", 0)]);
  } else if ($ instanceof LoaiII) {
    return toList([log_ts("a", 0), log_ts("h", 1)]);
  } else if ($ instanceof LoaiIII) {
    return toList([log_ts("b", 0), log_ts("h", 1)]);
  } else {
    return toList([log_ts("b", 0), thang_ts("q", 1), log_ts("h", 2)]);
  }
}

/**
 * Thời gian xử lý h (nếu mô hình có).
 */
export function thoi_gian_xu_ly(k) {
  let $ = k.mo_hinh;
  let $1 = k.theta;
  if ($1 instanceof $Empty) {
    return new Error(undefined);
  } else {
    let $2 = $1.tail;
    if ($2 instanceof $Empty) {
      return new Error(undefined);
    } else {
      let $3 = $2.tail;
      if ($3 instanceof $Empty) {
        if ($ instanceof LoaiII) {
          let lh = $2.head;
          return new Ok(exp(lh));
        } else if ($ instanceof LoaiIII) {
          let lh = $2.head;
          return new Ok(exp(lh));
        } else {
          return new Error(undefined);
        }
      } else {
        let $4 = $3.tail;
        if ($4 instanceof $Empty && $ instanceof LuyThua) {
          let lh = $3.head;
          return new Ok(exp(lh));
        } else {
          return new Error(undefined);
        }
      }
    }
  }
}

/**
 * Khớp cả bốn mô hình, xếp theo AICc tăng dần, kèm ΔAICc và trọng số
 * Akaike wᵢ = e^(−Δᵢ/2) / Σ e^(−Δⱼ/2).
 */
export function so_sanh(du_lieu, t) {
  let _block;
  let _pipe = cac_mo_hinh();
  let _pipe$1 = $song_song.anh_xa(_pipe, (m) => { return khop(m, du_lieu, t); });
  _block = $list.sort(
    _pipe$1,
    (a, b) => { return $float.compare(a.aicc, b.aicc); },
  );
  let ds = _block;
  let tot;
  if (ds instanceof $Empty) {
    throw makeError(
      "let_assert",
      FILEPATH,
      "sinh_quyen/phan_ung",
      456,
      "so_sanh",
      "Pattern match failed, no pattern matched the value.",
      {
        value: ds,
        start: 14149,
        end: 14174,
        pattern_start: 14160,
        pattern_end: 14169
      }
    )
  } else {
    tot = ds.head;
  }
  let tong = $list.fold(
    ds,
    0.0,
    (s, k) => { return s + exp(0.0 - ((k.aicc - tot.aicc) / 2.0)); },
  );
  return $list.map(
    ds,
    (k) => {
      let d = k.aicc - tot.aicc;
      return new XepHang(k, d, divideFloat(exp(0.0 - (d / 2.0)), tong));
    },
  );
}

function mu_nguyen(x, k) {
  return $int.range(0, k, 1.0, (s, _) => { return s * x; });
}

function irls(du_lieu, hang, beta, lan) {
  let p = $list.length(beta);
  let $ = $list.fold(
    du_lieu,
    [$list.repeat($list.repeat(0.0, p), p), $list.repeat(0.0, p)],
    (acc, d) => {
      let a;
      let b;
      a = acc[0];
      b = acc[1];
      let n;
      let y;
      n = d[0];
      y = d[1];
      let x = hang(n);
      let eta = $mt.tich_vo_huong(x, beta);
      let mu$1 = divideFloat(1.0, (1.0 + exp(0.0 - eta)));
      let w = ($int.to_float(n) * mu$1) * (1.0 - mu$1);
      let g = $int.to_float(y) - ($int.to_float(n) * mu$1);
      return [
        $list.map2(
          a,
          x,
          (hang_a, xi) => {
            return $list.map2(
              hang_a,
              x,
              (v, xj) => { return v + ((w * xi) * xj); },
            );
          },
        ),
        $list.map2(b, x, (v, xi) => { return v + (g * xi); }),
      ];
    },
  );
  let xtwx;
  let xtz;
  xtwx = $[0];
  xtz = $[1];
  return $result.try$(
    $mt.giai(xtwx, xtz),
    (buoc) => {
      let moi = $list.map2(beta, buoc, (a, b) => { return a + b; });
      let doi = $list.fold(
        buoc,
        0.0,
        (m, v) => { return $float.max(m, $float.absolute_value(v)); },
      );
      let $1 = (doi < 1e-10) || (lan >= 50);
      if ($1) {
        return $result.map(
          (() => {
            let _pipe = $mt.day(0, p);
            return $list.try_map(
              _pipe,
              (i) => {
                let ei = $list.map(
                  $mt.day(0, p),
                  (k) => {
                    let $2 = k === i;
                    if ($2) {
                      return 1.0;
                    } else {
                      return 0.0;
                    }
                  },
                );
                return $result.map(
                  $mt.giai(xtwx, ei),
                  (cot) => {
                    let _pipe$1 = $mt.phan_tu(toList([cot]), 0, i);
                    let _pipe$2 = $float.max(_pipe$1, 0.0);
                    let _pipe$3 = $float.square_root(_pipe$2);
                    return $result.unwrap(_pipe$3, 0.0);
                  },
                );
              },
            );
          })(),
          (ss) => { return [moi, ss]; },
        );
      } else {
        return irls(du_lieu, hang, moi, lan + 1);
      }
    },
  );
}

/**
 * Hồi quy logistic nhị thức bằng IRLS (Newton). x đã chia cho N₀ lớn nhất
 * để ma trận không suy biến; dấu hệ số không đổi.
 */
export function hoi_quy_logistic(du_lieu, bac) {
  let _block;
  let _pipe = $list.fold(du_lieu, 1, (m, d) => { return $int.max(m, d[0]); });
  _block = $int.to_float(_pipe);
  let n_lon = _block;
  let hang = (n) => {
    let x = divideFloat($int.to_float(n), n_lon);
    let _pipe$1 = $int.range(
      0,
      bac + 1,
      toList([]),
      (acc, k) => { return listPrepend(mu_nguyen(x, k), acc); },
    );
    return $list.reverse(_pipe$1);
  };
  return irls(du_lieu, hang, $list.repeat(0.0, bac + 1), 0);
}

export function juliano(du_lieu) {
  return $result.try$(
    hoi_quy_logistic(du_lieu, 3),
    (_use0) => {
      let b3;
      let s3;
      b3 = _use0[0];
      s3 = _use0[1];
      return $result.map(
        hoi_quy_logistic(du_lieu, 1),
        (_use0) => {
          let b1;
          let s1;
          b1 = _use0[0];
          s1 = _use0[1];
          let d1;
          if (b1 instanceof $Empty) {
            throw makeError(
              "let_assert",
              FILEPATH,
              "sinh_quyen/phan_ung",
              561,
              "juliano",
              "Pattern match failed, no pattern matched the value.",
              {
                value: b1,
                start: 17442,
                end: 17465,
                pattern_start: 17453,
                pattern_end: 17460
              }
            )
          } else {
            let $ = b1.tail;
            if ($ instanceof $Empty) {
              throw makeError(
                "let_assert",
                FILEPATH,
                "sinh_quyen/phan_ung",
                561,
                "juliano",
                "Pattern match failed, no pattern matched the value.",
                {
                  value: b1,
                  start: 17442,
                  end: 17465,
                  pattern_start: 17453,
                  pattern_end: 17460
                }
              )
            } else {
              let $1 = $.tail;
              if ($1 instanceof $Empty) {
                d1 = $.head;
              } else {
                throw makeError(
                  "let_assert",
                  FILEPATH,
                  "sinh_quyen/phan_ung",
                  561,
                  "juliano",
                  "Pattern match failed, no pattern matched the value.",
                  {
                    value: b1,
                    start: 17442,
                    end: 17465,
                    pattern_start: 17453,
                    pattern_end: 17460
                  }
                )
              }
            }
          }
          let e1;
          if (s1 instanceof $Empty) {
            throw makeError(
              "let_assert",
              FILEPATH,
              "sinh_quyen/phan_ung",
              562,
              "juliano",
              "Pattern match failed, no pattern matched the value.",
              {
                value: s1,
                start: 17468,
                end: 17491,
                pattern_start: 17479,
                pattern_end: 17486
              }
            )
          } else {
            let $2 = s1.tail;
            if ($2 instanceof $Empty) {
              throw makeError(
                "let_assert",
                FILEPATH,
                "sinh_quyen/phan_ung",
                562,
                "juliano",
                "Pattern match failed, no pattern matched the value.",
                {
                  value: s1,
                  start: 17468,
                  end: 17491,
                  pattern_start: 17479,
                  pattern_end: 17486
                }
              )
            } else {
              let $3 = $2.tail;
              if ($3 instanceof $Empty) {
                e1 = $2.head;
              } else {
                throw makeError(
                  "let_assert",
                  FILEPATH,
                  "sinh_quyen/phan_ung",
                  562,
                  "juliano",
                  "Pattern match failed, no pattern matched the value.",
                  {
                    value: s1,
                    start: 17468,
                    end: 17491,
                    pattern_start: 17479,
                    pattern_end: 17486
                  }
                )
              }
            }
          }
          return new Juliano(b3, s3, d1, e1);
        },
      );
    },
  );
}

/**
 * Trung bình số bị ăn theo từng N₀ (để vẽ).
 */
export function trung_binh_theo_mat_do(du_lieu) {
  let _pipe = du_lieu;
  let _pipe$1 = $list.map(_pipe, (d) => { return d[0]; });
  let _pipe$2 = $list.unique(_pipe$1);
  let _pipe$3 = $list.sort(_pipe$2, $int.compare);
  return $list.map(
    _pipe$3,
    (n) => {
      let ys = $list.filter_map(
        du_lieu,
        (d) => {
          let $ = d[0] === n;
          if ($) {
            return new Ok($int.to_float(d[1]));
          } else {
            return new Error(undefined);
          }
        },
      );
      return [
        n,
        divideFloat($float.sum(ys), $int.to_float($list.length(ys))),
        $list.length(ys),
      ];
    },
  );
}
