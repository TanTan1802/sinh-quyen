import * as $dict from "../../gleam_stdlib/gleam/dict.mjs";
import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import * as $order from "../../gleam_stdlib/gleam/order.mjs";
import * as $set from "../../gleam_stdlib/gleam/set.mjs";
import * as $string from "../../gleam_stdlib/gleam/string.mjs";
import {
  Ok,
  Error,
  toList,
  Empty as $Empty,
  CustomType as $CustomType,
  divideFloat,
  isEqual,
} from "../gleam.mjs";
import * as $lta from "../sinh_quyen/luoi_thuc_an.mjs";

export class Loi extends $CustomType {}
export const TacDong$Loi = () => new Loi();
export const TacDong$isLoi = (value) => value instanceof Loi;

export class TrungTinh extends $CustomType {}
export const TacDong$TrungTinh = () => new TrungTinh();
export const TacDong$isTrungTinh = (value) => value instanceof TrungTinh;

export class Hai extends $CustomType {}
export const TacDong$Hai = () => new Hai();
export const TacDong$isHai = (value) => value instanceof Hai;

export class ThuPhan extends $CustomType {}
export const CoChe$ThuPhan = () => new ThuPhan();
export const CoChe$isThuPhan = (value) => value instanceof ThuPhan;

export class PhatTanHat extends $CustomType {}
export const CoChe$PhatTanHat = () => new PhatTanHat();
export const CoChe$isPhatTanHat = (value) => value instanceof PhatTanHat;

export class NamRe extends $CustomType {}
export const CoChe$NamRe = () => new NamRe();
export const CoChe$isNamRe = (value) => value instanceof NamRe;

export class NuoiTrong extends $CustomType {}
export const CoChe$NuoiTrong = () => new NuoiTrong();
export const CoChe$isNuoiTrong = (value) => value instanceof NuoiTrong;

export class BaoVe extends $CustomType {}
export const CoChe$BaoVe = () => new BaoVe();
export const CoChe$isBaoVe = (value) => value instanceof BaoVe;

export class KiemAnCung extends $CustomType {}
export const CoChe$KiemAnCung = () => new KiemAnCung();
export const CoChe$isKiemAnCung = (value) => value instanceof KiemAnCung;

export class QuanHe extends $CustomType {
  constructor(a, b, co_che, len_a, len_b, a_can_b, b_can_a, ghi) {
    super();
    this.a = a;
    this.b = b;
    this.co_che = co_che;
    this.len_a = len_a;
    this.len_b = len_b;
    this.a_can_b = a_can_b;
    this.b_can_a = b_can_a;
    this.ghi = ghi;
  }
}
export const QuanHe$QuanHe = (a, b, co_che, len_a, len_b, a_can_b, b_can_a, ghi) =>
  new QuanHe(a, b, co_che, len_a, len_b, a_can_b, b_can_a, ghi);
export const QuanHe$isQuanHe = (value) => value instanceof QuanHe;
export const QuanHe$QuanHe$a = (value) => value.a;
export const QuanHe$QuanHe$0 = (value) => value.a;
export const QuanHe$QuanHe$b = (value) => value.b;
export const QuanHe$QuanHe$1 = (value) => value.b;
export const QuanHe$QuanHe$co_che = (value) => value.co_che;
export const QuanHe$QuanHe$2 = (value) => value.co_che;
export const QuanHe$QuanHe$len_a = (value) => value.len_a;
export const QuanHe$QuanHe$3 = (value) => value.len_a;
export const QuanHe$QuanHe$len_b = (value) => value.len_b;
export const QuanHe$QuanHe$4 = (value) => value.len_b;
export const QuanHe$QuanHe$a_can_b = (value) => value.a_can_b;
export const QuanHe$QuanHe$5 = (value) => value.a_can_b;
export const QuanHe$QuanHe$b_can_a = (value) => value.b_can_a;
export const QuanHe$QuanHe$6 = (value) => value.b_can_a;
export const QuanHe$QuanHe$ghi = (value) => value.ghi;
export const QuanHe$QuanHe$7 = (value) => value.ghi;

export class CongSinh extends $CustomType {}
export const Kieu$CongSinh = () => new CongSinh();
export const Kieu$isCongSinh = (value) => value instanceof CongSinh;

export class HopTac extends $CustomType {}
export const Kieu$HopTac = () => new HopTac();
export const Kieu$isHopTac = (value) => value instanceof HopTac;

export class HoiSinh extends $CustomType {}
export const Kieu$HoiSinh = () => new HoiSinh();
export const Kieu$isHoiSinh = (value) => value instanceof HoiSinh;

export class LoiDung extends $CustomType {}
export const Kieu$LoiDung = () => new LoiDung();
export const Kieu$isLoiDung = (value) => value instanceof LoiDung;

export class DoiTac extends $CustomType {
  constructor(quan_he, ma, nhan, can, duoc_can) {
    super();
    this.quan_he = quan_he;
    this.ma = ma;
    this.nhan = nhan;
    this.can = can;
    this.duoc_can = duoc_can;
  }
}
export const DoiTac$DoiTac = (quan_he, ma, nhan, can, duoc_can) =>
  new DoiTac(quan_he, ma, nhan, can, duoc_can);
export const DoiTac$isDoiTac = (value) => value instanceof DoiTac;
export const DoiTac$DoiTac$quan_he = (value) => value.quan_he;
export const DoiTac$DoiTac$0 = (value) => value.quan_he;
export const DoiTac$DoiTac$ma = (value) => value.ma;
export const DoiTac$DoiTac$1 = (value) => value.ma;
export const DoiTac$DoiTac$nhan = (value) => value.nhan;
export const DoiTac$DoiTac$2 = (value) => value.nhan;
export const DoiTac$DoiTac$can = (value) => value.can;
export const DoiTac$DoiTac$3 = (value) => value.can;
export const DoiTac$DoiTac$duoc_can = (value) => value.duoc_can;
export const DoiTac$DoiTac$4 = (value) => value.duoc_can;

export class HetThucAn extends $CustomType {}
export const LyDo$HetThucAn = () => new HetThucAn();
export const LyDo$isHetThucAn = (value) => value instanceof HetThucAn;

/**
 * Mất mọi đối tác bắt buộc theo một cơ chế (vd. mọi loài thụ phấn).
 */
export class MatDoiTac extends $CustomType {
  constructor(co_che, doi_tac) {
    super();
    this.co_che = co_che;
    this.doi_tac = doi_tac;
  }
}
export const LyDo$MatDoiTac = (co_che, doi_tac) =>
  new MatDoiTac(co_che, doi_tac);
export const LyDo$isMatDoiTac = (value) => value instanceof MatDoiTac;
export const LyDo$MatDoiTac$co_che = (value) => value.co_che;
export const LyDo$MatDoiTac$0 = (value) => value.co_che;
export const LyDo$MatDoiTac$doi_tac = (value) => value.doi_tac;
export const LyDo$MatDoiTac$1 = (value) => value.doi_tac;

export class Mang extends $CustomType {
  constructor(cay, con, lien_ket) {
    super();
    this.cay = cay;
    this.con = con;
    this.lien_ket = lien_ket;
  }
}
export const Mang$Mang = (cay, con, lien_ket) => new Mang(cay, con, lien_ket);
export const Mang$isMang = (value) => value instanceof Mang;
export const Mang$Mang$cay = (value) => value.cay;
export const Mang$Mang$0 = (value) => value.cay;
export const Mang$Mang$con = (value) => value.con;
export const Mang$Mang$1 = (value) => value.con;
export const Mang$Mang$lien_ket = (value) => value.lien_ket;
export const Mang$Mang$2 = (value) => value.lien_ket;

export function kieu(q) {
  let $ = q.len_a;
  let $1 = q.len_b;
  if ($ instanceof Loi) {
    if ($1 instanceof Loi) {
      let $2 = q.a_can_b && q.b_can_a;
      if ($2) {
        return new CongSinh();
      } else {
        return new HopTac();
      }
    } else if ($1 instanceof Hai) {
      return new LoiDung();
    } else {
      return new HoiSinh();
    }
  } else if ($ instanceof Hai) {
    return new LoiDung();
  } else if ($1 instanceof Hai) {
    return new LoiDung();
  } else {
    return new HoiSinh();
  }
}

export function kieu_sang_chuoi(k) {
  if (k instanceof CongSinh) {
    return "Cộng sinh (+/+, cả hai bắt buộc)";
  } else if (k instanceof HopTac) {
    return "Hợp tác (+/+, không bắt buộc cả hai)";
  } else if (k instanceof HoiSinh) {
    return "Hội sinh (+/0)";
  } else {
    return "Lợi dụng (+/−)";
  }
}

export function co_che_sang_chuoi(c) {
  if (c instanceof ThuPhan) {
    return "thụ phấn";
  } else if (c instanceof PhatTanHat) {
    return "phát tán hạt";
  } else if (c instanceof NamRe) {
    return "nấm rễ";
  } else if (c instanceof NuoiTrong) {
    return "nuôi trồng";
  } else if (c instanceof BaoVe) {
    return "bảo vệ";
  } else {
    return "kiếm ăn cùng";
  }
}

export function dau(t) {
  if (t instanceof Loi) {
    return "+";
  } else if (t instanceof TrungTinh) {
    return "0";
  } else {
    return "−";
  }
}

export function cac_kieu() {
  return toList([new CongSinh(), new HopTac(), new HoiSinh(), new LoiDung()]);
}

export function doi_tac(qs, ma) {
  return $list.filter_map(
    qs,
    (q) => {
      let $ = q.a === ma;
      let $1 = q.b === ma;
      if ($) {
        return new Ok(new DoiTac(q, q.b, q.len_a, q.a_can_b, q.b_can_a));
      } else if ($1) {
        return new Ok(new DoiTac(q, q.a, q.len_b, q.b_can_a, q.a_can_b));
      } else {
        return new Error(undefined);
      }
    },
  );
}

function mat_doi_tac(qs, ma, da_mat) {
  let _block;
  let _pipe = doi_tac(qs, ma);
  _block = $list.filter(_pipe, (d) => { return d.can; });
  let bat_buoc = _block;
  let _pipe$1 = bat_buoc;
  let _pipe$2 = $list.map(_pipe$1, (d) => { return d.quan_he.co_che; });
  let _pipe$3 = $list.unique(_pipe$2);
  return $list.find_map(
    _pipe$3,
    (c) => {
      let _block$1;
      let _pipe$4 = bat_buoc;
      _block$1 = $list.filter(
        _pipe$4,
        (d) => { return isEqual(d.quan_he.co_che, c); },
      );
      let cung = _block$1;
      let $ = $list.all(cung, (d) => { return $set.contains(da_mat, d.ma); });
      if ($) {
        return new Ok(
          new MatDoiTac(c, $list.map(cung, (d) => { return d.ma; })),
        );
      } else {
        return new Error(undefined);
      }
    },
  );
}

function lan(loop$luoi, loop$qs, loop$da_mat, loop$kq) {
  while (true) {
    let luoi = loop$luoi;
    let qs = loop$qs;
    let da_mat = loop$da_mat;
    let kq = loop$kq;
    let _block;
    let _pipe = luoi;
    let _pipe$1 = $dict.values(_pipe);
    let _pipe$2 = $list.filter(
      _pipe$1,
      (l) => { return !$set.contains(da_mat, l.ma); },
    );
    let _pipe$3 = $list.filter_map(
      _pipe$2,
      (l) => {
        let $ = (!isEqual(l.thuc_an, toList([]))) && $list.all(
          l.thuc_an,
          (_capture) => { return $set.contains(da_mat, _capture); },
        );
        let $1 = mat_doi_tac(qs, l.ma, da_mat);
        if ($) {
          return new Ok([l.ma, new HetThucAn()]);
        } else if ($1 instanceof Ok) {
          let ly_do = $1[0];
          return new Ok([l.ma, ly_do]);
        } else {
          return $1;
        }
      },
    );
    _block = $list.sort(
      _pipe$3,
      (x, y) => { return $string.compare(x[0], y[0]); },
    );
    let dot = _block;
    if (dot instanceof $Empty) {
      return kq;
    } else {
      loop$luoi = luoi;
      loop$qs = qs;
      loop$da_mat = $list.fold(
        dot,
        da_mat,
        (s, x) => { return $set.insert(s, x[0]); },
      );
      loop$kq = $list.append($list.reverse(dot), kq);
    }
  }
}

/**
 * Tuyệt chủng dây chuyền qua CẢ quan hệ ăn lẫn quan hệ hỗ trợ bắt buộc.
 *
 * Một loài mất khi:
 * - nó có ghi thức ăn và mọi nguồn thức ăn đều đã mất, hoặc
 * - với một cơ chế nào đó, nó phụ thuộc bắt buộc và mọi đối tác theo cơ
 *   chế đó đều đã mất. Cây sung cần ong sung để thụ phấn: mất ong sung
 *   thì sung không ra hạt, quần thể già dần rồi mất.
 *
 * Lặp tới khi không thêm loài nào. Trả về theo thứ tự biến mất.
 */
export function tuyet_chung_toan_dien(luoi, qs, ma) {
  let _pipe = lan(luoi, qs, $set.from_list(toList([ma])), toList([]));
  return $list.reverse(_pipe);
}

/**
 * Xếp hạng loài then chốt khi tính cả quan hệ hỗ trợ bắt buộc:
 * #(mã, số loài kéo theo khi tính cộng sinh, số loài kéo theo chỉ qua
 * lưới thức ăn).
 */
export function then_chot(luoi, qs) {
  let _pipe = luoi;
  let _pipe$1 = $dict.keys(_pipe);
  let _pipe$2 = $list.map(
    _pipe$1,
    (ma) => {
      return [
        ma,
        $list.length(tuyet_chung_toan_dien(luoi, qs, ma)),
        $list.length($lta.tuyet_chung_day_chuyen(luoi, ma)),
      ];
    },
  );
  return $list.sort(
    _pipe$2,
    (x, y) => {
      let _pipe$3 = $int.compare(y[1], x[1]);
      let _pipe$4 = $order.break_tie(
        _pipe$3,
        $int.compare(y[1] - y[2], x[1] - x[2]),
      );
      return $order.break_tie(_pipe$4, $string.compare(x[0], y[0]));
    },
  );
}

/**
 * Dựng mạng thụ phấn. Quy ước: bên `a` là loài thụ phấn, `b` là cây.
 */
export function mang_thu_phan(qs) {
  let tp = $list.filter(qs, (q) => { return q.co_che instanceof ThuPhan; });
  let _block;
  let _pipe = tp;
  let _pipe$1 = $list.map(_pipe, (q) => { return [q.b, q.a]; });
  _block = $set.from_list(_pipe$1);
  let lk = _block;
  let theo_bac = (ds, bac) => {
    let _pipe$2 = ds;
    let _pipe$3 = $list.unique(_pipe$2);
    return $list.sort(
      _pipe$3,
      (x, y) => {
        let _pipe$4 = $int.compare(bac(y), bac(x));
        return $order.break_tie(_pipe$4, $string.compare(x, y));
      },
    );
  };
  let cay = $list.map(tp, (q) => { return q.b; });
  let con = $list.map(tp, (q) => { return q.a; });
  let bac_cay = (c) => { return $list.count(tp, (q) => { return q.b === c; }); };
  let bac_con = (c) => { return $list.count(tp, (q) => { return q.a === c; }); };
  return new Mang(theo_bac(cay, bac_cay), theo_bac(con, bac_con), lk);
}

export function co_lien_ket(m, cay, con) {
  return $set.contains(m.lien_ket, [cay, con]);
}

/**
 * Độ kết nối C = L / (số cây × số loài thụ phấn).
 */
export function do_ket_noi(m) {
  let o = $list.length(m.cay) * $list.length(m.con);
  if (o === 0) {
    return 0.0;
  } else {
    return divideFloat($int.to_float($set.size(m.lien_ket)), $int.to_float(o));
  }
}

function tap(m, goc, ben_kia, khoa) {
  let _pipe = ben_kia;
  let _pipe$1 = $list.filter(
    _pipe,
    (k) => { return $set.contains(m.lien_ket, khoa(goc, k)); },
  );
  return $set.from_list(_pipe$1);
}

function cap_diem(ds) {
  let _pipe = $list.combination_pairs(ds);
  return $list.map(
    _pipe,
    (cap) => {
      let a;
      let b;
      a = cap[0];
      b = cap[1];
      let _block;
      let $1 = $set.size(a) >= $set.size(b);
      if ($1) {
        _block = [a, b];
      } else {
        _block = [b, a];
      }
      let $ = _block;
      let lon;
      let nho;
      lon = $[0];
      nho = $[1];
      let $2 = ($set.size(lon) === $set.size(nho)) || ($set.size(nho) === 0);
      if ($2) {
        return 0.0;
      } else {
        return divideFloat(
          $int.to_float($set.size($set.intersection(lon, nho))),
          $int.to_float($set.size(nho))
        );
      }
    },
  );
}

/**
 * Độ lồng NODF (Almeida-Neto và cộng sự, 2008), thang 0–100.
 *
 * Mạng lồng nhau (nested): loài chuyên hóa chỉ dùng những đối tác mà loài
 * đa năng cũng dùng. Với mỗi cặp hàng (i, j) có bậc i > bậc j, điểm là tỉ
 * lệ liên kết của j trùng với i; bậc bằng nhau thì điểm 0. NODF là trung
 * bình trên mọi cặp hàng và mọi cặp cột.
 */
export function nodf(m) {
  let hang = $list.map(
    m.cay,
    (c) => { return tap(m, c, m.con, (x, y) => { return [x, y]; }); },
  );
  let cot = $list.map(
    m.con,
    (c) => { return tap(m, c, m.cay, (x, y) => { return [y, x]; }); },
  );
  let cap = $list.append(cap_diem(hang), cap_diem(cot));
  if (cap instanceof $Empty) {
    return 0.0;
  } else {
    return divideFloat(
      (100.0 * $float.sum(cap)),
      $int.to_float($list.length(cap))
    );
  }
}

/**
 * Đường cong sức chịu đựng (Memmott và cộng sự, 2004): xóa dần loài thụ
 * phấn theo `thu_tu`, sau mỗi lần xóa đếm số cây không còn loài thụ phấn
 * nào. Trả về danh sách #(loài vừa xóa, số cây mất hết thụ phấn).
 */
export function suc_chiu_dung(m, thu_tu) {
  let _pipe = thu_tu;
  let _pipe$1 = $list.scan(
    _pipe,
    ["", $set.new$()],
    (acc, con) => { return [con, $set.insert(acc[1], con)]; },
  );
  return $list.map(
    _pipe$1,
    (x) => {
      let con;
      let da_xoa;
      con = x[0];
      da_xoa = x[1];
      let mo_coi = $list.count(
        m.cay,
        (c) => {
          return $list.all(
            m.con,
            (p) => { return !co_lien_ket(m, c, p) || $set.contains(da_xoa, p); },
          );
        },
      );
      return [con, mo_coi];
    },
  );
}
