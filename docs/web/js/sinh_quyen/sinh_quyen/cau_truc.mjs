import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import * as $result from "../../gleam_stdlib/gleam/result.mjs";
import * as $set from "../../gleam_stdlib/gleam/set.mjs";
import {
  Ok,
  Error,
  toList,
  Empty as $Empty,
  prepend as listPrepend,
  CustomType as $CustomType,
  makeError,
  divideFloat,
  divideInt,
} from "../gleam.mjs";
import * as $cs from "../sinh_quyen/cong_sinh.mjs";
import * as $mt from "../sinh_quyen/ma_tran.mjs";
import * as $ngau_so from "../sinh_quyen/ngau_so.mjs";
import * as $song_song from "../sinh_quyen/song_song.mjs";

const FILEPATH = "src/sinh_quyen/cau_truc.gleam";

export class Long extends $CustomType {}
export const Truc$Long = () => new Long();
export const Truc$isLong = (value) => value instanceof Long;

export class MoDun extends $CustomType {}
export const Truc$MoDun = () => new MoDun();
export const Truc$isMoDun = (value) => value instanceof MoDun;

export class Mang extends $CustomType {
  constructor(so_cay, so_con, so_khoi, o) {
    super();
    this.so_cay = so_cay;
    this.so_con = so_con;
    this.so_khoi = so_khoi;
    this.o = o;
  }
}
export const Mang$Mang = (so_cay, so_con, so_khoi, o) =>
  new Mang(so_cay, so_con, so_khoi, o);
export const Mang$isMang = (value) => value instanceof Mang;
export const Mang$Mang$so_cay = (value) => value.so_cay;
export const Mang$Mang$0 = (value) => value.so_cay;
export const Mang$Mang$so_con = (value) => value.so_con;
export const Mang$Mang$1 = (value) => value.so_con;
export const Mang$Mang$so_khoi = (value) => value.so_khoi;
export const Mang$Mang$2 = (value) => value.so_khoi;
export const Mang$Mang$o = (value) => value.o;
export const Mang$Mang$3 = (value) => value.o;

export class HoSinh extends $CustomType {}
export const TuongTac$HoSinh = () => new HoSinh();
export const TuongTac$isHoSinh = (value) => value instanceof HoSinh;

export class SanMoi extends $CustomType {}
export const TuongTac$SanMoi = () => new SanMoi();
export const TuongTac$isSanMoi = (value) => value instanceof SanMoi;

export class ThamSo extends $CustomType {
  constructor(r_cay, r_con, trai, c_cay, c_con, a, h, e) {
    super();
    this.r_cay = r_cay;
    this.r_con = r_con;
    this.trai = trai;
    this.c_cay = c_cay;
    this.c_con = c_con;
    this.a = a;
    this.h = h;
    this.e = e;
  }
}
export const ThamSo$ThamSo = (r_cay, r_con, trai, c_cay, c_con, a, h, e) =>
  new ThamSo(r_cay, r_con, trai, c_cay, c_con, a, h, e);
export const ThamSo$isThamSo = (value) => value instanceof ThamSo;
export const ThamSo$ThamSo$r_cay = (value) => value.r_cay;
export const ThamSo$ThamSo$0 = (value) => value.r_cay;
export const ThamSo$ThamSo$r_con = (value) => value.r_con;
export const ThamSo$ThamSo$1 = (value) => value.r_con;
export const ThamSo$ThamSo$trai = (value) => value.trai;
export const ThamSo$ThamSo$2 = (value) => value.trai;
export const ThamSo$ThamSo$c_cay = (value) => value.c_cay;
export const ThamSo$ThamSo$3 = (value) => value.c_cay;
export const ThamSo$ThamSo$c_con = (value) => value.c_con;
export const ThamSo$ThamSo$4 = (value) => value.c_con;
export const ThamSo$ThamSo$a = (value) => value.a;
export const ThamSo$ThamSo$5 = (value) => value.a;
export const ThamSo$ThamSo$h = (value) => value.h;
export const ThamSo$ThamSo$6 = (value) => value.h;
export const ThamSo$ThamSo$e = (value) => value.e;
export const ThamSo$ThamSo$7 = (value) => value.e;

export class CongDong extends $CustomType {
  constructor(tt, p, w, wt, r) {
    super();
    this.tt = tt;
    this.p = p;
    this.w = w;
    this.wt = wt;
    this.r = r;
  }
}
export const CongDong$CongDong = (tt, p, w, wt, r) =>
  new CongDong(tt, p, w, wt, r);
export const CongDong$isCongDong = (value) => value instanceof CongDong;
export const CongDong$CongDong$tt = (value) => value.tt;
export const CongDong$CongDong$0 = (value) => value.tt;
export const CongDong$CongDong$p = (value) => value.p;
export const CongDong$CongDong$1 = (value) => value.p;
export const CongDong$CongDong$w = (value) => value.w;
export const CongDong$CongDong$2 = (value) => value.w;
export const CongDong$CongDong$wt = (value) => value.wt;
export const CongDong$CongDong$3 = (value) => value.wt;
export const CongDong$CongDong$r = (value) => value.r;
export const CongDong$CongDong$4 = (value) => value.r;

export class KetQua extends $CustomType {
  constructor(ben, so_song, dan_hoi, mat_do) {
    super();
    this.ben = ben;
    this.so_song = so_song;
    this.dan_hoi = dan_hoi;
    this.mat_do = mat_do;
  }
}
export const KetQua$KetQua = (ben, so_song, dan_hoi, mat_do) =>
  new KetQua(ben, so_song, dan_hoi, mat_do);
export const KetQua$isKetQua = (value) => value instanceof KetQua;
export const KetQua$KetQua$ben = (value) => value.ben;
export const KetQua$KetQua$0 = (value) => value.ben;
export const KetQua$KetQua$so_song = (value) => value.so_song;
export const KetQua$KetQua$1 = (value) => value.so_song;
export const KetQua$KetQua$dan_hoi = (value) => value.dan_hoi;
export const KetQua$KetQua$2 = (value) => value.dan_hoi;
export const KetQua$KetQua$mat_do = (value) => value.mat_do;
export const KetQua$KetQua$3 = (value) => value.mat_do;

export class ThiNghiem extends $CustomType {
  constructor(so_cay, so_con, ket_noi, so_khoi, lap, nam) {
    super();
    this.so_cay = so_cay;
    this.so_con = so_con;
    this.ket_noi = ket_noi;
    this.so_khoi = so_khoi;
    this.lap = lap;
    this.nam = nam;
  }
}
export const ThiNghiem$ThiNghiem = (so_cay, so_con, ket_noi, so_khoi, lap, nam) =>
  new ThiNghiem(so_cay, so_con, ket_noi, so_khoi, lap, nam);
export const ThiNghiem$isThiNghiem = (value) => value instanceof ThiNghiem;
export const ThiNghiem$ThiNghiem$so_cay = (value) => value.so_cay;
export const ThiNghiem$ThiNghiem$0 = (value) => value.so_cay;
export const ThiNghiem$ThiNghiem$so_con = (value) => value.so_con;
export const ThiNghiem$ThiNghiem$1 = (value) => value.so_con;
export const ThiNghiem$ThiNghiem$ket_noi = (value) => value.ket_noi;
export const ThiNghiem$ThiNghiem$2 = (value) => value.ket_noi;
export const ThiNghiem$ThiNghiem$so_khoi = (value) => value.so_khoi;
export const ThiNghiem$ThiNghiem$3 = (value) => value.so_khoi;
export const ThiNghiem$ThiNghiem$lap = (value) => value.lap;
export const ThiNghiem$ThiNghiem$4 = (value) => value.lap;
export const ThiNghiem$ThiNghiem$nam = (value) => value.nam;
export const ThiNghiem$ThiNghiem$5 = (value) => value.nam;

export class Diem extends $CustomType {
  constructor(t, nodf, q, ben, ben_ss, dan_hoi, so_can_bang) {
    super();
    this.t = t;
    this.nodf = nodf;
    this.q = q;
    this.ben = ben;
    this.ben_ss = ben_ss;
    this.dan_hoi = dan_hoi;
    this.so_can_bang = so_can_bang;
  }
}
export const Diem$Diem = (t, nodf, q, ben, ben_ss, dan_hoi, so_can_bang) =>
  new Diem(t, nodf, q, ben, ben_ss, dan_hoi, so_can_bang);
export const Diem$isDiem = (value) => value instanceof Diem;
export const Diem$Diem$t = (value) => value.t;
export const Diem$Diem$0 = (value) => value.t;
export const Diem$Diem$nodf = (value) => value.nodf;
export const Diem$Diem$1 = (value) => value.nodf;
export const Diem$Diem$q = (value) => value.q;
export const Diem$Diem$2 = (value) => value.q;
export const Diem$Diem$ben = (value) => value.ben;
export const Diem$Diem$3 = (value) => value.ben;
export const Diem$Diem$ben_ss = (value) => value.ben_ss;
export const Diem$Diem$4 = (value) => value.ben_ss;
export const Diem$Diem$dan_hoi = (value) => value.dan_hoi;
export const Diem$Diem$5 = (value) => value.dan_hoi;
export const Diem$Diem$so_can_bang = (value) => value.so_can_bang;
export const Diem$Diem$6 = (value) => value.so_can_bang;

const nguong_chet = 1.0e-6;

/**
 * Khối của loài thứ i trong n loài khi chia đều thành k khối.
 */
export function khoi(i, n, k) {
  return divideInt(i * k, $int.max(n, 1));
}

/**
 * Khoảng cách tới cấu trúc lý tưởng của ô (i, j), trong [0, 1].
 * 
 * @ignore
 */
function khoang_cach(truc, i, j, so_cay, so_con, k) {
  if (truc instanceof Long) {
    return ((divideFloat(
      $int.to_float(i),
      $int.to_float($int.max(so_cay - 1, 1))
    )) + (divideFloat($int.to_float(j), $int.to_float($int.max(so_con - 1, 1))))) / 2.0;
  } else {
    let $ = khoi(i, so_cay, k) === khoi(j, so_con, k);
    if ($) {
      return 0.0;
    } else {
      return 1.0;
    }
  }
}

function dau_khoi(b, n, k) {
  return divideInt(((b * n + k) - 1), k);
}

/**
 * Sinh mạng với `so_lk` liên kết. Mỗi loài có ít nhất một liên kết: với
 * xác suất t đối tác bắt buộc theo cấu trúc (lồng: loài đa năng nhất bên
 * kia; mô-đun: một loài cùng khối), còn lại chọn ngẫu nhiên.
 */
export function tao_mang(so_cay, so_con, so_lk, so_khoi, truc, t, h) {
  let k = $int.max(so_khoi, 1);
  let chon = (h, goc, n_goc, n_kia) => {
    let $ = $ngau_so.deu(h);
    let u;
    let h$1;
    u = $[0];
    h$1 = $[1];
    let $1 = $ngau_so.deu(h$1);
    let v;
    let h$2;
    v = $1[0];
    h$2 = $1[1];
    let $2 = u < t;
    if ($2) {
      if (truc instanceof Long) {
        return [0, h$2];
      } else {
        let b = khoi(goc, n_goc, k);
        let tu = dau_khoi(b, n_kia, k);
        let den = dau_khoi(b + 1, n_kia, k);
        return [
          tu + $int.min(
            $float.truncate(v * $int.to_float(den - tu)),
            (den - tu) - 1,
          ),
          h$2,
        ];
      }
    } else {
      return [
        $int.min($float.truncate(v * $int.to_float(n_kia)), n_kia - 1),
        h$2,
      ];
    }
  };
  let _block;
  let _pipe = $mt.day(0, so_cay);
  _block = $list.fold(
    _pipe,
    [$set.new$(), h],
    (acc, i) => {
      let s;
      let h$1;
      s = acc[0];
      h$1 = acc[1];
      let $1 = chon(h$1, i, so_cay, so_con);
      let j;
      let h$2;
      j = $1[0];
      h$2 = $1[1];
      return [$set.insert(s, [i, j]), h$2];
    },
  );
  let $ = _block;
  let bat_buoc;
  let h$1;
  bat_buoc = $[0];
  h$1 = $[1];
  let _block$1;
  let _pipe$1 = $mt.day(0, so_con);
  _block$1 = $list.fold(
    _pipe$1,
    [bat_buoc, h$1],
    (acc, j) => {
      let s;
      let h$2;
      s = acc[0];
      h$2 = acc[1];
      let $2 = chon(h$2, j, so_con, so_cay);
      let i;
      let h$3;
      i = $2[0];
      h$3 = $2[1];
      return [$set.insert(s, [i, j]), h$3];
    },
  );
  let $1 = _block$1;
  let bat_buoc$1;
  let h$2;
  bat_buoc$1 = $1[0];
  h$2 = $1[1];
  let _block$2;
  let _pipe$2 = $mt.day(0, so_cay);
  let _pipe$3 = $list.flat_map(
    _pipe$2,
    (i) => {
      let _pipe$3 = $mt.day(0, so_con);
      return $list.map(_pipe$3, (j) => { return [i, j]; });
    },
  );
  _block$2 = $list.fold(
    _pipe$3,
    [toList([]), h$2],
    (acc, ij) => {
      let ds;
      let h$3;
      ds = acc[0];
      h$3 = acc[1];
      let $3 = $ngau_so.deu(h$3);
      let u;
      let h$4;
      u = $3[0];
      h$4 = $3[1];
      let d = khoang_cach(truc, ij[0], ij[1], so_cay, so_con, k);
      return [listPrepend([(t * d) + (((1.0 - t) + 0.001) * u), ij], ds), h$4];
    },
  );
  let $2 = _block$2;
  let khoa;
  khoa = $2[0];
  let con_lai = $int.max(so_lk - $set.size(bat_buoc$1), 0);
  let _block$3;
  let _pipe$4 = khoa;
  let _pipe$5 = $list.filter(
    _pipe$4,
    (c) => { return !$set.contains(bat_buoc$1, c[1]); },
  );
  let _pipe$6 = $list.sort(
    _pipe$5,
    (a, b) => { return $float.compare(a[0], b[0]); },
  );
  let _pipe$7 = $list.take(_pipe$6, con_lai);
  _block$3 = $list.map(_pipe$7, (c) => { return c[1]; });
  let them = _block$3;
  let tat_ca = $set.union(bat_buoc$1, $set.from_list(them));
  return new Mang(
    so_cay,
    so_con,
    k,
    (() => {
      let _pipe$8 = $mt.day(0, so_cay);
      return $list.map(
        _pipe$8,
        (i) => {
          let _pipe$9 = $mt.day(0, so_con);
          return $list.map(
            _pipe$9,
            (j) => { return $set.contains(tat_ca, [i, j]); },
          );
        },
      );
    })(),
  );
}

export function so_lien_ket(m) {
  return $list.fold(
    m.o,
    0,
    (s, hang) => { return s + $list.count(hang, (x) => { return x; }); },
  );
}

/**
 * Độ lồng NODF (0–100), dùng lại `cong_sinh.nodf`.
 */
export function nodf(m) {
  let ten_cay = $list.map(
    $mt.day(0, m.so_cay),
    (i) => { return "p" + $int.to_string(i); },
  );
  let ten_con = $list.map(
    $mt.day(0, m.so_con),
    (j) => { return "a" + $int.to_string(j); },
  );
  let _block;
  let _pipe = $list.index_map(
    m.o,
    (hang, i) => {
      return $list.index_map(hang, (x, j) => { return [x, i, j]; });
    },
  );
  let _pipe$1 = $list.flatten(_pipe);
  let _pipe$2 = $list.filter(_pipe$1, (c) => { return c[0]; });
  let _pipe$3 = $list.map(
    _pipe$2,
    (c) => { return ["p" + $int.to_string(c[1]), "a" + $int.to_string(c[2])]; },
  );
  _block = $set.from_list(_pipe$3);
  let lk = _block;
  return $cs.nodf(new $cs.Mang(ten_cay, ten_con, lk));
}

function lay(xs, i) {
  let $ = $list.drop(xs, i);
  let x;
  if ($ instanceof $Empty) {
    throw makeError(
      "let_assert",
      FILEPATH,
      "sinh_quyen/cau_truc",
      220,
      "lay",
      "Pattern match failed, no pattern matched the value.",
      {
        value: $,
        start: 6939,
        end: 6976,
        pattern_start: 6950,
        pattern_end: 6957
      }
    )
  } else {
    x = $.head;
  }
  return x;
}

/**
 * Độ mô-đun Q của Barber (2007) cho mạng hai phía với phân hoạch đã cài
 * (k khối chia đều): Q = (1/L)·Σ (aᵢⱼ − kᵢ·dⱼ/L)·δ(khối i, khối j).
 * Ngẫu nhiên ≈ 0; hoàn toàn tách khối → 1 − 1/k.
 */
export function do_mo_dun(m) {
  let l = $int.to_float($int.max(so_lien_ket(m), 1));
  let bac_cay = $list.map(
    m.o,
    (h) => { return $int.to_float($list.count(h, (x) => { return x; })); },
  );
  let _block;
  let _pipe = $mt.day(0, m.so_con);
  _block = $list.map(
    _pipe,
    (j) => {
      return $int.to_float($list.count(m.o, (h) => { return lay(h, j); }));
    },
  );
  let bac_con = _block;
  let _pipe$1 = $list.index_map(
    m.o,
    (hang, i) => {
      let _pipe$1 = $list.index_map(
        hang,
        (x, j) => {
          let $ = khoi(i, m.so_cay, m.so_khoi) === khoi(j, m.so_con, m.so_khoi);
          if ($) {
            let _block$1;
            if (x) {
              _block$1 = 1.0;
            } else {
              _block$1 = 0.0;
            }
            let a = _block$1;
            return a - (divideFloat((lay(bac_cay, i) * lay(bac_con, j)), l));
          } else {
            return 0.0;
          }
        },
      );
      return $float.sum(_pipe$1);
    },
  );
  let _pipe$2 = $float.sum(_pipe$1);
  return ((s) => { return divideFloat(s, l); })(_pipe$2);
}

/**
 * Tham số mặc định. Hỗ sinh: phần lớn loài cần đối tác để tăng (r < 0
 * trung bình). Săn mồi: cây tăng tự do, động vật chết nếu không ăn.
 */
export function mac_dinh(tt) {
  if (tt instanceof HoSinh) {
    return new ThamSo(-0.1, -0.1, 0.3, 1.0, 1.0, 0.6, 0.5, 1.0);
  } else {
    return new ThamSo(1.0, -0.25, 0.15, 1.0, 0.05, 1.0, 0.5, 0.5);
  }
}

export function cong_dong(m, tt, p, h) {
  let $ = $list.fold(
    m.o,
    [toList([]), h],
    (acc, hang) => {
      let ds;
      let h$1;
      ds = acc[0];
      h$1 = acc[1];
      let $1 = $list.fold(
        hang,
        [toList([]), h$1],
        (acc2, x) => {
          let d;
          let h$2;
          d = acc2[0];
          h$2 = acc2[1];
          let $2 = $ngau_so.deu(h$2);
          let u;
          let h$3;
          u = $2[0];
          h$3 = $2[1];
          let _block;
          if (x) {
            _block = p.a * (0.5 + u);
          } else {
            _block = 0.0;
          }
          let v = _block;
          return [listPrepend(v, d), h$3];
        },
      );
      let dong;
      let h$2;
      dong = $1[0];
      h$2 = $1[1];
      return [listPrepend($list.reverse(dong), ds), h$2];
    },
  );
  let w;
  let h$1;
  w = $[0];
  h$1 = $[1];
  let w$1 = $list.reverse(w);
  let $1 = $list.fold(
    $mt.day(0, m.so_cay + m.so_con),
    [toList([]), h$1],
    (acc, i) => {
      let ds;
      let h$2;
      ds = acc[0];
      h$2 = acc[1];
      let $2 = $ngau_so.deu(h$2);
      let u;
      let h$3;
      u = $2[0];
      h$3 = $2[1];
      let _block;
      let $3 = i < m.so_cay;
      if ($3) {
        _block = p.r_cay;
      } else {
        _block = p.r_con;
      }
      let goc = _block;
      return [listPrepend(goc + (p.trai * ((2.0 * u) - 1.0)), ds), h$3];
    },
  );
  let r;
  r = $1[0];
  return new CongDong(tt, p, w$1, $mt.chuyen_vi(w$1), $list.reverse(r));
}

/**
 * Vế phải dx/dt. x = cây ++ động vật.
 */
export function dao_ham(cd, x) {
  let n_cay = $list.length(cd.w);
  let cay = $list.take(x, n_cay);
  let con = $list.drop(x, n_cay);
  let r_cay = $list.take(cd.r, n_cay);
  let r_con = $list.drop(cd.r, n_cay);
  let p = cd.p;
  let $ = cd.tt;
  if ($ instanceof HoSinh) {
    let loi = (b) => { return divideFloat(b, (1.0 + (p.h * b))); };
    let f_cay = $list.map2(
      $list.zip(cay, r_cay),
      cd.w,
      (xr, hang) => {
        let xi;
        let ri;
        xi = xr[0];
        ri = xr[1];
        return xi * ((ri - (p.c_cay * xi)) + loi($mt.tich_vo_huong(hang, con)));
      },
    );
    let f_con = $list.map2(
      $list.zip(con, r_con),
      cd.wt,
      (xr, cot) => {
        let xj;
        let rj;
        xj = xr[0];
        rj = xr[1];
        return xj * ((rj - (p.c_con * xj)) + loi($mt.tich_vo_huong(cot, cay)));
      },
    );
    return $list.append(f_cay, f_con);
  } else {
    let an = $list.map(cd.wt, (cot) => { return $mt.tich_vo_huong(cot, cay); });
    let mau = $list.map(an, (a) => { return 1.0 + (p.h * a); });
    let ap_luc = $list.map2(
      con,
      mau,
      (aj, mj) => { return divideFloat(aj, mj); },
    );
    let f_cay = $list.map2(
      $list.zip(cay, r_cay),
      cd.w,
      (xr, hang) => {
        let xi;
        let ri;
        xi = xr[0];
        ri = xr[1];
        return xi * ((ri - (p.c_cay * xi)) - $mt.tich_vo_huong(hang, ap_luc));
      },
    );
    let f_con = $list.map2(
      $list.zip(con, r_con),
      $list.zip(an, mau),
      (xr, am) => {
        let xj;
        let rj;
        xj = xr[0];
        rj = xr[1];
        let a;
        let m;
        a = am[0];
        m = am[1];
        return xj * ((rj + (divideFloat((p.e * a), m))) - (p.c_con * xj));
      },
    );
    return $list.append(f_cay, f_con);
  }
}

function jacobi_con(cd, x, song) {
  let f_tai = (y) => {
    let f = dao_ham(cd, y);
    return $list.map(song, (i) => { return lay(f, i); });
  };
  let cot = $list.map(
    song,
    (k) => {
      let xk = lay(x, k);
      let buoc = 1e-6 * $float.max(1.0, $float.absolute_value(xk));
      let doi = (d) => {
        return $list.index_map(
          x,
          (v, i) => {
            let $ = i === k;
            if ($) {
              return v + d;
            } else {
              return v;
            }
          },
        );
      };
      return $list.map2(
        f_tai(doi(buoc)),
        f_tai(doi(0.0 - buoc)),
        (a, b) => { return divideFloat((a - b), (2.0 * buoc)); },
      );
    },
  );
  return $mt.chuyen_vi(cot);
}

/**
 * Newton trên các loài còn sống. Loài nào bị bước Newton đẩy về ≤ 0 thì
 * đặt bằng 0 và giải tiếp với phần còn lại (nó đang chết dần chậm).
 * 
 * @ignore
 */
function newton(cd, x, song, con) {
  let f = dao_ham(cd, x);
  let fs = $list.map(song, (i) => { return lay(f, i); });
  let sai = $list.fold(
    fs,
    0.0,
    (m, v) => { return $float.max(m, $float.absolute_value(v)); },
  );
  let $ = sai < 1e-10;
  if ($) {
    return new Ok([x, song]);
  } else if (song instanceof $Empty) {
    return new Error(undefined);
  } else if (con === 0) {
    return new Error(undefined);
  } else {
    return $result.try$(
      $mt.giai(jacobi_con(cd, x, song), fs),
      (buoc) => {
        let x2 = $list.fold(
          $list.zip(song, buoc),
          x,
          (y, c) => {
            return $list.index_map(
              y,
              (v, i) => {
                let $1 = i === c[0];
                if ($1) {
                  return v - c[1];
                } else {
                  return v;
                }
              },
            );
          },
        );
        let am = $list.filter(song, (i) => { return lay(x2, i) <= 0.0; });
        if (am instanceof $Empty) {
          return newton(cd, x2, song, con - 1);
        } else {
          let x3 = $list.index_map(
            x2,
            (v, i) => {
              let $1 = $list.contains(am, i);
              if ($1) {
                return 0.0;
              } else {
                return v;
              }
            },
          );
          let x3$1 = $list.index_map(
            x3,
            (v, i) => {
              let $1 = $list.contains(song, i) && (v <= 0.0);
              if ($1) {
                return 0.0;
              } else {
                return v;
              }
            },
          );
          return newton(
            cd,
            x3$1,
            $list.filter(song, (i) => { return !$list.contains(am, i); }),
            con - 1,
          );
        }
      },
    );
  }
}

/**
 * Tốc độ tăng khi hiếm (f_i / x_i khi x_i → 0) của loài i tại trạng thái x.
 * 
 * @ignore
 */
function tang_khi_hiem(cd, x, i) {
  let y = $list.index_map(
    x,
    (v, k) => {
      let $ = k === i;
      if ($) {
        return 1e-9;
      } else {
        return v;
      }
    },
  );
  return lay(dao_ham(cd, y), i) / 1e-9;
}

function bool_guard(dieu_kien, tiep) {
  if (dieu_kien) {
    return new Error(undefined);
  } else {
    return tiep();
  }
}

export function thi_nghiem_mac_dinh() {
  return new ThiNghiem(15, 15, 0.15, 3, 8, 400.0);
}

export function so_lk(tn) {
  return $float.round(tn.ket_noi * $int.to_float(tn.so_cay * tn.so_con));
}

function can(x) {
  let _pipe = $float.square_root($float.max(x, 0.0));
  return $result.unwrap(_pipe, 0.0);
}

/**
 * Sai số chuẩn của trung bình: độ lệch chuẩn mẫu / √n (0 nếu n < 2).
 */
export function sai_so_chuan(xs) {
  let n = $list.length(xs);
  let $ = n < 2;
  if ($) {
    return 0.0;
  } else {
    let nf = $int.to_float(n);
    let tb = divideFloat($float.sum(xs), nf);
    let pv = divideFloat(
      $float.sum($list.map(xs, (x) => { return (x - tb) * (x - tb); })),
      (nf - 1.0)
    );
    return can(divideFloat(pv, nf));
  }
}

function gop_diem(tn, t, kq) {
  let n = $int.to_float($int.max(tn.lap, 1));
  let dh = $list.filter_map(kq, (c) => { return c[2].dan_hoi; });
  return new Diem(
    t,
    divideFloat($float.sum($list.map(kq, (c) => { return c[0]; })), n),
    divideFloat($float.sum($list.map(kq, (c) => { return c[1]; })), n),
    divideFloat($float.sum($list.map(kq, (c) => { return c[2].ben; })), n),
    sai_so_chuan($list.map(kq, (c) => { return c[2].ben; })),
    (() => {
      if (dh instanceof $Empty) {
        return new Error(undefined);
      } else {
        return new Ok(
          divideFloat($float.sum(dh), $int.to_float($list.length(dh))),
        );
      }
    })(),
    $list.length(dh),
  );
}

function rk4(cd, x, dt) {
  let cong_k = (a, k, s) => {
    return $list.map2(a, k, (u, v) => { return u + (s * v); });
  };
  let k1 = dao_ham(cd, x);
  let k2 = dao_ham(cd, cong_k(x, k1, dt / 2.0));
  let k3 = dao_ham(cd, cong_k(x, k2, dt / 2.0));
  let k4 = dao_ham(cd, cong_k(x, k3, dt));
  let _pipe = $list.zip($list.zip(x, k1), $list.zip($list.zip(k2, k3), k4));
  return $list.map(
    _pipe,
    (c) => {
      let xi;
      let a;
      let b;
      let cc;
      let d;
      xi = c[0][0];
      a = c[0][1];
      d = c[1][1];
      b = c[1][0][0];
      cc = c[1][0][1];
      let moi = xi + ((dt / 6.0) * (((a + (2.0 * b)) + (2.0 * cc)) + d));
      let $ = moi < nguong_chet;
      if ($) {
        return 0.0;
      } else {
        return moi;
      }
    },
  );
}

export function tich_phan(cd, x0, nam, dt) {
  let so_buoc = $float.round(divideFloat(nam, dt));
  return $int.range(0, so_buoc, x0, (x, _) => { return rk4(cd, x, dt); });
}

/**
 * Chạy cộng đồng từ mật độ 0,5 trong `nam` năm (RK4, bước 0,2), rồi giải
 * Newton tới cân bằng. Cân bằng hợp lệ khi mọi loài còn sống dương và không
 * loài đã mất nào tăng được khi hiếm; khi đó độ bền tính tại cân bằng và
 * đàn hồi = −Re λ₁. Nếu không (hệ còn dao động), độ bền lấy từ mô phỏng.
 */
export function chay(cd, nam) {
  let n = $list.length(cd.r);
  let x = tich_phan(cd, $list.repeat(0.5, n), nam, 0.2);
  let _block;
  let _pipe = $list.index_map(x, (v, i) => { return [v, i]; });
  let _pipe$1 = $list.filter(_pipe, (c) => { return c[0] > 0.0; });
  _block = $list.map(_pipe$1, (c) => { return c[1]; });
  let song = _block;
  let can_bang = $result.try$(
    newton(cd, x, song, 20),
    (_use0) => {
      let xc;
      let song_c;
      xc = _use0[0];
      song_c = _use0[1];
      let xc$1 = $list.index_map(
        xc,
        (v, i) => {
          let $ = $list.contains(song_c, i);
          if ($) {
            return v;
          } else {
            return 0.0;
          }
        },
      );
      let mat = $list.filter(
        $mt.day(0, n),
        (i) => { return !$list.contains(song_c, i); },
      );
      return bool_guard(
        $list.any(mat, (i) => { return tang_khi_hiem(cd, xc$1, i) > 1e-9; }),
        () => {
          if (song_c instanceof $Empty) {
            return new Ok([song_c, 0.0, xc$1]);
          } else {
            let $ = $mt.pho(jacobi_con(cd, xc$1, song_c));
            let l1;
            if ($ instanceof $Empty) {
              throw makeError(
                "let_assert",
                FILEPATH,
                "sinh_quyen/cau_truc",
                535,
                "chay",
                "Pattern match failed, no pattern matched the value.",
                {
                  value: $,
                  start: 16340,
                  end: 16396,
                  pattern_start: 16351,
                  pattern_end: 16359
                }
              )
            } else {
              l1 = $.head;
            }
            let $1 = l1[0] < 0.0;
            if ($1) {
              return new Ok([song_c, 0.0 - l1[0], xc$1]);
            } else {
              return new Error(undefined);
            }
          }
        },
      );
    },
  );
  let _block$1;
  if (can_bang instanceof Ok) {
    let s = can_bang[0][0];
    _block$1 = $list.length(s);
  } else {
    _block$1 = $list.length(song);
  }
  let so_song = _block$1;
  return new KetQua(
    divideFloat($int.to_float(so_song), $int.to_float($int.max(n, 1))),
    so_song,
    (() => {
      if (can_bang instanceof Ok) {
        let $ = can_bang[0][0];
        if ($ instanceof $Empty) {
          return new Error(undefined);
        } else {
          let d = can_bang[0][1];
          return new Ok(d);
        }
      } else {
        return can_bang;
      }
    })(),
    (() => {
      if (can_bang instanceof Ok) {
        let xc = can_bang[0][2];
        return xc;
      } else {
        return x;
      }
    })(),
  );
}

function mot_lan(tn, tt, p, truc, t, h, i) {
  let m = tao_mang(
    tn.so_cay,
    tn.so_con,
    so_lk(tn),
    tn.so_khoi,
    truc,
    t,
    $ngau_so.tach(h, i),
  );
  let cd = cong_dong(m, tt, p, $ngau_so.tach(h, 1000 + i));
  return [nodf(m), do_mo_dun(m), chay(cd, tn.nam)];
}

/**
 * Một điểm của đường quét: `lap` mạng với cùng t, mỗi mạng một hạt riêng.
 * Lần lặp i dùng tach(h, i) cho mạng và tach(h, 1000 + i) cho tham số loài,
 * nên mọi trục và mọi t dùng CHUNG bộ tham số loài: chỉ cấu trúc khác.
 */
export function diem(tn, tt, p, truc, t, h) {
  let _pipe = $song_song.lap(
    tn.lap,
    (_capture) => { return mot_lan(tn, tt, p, truc, t, h, _capture); },
  );
  return ((_capture) => { return gop_diem(tn, t, _capture); })(_pipe);
}

export function quet(tn, tt, p, truc, cac_t, h) {
  let lap = $mt.day(0, tn.lap);
  let _block;
  let _pipe = $list.flat_map(
    cac_t,
    (t) => { return $list.map(lap, (i) => { return [t, i]; }); },
  );
  _block = $song_song.anh_xa(
    _pipe,
    (c) => { return mot_lan(tn, tt, p, truc, c[0], h, c[1]); },
  );
  let kq = _block;
  return $list.index_map(
    cac_t,
    (t, k) => {
      return gop_diem(
        tn,
        t,
        (() => {
          let _pipe$1 = kq;
          let _pipe$2 = $list.drop(_pipe$1, k * tn.lap);
          return $list.take(_pipe$2, tn.lap);
        })(),
      );
    },
  );
}
