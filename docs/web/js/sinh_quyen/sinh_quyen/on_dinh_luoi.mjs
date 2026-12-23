import * as $dict from "../../gleam_stdlib/gleam/dict.mjs";
import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import * as $result from "../../gleam_stdlib/gleam/result.mjs";
import {
  Ok,
  Error,
  toList,
  prepend as listPrepend,
  CustomType as $CustomType,
  divideFloat,
} from "../gleam.mjs";
import * as $ld from "../sinh_quyen/luoi_dong.mjs";
import * as $mt from "../sinh_quyen/ma_tran.mjs";
import { cos, sin } from "../sinh_quyen_ffi.mjs";

export class CanBang extends $CustomType {
  constructor(x, sai_so, so_buoc) {
    super();
    this.x = x;
    this.sai_so = sai_so;
    this.so_buoc = so_buoc;
  }
}
export const CanBang$CanBang = (x, sai_so, so_buoc) =>
  new CanBang(x, sai_so, so_buoc);
export const CanBang$isCanBang = (value) => value instanceof CanBang;
export const CanBang$CanBang$x = (value) => value.x;
export const CanBang$CanBang$0 = (value) => value.x;
export const CanBang$CanBang$sai_so = (value) => value.sai_so;
export const CanBang$CanBang$1 = (value) => value.sai_so;
export const CanBang$CanBang$so_buoc = (value) => value.so_buoc;
export const CanBang$CanBang$2 = (value) => value.so_buoc;

class KhongHoiTu extends $CustomType {}

class Am extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}

export class ThongKe extends $CustomType {
  constructor(s, ket_noi, trung_binh, phuong_sai, sigma, rho, d) {
    super();
    this.s = s;
    this.ket_noi = ket_noi;
    this.trung_binh = trung_binh;
    this.phuong_sai = phuong_sai;
    this.sigma = sigma;
    this.rho = rho;
    this.d = d;
  }
}
export const ThongKe$ThongKe = (s, ket_noi, trung_binh, phuong_sai, sigma, rho, d) =>
  new ThongKe(s, ket_noi, trung_binh, phuong_sai, sigma, rho, d);
export const ThongKe$isThongKe = (value) => value instanceof ThongKe;
export const ThongKe$ThongKe$s = (value) => value.s;
export const ThongKe$ThongKe$0 = (value) => value.s;
export const ThongKe$ThongKe$ket_noi = (value) => value.ket_noi;
export const ThongKe$ThongKe$1 = (value) => value.ket_noi;
export const ThongKe$ThongKe$trung_binh = (value) => value.trung_binh;
export const ThongKe$ThongKe$2 = (value) => value.trung_binh;
export const ThongKe$ThongKe$phuong_sai = (value) => value.phuong_sai;
export const ThongKe$ThongKe$3 = (value) => value.phuong_sai;
export const ThongKe$ThongKe$sigma = (value) => value.sigma;
export const ThongKe$ThongKe$4 = (value) => value.sigma;
export const ThongKe$ThongKe$rho = (value) => value.rho;
export const ThongKe$ThongKe$5 = (value) => value.rho;
export const ThongKe$ThongKe$d = (value) => value.d;
export const ThongKe$ThongKe$6 = (value) => value.d;

export class PhanTich extends $CustomType {
  constructor(can_bang, song, noi, xam_nhap, thong_ke, pho) {
    super();
    this.can_bang = can_bang;
    this.song = song;
    this.noi = noi;
    this.xam_nhap = xam_nhap;
    this.thong_ke = thong_ke;
    this.pho = pho;
  }
}
export const PhanTich$PhanTich = (can_bang, song, noi, xam_nhap, thong_ke, pho) =>
  new PhanTich(can_bang, song, noi, xam_nhap, thong_ke, pho);
export const PhanTich$isPhanTich = (value) => value instanceof PhanTich;
export const PhanTich$PhanTich$can_bang = (value) => value.can_bang;
export const PhanTich$PhanTich$0 = (value) => value.can_bang;
export const PhanTich$PhanTich$song = (value) => value.song;
export const PhanTich$PhanTich$1 = (value) => value.song;
export const PhanTich$PhanTich$noi = (value) => value.noi;
export const PhanTich$PhanTich$2 = (value) => value.noi;
export const PhanTich$PhanTich$xam_nhap = (value) => value.xam_nhap;
export const PhanTich$PhanTich$3 = (value) => value.xam_nhap;
export const PhanTich$PhanTich$thong_ke = (value) => value.thong_ke;
export const PhanTich$PhanTich$4 = (value) => value.thong_ke;
export const PhanTich$PhanTich$pho = (value) => value.pho;
export const PhanTich$PhanTich$5 = (value) => value.pho;

export class Hat extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}
export const Hat$Hat = ($0) => new Hat($0);
export const Hat$isHat = (value) => value instanceof Hat;
export const Hat$Hat$0 = (value) => value[0];

export class Elip extends $CustomType {
  constructor(tam, ngang, doc, ngoai_lai) {
    super();
    this.tam = tam;
    this.ngang = ngang;
    this.doc = doc;
    this.ngoai_lai = ngoai_lai;
  }
}
export const Elip$Elip = (tam, ngang, doc, ngoai_lai) =>
  new Elip(tam, ngang, doc, ngoai_lai);
export const Elip$isElip = (value) => value instanceof Elip;
export const Elip$Elip$tam = (value) => value.tam;
export const Elip$Elip$0 = (value) => value.tam;
export const Elip$Elip$ngang = (value) => value.ngang;
export const Elip$Elip$1 = (value) => value.ngang;
export const Elip$Elip$doc = (value) => value.doc;
export const Elip$Elip$2 = (value) => value.doc;
export const Elip$Elip$ngoai_lai = (value) => value.ngoai_lai;
export const Elip$Elip$3 = (value) => value.ngoai_lai;

export class PhoNgauNhien extends $CustomType {
  constructor(s, c, sigma, pm, d, hat) {
    super();
    this.s = s;
    this.c = c;
    this.sigma = sigma;
    this.pm = pm;
    this.d = d;
    this.hat = hat;
  }
}
export const PhoNgauNhien$PhoNgauNhien = (s, c, sigma, pm, d, hat) =>
  new PhoNgauNhien(s, c, sigma, pm, d, hat);
export const PhoNgauNhien$isPhoNgauNhien = (value) =>
  value instanceof PhoNgauNhien;
export const PhoNgauNhien$PhoNgauNhien$s = (value) => value.s;
export const PhoNgauNhien$PhoNgauNhien$0 = (value) => value.s;
export const PhoNgauNhien$PhoNgauNhien$c = (value) => value.c;
export const PhoNgauNhien$PhoNgauNhien$1 = (value) => value.c;
export const PhoNgauNhien$PhoNgauNhien$sigma = (value) => value.sigma;
export const PhoNgauNhien$PhoNgauNhien$2 = (value) => value.sigma;
export const PhoNgauNhien$PhoNgauNhien$pm = (value) => value.pm;
export const PhoNgauNhien$PhoNgauNhien$3 = (value) => value.pm;
export const PhoNgauNhien$PhoNgauNhien$d = (value) => value.d;
export const PhoNgauNhien$PhoNgauNhien$4 = (value) => value.d;
export const PhoNgauNhien$PhoNgauNhien$hat = (value) => value.hat;
export const PhoNgauNhien$PhoNgauNhien$5 = (value) => value.hat;

export class KetQuaPho extends $CustomType {
  constructor(pho, elip, du_doan, trong_elip, so_duong, so_thuc) {
    super();
    this.pho = pho;
    this.elip = elip;
    this.du_doan = du_doan;
    this.trong_elip = trong_elip;
    this.so_duong = so_duong;
    this.so_thuc = so_thuc;
  }
}
export const KetQuaPho$KetQuaPho = (pho, elip, du_doan, trong_elip, so_duong, so_thuc) =>
  new KetQuaPho(pho, elip, du_doan, trong_elip, so_duong, so_thuc);
export const KetQuaPho$isKetQuaPho = (value) => value instanceof KetQuaPho;
export const KetQuaPho$KetQuaPho$pho = (value) => value.pho;
export const KetQuaPho$KetQuaPho$0 = (value) => value.pho;
export const KetQuaPho$KetQuaPho$elip = (value) => value.elip;
export const KetQuaPho$KetQuaPho$1 = (value) => value.elip;
export const KetQuaPho$KetQuaPho$du_doan = (value) => value.du_doan;
export const KetQuaPho$KetQuaPho$2 = (value) => value.du_doan;
export const KetQuaPho$KetQuaPho$trong_elip = (value) => value.trong_elip;
export const KetQuaPho$KetQuaPho$3 = (value) => value.trong_elip;
export const KetQuaPho$KetQuaPho$so_duong = (value) => value.so_duong;
export const KetQuaPho$KetQuaPho$4 = (value) => value.so_duong;
export const KetQuaPho$KetQuaPho$so_thuc = (value) => value.so_thuc;
export const KetQuaPho$KetQuaPho$5 = (value) => value.so_thuc;

export function thong_ke(j) {
  let s = $list.length(j);
  let _block;
  let _pipe = $mt.day(0, s);
  _block = $list.flat_map(
    _pipe,
    (i) => {
      let _pipe$1 = $mt.day(i + 1, s);
      return $list.map(
        _pipe$1,
        (k) => { return [$mt.phan_tu(j, i, k), $mt.phan_tu(j, k, i)]; },
      );
    },
  );
  let cap = _block;
  let ngoai = $list.flat_map(cap, (c) => { return toList([c[0], c[1]]); });
  let n = $int.to_float($int.max($list.length(ngoai), 1));
  let tb = divideFloat($float.sum(ngoai), n);
  let ps = divideFloat(
    $float.sum($list.map(ngoai, (v) => { return (v - tb) * (v - tb); })),
    n
  );
  let khac_0 = $list.filter(
    ngoai,
    (v) => { return $float.absolute_value(v) > 1e-12; },
  );
  let n0 = $int.to_float($int.max($list.length(khac_0), 1));
  let tb0 = divideFloat($float.sum(khac_0), n0);
  let _block$1;
  let _pipe$1 = divideFloat(
    $float.sum($list.map(khac_0, (v) => { return (v - tb0) * (v - tb0); })),
    n0
  );
  let _pipe$2 = $float.square_root(_pipe$1);
  _block$1 = $result.unwrap(_pipe$2, 0.0);
  let sigma = _block$1;
  let tich = divideFloat(
    $float.sum($list.map(cap, (c) => { return c[0] * c[1]; })),
    $int.to_float($int.max($list.length(cap), 1))
  );
  let _block$2;
  let $ = ps > 0.0;
  if ($) {
    _block$2 = divideFloat((tich - (tb * tb)), ps);
  } else {
    _block$2 = 0.0;
  }
  let rho = _block$2;
  return new ThongKe(
    s,
    divideFloat($int.to_float($list.length(khac_0)), n),
    tb,
    ps,
    sigma,
    rho,
    0.0 - (divideFloat(
      $float.sum($mt.duong_cheo(j)),
      $int.to_float($int.max(s, 1))
    )),
  );
}

function can(x) {
  let _pipe = $float.square_root($float.max(x, 0.0));
  return $result.unwrap(_pipe, 0.0);
}

/**
 * Tiêu chí May: σ·√(S·C) − d (âm là ổn định theo May).
 */
export function may(t) {
  return (t.sigma * can($int.to_float(t.s) * t.ket_noi)) - t.d;
}

function tiep(h) {
  let s;
  s = h[0];
  let s2 = s * 48_271 % 2_147_483_647;
  return [$int.to_float(s2) / 2147483647.0, new Hat(s2)];
}

/**
 * |N(0, 1)| bằng Box–Muller.
 * 
 * @ignore
 */
function nua_chuan(h) {
  let $ = tiep(h);
  let u1;
  let h$1;
  u1 = $[0];
  h$1 = $[1];
  let $1 = tiep(h$1);
  let u2;
  let h$2;
  u2 = $1[0];
  h$2 = $1[1];
  let r = can(-2.0 * $mt.ln($float.max(u1, 1e-300)));
  return [$float.absolute_value(r * cos(6.283185307179586 * u2)), h$2];
}

/**
 * Thống kê kỳ vọng (μ, V, ρ) của tổ hợp ngẫu nhiên ở trên.
 */
export function thong_ke_ngau_nhien(s, c, sigma, d, p_m) {
  let hai_pi = 2.0 / 3.141592653589793;
  let mu = ((c * p_m) * sigma) * can(hai_pi);
  let e_tich = (((c * hai_pi) * sigma) * sigma) * ((2.0 * p_m) - 1.0);
  let v = ((c * sigma) * sigma) - (mu * mu);
  let rho = divideFloat((e_tich - (mu * mu)), v);
  return new ThongKe(s, c, mu, v, sigma, rho, d);
}

export function elip_pho(t) {
  let r = can($int.to_float(t.s) * t.phuong_sai);
  return new Elip(
    (0.0 - t.d) - t.trung_binh,
    r * (1.0 + t.rho),
    r * (1.0 - t.rho),
    ($int.to_float(t.s - 1) * t.trung_binh) - t.d,
  );
}

/**
 * Dự đoán max Re λ theo định luật elip, cộng trị riêng "ngoại lai" do
 * trung bình khác 0: max(−d − μ + √(S·V)·(1 + ρ), (S − 1)·μ − d).
 */
export function elip(t) {
  let e = elip_pho(t);
  return $float.max(e.tam + e.ngang, e.ngoai_lai);
}

/**
 * Dự đoán lý thuyết max Re λ cho tổ hợp ngẫu nhiên ở trên.
 */
export function du_doan_ngau_nhien(s, c, sigma, d, p_m) {
  return elip(thong_ke_ngau_nhien(s, c, sigma, d, p_m));
}

/**
 * Đường viền elip, `so_diem` + 1 điểm (khép kín).
 */
export function duong_elip(e, so_diem) {
  let _pipe = $mt.day(0, so_diem + 1);
  return $list.map(
    _pipe,
    (i) => {
      let g = divideFloat(
        (6.283185307179586 * $int.to_float(i)),
        $int.to_float(so_diem)
      );
      return [e.tam + (e.ngang * cos(g)), e.doc * sin(g)];
    },
  );
}

/**
 * Phần trăm trị riêng nằm trong elip (nới 5% để tính cả mép).
 */
export function ty_le_trong_elip(e, pho) {
  let n = $int.max($list.length(pho), 1);
  let trong = $list.count(
    pho,
    (z) => {
      let x = divideFloat((z[0] - e.tam), $float.max(e.ngang, 1e-12));
      let y = divideFloat(z[1], $float.max(e.doc, 1e-12));
      return ((x * x) + (y * y)) <= 1.1025;
    },
  );
  return divideFloat($int.to_float(trong), $int.to_float(n));
}

function lay(xs, i) {
  let _pipe = $list.drop(xs, i);
  let _pipe$1 = $list.first(_pipe);
  return $result.unwrap(_pipe$1, 0.0);
}

/**
 * Jᵢⱼ = ∂fᵢ/∂xⱼ bằng sai phân (trung tâm nếu xⱼ đủ lớn, tiến nếu xⱼ ≈ 0).
 */
export function jacobi(he, x) {
  let n = $list.length(x);
  let _block;
  let _pipe = $mt.day(0, n);
  _block = $list.map(
    _pipe,
    (j) => {
      let xj = lay(x, j);
      let h = 1e-6 * $float.max(1.0, $float.absolute_value(xj));
      let doi = (d) => {
        return $list.index_map(
          x,
          (v, k) => {
            let $ = k === j;
            if ($) {
              return v + d;
            } else {
              return v;
            }
          },
        );
      };
      let $ = xj > (2.0 * h);
      if ($) {
        return $list.map2(
          $ld.dao_ham(he, doi(h)),
          $ld.dao_ham(he, doi(0.0 - h)),
          (a, b) => { return divideFloat((a - b), (2.0 * h)); },
        );
      } else {
        return $list.map2(
          $ld.dao_ham(he, doi(h)),
          $ld.dao_ham(he, x),
          (a, b) => { return divideFloat((a - b), h); },
        );
      }
    },
  );
  let cot = _block;
  return $mt.chuyen_vi(cot);
}

function sai_so(he, song, x) {
  let f = $ld.dao_ham(he, x);
  return $list.fold(
    song,
    0.0,
    (m, i) => { return $float.max(m, $float.absolute_value(lay(f, i))); },
  );
}

function tim_buoc(loop$he, loop$song, loop$thu, loop$e, loop$a, loop$lan) {
  while (true) {
    let he = loop$he;
    let song = loop$song;
    let thu = loop$thu;
    let e = loop$e;
    let a = loop$a;
    let lan = loop$lan;
    let x = thu(a);
    let duong = $list.all(song, (i) => { return lay(x, i) > 0.0; });
    let $ = ((sai_so(he, song, x) < e) && duong) || (lan >= 20);
    if ($) {
      return x;
    } else {
      loop$he = he;
      loop$song = song;
      loop$thu = thu;
      loop$e = e;
      loop$a = a / 2.0;
      loop$lan = lan + 1;
    }
  }
}

function kiem_duong(cb, song) {
  let $ = $list.all(song, (i) => { return lay(cb.x, i) > 0.0; });
  if ($) {
    return new Ok(cb);
  } else {
    return new Error(new Am(cb.x));
  }
}

function newton(he, song, x, buoc) {
  let e = sai_so(he, song, x);
  let $ = e < 1e-9;
  let $1 = buoc >= 60;
  if ($) {
    return kiem_duong(new CanBang(x, e, buoc), song);
  } else if ($1) {
    return new Error(new KhongHoiTu());
  } else {
    let j = jacobi(he, x);
    let j_con = $list.map(
      song,
      (i) => { return $list.map(song, (k) => { return $mt.phan_tu(j, i, k); }); },
    );
    let f = $ld.dao_ham(he, x);
    let f_con = $list.map(song, (i) => { return 0.0 - lay(f, i); });
    return $result.try$(
      (() => {
        let _pipe = $mt.giai(j_con, f_con);
        return $result.replace_error(_pipe, new KhongHoiTu());
      })(),
      (delta) => {
        let thu = (a) => {
          let dd = $list.zip(song, delta);
          return $list.index_map(
            x,
            (v, i) => {
              let $2 = $list.key_find(dd, i);
              if ($2 instanceof Ok) {
                let d = $2[0];
                return v + (a * d);
              } else {
                return v;
              }
            },
          );
        };
        let x_moi = tim_buoc(he, song, thu, e, 1.0, 0);
        return newton(he, song, x_moi, buoc + 1);
      },
    );
  }
}

/**
 * Nếu Newton đưa một loài về âm, loài đó không thể tồn tại ở cân bằng:
 * đặt nó bằng 0 và giải lại (cân bằng biên), tối đa 10 lần.
 * 
 * @ignore
 */
function bien(loop$he, loop$song, loop$x, loop$lan) {
  while (true) {
    let he = loop$he;
    let song = loop$song;
    let x = loop$x;
    let lan = loop$lan;
    let $ = newton(he, song, x, 0);
    if ($ instanceof Ok) {
      return $;
    } else {
      let $1 = $[0];
      if ($1 instanceof Am && lan < 10) {
        let y = $1[0];
        let am = $list.filter(song, (i) => { return lay(y, i) <= 0.0; });
        let song$1 = $list.filter(
          song,
          (i) => { return !$list.contains(am, i); },
        );
        let x$1 = $list.index_map(
          x,
          (v, i) => {
            let $2 = $list.contains(am, i);
            if ($2) {
              return 0.0;
            } else {
              return v;
            }
          },
        );
        loop$he = he;
        loop$song = song$1;
        loop$x = x$1;
        loop$lan = lan + 1;
      } else {
        return new Error(undefined);
      }
    }
  }
}

/**
 * Newton giảm chấn trên các loài còn sống (xᵢ > ngưỡng), các loài khác
 * giữ bằng 0. Error nếu không hội tụ hoặc nghiệm có loài âm.
 */
export function can_bang(he, x0) {
  let _block;
  let _pipe = x0;
  let _pipe$1 = $list.index_map(
    _pipe,
    (v, i) => { return [i, v > $ld.nguong]; },
  );
  let _pipe$2 = $list.filter(_pipe$1, (c) => { return c[1]; });
  _block = $list.map(_pipe$2, (c) => { return c[0]; });
  let song = _block;
  let x0$1 = $list.map(
    x0,
    (v) => {
      let $ = v > $ld.nguong;
      if ($) {
        return v;
      } else {
        return 0.0;
      }
    },
  );
  return bien(he, song, x0$1, 0);
}

export function phan_tich(he, x0) {
  return $result.try$(
    can_bang(he, x0),
    (cb) => {
      let j = jacobi(he, cb.x);
      let _block;
      let _pipe = cb.x;
      let _pipe$1 = $list.index_map(_pipe, (v, i) => { return [i, v > 0.0]; });
      let _pipe$2 = $list.filter(_pipe$1, (c) => { return c[1]; });
      _block = $list.map(_pipe$2, (c) => { return c[0]; });
      let song = _block;
      let mat = $list.filter(
        $mt.day(0, $list.length(he)),
        (i) => { return !$list.contains(song, i); },
      );
      let j_song = $list.map(
        song,
        (i) => {
          return $list.map(song, (k) => { return $mt.phan_tu(j, i, k); });
        },
      );
      return new Ok(
        new PhanTich(
          cb,
          song,
          $mt.phai_nhat_qr(j_song),
          $list.fold(
            mat,
            -1000000000.0,
            (m, i) => { return $float.max(m, $mt.phan_tu(j, i, i)); },
          ),
          thong_ke(j_song),
          $mt.pho(j_song),
        ),
      );
    },
  );
}

function dict_tu(ds) {
  return $dict.from_list(ds);
}

/**
 * Ma trận cộng đồng ngẫu nhiên S loài: mỗi cặp tương tác với xác suất C;
 * với xác suất p_m là hỗ sinh (+|X|σ, +|Y|σ), còn lại là săn mồi
 * (+|X|σ, −|Y|σ, bên nào săn chọn ngẫu nhiên). Đường chéo −d.
 */
export function ngau_nhien(s, c, sigma, d, p_m, hat) {
  let _block;
  let _pipe = $mt.day(0, s);
  let _pipe$1 = $list.flat_map(
    _pipe,
    (i) => {
      let _pipe$1 = $mt.day(i + 1, s);
      return $list.map(_pipe$1, (k) => { return [i, k]; });
    },
  );
  _block = $list.fold(
    _pipe$1,
    [toList([]), new Hat($int.max(1, hat % 2_147_483_647))],
    (acc, ik) => {
      let ds;
      let h;
      ds = acc[0];
      h = acc[1];
      let $1 = tiep(h);
      let u;
      let h$1;
      u = $1[0];
      h$1 = $1[1];
      let $2 = u < c;
      if ($2) {
        let $3 = tiep(h$1);
        let loai;
        let h$2;
        loai = $3[0];
        h$2 = $3[1];
        let $4 = nua_chuan(h$2);
        let a;
        let h$3;
        a = $4[0];
        h$3 = $4[1];
        let $5 = nua_chuan(h$3);
        let b;
        let h$4;
        b = $5[0];
        h$4 = $5[1];
        let $6 = tiep(h$4);
        let chieu;
        let h$5;
        chieu = $6[0];
        h$5 = $6[1];
        let _block$1;
        let $8 = loai < p_m;
        let $9 = chieu < 0.5;
        if ($8) {
          _block$1 = [a, b];
        } else if ($9) {
          _block$1 = [a, 0.0 - b];
        } else {
          _block$1 = [0.0 - a, b];
        }
        let $7 = _block$1;
        let x;
        let y;
        x = $7[0];
        y = $7[1];
        return [listPrepend([ik, sigma * x, sigma * y], ds), h$5];
      } else {
        return [ds, h$1];
      }
    },
  );
  let $ = _block;
  let cap;
  cap = $[0];
  let _block$1;
  let _pipe$2 = cap;
  let _pipe$3 = $list.flat_map(
    _pipe$2,
    (c) => {
      let i;
      let k;
      let x;
      let y;
      x = c[1];
      y = c[2];
      i = c[0][0];
      k = c[0][1];
      return toList([[i * s + k, x], [k * s + i, y]]);
    },
  );
  _block$1 = dict_tu(_pipe$3);
  let bang = _block$1;
  let _pipe$4 = $mt.day(0, s);
  return $list.map(
    _pipe$4,
    (i) => {
      let _pipe$5 = $mt.day(0, s);
      return $list.map(
        _pipe$5,
        (k) => {
          let $1 = i === k;
          if ($1) {
            return 0.0 - d;
          } else {
            let _pipe$6 = $dict.get(bang, i * s + k);
            return $result.unwrap(_pipe$6, 0.0);
          }
        },
      );
    },
  );
}

/**
 * Đối chứng xáo trộn: giữ nguyên đường chéo và từng CẶP (Jᵢⱼ, Jⱼᵢ), chỉ
 * đổi ngẫu nhiên cặp đó nối hai loài nào. Độ lớn, dấu, ρ giữ nguyên; chỉ
 * cấu trúc (ai tương tác với ai) bị phá.
 */
export function xao_tron(j, hat) {
  let s = $list.length(j);
  let _block;
  let _pipe = $mt.day(0, s);
  _block = $list.flat_map(
    _pipe,
    (i) => {
      let _pipe$1 = $mt.day(i + 1, s);
      return $list.map(_pipe$1, (k) => { return [i, k]; });
    },
  );
  let vi_tri = _block;
  let gia_tri = $list.map(
    vi_tri,
    (ik) => {
      return [$mt.phan_tu(j, ik[0], ik[1]), $mt.phan_tu(j, ik[1], ik[0])];
    },
  );
  let $ = $list.fold(
    gia_tri,
    [toList([]), new Hat($int.max(1, hat % 2_147_483_647))],
    (acc, _) => {
      let ds;
      let h;
      ds = acc[0];
      h = acc[1];
      let $1 = tiep(h);
      let u;
      let h$1;
      u = $1[0];
      h$1 = $1[1];
      return [listPrepend(u, ds), h$1];
    },
  );
  let khoa;
  khoa = $[0];
  let _block$1;
  let _pipe$1 = $list.zip(khoa, gia_tri);
  let _pipe$2 = $list.sort(
    _pipe$1,
    (a, b) => { return $float.compare(a[0], b[0]); },
  );
  _block$1 = $list.map(_pipe$2, (c) => { return c[1]; });
  let xao = _block$1;
  let _block$2;
  let _pipe$3 = $list.zip(vi_tri, xao);
  let _pipe$4 = $list.flat_map(
    _pipe$3,
    (c) => {
      let i;
      let k;
      let a;
      let b;
      i = c[0][0];
      k = c[0][1];
      a = c[1][0];
      b = c[1][1];
      return toList([[i * s + k, a], [k * s + i, b]]);
    },
  );
  _block$2 = dict_tu(_pipe$4);
  let bang = _block$2;
  let _pipe$5 = $mt.day(0, s);
  return $list.map(
    _pipe$5,
    (i) => {
      let _pipe$6 = $mt.day(0, s);
      return $list.map(
        _pipe$6,
        (k) => {
          let $1 = i === k;
          if ($1) {
            return $mt.phan_tu(j, i, i);
          } else {
            let _pipe$7 = $dict.get(bang, i * s + k);
            return $result.unwrap(_pipe$7, 0.0);
          }
        },
      );
    },
  );
}

export function pho_mac_dinh() {
  return new PhoNgauNhien(50, 0.2, 0.5, 0.0, 1.0, 11);
}

/**
 * Phổ đầy đủ của một ma trận ngẫu nhiên và elip dự đoán (dùng chung cho
 * lệnh `on-dinh ngau-nhien` và trang web).
 */
export function tinh_pho(p) {
  let j = ngau_nhien(p.s, p.c, p.sigma, p.d, p.pm, p.hat);
  let pho = $mt.pho(j);
  let t = thong_ke_ngau_nhien(p.s, p.c, p.sigma, p.d, p.pm);
  let e = elip_pho(t);
  let thang = $list.fold(
    pho,
    1e-12,
    (m, z) => {
      return $float.max(
        m,
        $float.absolute_value(z[0]) + $float.absolute_value(z[1]),
      );
    },
  );
  return new KetQuaPho(
    pho,
    e,
    elip(t),
    ty_le_trong_elip(e, pho),
    $list.count(pho, (z) => { return z[0] > 0.0; }),
    $list.count(
      pho,
      (z) => { return $float.absolute_value(z[1]) <= (1e-9 * thang); },
    ),
  );
}
