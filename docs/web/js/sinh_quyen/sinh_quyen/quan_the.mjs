import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import * as $option from "../../gleam_stdlib/gleam/option.mjs";
import { None, Some } from "../../gleam_stdlib/gleam/option.mjs";
import * as $result from "../../gleam_stdlib/gleam/result.mjs";
import {
  Ok,
  Error,
  toList,
  Empty as $Empty,
  prepend as listPrepend,
  CustomType as $CustomType,
  makeError,
  remainderInt,
  divideFloat,
  divideInt,
} from "../gleam.mjs";

const FILEPATH = "src/sinh_quyen/quan_the.gleam";

export class ThamSo extends $CustomType {
  constructor(alpha, beta, delta, gamma, k, khai_thac, h, x_n, c, ty_le) {
    super();
    this.alpha = alpha;
    this.beta = beta;
    this.delta = delta;
    this.gamma = gamma;
    this.k = k;
    this.khai_thac = khai_thac;
    this.h = h;
    this.x_n = x_n;
    this.c = c;
    this.ty_le = ty_le;
  }
}
export const ThamSo$ThamSo = (alpha, beta, delta, gamma, k, khai_thac, h, x_n, c, ty_le) =>
  new ThamSo(alpha, beta, delta, gamma, k, khai_thac, h, x_n, c, ty_le);
export const ThamSo$isThamSo = (value) => value instanceof ThamSo;
export const ThamSo$ThamSo$alpha = (value) => value.alpha;
export const ThamSo$ThamSo$0 = (value) => value.alpha;
export const ThamSo$ThamSo$beta = (value) => value.beta;
export const ThamSo$ThamSo$1 = (value) => value.beta;
export const ThamSo$ThamSo$delta = (value) => value.delta;
export const ThamSo$ThamSo$2 = (value) => value.delta;
export const ThamSo$ThamSo$gamma = (value) => value.gamma;
export const ThamSo$ThamSo$3 = (value) => value.gamma;
export const ThamSo$ThamSo$k = (value) => value.k;
export const ThamSo$ThamSo$4 = (value) => value.k;
export const ThamSo$ThamSo$khai_thac = (value) => value.khai_thac;
export const ThamSo$ThamSo$5 = (value) => value.khai_thac;
export const ThamSo$ThamSo$h = (value) => value.h;
export const ThamSo$ThamSo$6 = (value) => value.h;
export const ThamSo$ThamSo$x_n = (value) => value.x_n;
export const ThamSo$ThamSo$7 = (value) => value.x_n;
export const ThamSo$ThamSo$c = (value) => value.c;
export const ThamSo$ThamSo$8 = (value) => value.c;
export const ThamSo$ThamSo$ty_le = (value) => value.ty_le;
export const ThamSo$ThamSo$9 = (value) => value.ty_le;

export class LoaiI extends $CustomType {}
export const LoaiPhanUng$LoaiI = () => new LoaiI();
export const LoaiPhanUng$isLoaiI = (value) => value instanceof LoaiI;

export class LoaiII extends $CustomType {}
export const LoaiPhanUng$LoaiII = () => new LoaiII();
export const LoaiPhanUng$isLoaiII = (value) => value instanceof LoaiII;

export class LoaiIII extends $CustomType {}
export const LoaiPhanUng$LoaiIII = () => new LoaiIII();
export const LoaiPhanUng$isLoaiIII = (value) => value instanceof LoaiIII;

export class Diem extends $CustomType {
  constructor(t, x, y) {
    super();
    this.t = t;
    this.x = x;
    this.y = y;
  }
}
export const Diem$Diem = (t, x, y) => new Diem(t, x, y);
export const Diem$isDiem = (value) => value instanceof Diem;
export const Diem$Diem$t = (value) => value.t;
export const Diem$Diem$0 = (value) => value.t;
export const Diem$Diem$x = (value) => value.x;
export const Diem$Diem$1 = (value) => value.x;
export const Diem$Diem$y = (value) => value.y;
export const Diem$Diem$2 = (value) => value.y;

export class KetQua extends $CustomType {
  constructor(diem, moi_mat, san_mat) {
    super();
    this.diem = diem;
    this.moi_mat = moi_mat;
    this.san_mat = san_mat;
  }
}
export const KetQua$KetQua = (diem, moi_mat, san_mat) =>
  new KetQua(diem, moi_mat, san_mat);
export const KetQua$isKetQua = (value) => value instanceof KetQua;
export const KetQua$KetQua$diem = (value) => value.diem;
export const KetQua$KetQua$0 = (value) => value.diem;
export const KetQua$KetQua$moi_mat = (value) => value.moi_mat;
export const KetQua$KetQua$1 = (value) => value.moi_mat;
export const KetQua$KetQua$san_mat = (value) => value.san_mat;
export const KetQua$KetQua$2 = (value) => value.san_mat;

export class TrungTinh extends $CustomType {}
export const OnDinh$TrungTinh = () => new TrungTinh();
export const OnDinh$isTrungTinh = (value) => value instanceof TrungTinh;

export class HoiTu extends $CustomType {}
export const OnDinh$HoiTu = () => new HoiTu();
export const OnDinh$isHoiTu = (value) => value instanceof HoiTu;

export class KhongOnDinh extends $CustomType {}
export const OnDinh$KhongOnDinh = () => new KhongOnDinh();
export const OnDinh$isKhongOnDinh = (value) => value instanceof KhongOnDinh;

export class KhongCanBang extends $CustomType {}
export const OnDinh$KhongCanBang = () => new KhongCanBang();
export const OnDinh$isKhongCanBang = (value) => value instanceof KhongCanBang;

export class ThongKe extends $CustomType {
  constructor(nho_nhat, lon_nhat, trung_binh, cuoi) {
    super();
    this.nho_nhat = nho_nhat;
    this.lon_nhat = lon_nhat;
    this.trung_binh = trung_binh;
    this.cuoi = cuoi;
  }
}
export const ThongKe$ThongKe = (nho_nhat, lon_nhat, trung_binh, cuoi) =>
  new ThongKe(nho_nhat, lon_nhat, trung_binh, cuoi);
export const ThongKe$isThongKe = (value) => value instanceof ThongKe;
export const ThongKe$ThongKe$nho_nhat = (value) => value.nho_nhat;
export const ThongKe$ThongKe$0 = (value) => value.nho_nhat;
export const ThongKe$ThongKe$lon_nhat = (value) => value.lon_nhat;
export const ThongKe$ThongKe$1 = (value) => value.lon_nhat;
export const ThongKe$ThongKe$trung_binh = (value) => value.trung_binh;
export const ThongKe$ThongKe$2 = (value) => value.trung_binh;
export const ThongKe$ThongKe$cuoi = (value) => value.cuoi;
export const ThongKe$ThongKe$3 = (value) => value.cuoi;

/**
 * Dưới ngưỡng này coi như quần thể đã biến mất. Mô hình liên tục cho phép
 * "0,001 con hổ", còn thực tế thì không.
 */
export const nguong_tuyet_chung = 1.0;

const k_rat_lon = 1.0e6;

export function loai_phan_ung(p) {
  let $ = p.x_n > 0.0;
  let $1 = p.h > 0.0;
  if ($) {
    return new LoaiIII();
  } else if ($1) {
    return new LoaiII();
  } else {
    return new LoaiI();
  }
}

/**
 * Hiệu quả tìm kiếm s(x) = x / (x + xₙ). Bằng 1 khi xₙ = 0.
 */
export function hieu_qua_tim(p, x) {
  let $ = p.x_n > 0.0;
  if ($) {
    return divideFloat(x, (x + p.x_n));
  } else {
    return 1.0;
  }
}

/**
 * f(x, y) = s·x / (1 + β·h·s·x + c·y): Beddington–DeAngelis.
 * Với Arditi–Ginzburg, số hạng 1 biến mất: f = s·x / (β·h·s·x + c·y).
 */
export function phan_ung_bd(p, x, y) {
  let u = hieu_qua_tim(p, x) * x;
  let _block;
  let $ = p.ty_le;
  if ($) {
    _block = 0.0;
  } else {
    _block = 1.0;
  }
  let mot = _block;
  return divideFloat(u, ((mot + ((p.beta * p.h) * u)) + (p.c * y)));
}

/**
 * f(x) = s·x / (1 + β·h·s·x), khi chưa tính cản trở giữa kẻ săn (y = 0).
 * Với h = 0, xₙ = 0 thì f(x) = x.
 */
export function phan_ung(p, x) {
  return phan_ung_bd(p, x, 0.0);
}

/**
 * Độ đàn hồi η = x·f′(x)/f(x): tăng 1% mồi thì lượng ăn tăng η%.
 * Loại I: η = 1. Loại II: η < 1 (bão hòa). Loại III: η > 1 khi mồi hiếm.
 * η > 1 nghĩa là kẻ săn ăn TỈ LỆ nhiều hơn khi mồi đông, tỉ lệ ít hơn
 * khi mồi hiếm: đây là cơ chế ổn định của loại III.
 */
export function do_dan_hoi(p, x) {
  let u = hieu_qua_tim(p, x) * x;
  return divideFloat(
    (divideFloat((x + (2.0 * p.x_n)), (x + p.x_n))),
    (1.0 + ((p.beta * p.h) * u))
  );
}

/**
 * Số con mồi MỘT kẻ săn ăn được trong một đơn vị thời gian: β·f(x).
 * Với Holling loại II, đại lượng này luôn nhỏ hơn 1/h.
 */
export function luong_an(p, x) {
  return p.beta * phan_ung(p, x);
}

/**
 * Lượng ăn của một kẻ săn khi có y kẻ săn cùng tranh mồi.
 */
export function luong_an_bd(p, x, y) {
  return p.beta * phan_ung_bd(p, x, y);
}

function dao_ham(p, x, y) {
  let _block;
  let $ = p.k;
  if ($ instanceof Some) {
    let k = $[0];
    _block = 1.0 - (divideFloat(x, k));
  } else {
    _block = 1.0;
  }
  let logistic = _block;
  let f = phan_ung_bd(p, x, y);
  let dx = (((p.alpha * x) * logistic) - ((p.beta * f) * y)) - (p.khai_thac * x);
  let dy = (((p.delta * f) * y) - (p.gamma * y)) - (p.khai_thac * y);
  return [dx, dy];
}

/**
 * Một bước RK4.
 */
export function buoc_rk4(p, x, y, h) {
  let $ = dao_ham(p, x, y);
  let k1x;
  let k1y;
  k1x = $[0];
  k1y = $[1];
  let $1 = dao_ham(p, x + ((h / 2.0) * k1x), y + ((h / 2.0) * k1y));
  let k2x;
  let k2y;
  k2x = $1[0];
  k2y = $1[1];
  let $2 = dao_ham(p, x + ((h / 2.0) * k2x), y + ((h / 2.0) * k2y));
  let k3x;
  let k3y;
  k3x = $2[0];
  k3y = $2[1];
  let $3 = dao_ham(p, x + (h * k3x), y + (h * k3y));
  let k4x;
  let k4y;
  k4x = $3[0];
  k4y = $3[1];
  return [
    x + ((h / 6.0) * (((k1x + (2.0 * k2x)) + (2.0 * k3x)) + k4x)),
    y + ((h / 6.0) * (((k1y + (2.0 * k2y)) + (2.0 * k3y)) + k4y)),
  ];
}

function tang_truong_rieng(p, x) {
  return (() => {
    let $ = p.k;
    if ($ instanceof Some) {
      let k = $[0];
      return p.alpha * (1.0 - (divideFloat(x, k)));
    } else {
      return p.alpha;
    }
  })() - p.khai_thac;
}

function tim_can_tren(loop$g, loop$x, loop$lan) {
  while (true) {
    let g = loop$g;
    let x = loop$x;
    let lan = loop$lan;
    let $ = g(x) > 0.0;
    let $1 = lan > 60;
    if ($) {
      return new Ok(x);
    } else if ($1) {
      return new Error(undefined);
    } else {
      loop$g = g;
      loop$x = x * 2.0;
      loop$lan = lan + 1;
    }
  }
}

/**
 * Chia đôi trên [lo, hi] với g(lo) < 0 < g(hi).
 * 
 * @ignore
 */
function chia_doi(loop$g, loop$lo, loop$hi, loop$lan) {
  while (true) {
    let g = loop$g;
    let lo = loop$lo;
    let hi = loop$hi;
    let lan = loop$lan;
    let giua = (lo + hi) / 2.0;
    let $ = (lan >= 200) || ((hi - lo) <= (1e-13 * $float.max(hi, 1.0)));
    if ($) {
      return giua;
    } else {
      let $1 = g(giua) > 0.0;
      if ($1) {
        loop$g = g;
        loop$lo = lo;
        loop$hi = giua;
        loop$lan = lan + 1;
      } else {
        loop$g = g;
        loop$lo = giua;
        loop$hi = hi;
        loop$lan = lan + 1;
      }
    }
  }
}

/**
 * Arditi–Ginzburg. Từ dy/dt = 0: u(x)·(1 − c₀b) = c₀·c·y. Từ dx/dt = 0:
 * y = r(x)·x/(β·c₀). Thế vào:
 *     s(x)·(1 − c₀b)·β/c = r(x) = α(1 − x/K) − e.
 * Vế trái tăng, vế phải giảm, nên có nhiều nhất một nghiệm. Với xₙ = 0
 * giải được trực tiếp: x* = K·(1 − e/α − β(1 − c₀b)/(c·α)).
 * x* và y* đều TỈ LỆ THUẬN với K. Không có K thì không có cân bằng hữu hạn.
 * 
 * @ignore
 */
function can_bang_ag(p) {
  let m = p.gamma + p.khai_thac;
  let c0 = divideFloat(m, p.delta);
  let a = 1.0 - ((c0 * p.beta) * p.h);
  let ve_trai = (x) => {
    return divideFloat(((hieu_qua_tim(p, x) * a) * p.beta), p.c);
  };
  let $ = p.k;
  let $1 = ((a > 0.0) && (p.c > 0.0)) && (p.alpha > p.khai_thac);
  if ($ instanceof Some && $1) {
    let k = $[0];
    let hi = k * (1.0 - (divideFloat(p.khai_thac, p.alpha)));
    let g = (x) => { return ve_trai(x) - tang_truong_rieng(p, x); };
    let _block;
    let $2 = p.x_n > 0.0;
    if ($2) {
      let $3 = g(hi) > 0.0;
      if ($3) {
        _block = chia_doi(g, 0.0, hi, 0);
      } else {
        _block = -1.0;
      }
    } else {
      _block = k * ((1.0 - (divideFloat(p.khai_thac, p.alpha))) - (divideFloat(
        (a * p.beta),
        (p.c * p.alpha)
      )));
    }
    let x = _block;
    let y = divideFloat((tang_truong_rieng(p, x) * x), (p.beta * c0));
    let $3 = (x > 0.0) && (y > 0.0);
    if ($3) {
      return new Ok([x, y]);
    } else {
      return new Error(undefined);
    }
  } else {
    return new Error(undefined);
  }
}

/**
 * Đặt c₀ = m/δ, b = βh, r(x) = α(1 − x/K) − e. Từ dy/dt = 0:
 *     u(x)·(1 − c₀b) = c₀·(1 + c·y),
 * từ dx/dt = 0: y = r(x)·x / (β·c₀). Thế vào được một phương trình một ẩn
 *     g(x) = u(x)·(1 − c₀b) − c₀ − (c/β)·r(x)·x = 0.
 * g lồi và g(0) = −c₀ < 0, nên có nhiều nhất một nghiệm dương.
 * 
 * @ignore
 */
function can_bang_bd(p) {
  let m = p.gamma + p.khai_thac;
  let c0 = divideFloat(m, p.delta);
  let a = 1.0 - ((c0 * p.beta) * p.h);
  let g = (x) => {
    return (((hieu_qua_tim(p, x) * x) * a) - c0) - (((divideFloat(p.c, p.beta)) * tang_truong_rieng(
      p,
      x,
    )) * x);
  };
  let _block;
  let $ = p.k;
  if ($ instanceof Some) {
    let k = $[0];
    _block = new Ok(k * (1.0 - (divideFloat(p.khai_thac, p.alpha))));
  } else {
    _block = tim_can_tren(g, 1.0, 0);
  }
  let tren = _block;
  let $1 = a > 0.0;
  let $2 = p.alpha > p.khai_thac;
  if ($1 && $2 && tren instanceof Ok) {
    let hi = tren[0];
    let $3 = g(hi) > 0.0;
    if ($3) {
      let x = chia_doi(g, 0.0, hi, 0);
      let y = divideFloat((tang_truong_rieng(p, x) * x), (p.beta * c0));
      let $4 = y > 0.0;
      if ($4) {
        return new Ok([x, y]);
      } else {
        return new Error(undefined);
      }
    } else {
      return new Error(undefined);
    }
  } else {
    return new Error(undefined);
  }
}

function can_bang_mot(p) {
  let m = p.gamma + p.khai_thac;
  let mau = p.delta - ((m * p.beta) * p.h);
  let $ = mau > 0.0;
  if ($) {
    let u = divideFloat(m, mau);
    let _block;
    let $1 = p.x_n > 0.0;
    if ($1) {
      let $2 = $float.square_root((u * u) + ((4.0 * u) * p.x_n));
      let can;
      if ($2 instanceof Ok) {
        can = $2[0];
      } else {
        throw makeError(
          "let_assert",
          FILEPATH,
          "sinh_quyen/quan_the",
          354,
          "can_bang_mot",
          "Pattern match failed, no pattern matched the value.",
          {
            value: $2,
            start: 12695,
            end: 12762,
            pattern_start: 12706,
            pattern_end: 12713
          }
        )
      }
      _block = (u + can) / 2.0;
    } else {
      _block = u;
    }
    let x = _block;
    let _block$1;
    let $2 = p.k;
    if ($2 instanceof Some) {
      let k = $2[0];
      _block$1 = p.alpha * (1.0 - (divideFloat(x, k)));
    } else {
      _block$1 = p.alpha;
    }
    let tang_truong = _block$1;
    let y = divideFloat(
      (((tang_truong - p.khai_thac) * x) * p.delta),
      (p.beta * m)
    );
    let $3 = y > 0.0;
    if ($3) {
      return new Ok([x, y]);
    } else {
      return new Error(undefined);
    }
  } else {
    return new Error(undefined);
  }
}

/**
 * Điểm cân bằng (x*, y*) nơi cả hai quần thể đứng yên.
 * Trả `Error` nếu kẻ săn không thể tồn tại lâu dài.
 *
 * Kẻ săn đứng yên khi δ·f(x*) = γ + e = m. Đặt u = s(x)·x, giải được
 * u* = m / (δ − m·β·h). Nếu δ ≤ m·β·h thì dù mồi nhiều tới đâu, kẻ săn
 * (đã "no") cũng không bù được tỷ lệ chết, nên không có cân bằng.
 * Với loại III, x²/(x + xₙ) = u*, nên x* = (u* + √(u*² + 4u*·xₙ)) / 2.
 *
 * Với Beddington–DeAngelis (c > 0), x* phụ thuộc cả y*, nên giải bằng
 * chia đôi (xem `can_bang_bd`).
 */
export function can_bang(p) {
  let $ = p.ty_le;
  let $1 = p.c > 0.0;
  if ($) {
    return can_bang_ag(p);
  } else if ($1) {
    return can_bang_bd(p);
  } else {
    return can_bang_mot(p);
  }
}

/**
 * Phần tử J₁₁ = ∂(dx/dt)/∂x của ma trận Jacobi tại điểm cân bằng.
 *
 * Đường đẳng tăng của kẻ săn thẳng đứng (x = x*), nên định thức Jacobi
 * luôn dương và ổn định chỉ phụ thuộc dấu của J₁₁ (cũng là vết):
 * J₁₁ < 0 thì hội tụ, J₁₁ > 0 thì mất ổn định (rẽ nhánh Hopf khi đổi dấu).
 * Rút gọn với η là độ đàn hồi tại x*:
 *     J₁₁ = A − B/K,  A = (α − e)(1 − η),  B = α·x*·(2 − η)
 * 
 * @ignore
 */
function j11_he_so(p) {
  return $result.map(
    can_bang(
      new ThamSo(
        p.alpha,
        p.beta,
        p.delta,
        p.gamma,
        new None(),
        p.khai_thac,
        p.h,
        p.x_n,
        p.c,
        p.ty_le,
      ),
    ),
    (_use0) => {
      let x;
      x = _use0[0];
      let eta = do_dan_hoi(p, x);
      return [
        (p.alpha - p.khai_thac) * (1.0 - eta),
        (p.alpha * x) * (2.0 - eta),
      ];
    },
  );
}

export function j11(p) {
  return $result.try$(
    can_bang(p),
    (_) => {
      return $result.map(
        j11_he_so(p),
        (_use0) => {
          let a;
          let b;
          a = _use0[0];
          b = _use0[1];
          let $ = p.k;
          if ($ instanceof Some) {
            let k = $[0];
            return a - (divideFloat(b, k));
          } else {
            return a;
          }
        },
      );
    },
  );
}

/**
 * Đỉnh "bướu" của đường đẳng tăng con mồi trong mô hình loại II:
 *     x_bướu = K·(α − e)/(2α) − 1/(2βh).
 * Cân bằng ổn định khi x* nằm BÊN PHẢI đỉnh bướu.
 */
export function dinh_buou(p) {
  let $ = p.k;
  let $1 = loai_phan_ung(p);
  let $2 = p.c === 0.0;
  if ($ instanceof Some && $2 && $1 instanceof LoaiII) {
    let k = $[0];
    return new Ok(
      (divideFloat((k * (p.alpha - p.khai_thac)), (2.0 * p.alpha))) - (divideFloat(
        1.0,
        ((2.0 * p.beta) * p.h)
      )),
    );
  } else {
    return new Error(undefined);
  }
}

/**
 * Ma trận Jacobi tại điểm cân bằng, tính bằng sai phân trung tâm:
 * #(vết, định thức). Ổn định khi vết < 0 và định thức > 0.
 */
export function jacobi(p) {
  return $result.map(
    can_bang(p),
    (_use0) => {
      let x;
      let y;
      x = _use0[0];
      y = _use0[1];
      let dx = 1e-6 * $float.max(x, 1.0);
      let dy = 1e-6 * $float.max(y, 1.0);
      let $ = dao_ham(p, x + dx, y);
      let fx1;
      let gx1;
      fx1 = $[0];
      gx1 = $[1];
      let $1 = dao_ham(p, x - dx, y);
      let fx0;
      let gx0;
      fx0 = $1[0];
      gx0 = $1[1];
      let $2 = dao_ham(p, x, y + dy);
      let fy1;
      let gy1;
      fy1 = $2[0];
      gy1 = $2[1];
      let $3 = dao_ham(p, x, y - dy);
      let fy0;
      let gy0;
      fy0 = $3[0];
      gy0 = $3[1];
      let a = divideFloat((fx1 - fx0), (2.0 * dx));
      let b = divideFloat((fy1 - fy0), (2.0 * dy));
      let c = divideFloat((gx1 - gx0), (2.0 * dx));
      let d = divideFloat((gy1 - gy0), (2.0 * dy));
      return [a + d, (a * d) - (b * c)];
    },
  );
}

/**
 * Khi kẻ săn không cản trở nhau (c = 0), đường đẳng tăng của kẻ săn
 * thẳng đứng nên chỉ cần xét dấu J₁₁.
 * 
 * @ignore
 */
function on_dinh_mot(p) {
  let $ = j11(p);
  let $1 = loai_phan_ung(p);
  let $2 = p.k;
  if ($ instanceof Ok) {
    if ($2 instanceof None && $1 instanceof LoaiI) {
      return new TrungTinh();
    } else {
      let j = $[0];
      let $3 = j < 0.0;
      if ($3) {
        return new HoiTu();
      } else {
        return new KhongOnDinh();
      }
    }
  } else {
    return new KhongCanBang();
  }
}

export function on_dinh(p) {
  let $ = p.c > 0.0;
  if ($) {
    let $1 = jacobi(p);
    if ($1 instanceof Ok) {
      let vet = $1[0][0];
      let dinh_thuc = $1[0][1];
      let sai_so = 1e-7 * $float.max(
        1.0,
        $result.unwrap(
          $float.square_root($float.absolute_value(dinh_thuc)),
          1.0,
        ),
      );
      let $2 = dinh_thuc > 0.0;
      let $3 = $float.absolute_value(vet) < sai_so;
      if ($2) {
        if ($3) {
          return new TrungTinh();
        } else if (vet < 0.0) {
          return new HoiTu();
        } else {
          return new KhongOnDinh();
        }
      } else {
        return new KhongOnDinh();
      }
    } else {
      return new KhongCanBang();
    }
  } else {
    return on_dinh_mot(p);
  }
}

function tim_vung_on_dinh(loop$trang_thai, loop$k) {
  while (true) {
    let trang_thai = loop$trang_thai;
    let k = loop$k;
    let $ = trang_thai(k);
    let $1 = k < 0.001;
    if ($ instanceof HoiTu) {
      return new Ok(k);
    } else if ($ instanceof KhongCanBang) {
      return new Error(undefined);
    } else if ($1) {
      return new Error(undefined);
    } else {
      loop$trang_thai = trang_thai;
      loop$k = k / 2.0;
    }
  }
}

/**
 * lo ổn định, hi không ổn định.
 * 
 * @ignore
 */
function chia_doi_k(loop$trang_thai, loop$lo, loop$hi, loop$lan) {
  while (true) {
    let trang_thai = loop$trang_thai;
    let lo = loop$lo;
    let hi = loop$hi;
    let lan = loop$lan;
    let giua = (lo + hi) / 2.0;
    let $ = lan >= 60;
    if ($) {
      return giua;
    } else {
      let $1 = trang_thai(giua);
      if ($1 instanceof HoiTu) {
        loop$trang_thai = trang_thai;
        loop$lo = giua;
        loop$hi = hi;
        loop$lan = lan + 1;
      } else {
        loop$trang_thai = trang_thai;
        loop$lo = lo;
        loop$hi = giua;
        loop$lan = lan + 1;
      }
    }
  }
}

function k_toi_han_mot(p) {
  return $result.try$(
    j11_he_so(p),
    (_use0) => {
      let a;
      let b;
      a = _use0[0];
      b = _use0[1];
      let $ = (a > 0.0) && (b > 0.0);
      if ($) {
        return new Ok(divideFloat(b, a));
      } else {
        return new Error(undefined);
      }
    },
  );
}

/**
 * Chu kỳ lý thuyết khi dao động nhỏ quanh điểm cân bằng (mô hình cổ điển,
 * không khai thác): T = 2π / √(α·γ).
 */
export function chu_ky_ly_thuyet(p) {
  let $ = $float.square_root(p.alpha * p.gamma);
  let can;
  if ($ instanceof Ok) {
    can = $[0];
  } else {
    throw makeError(
      "let_assert",
      FILEPATH,
      "sinh_quyen/quan_the",
      559,
      "chu_ky_ly_thuyet",
      "Pattern match failed, no pattern matched the value.",
      {
        value: $,
        start: 19491,
        end: 19549,
        pattern_start: 19502,
        pattern_end: 19509
      }
    )
  }
  return divideFloat((2.0 * 3.141592653589793), can);
}

/**
 * Ước lượng chu kỳ từ dữ liệu: khoảng cách trung bình giữa các đỉnh con mồi.
 */
export function chu_ky_do_duoc(diem) {
  let _block;
  let _pipe = diem;
  let _pipe$1 = $list.window(_pipe, 3);
  _block = $list.filter_map(
    _pipe$1,
    (w) => {
      if (w instanceof $Empty) {
        return new Error(undefined);
      } else {
        let $ = w.tail;
        if ($ instanceof $Empty) {
          return new Error(undefined);
        } else {
          let $1 = $.tail;
          if ($1 instanceof $Empty) {
            return new Error(undefined);
          } else {
            let $2 = $1.tail;
            if ($2 instanceof $Empty) {
              let a = w.head;
              let b = $.head;
              let c = $1.head;
              if (((b.x > a.x) && (b.x >= c.x)) && (b.x > 0.0)) {
                return new Ok(b.t);
              } else {
                return new Error(undefined);
              }
            } else {
              return new Error(undefined);
            }
          }
        }
      }
    },
  );
  let dinh = _block;
  if (dinh instanceof $Empty) {
    return new Error(undefined);
  } else {
    let $ = dinh.tail;
    if ($ instanceof $Empty) {
      return new Error(undefined);
    } else {
      let dau = dinh.head;
      return $result.map(
        $list.last(dinh),
        (cuoi) => {
          return divideFloat(
            (cuoi - dau),
            $int.to_float($list.length(dinh) - 1)
          );
        },
      );
    }
  }
}

/**
 * Đại lượng bảo toàn của mô hình cổ điển (không K, không khai thác):
 *     V = δx − γ·ln x + βy − α·ln y
 * V gần như không đổi trên quỹ đạo, nên dùng để kiểm tra độ chính xác
 * của bộ giải số.
 */
export function dai_luong_bao_toan(p, x, y) {
  let $ = $float.logarithm(x);
  let lnx;
  if ($ instanceof Ok) {
    lnx = $[0];
  } else {
    throw makeError(
      "let_assert",
      FILEPATH,
      "sinh_quyen/quan_the",
      588,
      "dai_luong_bao_toan",
      "Pattern match failed, no pattern matched the value.",
      {
        value: $,
        start: 20472,
        end: 20511,
        pattern_start: 20483,
        pattern_end: 20490
      }
    )
  }
  let $1 = $float.logarithm(y);
  let lny;
  if ($1 instanceof Ok) {
    lny = $1[0];
  } else {
    throw makeError(
      "let_assert",
      FILEPATH,
      "sinh_quyen/quan_the",
      589,
      "dai_luong_bao_toan",
      "Pattern match failed, no pattern matched the value.",
      {
        value: $1,
        start: 20514,
        end: 20553,
        pattern_start: 20525,
        pattern_end: 20532
      }
    )
  }
  return (((p.delta * x) - (p.gamma * lnx)) + (p.beta * y)) - (p.alpha * lny);
}

export function thong_ke(gia_tri) {
  let n = $int.to_float($int.max($list.length(gia_tri), 1));
  return new ThongKe(
    $list.fold(gia_tri, 1e308, $float.min),
    $list.fold(gia_tri, 0.0, $float.max),
    divideFloat($float.sum(gia_tri), n),
    (() => {
      let _pipe = $list.last(gia_tri);
      return $result.unwrap(_pipe, 0.0);
    })(),
  );
}

function cat_nguong(v, da_mat, t) {
  let $ = v < nguong_tuyet_chung;
  if (da_mat instanceof Some) {
    return [0.0, da_mat];
  } else if ($) {
    return [0.0, new Some(t)];
  } else {
    return [v, new None()];
  }
}

function lap(
  loop$p,
  loop$dt,
  loop$so_buoc,
  loop$moi_n,
  loop$i,
  loop$x,
  loop$y,
  loop$acc,
  loop$moi_mat,
  loop$san_mat
) {
  while (true) {
    let p = loop$p;
    let dt = loop$dt;
    let so_buoc = loop$so_buoc;
    let moi_n = loop$moi_n;
    let i = loop$i;
    let x = loop$x;
    let y = loop$y;
    let acc = loop$acc;
    let moi_mat = loop$moi_mat;
    let san_mat = loop$san_mat;
    let $ = i >= so_buoc;
    if ($) {
      return new KetQua($list.reverse(acc), moi_mat, san_mat);
    } else {
      let $1 = buoc_rk4(p, x, y, dt);
      let x2;
      let y2;
      x2 = $1[0];
      y2 = $1[1];
      let i$1 = i + 1;
      let t = $int.to_float(i$1) * dt;
      let $2 = cat_nguong(x2, moi_mat, t);
      let x2$1;
      let moi_mat$1;
      x2$1 = $2[0];
      moi_mat$1 = $2[1];
      let $3 = cat_nguong(y2, san_mat, t);
      let y2$1;
      let san_mat$1;
      y2$1 = $3[0];
      san_mat$1 = $3[1];
      let _block;
      let $4 = (remainderInt(i$1, moi_n)) === 0;
      if ($4) {
        _block = listPrepend(new Diem(t, x2$1, y2$1), acc);
      } else {
        _block = acc;
      }
      let acc$1 = _block;
      loop$p = p;
      loop$dt = dt;
      loop$so_buoc = so_buoc;
      loop$moi_n = moi_n;
      loop$i = i$1;
      loop$x = x2$1;
      loop$y = y2$1;
      loop$acc = acc$1;
      loop$moi_mat = moi_mat$1;
      loop$san_mat = san_mat$1;
    }
  }
}

/**
 * Mô phỏng `nam` năm với bước `dt`, lưu lại `so_mau` điểm cách đều.
 */
export function mo_phong(p, x0, y0, nam, dt, so_mau) {
  let so_buoc = $float.round(divideFloat(nam, dt));
  let moi_n = $int.max(1, divideInt(so_buoc, $int.max(so_mau, 1)));
  return lap(
    p,
    dt,
    so_buoc,
    moi_n,
    0,
    x0,
    y0,
    toList([new Diem(0.0, x0, y0)]),
    new None(),
    new None(),
  );
}

function k_toi_han_bd(p) {
  let trang_thai = (k) => {
    return on_dinh(
      new ThamSo(
        p.alpha,
        p.beta,
        p.delta,
        p.gamma,
        new Some(k),
        p.khai_thac,
        p.h,
        p.x_n,
        p.c,
        p.ty_le,
      ),
    );
  };
  let $ = trang_thai(k_rat_lon);
  if ($ instanceof KhongOnDinh) {
    return $result.map(
      tim_vung_on_dinh(trang_thai, k_rat_lon / 2.0),
      (lo) => { return chia_doi_k(trang_thai, lo, lo * 2.0, 0); },
    );
  } else {
    return new Error(undefined);
  }
}

/**
 * Sức chứa K tới hạn K_c = B/A: vượt quá mức này thì hệ mất ổn định.
 * Đây là "nghịch lý làm giàu" (Rosenzweig, 1971). Chỉ tồn tại khi A > 0,
 * tức η < 1 (phản ứng đang bão hòa tại x*). Với loại III mà η ≥ 1, hệ
 * ổn định với MỌI K: phản ứng chữ S đã xóa nghịch lý làm giàu.
 * Với loại II, K_c = 2α(x* + 1/(2βh))/(α − e).
 *
 * Với Beddington–DeAngelis, K_c tìm bằng chia đôi trên K. Nếu hệ vẫn ổn
 * định ở K rất lớn thì không có K_c: sự cản trở giữa kẻ săn đã xóa nghịch
 * lý làm giàu.
 *
 * Với Arditi–Ginzburg, đổi biến x = K·X, y = K·Y thì K biến mất khỏi
 * phương trình: ổn định KHÔNG phụ thuộc K, nên không có K_c.
 */
export function k_toi_han(p) {
  let $ = p.ty_le;
  let $1 = p.c > 0.0;
  if ($) {
    return new Error(undefined);
  } else if ($1) {
    return k_toi_han_bd(p);
  } else {
    return k_toi_han_mot(p);
  }
}
