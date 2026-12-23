import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import * as $order from "../../gleam_stdlib/gleam/order.mjs";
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
  isEqual,
} from "../gleam.mjs";

const FILEPATH = "src/sinh_quyen/ma_tran.gleam";

export class TriRieng extends $CustomType {
  constructor(phan_thuc, vec) {
    super();
    this.phan_thuc = phan_thuc;
    this.vec = vec;
  }
}
export const TriRieng$TriRieng = (phan_thuc, vec) =>
  new TriRieng(phan_thuc, vec);
export const TriRieng$isTriRieng = (value) => value instanceof TriRieng;
export const TriRieng$TriRieng$phan_thuc = (value) => value.phan_thuc;
export const TriRieng$TriRieng$0 = (value) => value.phan_thuc;
export const TriRieng$TriRieng$vec = (value) => value.vec;
export const TriRieng$TriRieng$1 = (value) => value.vec;

const so_buoc_toi_da = 60;

/**
 * [tu, den)
 */
export function day(tu, den) {
  let $ = tu >= den;
  if ($) {
    return toList([]);
  } else {
    let _pipe = $int.range(
      tu,
      den,
      toList([]),
      (acc, i) => { return listPrepend(i, acc); },
    );
    return $list.reverse(_pipe);
  }
}

export function don_vi(n) {
  let _pipe = day(0, n);
  return $list.map(
    _pipe,
    (i) => {
      let _pipe$1 = day(0, n);
      return $list.map(
        _pipe$1,
        (j) => {
          let $ = i === j;
          if ($) {
            return 1.0;
          } else {
            return 0.0;
          }
        },
      );
    },
  );
}

export function chuyen_vi(a) {
  return $list.transpose(a);
}

export function tich_vo_huong(a, b) {
  return $list.fold(
    $list.zip(a, b),
    0.0,
    (s, c) => { return s + (c[0] * c[1]); },
  );
}

export function nhan_vec(a, v) {
  return $list.map(a, (_capture) => { return tich_vo_huong(_capture, v); });
}

export function nhan(a, b) {
  let bt = chuyen_vi(b);
  return $list.map(
    a,
    (hang) => {
      return $list.map(
        bt,
        (_capture) => { return tich_vo_huong(hang, _capture); },
      );
    },
  );
}

export function cong(a, b) {
  return $list.map2(
    a,
    b,
    (x, y) => { return $list.map2(x, y, (p, q) => { return p + q; }); },
  );
}

export function nhan_so(a, k) {
  return $list.map(
    a,
    (_capture) => { return $list.map(_capture, (x) => { return x * k; }); },
  );
}

/**
 * Chuẩn vô cùng: tổng trị tuyệt đối lớn nhất của một hàng.
 */
export function chuan_vo_cung(a) {
  return $list.fold(
    a,
    0.0,
    (m, hang) => {
      return $float.max(
        m,
        $list.fold(
          hang,
          0.0,
          (s, x) => { return s + $float.absolute_value(x); },
        ),
      );
    },
  );
}

export function chuan(v) {
  let $ = $float.square_root(tich_vo_huong(v, v));
  let c;
  if ($ instanceof Ok) {
    c = $[0];
  } else {
    throw makeError(
      "let_assert",
      FILEPATH,
      "sinh_quyen/ma_tran",
      73,
      "chuan",
      "Pattern match failed, no pattern matched the value.",
      {
        value: $,
        start: 1770,
        end: 1827,
        pattern_start: 1781,
        pattern_end: 1786
      }
    )
  }
  return c;
}

export function phan_tu(a, i, j) {
  let _pipe = a;
  let _pipe$1 = $list.drop(_pipe, i);
  let _pipe$2 = $list.first(_pipe$1);
  let _pipe$3 = $result.unwrap(_pipe$2, toList([]));
  let _pipe$4 = $list.drop(_pipe$3, j);
  let _pipe$5 = $list.first(_pipe$4);
  return $result.unwrap(_pipe$5, 0.0);
}

export function duong_cheo(a) {
  return $list.index_map(
    a,
    (hang, i) => {
      let _pipe = $list.drop(hang, i);
      let _pipe$1 = $list.first(_pipe);
      return $result.unwrap(_pipe$1, 0.0);
    },
  );
}

function dau(h) {
  let _pipe = $list.first(h);
  return $result.unwrap(_pipe, 0.0);
}

/**
 * Bỏ đúng MỘT lần xuất hiện của `x` (so sánh theo giá trị).
 * 
 * @ignore
 */
function bo_mot(ds, x) {
  if (ds instanceof $Empty) {
    return ds;
  } else {
    let d = ds.head;
    if (isEqual(d, x)) {
      let duoi = ds.tail;
      return duoi;
    } else {
      let d = ds.head;
      let duoi = ds.tail;
      return listPrepend(d, bo_mot(duoi, x));
    }
  }
}

/**
 * Khử xuôi. Trả về các hàng đã chuẩn hóa (phần tử trụ = 1), theo thứ tự.
 * 
 * @ignore
 */
function khu(loop$hang, loop$xong) {
  while (true) {
    let hang = loop$hang;
    let xong = loop$xong;
    if (hang instanceof $Empty) {
      return new Ok($list.reverse(xong));
    } else {
      let $ = $list.reduce(
        hang,
        (a, b) => {
          let $1 = $float.absolute_value(dau(b)) > $float.absolute_value(dau(a));
          if ($1) {
            return b;
          } else {
            return a;
          }
        },
      );
      let tru;
      if ($ instanceof Ok) {
        tru = $[0];
      } else {
        throw makeError(
          "let_assert",
          FILEPATH,
          "sinh_quyen/ma_tran",
          106,
          "khu",
          "Pattern match failed, no pattern matched the value.",
          {
            value: $,
            start: 2764,
            end: 2967,
            pattern_start: 2775,
            pattern_end: 2782
          }
        )
      }
      let p = dau(tru);
      let $1 = $float.absolute_value(p) < 1e-14;
      if ($1) {
        return new Error(undefined);
      } else {
        let tru_chuan = $list.map(tru, (x) => { return divideFloat(x, p); });
        let _block;
        let _pipe = bo_mot(hang, tru);
        _block = $list.map(
          _pipe,
          (h) => {
            let f = dau(h);
            let _pipe$1 = $list.map2(
              h,
              tru_chuan,
              (x, y) => { return x - (f * y); },
            );
            return $list.drop(_pipe$1, 1);
          },
        );
        let con = _block;
        loop$hang = con;
        loop$xong = listPrepend(tru_chuan, xong);
      }
    }
  }
}

/**
 * Thế ngược. Hàng thứ k (từ 0) có dạng [1, a_{k,k+1}, …, a_{k,n-1}, b_k]
 * nhưng mỗi hàng đã bị cắt bớt k phần tử đầu khi khử.
 * 
 * @ignore
 */
function the_nguoc(hang) {
  return $list.fold(
    $list.reverse(hang),
    toList([]),
    (nghiem, h) => {
      let $ = $list.last(h);
      let b;
      if ($ instanceof Ok) {
        b = $[0];
      } else {
        throw makeError(
          "let_assert",
          FILEPATH,
          "sinh_quyen/ma_tran",
          150,
          "the_nguoc",
          "Pattern match failed, no pattern matched the value.",
          {
            value: $,
            start: 4066,
            end: 4097,
            pattern_start: 4077,
            pattern_end: 4082
          }
        )
      }
      let _block;
      let _pipe = h;
      let _pipe$1 = $list.drop(_pipe, 1);
      _block = $list.take(_pipe$1, $list.length(nghiem));
      let he_so = _block;
      return listPrepend(b - tich_vo_huong(he_so, nghiem), nghiem);
    },
  );
}

/**
 * Giải A·x = b bằng khử Gauss có chọn phần tử trụ. Error nếu suy biến.
 */
export function giai(a, b) {
  let mo_rong = $list.map2(
    a,
    b,
    (hang, bi) => { return $list.append(hang, toList([bi])); },
  );
  return $result.try$(
    khu(mo_rong, toList([])),
    (tam_giac) => { return new Ok(the_nguoc(tam_giac)); },
  );
}

function mu_taylor(a, n) {
  let _block;
  let _pipe = day(1, 9);
  _block = $list.fold(
    _pipe,
    [don_vi(n), don_vi(n)],
    (acc, k) => {
      let tong;
      let so_hang;
      tong = acc[0];
      so_hang = acc[1];
      let so_hang$1 = nhan_so(
        nhan(so_hang, a),
        divideFloat(1.0, $int.to_float(k)),
      );
      return [cong(tong, so_hang$1), so_hang$1];
    },
  );
  let $ = _block;
  let tong;
  tong = $[0];
  return tong;
}

function max_abs(a) {
  return $list.fold(
    a,
    0.0,
    (m, h) => {
      return $list.fold(
        h,
        m,
        (m2, x) => { return $float.max(m2, $float.absolute_value(x)); },
      );
    },
  );
}

function chuan_hoa(v) {
  let c = $float.max(chuan(v), 1e-300);
  return $list.map(v, (x) => { return divideFloat(x, c); });
}

export function ln(x) {
  let $ = $float.logarithm(x);
  let v;
  if ($ instanceof Ok) {
    v = $[0];
  } else {
    throw makeError(
      "let_assert",
      FILEPATH,
      "sinh_quyen/ma_tran",
      253,
      "ln",
      "Pattern match failed, no pattern matched the value.",
      {
        value: $,
        start: 7518,
        end: 7555,
        pattern_start: 7529,
        pattern_end: 7534
      }
    )
  }
  return v;
}

function binh_phuong(loop$e, loop$con, loop$thang) {
  while (true) {
    let e = loop$e;
    let con = loop$con;
    let thang = loop$thang;
    if (con === 0) {
      return [e, thang];
    } else {
      let e2 = nhan(e, e);
      let m = $float.max(max_abs(e2), 1e-300);
      loop$e = nhan_so(e2, divideFloat(1.0, m));
      loop$con = con - 1;
      loop$thang = (2.0 * thang) + ln(m);
    }
  }
}

/**
 * Trả về (log tốc độ tăng trung bình mỗi lần nhân, véc-tơ cuối).
 * Bỏ nửa đầu số lần lặp (giai đoạn hội tụ).
 * 
 * @ignore
 */
function lap_luy_thua(loop$e, loop$v, loop$i, loop$so_lan, loop$logs) {
  while (true) {
    let e = loop$e;
    let v = loop$v;
    let i = loop$i;
    let so_lan = loop$so_lan;
    let logs = loop$logs;
    let $ = i >= so_lan;
    if ($) {
      let giu = $list.take(logs, globalThis.Math.trunc(so_lan / 2));
      return [divideFloat($float.sum(giu), $int.to_float($list.length(giu))), v];
    } else {
      let w = nhan_vec(e, v);
      let c = $float.max(chuan(w), 1e-300);
      loop$e = e;
      loop$v = $list.map(w, (x) => { return divideFloat(x, c); });
      loop$i = i + 1;
      loop$so_lan = so_lan;
      loop$logs = listPrepend(ln(c), logs);
    }
  }
}

/**
 * Phần thực lớn nhất của các trị riêng của J.
 *
 * Lặp lũy thừa trên E = exp(J·T): trị riêng của E là e^{λT}, nên trị
 * riêng có |·| lớn nhất của E ứng với λ có PHẦN THỰC lớn nhất của J
 * (lặp lũy thừa thẳng trên J chỉ tìm được λ có |λ| lớn nhất).
 *
 * exp(J·T) tính bằng chia nhỏ rồi bình phương: exp(JΔ) bằng chuỗi Taylor
 * với ‖JΔ‖ ≤ 1/2, rồi bình phương k lần. Sau mỗi lần bình phương chia cho
 * phần tử lớn nhất và cộng log vào `thang` để tránh tràn số. Với cặp trị
 * riêng phức, véc-tơ quay vòng nên lấy trung bình tốc độ tăng qua nhiều lần.
 */
export function phai_nhat(j) {
  let n = $list.length(j);
  let chuan_j = $float.max(chuan_vo_cung(j), 1e-12);
  let delta = divideFloat(0.5, chuan_j);
  let k = 7;
  let t = delta * $int.to_float($int.bitwise_shift_left(1, k));
  let $ = binh_phuong(mu_taylor(nhan_so(j, delta), n), k, 0.0);
  let e;
  let thang;
  e = $[0];
  thang = $[1];
  let _block;
  let _pipe = day(0, n);
  _block = $list.map(
    _pipe,
    (i) => { return 1.0 + ($int.to_float(i % 7) * 0.1); },
  );
  let v0 = _block;
  let $1 = lap_luy_thua(e, chuan_hoa(v0), 0, 400, toList([]));
  let toc_do;
  let v;
  toc_do = $1[0];
  v = $1[1];
  return new TriRieng(
    divideFloat((toc_do + thang), t),
    $list.map(v, $float.absolute_value),
  );
}

function p_cong(a, b) {
  return [a[0] + b[0], a[1] + b[1]];
}

function p_tru(a, b) {
  return [a[0] - b[0], a[1] - b[1]];
}

function p_nhan(a, b) {
  return [(a[0] * b[0]) - (a[1] * b[1]), (a[0] * b[1]) + (a[1] * b[0])];
}

function p_lien_hop(a) {
  return [a[0], 0.0 - a[1]];
}

function p_am(a) {
  return [0.0 - a[0], 0.0 - a[1]];
}

function p_chia_thuc(a, r) {
  return [divideFloat(a[0], r), divideFloat(a[1], r)];
}

function can_bac_hai(x) {
  let _pipe = $float.square_root($float.max(x, 0.0));
  return $result.unwrap(_pipe, 0.0);
}

function p_mo_dun(a) {
  return can_bac_hai((a[0] * a[0]) + (a[1] * a[1]));
}

/**
 * Căn bậc hai chính của số phức.
 * 
 * @ignore
 */
function p_can(z) {
  let r = p_mo_dun(z);
  let a = can_bac_hai((r + z[0]) / 2.0);
  let b = can_bac_hai((r - z[0]) / 2.0);
  let $ = z[1] < 0.0;
  if ($) {
    return [a, 0.0 - b];
  } else {
    return [a, b];
  }
}

/**
 * Đặt đúng 0 cho các phần tử cột `cot` từ hàng `tu` trở xuống (đã khử).
 * 
 * @ignore
 */
function lam_sach_duoi(a, cot, tu) {
  return $list.index_map(
    a,
    (hang, i) => {
      let $ = i >= tu;
      if ($) {
        return $list.index_map(
          hang,
          (x, k) => {
            let $1 = k === cot;
            if ($1) {
              return 0.0;
            } else {
              return x;
            }
          },
        );
      } else {
        return hang;
      }
    },
  );
}

function lay_tai(xs, i) {
  let $ = $list.drop(xs, i);
  let x;
  if ($ instanceof $Empty) {
    throw makeError(
      "let_assert",
      FILEPATH,
      "sinh_quyen/ma_tran",
      407,
      "lay_tai",
      "Pattern match failed, no pattern matched the value.",
      {
        value: $,
        start: 12270,
        end: 12307,
        pattern_start: 12281,
        pattern_end: 12288
      }
    )
  } else {
    x = $.head;
  }
  return x;
}

function lay_hang(a, i) {
  return lay_tai(a, i);
}

function doi_hang(a, i, k) {
  let hi = lay_tai(a, i);
  let hk = lay_tai(a, k);
  return $list.index_map(
    a,
    (h, t) => {
      let $ = t === i;
      let $1 = t === k;
      if ($) {
        return hk;
      } else if ($1) {
        return hi;
      } else {
        return h;
      }
    },
  );
}

function doi_cho(xs, i, k) {
  return doi_hang(xs, i, k);
}

function buoc_hessenberg(a, m) {
  let cot = $list.map(a, (hang) => { return lay_tai(hang, m - 1); });
  let $ = $list.index_fold(
    cot,
    [m, 0.0],
    (acc, v, i) => {
      let $1 = (i >= m) && ($float.absolute_value(v) > $float.absolute_value(
        acc[1],
      ));
      if ($1) {
        return [i, v];
      } else {
        return acc;
      }
    },
  );
  let i_tru;
  let tru;
  i_tru = $[0];
  tru = $[1];
  let _block;
  let $1 = i_tru === m;
  if ($1) {
    _block = a;
  } else {
    let _pipe = a;
    let _pipe$1 = doi_hang(_pipe, i_tru, m);
    _block = $list.map(_pipe$1, (h) => { return doi_cho(h, i_tru, m); });
  }
  let a$1 = _block;
  let $2 = tru === 0.0;
  if ($2) {
    return a$1;
  } else {
    let hang_m = lay_hang(a$1, m);
    let ys = $list.index_map(
      a$1,
      (hang, i) => {
        let $3 = i > m;
        if ($3) {
          return divideFloat(lay_tai(hang, m - 1), tru);
        } else {
          return 0.0;
        }
      },
    );
    let a$2 = $list.map2(
      a$1,
      ys,
      (hang, y) => {
        let $3 = y === 0.0;
        if ($3) {
          return hang;
        } else {
          return $list.map2(hang, hang_m, (x, xm) => { return x - (y * xm); });
        }
      },
    );
    let _pipe = $list.map(
      a$2,
      (hang) => {
        let them = tich_vo_huong(hang, ys);
        return $list.index_map(
          hang,
          (x, k) => {
            let $3 = k === m;
            if ($3) {
              return x + them;
            } else {
              return x;
            }
          },
        );
      },
    );
    return lam_sach_duoi(_pipe, m - 1, m + 1);
  }
}

/**
 * Đưa về dạng Hessenberg trên bằng biến đổi đồng dạng sơ cấp có chọn trụ.
 */
export function hessenberg(a) {
  let n = $list.length(a);
  let _pipe = day(1, n - 1);
  return $list.fold(_pipe, a, (a, m) => { return buoc_hessenberg(a, m); });
}

/**
 * Vị trí k đầu tiên (tính từ dưới) mà H[k+1][k] coi như bằng 0.
 * 
 * @ignore
 */
function cho_tach(h, chuan_h) {
  let cheo = $list.index_map(h, (hang, i) => { return lay_tai(hang, i); });
  let phu = $list.index_map(
    $list.drop(h, 1),
    (hang, i) => { return lay_tai(hang, i); },
  );
  let _pipe = $list.zip($list.zip(cheo, $list.drop(cheo, 1)), phu);
  let _pipe$1 = $list.index_map(_pipe, (c, k) => { return [k, c]; });
  let _pipe$2 = $list.reverse(_pipe$1);
  let _pipe$3 = $list.find(
    _pipe$2,
    (c) => {
      let a;
      let b;
      let s;
      s = c[1][1];
      a = c[1][0][0];
      b = c[1][0][1];
      let thang = p_mo_dun(a) + p_mo_dun(b);
      let _block;
      let $ = thang === 0.0;
      if ($) {
        _block = chuan_h;
      } else {
        _block = thang;
      }
      let thang$1 = _block;
      return p_mo_dun(s) <= (1e-15 * thang$1);
    },
  );
  return $result.map(_pipe$3, (c) => { return c[0]; });
}

function tri_rieng_2x2(a, b, c, d) {
  let nua_vet = p_chia_thuc(p_cong(a, d), 2.0);
  let lech = p_chia_thuc(p_tru(a, d), 2.0);
  let can = p_can(p_cong(p_nhan(lech, lech), p_nhan(b, c)));
  return toList([p_cong(nua_vet, can), p_tru(nua_vet, can)]);
}

/**
 * Dịch chuyển Wilkinson; cứ 11 bước không tách được thì dùng dịch chuyển
 * "ngoại lệ" để phá chu trình.
 * 
 * @ignore
 */
function dich(h, n, lan) {
  let $ = $list.drop(h, n - 2);
  let h1;
  let h2;
  if ($ instanceof $Empty) {
    throw makeError(
      "let_assert",
      FILEPATH,
      "sinh_quyen/ma_tran",
      487,
      "dich",
      "Pattern match failed, no pattern matched the value.",
      {
        value: $,
        start: 14778,
        end: 14819,
        pattern_start: 14789,
        pattern_end: 14797
      }
    )
  } else {
    let $1 = $.tail;
    if ($1 instanceof $Empty) {
      throw makeError(
        "let_assert",
        FILEPATH,
        "sinh_quyen/ma_tran",
        487,
        "dich",
        "Pattern match failed, no pattern matched the value.",
        {
          value: $,
          start: 14778,
          end: 14819,
          pattern_start: 14789,
          pattern_end: 14797
        }
      )
    } else {
      let $2 = $1.tail;
      if ($2 instanceof $Empty) {
        h1 = $.head;
        h2 = $1.head;
      } else {
        throw makeError(
          "let_assert",
          FILEPATH,
          "sinh_quyen/ma_tran",
          487,
          "dich",
          "Pattern match failed, no pattern matched the value.",
          {
            value: $,
            start: 14778,
            end: 14819,
            pattern_start: 14789,
            pattern_end: 14797
          }
        )
      }
    }
  }
  let a = lay_tai(h1, n - 2);
  let b = lay_tai(h1, n - 1);
  let c = lay_tai(h2, n - 2);
  let d = lay_tai(h2, n - 1);
  let $3 = (lan > 0) && ((lan % 11) === 0);
  if ($3) {
    return p_cong(d, [0.75 * p_mo_dun(c), 0.5 * p_mo_dun(c)]);
  } else {
    let $4 = tri_rieng_2x2(a, b, c, d);
    let l1;
    let l2;
    if ($4 instanceof $Empty) {
      throw makeError(
        "let_assert",
        FILEPATH,
        "sinh_quyen/ma_tran",
        495,
        "dich",
        "Pattern match failed, no pattern matched the value.",
        {
          value: $4,
          start: 15057,
          end: 15104,
          pattern_start: 15068,
          pattern_end: 15076
        }
      )
    } else {
      let $5 = $4.tail;
      if ($5 instanceof $Empty) {
        throw makeError(
          "let_assert",
          FILEPATH,
          "sinh_quyen/ma_tran",
          495,
          "dich",
          "Pattern match failed, no pattern matched the value.",
          {
            value: $4,
            start: 15057,
            end: 15104,
            pattern_start: 15068,
            pattern_end: 15076
          }
        )
      } else {
        let $6 = $5.tail;
        if ($6 instanceof $Empty) {
          l1 = $4.head;
          l2 = $5.head;
        } else {
          throw makeError(
            "let_assert",
            FILEPATH,
            "sinh_quyen/ma_tran",
            495,
            "dich",
            "Pattern match failed, no pattern matched the value.",
            {
              value: $4,
              start: 15057,
              end: 15104,
              pattern_start: 15068,
              pattern_end: 15076
            }
          )
        }
      }
    }
    let $7 = p_mo_dun(p_tru(l1, d)) <= p_mo_dun(p_tru(l2, d));
    if ($7) {
      return l1;
    } else {
      return l2;
    }
  }
}

/**
 * Một bước QR: H − μI = QR (n − 1 phép quay Givens), H ← RQ + μI.
 * 
 * @ignore
 */
function buoc_qr(h, mu) {
  let b = $list.index_map(
    h,
    (hang, i) => {
      return $list.index_map(
        hang,
        (x, k) => {
          let $ = i === k;
          if ($) {
            return p_tru(x, mu);
          } else {
            return x;
          }
        },
      );
    },
  );
  let dau$1;
  let con;
  if (b instanceof $Empty) {
    throw makeError(
      "let_assert",
      FILEPATH,
      "sinh_quyen/ma_tran",
      516,
      "buoc_qr",
      "Pattern match failed, no pattern matched the value.",
      {
        value: b,
        start: 15632,
        end: 15659,
        pattern_start: 15643,
        pattern_end: 15655
      }
    )
  } else {
    dau$1 = b.head;
    con = b.tail;
  }
  let $ = $list.index_fold(
    con,
    [toList([]), toList([]), dau$1],
    (acc, hang, k) => {
      let r;
      let qs;
      let tren;
      r = acc[0];
      qs = acc[1];
      tren = acc[2];
      let x = lay_tai(tren, k);
      let y = lay_tai(hang, k);
      let rr = can_bac_hai(
        (p_mo_dun(x) * p_mo_dun(x)) + (p_mo_dun(y) * p_mo_dun(y)),
      );
      let _block;
      let $2 = rr === 0.0;
      if ($2) {
        _block = [[1.0, 0.0], [0.0, 0.0]];
      } else {
        _block = [p_chia_thuc(x, rr), p_chia_thuc(y, rr)];
      }
      let $1 = _block;
      let c;
      let s;
      c = $1[0];
      s = $1[1];
      let cl = p_lien_hop(c);
      let sl = p_lien_hop(s);
      let moi = $list.map2(
        tren,
        hang,
        (u, v) => { return p_cong(p_nhan(cl, u), p_nhan(sl, v)); },
      );
      let duoi = $list.map2(
        tren,
        hang,
        (u, v) => { return p_cong(p_nhan(p_am(s), u), p_nhan(c, v)); },
      );
      return [listPrepend(moi, r), listPrepend([c, s], qs), duoi];
    },
  );
  let r_nguoc;
  let quay_nguoc;
  let cuoi;
  r_nguoc = $[0];
  quay_nguoc = $[1];
  cuoi = $[2];
  let r = $list.reverse(listPrepend(cuoi, r_nguoc));
  let quay = $list.reverse(quay_nguoc);
  return $list.index_map(
    r,
    (hang, i) => {
      let e0;
      let phan_con;
      if (hang instanceof $Empty) {
        throw makeError(
          "let_assert",
          FILEPATH,
          "sinh_quyen/ma_tran",
          542,
          "buoc_qr",
          "Pattern match failed, no pattern matched the value.",
          {
            value: hang,
            start: 16631,
            end: 16665,
            pattern_start: 16642,
            pattern_end: 16658
          }
        )
      } else {
        e0 = hang.head;
        phan_con = hang.tail;
      }
      let _block;
      let _pipe = $list.zip(phan_con, quay);
      _block = $list.fold(
        _pipe,
        [toList([]), e0],
        (acc, c) => {
          let ra;
          let x;
          ra = acc[0];
          x = acc[1];
          let y;
          let cq;
          let sq;
          y = c[0];
          cq = c[1][0];
          sq = c[1][1];
          let moi = p_cong(p_nhan(x, cq), p_nhan(y, sq));
          let mang = p_cong(
            p_nhan(x, p_am(p_lien_hop(sq))),
            p_nhan(y, p_lien_hop(cq)),
          );
          return [listPrepend(moi, ra), mang];
        },
      );
      let $1 = _block;
      let ra_nguoc;
      let mang;
      ra_nguoc = $1[0];
      mang = $1[1];
      let _pipe$1 = $list.reverse(listPrepend(mang, ra_nguoc));
      return $list.index_map(
        _pipe$1,
        (x, k) => {
          let $2 = i === k;
          if ($2) {
            return p_cong(x, mu);
          } else {
            return x;
          }
        },
      );
    },
  );
}

function lap_nghich_dao(a, v, con) {
  if (con === 0) {
    return new Ok(v);
  } else {
    return $result.try$(
      giai(a, v),
      (x) => { return lap_nghich_dao(a, chuan_hoa(x), con - 1); },
    );
  }
}

function giai_khoi(loop$h, loop$chuan_h, loop$lan) {
  while (true) {
    let h = loop$h;
    let chuan_h = loop$chuan_h;
    let lan = loop$lan;
    if (h instanceof $Empty) {
      return h;
    } else {
      let $ = h.head;
      if ($ instanceof $Empty) {
        let n = $list.length(h);
        let $1 = cho_tach(h, chuan_h);
        if ($1 instanceof Ok) {
          let k = $1[0];
          let _block;
          let _pipe = h;
          let _pipe$1 = $list.take(_pipe, k + 1);
          _block = $list.map(
            _pipe$1,
            (_capture) => { return $list.take(_capture, k + 1); },
          );
          let tren = _block;
          let _block$1;
          let _pipe$2 = h;
          let _pipe$3 = $list.drop(_pipe$2, k + 1);
          _block$1 = $list.map(
            _pipe$3,
            (_capture) => { return $list.drop(_capture, k + 1); },
          );
          let duoi = _block$1;
          return $list.append(
            giai_khoi(tren, chuan_h, 0),
            giai_khoi(duoi, chuan_h, 0),
          );
        } else {
          let $2 = lan >= so_buoc_toi_da * n;
          if ($2) {
            return $list.index_map(h, (hang, i) => { return lay_tai(hang, i); });
          } else {
            loop$h = buoc_qr(h, dich(h, n, lan));
            loop$chuan_h = chuan_h;
            loop$lan = lan + 1;
          }
        }
      } else {
        let $1 = h.tail;
        if ($1 instanceof $Empty) {
          let $2 = $.tail;
          if ($2 instanceof $Empty) {
            let a = $.head;
            return toList([a]);
          } else {
            let n = $list.length(h);
            let $3 = cho_tach(h, chuan_h);
            if ($3 instanceof Ok) {
              let k = $3[0];
              let _block;
              let _pipe = h;
              let _pipe$1 = $list.take(_pipe, k + 1);
              _block = $list.map(
                _pipe$1,
                (_capture) => { return $list.take(_capture, k + 1); },
              );
              let tren = _block;
              let _block$1;
              let _pipe$2 = h;
              let _pipe$3 = $list.drop(_pipe$2, k + 1);
              _block$1 = $list.map(
                _pipe$3,
                (_capture) => { return $list.drop(_capture, k + 1); },
              );
              let duoi = _block$1;
              return $list.append(
                giai_khoi(tren, chuan_h, 0),
                giai_khoi(duoi, chuan_h, 0),
              );
            } else {
              let $4 = lan >= so_buoc_toi_da * n;
              if ($4) {
                return $list.index_map(
                  h,
                  (hang, i) => { return lay_tai(hang, i); },
                );
              } else {
                loop$h = buoc_qr(h, dich(h, n, lan));
                loop$chuan_h = chuan_h;
                loop$lan = lan + 1;
              }
            }
          }
        } else {
          let $2 = $.tail;
          if ($2 instanceof $Empty) {
            let n = $list.length(h);
            let $3 = cho_tach(h, chuan_h);
            if ($3 instanceof Ok) {
              let k = $3[0];
              let _block;
              let _pipe = h;
              let _pipe$1 = $list.take(_pipe, k + 1);
              _block = $list.map(
                _pipe$1,
                (_capture) => { return $list.take(_capture, k + 1); },
              );
              let tren = _block;
              let _block$1;
              let _pipe$2 = h;
              let _pipe$3 = $list.drop(_pipe$2, k + 1);
              _block$1 = $list.map(
                _pipe$3,
                (_capture) => { return $list.drop(_capture, k + 1); },
              );
              let duoi = _block$1;
              return $list.append(
                giai_khoi(tren, chuan_h, 0),
                giai_khoi(duoi, chuan_h, 0),
              );
            } else {
              let $4 = lan >= so_buoc_toi_da * n;
              if ($4) {
                return $list.index_map(
                  h,
                  (hang, i) => { return lay_tai(hang, i); },
                );
              } else {
                loop$h = buoc_qr(h, dich(h, n, lan));
                loop$chuan_h = chuan_h;
                loop$lan = lan + 1;
              }
            }
          } else {
            let $3 = $1.head;
            if ($3 instanceof $Empty) {
              let n = $list.length(h);
              let $4 = cho_tach(h, chuan_h);
              if ($4 instanceof Ok) {
                let k = $4[0];
                let _block;
                let _pipe = h;
                let _pipe$1 = $list.take(_pipe, k + 1);
                _block = $list.map(
                  _pipe$1,
                  (_capture) => { return $list.take(_capture, k + 1); },
                );
                let tren = _block;
                let _block$1;
                let _pipe$2 = h;
                let _pipe$3 = $list.drop(_pipe$2, k + 1);
                _block$1 = $list.map(
                  _pipe$3,
                  (_capture) => { return $list.drop(_capture, k + 1); },
                );
                let duoi = _block$1;
                return $list.append(
                  giai_khoi(tren, chuan_h, 0),
                  giai_khoi(duoi, chuan_h, 0),
                );
              } else {
                let $5 = lan >= so_buoc_toi_da * n;
                if ($5) {
                  return $list.index_map(
                    h,
                    (hang, i) => { return lay_tai(hang, i); },
                  );
                } else {
                  loop$h = buoc_qr(h, dich(h, n, lan));
                  loop$chuan_h = chuan_h;
                  loop$lan = lan + 1;
                }
              }
            } else {
              let $4 = $1.tail;
              if ($4 instanceof $Empty) {
                let $5 = $2.tail;
                if ($5 instanceof $Empty) {
                  let $6 = $3.tail;
                  if ($6 instanceof $Empty) {
                    let n = $list.length(h);
                    let $7 = cho_tach(h, chuan_h);
                    if ($7 instanceof Ok) {
                      let k = $7[0];
                      let _block;
                      let _pipe = h;
                      let _pipe$1 = $list.take(_pipe, k + 1);
                      _block = $list.map(
                        _pipe$1,
                        (_capture) => { return $list.take(_capture, k + 1); },
                      );
                      let tren = _block;
                      let _block$1;
                      let _pipe$2 = h;
                      let _pipe$3 = $list.drop(_pipe$2, k + 1);
                      _block$1 = $list.map(
                        _pipe$3,
                        (_capture) => { return $list.drop(_capture, k + 1); },
                      );
                      let duoi = _block$1;
                      return $list.append(
                        giai_khoi(tren, chuan_h, 0),
                        giai_khoi(duoi, chuan_h, 0),
                      );
                    } else {
                      let $8 = lan >= so_buoc_toi_da * n;
                      if ($8) {
                        return $list.index_map(
                          h,
                          (hang, i) => { return lay_tai(hang, i); },
                        );
                      } else {
                        loop$h = buoc_qr(h, dich(h, n, lan));
                        loop$chuan_h = chuan_h;
                        loop$lan = lan + 1;
                      }
                    }
                  } else {
                    let $7 = $6.tail;
                    if ($7 instanceof $Empty) {
                      let a = $.head;
                      let b = $2.head;
                      let c = $3.head;
                      let d = $6.head;
                      return tri_rieng_2x2(a, b, c, d);
                    } else {
                      let n = $list.length(h);
                      let $8 = cho_tach(h, chuan_h);
                      if ($8 instanceof Ok) {
                        let k = $8[0];
                        let _block;
                        let _pipe = h;
                        let _pipe$1 = $list.take(_pipe, k + 1);
                        _block = $list.map(
                          _pipe$1,
                          (_capture) => { return $list.take(_capture, k + 1); },
                        );
                        let tren = _block;
                        let _block$1;
                        let _pipe$2 = h;
                        let _pipe$3 = $list.drop(_pipe$2, k + 1);
                        _block$1 = $list.map(
                          _pipe$3,
                          (_capture) => { return $list.drop(_capture, k + 1); },
                        );
                        let duoi = _block$1;
                        return $list.append(
                          giai_khoi(tren, chuan_h, 0),
                          giai_khoi(duoi, chuan_h, 0),
                        );
                      } else {
                        let $9 = lan >= so_buoc_toi_da * n;
                        if ($9) {
                          return $list.index_map(
                            h,
                            (hang, i) => { return lay_tai(hang, i); },
                          );
                        } else {
                          loop$h = buoc_qr(h, dich(h, n, lan));
                          loop$chuan_h = chuan_h;
                          loop$lan = lan + 1;
                        }
                      }
                    }
                  }
                } else {
                  let n = $list.length(h);
                  let $6 = cho_tach(h, chuan_h);
                  if ($6 instanceof Ok) {
                    let k = $6[0];
                    let _block;
                    let _pipe = h;
                    let _pipe$1 = $list.take(_pipe, k + 1);
                    _block = $list.map(
                      _pipe$1,
                      (_capture) => { return $list.take(_capture, k + 1); },
                    );
                    let tren = _block;
                    let _block$1;
                    let _pipe$2 = h;
                    let _pipe$3 = $list.drop(_pipe$2, k + 1);
                    _block$1 = $list.map(
                      _pipe$3,
                      (_capture) => { return $list.drop(_capture, k + 1); },
                    );
                    let duoi = _block$1;
                    return $list.append(
                      giai_khoi(tren, chuan_h, 0),
                      giai_khoi(duoi, chuan_h, 0),
                    );
                  } else {
                    let $7 = lan >= so_buoc_toi_da * n;
                    if ($7) {
                      return $list.index_map(
                        h,
                        (hang, i) => { return lay_tai(hang, i); },
                      );
                    } else {
                      loop$h = buoc_qr(h, dich(h, n, lan));
                      loop$chuan_h = chuan_h;
                      loop$lan = lan + 1;
                    }
                  }
                }
              } else {
                let n = $list.length(h);
                let $5 = cho_tach(h, chuan_h);
                if ($5 instanceof Ok) {
                  let k = $5[0];
                  let _block;
                  let _pipe = h;
                  let _pipe$1 = $list.take(_pipe, k + 1);
                  _block = $list.map(
                    _pipe$1,
                    (_capture) => { return $list.take(_capture, k + 1); },
                  );
                  let tren = _block;
                  let _block$1;
                  let _pipe$2 = h;
                  let _pipe$3 = $list.drop(_pipe$2, k + 1);
                  _block$1 = $list.map(
                    _pipe$3,
                    (_capture) => { return $list.drop(_capture, k + 1); },
                  );
                  let duoi = _block$1;
                  return $list.append(
                    giai_khoi(tren, chuan_h, 0),
                    giai_khoi(duoi, chuan_h, 0),
                  );
                } else {
                  let $6 = lan >= so_buoc_toi_da * n;
                  if ($6) {
                    return $list.index_map(
                      h,
                      (hang, i) => { return lay_tai(hang, i); },
                    );
                  } else {
                    loop$h = buoc_qr(h, dich(h, n, lan));
                    loop$chuan_h = chuan_h;
                    loop$lan = lan + 1;
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

/**
 * Mọi trị riêng của J (n trị riêng, kể cả bội), sắp theo phần thực giảm
 * dần.
 */
export function pho(j) {
  let h = hessenberg(j);
  let hp = $list.map(
    h,
    (hang) => { return $list.map(hang, (x) => { return [x, 0.0]; }); },
  );
  let chuan_h = $float.max(chuan_vo_cung(j), 1e-300);
  let _pipe = giai_khoi(hp, chuan_h, 0);
  return $list.sort(
    _pipe,
    (a, b) => {
      let $ = $float.compare(b[0], a[0]);
      if ($ instanceof $order.Eq) {
        return $float.compare(b[1], a[1]);
      } else {
        return $;
      }
    },
  );
}

/**
 * Trị riêng phải nhất lấy từ phổ đầy đủ (chính xác cả khi hai trị riêng
 * sát nhau, nơi lặp lũy thừa hội tụ rất chậm). Véc-tơ riêng: nếu λ₁ thực,
 * lặp nghịch đảo (J − λ₁I)x = v vài lần; nếu λ₁ phức, dùng véc-tơ của
 * `phai_nhat`.
 */
export function phai_nhat_qr(j) {
  let $ = pho(j);
  let dau$1;
  if ($ instanceof $Empty) {
    throw makeError(
      "let_assert",
      FILEPATH,
      "sinh_quyen/ma_tran",
      568,
      "phai_nhat_qr",
      "Pattern match failed, no pattern matched the value.",
      {
        value: $,
        start: 17542,
        end: 17571,
        pattern_start: 17553,
        pattern_end: 17562
      }
    )
  } else {
    dau$1 = $.head;
  }
  let chuan_j = $float.max(chuan_vo_cung(j), 1e-12);
  let thuc = $float.absolute_value(dau$1[1]) <= (1e-9 * chuan_j);
  let _block;
  if (thuc) {
    let n = $list.length(j);
    let dich_j = cong(
      j,
      nhan_so(don_vi(n), (0.0 - dau$1[0]) - (1e-10 * chuan_j)),
    );
    let _block$1;
    let _pipe = day(0, n);
    _block$1 = $list.map(
      _pipe,
      (i) => { return 1.0 + ($int.to_float(i % 7) * 0.1); },
    );
    let v0 = _block$1;
    _block = lap_nghich_dao(dich_j, chuan_hoa(v0), 4);
  } else {
    _block = new Error(undefined);
  }
  let vec = _block;
  if (vec instanceof Ok) {
    let v = vec[0];
    return new TriRieng(dau$1[0], $list.map(v, $float.absolute_value));
  } else {
    let _record = phai_nhat(j);
    return new TriRieng(dau$1[0], _record.vec);
  }
}
