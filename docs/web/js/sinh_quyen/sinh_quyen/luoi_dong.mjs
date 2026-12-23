import * as $dict from "../../gleam_stdlib/gleam/dict.mjs";
import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import * as $option from "../../gleam_stdlib/gleam/option.mjs";
import * as $order from "../../gleam_stdlib/gleam/order.mjs";
import * as $result from "../../gleam_stdlib/gleam/result.mjs";
import * as $set from "../../gleam_stdlib/gleam/set.mjs";
import * as $string from "../../gleam_stdlib/gleam/string.mjs";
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
  isEqual,
} from "../gleam.mjs";
import * as $cs from "../sinh_quyen/cong_sinh.mjs";
import * as $loai from "../sinh_quyen/loai.mjs";
import { TuDuong } from "../sinh_quyen/loai.mjs";
import * as $lta from "../sinh_quyen/luoi_thuc_an.mjs";

const FILEPATH = "src/sinh_quyen/luoi_dong.gleam";

export class Nut extends $CustomType {
  constructor(ma, r, tu_han_che, con_moi, hieu_suat, h, x_n, can_tro, ty_le, bac, doi_tac, h_ho_sinh, thang_ho_sinh, trong_so_bat_buoc, can_doi_tac) {
    super();
    this.ma = ma;
    this.r = r;
    this.tu_han_che = tu_han_che;
    this.con_moi = con_moi;
    this.hieu_suat = hieu_suat;
    this.h = h;
    this.x_n = x_n;
    this.can_tro = can_tro;
    this.ty_le = ty_le;
    this.bac = bac;
    this.doi_tac = doi_tac;
    this.h_ho_sinh = h_ho_sinh;
    this.thang_ho_sinh = thang_ho_sinh;
    this.trong_so_bat_buoc = trong_so_bat_buoc;
    this.can_doi_tac = can_doi_tac;
  }
}
export const Nut$Nut = (ma, r, tu_han_che, con_moi, hieu_suat, h, x_n, can_tro, ty_le, bac, doi_tac, h_ho_sinh, thang_ho_sinh, trong_so_bat_buoc, can_doi_tac) =>
  new Nut(ma,
  r,
  tu_han_che,
  con_moi,
  hieu_suat,
  h,
  x_n,
  can_tro,
  ty_le,
  bac,
  doi_tac,
  h_ho_sinh,
  thang_ho_sinh,
  trong_so_bat_buoc,
  can_doi_tac);
export const Nut$isNut = (value) => value instanceof Nut;
export const Nut$Nut$ma = (value) => value.ma;
export const Nut$Nut$0 = (value) => value.ma;
export const Nut$Nut$r = (value) => value.r;
export const Nut$Nut$1 = (value) => value.r;
export const Nut$Nut$tu_han_che = (value) => value.tu_han_che;
export const Nut$Nut$2 = (value) => value.tu_han_che;
export const Nut$Nut$con_moi = (value) => value.con_moi;
export const Nut$Nut$3 = (value) => value.con_moi;
export const Nut$Nut$hieu_suat = (value) => value.hieu_suat;
export const Nut$Nut$4 = (value) => value.hieu_suat;
export const Nut$Nut$h = (value) => value.h;
export const Nut$Nut$5 = (value) => value.h;
export const Nut$Nut$x_n = (value) => value.x_n;
export const Nut$Nut$6 = (value) => value.x_n;
export const Nut$Nut$can_tro = (value) => value.can_tro;
export const Nut$Nut$7 = (value) => value.can_tro;
export const Nut$Nut$ty_le = (value) => value.ty_le;
export const Nut$Nut$8 = (value) => value.ty_le;
export const Nut$Nut$bac = (value) => value.bac;
export const Nut$Nut$9 = (value) => value.bac;
export const Nut$Nut$doi_tac = (value) => value.doi_tac;
export const Nut$Nut$10 = (value) => value.doi_tac;
export const Nut$Nut$h_ho_sinh = (value) => value.h_ho_sinh;
export const Nut$Nut$11 = (value) => value.h_ho_sinh;
export const Nut$Nut$thang_ho_sinh = (value) => value.thang_ho_sinh;
export const Nut$Nut$12 = (value) => value.thang_ho_sinh;
export const Nut$Nut$trong_so_bat_buoc = (value) => value.trong_so_bat_buoc;
export const Nut$Nut$13 = (value) => value.trong_so_bat_buoc;
export const Nut$Nut$can_doi_tac = (value) => value.can_doi_tac;
export const Nut$Nut$14 = (value) => value.can_doi_tac;

export class CauHinh extends $CustomType {
  constructor(r_thuc_vat, k_thuc_vat, chet, canh_tranh, san, hieu_suat, giam_chet_theo_bac, thoi_gian_xu_ly, nua_tim_kiem, can_tro_ke_san, ty_le, ho_sinh, bao_hoa_ho_sinh) {
    super();
    this.r_thuc_vat = r_thuc_vat;
    this.k_thuc_vat = k_thuc_vat;
    this.chet = chet;
    this.canh_tranh = canh_tranh;
    this.san = san;
    this.hieu_suat = hieu_suat;
    this.giam_chet_theo_bac = giam_chet_theo_bac;
    this.thoi_gian_xu_ly = thoi_gian_xu_ly;
    this.nua_tim_kiem = nua_tim_kiem;
    this.can_tro_ke_san = can_tro_ke_san;
    this.ty_le = ty_le;
    this.ho_sinh = ho_sinh;
    this.bao_hoa_ho_sinh = bao_hoa_ho_sinh;
  }
}
export const CauHinh$CauHinh = (r_thuc_vat, k_thuc_vat, chet, canh_tranh, san, hieu_suat, giam_chet_theo_bac, thoi_gian_xu_ly, nua_tim_kiem, can_tro_ke_san, ty_le, ho_sinh, bao_hoa_ho_sinh) =>
  new CauHinh(r_thuc_vat,
  k_thuc_vat,
  chet,
  canh_tranh,
  san,
  hieu_suat,
  giam_chet_theo_bac,
  thoi_gian_xu_ly,
  nua_tim_kiem,
  can_tro_ke_san,
  ty_le,
  ho_sinh,
  bao_hoa_ho_sinh);
export const CauHinh$isCauHinh = (value) => value instanceof CauHinh;
export const CauHinh$CauHinh$r_thuc_vat = (value) => value.r_thuc_vat;
export const CauHinh$CauHinh$0 = (value) => value.r_thuc_vat;
export const CauHinh$CauHinh$k_thuc_vat = (value) => value.k_thuc_vat;
export const CauHinh$CauHinh$1 = (value) => value.k_thuc_vat;
export const CauHinh$CauHinh$chet = (value) => value.chet;
export const CauHinh$CauHinh$2 = (value) => value.chet;
export const CauHinh$CauHinh$canh_tranh = (value) => value.canh_tranh;
export const CauHinh$CauHinh$3 = (value) => value.canh_tranh;
export const CauHinh$CauHinh$san = (value) => value.san;
export const CauHinh$CauHinh$4 = (value) => value.san;
export const CauHinh$CauHinh$hieu_suat = (value) => value.hieu_suat;
export const CauHinh$CauHinh$5 = (value) => value.hieu_suat;
export const CauHinh$CauHinh$giam_chet_theo_bac = (value) =>
  value.giam_chet_theo_bac;
export const CauHinh$CauHinh$6 = (value) => value.giam_chet_theo_bac;
export const CauHinh$CauHinh$thoi_gian_xu_ly = (value) => value.thoi_gian_xu_ly;
export const CauHinh$CauHinh$7 = (value) => value.thoi_gian_xu_ly;
export const CauHinh$CauHinh$nua_tim_kiem = (value) => value.nua_tim_kiem;
export const CauHinh$CauHinh$8 = (value) => value.nua_tim_kiem;
export const CauHinh$CauHinh$can_tro_ke_san = (value) => value.can_tro_ke_san;
export const CauHinh$CauHinh$9 = (value) => value.can_tro_ke_san;
export const CauHinh$CauHinh$ty_le = (value) => value.ty_le;
export const CauHinh$CauHinh$10 = (value) => value.ty_le;
export const CauHinh$CauHinh$ho_sinh = (value) => value.ho_sinh;
export const CauHinh$CauHinh$11 = (value) => value.ho_sinh;
export const CauHinh$CauHinh$bao_hoa_ho_sinh = (value) => value.bao_hoa_ho_sinh;
export const CauHinh$CauHinh$12 = (value) => value.bao_hoa_ho_sinh;

export class KetQua extends $CustomType {
  constructor(mau, mat, bung_no) {
    super();
    this.mau = mau;
    this.mat = mat;
    this.bung_no = bung_no;
  }
}
export const KetQua$KetQua = (mau, mat, bung_no) =>
  new KetQua(mau, mat, bung_no);
export const KetQua$isKetQua = (value) => value instanceof KetQua;
export const KetQua$KetQua$mau = (value) => value.mau;
export const KetQua$KetQua$0 = (value) => value.mau;
export const KetQua$KetQua$mat = (value) => value.mat;
export const KetQua$KetQua$1 = (value) => value.mat;
export const KetQua$KetQua$bung_no = (value) => value.bung_no;
export const KetQua$KetQua$2 = (value) => value.bung_no;

/**
 * Chọn bằng cách quét nhiều cấu hình và giữ cấu hình mà gần như mọi loài
 * cùng tồn tại, đồng thời kim tự tháp sinh khối giảm dần theo bậc.
 */
export const mac_dinh = /* @__PURE__ */ new CauHinh(
  1.0,
  100.0,
  0.05,
  0.02,
  0.05,
  0.2,
  0.5,
  0.0,
  0.0,
  0.0,
  false,
  0.0,
  1.0,
);

/**
 * Thực vật phụ thuộc bắt buộc: thiếu đối tác thì r = −0,1·r_thực_vật
 * (không ra hạt, cây già chết dần).
 */
export const r_bat_buoc_thuc_vat = -0.1;

/**
 * Dưới mức sinh khối này coi như loài đã biến mất khỏi hệ.
 */
export const nguong = 0.001;

/**
 * Sinh khối vượt mức này coi là bùng nổ.
 */
export const tran_bung_no = 1.0e6;

function mu(co_so, so_mu) {
  let $ = so_mu <= 0;
  if ($) {
    return 1.0;
  } else {
    return co_so * mu(co_so, so_mu - 1);
  }
}

/**
 * Bậc dinh dưỡng làm tròn (1 = thực vật). Loài thiếu dữ liệu coi là bậc 2.
 */
export function bac(luoi, ma) {
  let _pipe = $lta.bac_dinh_duong(luoi, ma);
  let _pipe$1 = $result.map(_pipe, $float.round);
  return $result.unwrap(_pipe$1, 2);
}

/**
 * Các loài tham gia lưới: ăn ít nhất một loài hoặc bị ít nhất một loài ăn.
 * Sắp theo bậc dinh dưỡng, rồi theo mã.
 */
export function thanh_vien(luoi) {
  let _pipe = $dict.values(luoi);
  let _pipe$1 = $list.flat_map(
    _pipe,
    (l) => {
      let $ = l.thuc_an;
      if ($ instanceof $Empty) {
        return $;
      } else {
        let moi = $;
        return listPrepend(l.ma, moi);
      }
    },
  );
  let _pipe$2 = $set.from_list(_pipe$1);
  let _pipe$3 = $set.to_list(_pipe$2);
  return $list.sort(
    _pipe$3,
    (a, b) => {
      let _pipe$4 = $int.compare(bac(luoi, a), bac(luoi, b));
      return $order.break_tie(_pipe$4, $string.compare(a, b));
    },
  );
}

/**
 * Các loài tham gia khi bật hỗ sinh: thành viên lưới thức ăn cùng mọi loài
 * có quan hệ hỗ trợ.
 */
export function thanh_vien_ho_sinh(luoi, qs) {
  let _pipe = $list.flat_map(qs, (q) => { return toList([q.a, q.b]); });
  let _pipe$1 = $list.filter(
    _pipe,
    (_capture) => { return $dict.has_key(luoi, _capture); },
  );
  let _pipe$2 = $list.append(_pipe$1, thanh_vien(luoi));
  let _pipe$3 = $set.from_list(_pipe$2);
  let _pipe$4 = $set.to_list(_pipe$3);
  return $list.sort(
    _pipe$4,
    (a, b) => {
      let _pipe$5 = $int.compare(bac(luoi, a), bac(luoi, b));
      return $order.break_tie(_pipe$5, $string.compare(a, b));
    },
  );
}

/**
 * Ma trận tương tác aᵢⱼ của dạng tuyến tính (Holling I). Mỗi loài i có
 * danh sách (j, aᵢⱼ), gồm cả aᵢᵢ. Với Holling II, đây là ma trận khi mồi
 * còn rất ít (mẫu số ≈ 1).
 */
export function ma_tran(he) {
  let _block;
  let _pipe = he;
  _block = $list.index_fold(
    _pipe,
    $dict.new$(),
    (d, p, ip) => {
      return $list.fold(
        p.con_moi,
        d,
        (d, c) => {
          let q;
          let beta;
          q = c[0];
          beta = c[1];
          return $dict.upsert(
            d,
            q,
            (cu) => {
              return listPrepend(
                [ip, 0.0 - beta],
                $option.unwrap(cu, toList([])),
              );
            },
          );
        },
      );
    },
  );
  let bi_an = _block;
  return $list.index_map(
    he,
    (n, i) => {
      let duoc_an = $list.map(
        n.con_moi,
        (c) => { return [c[0], n.hieu_suat * c[1]]; },
      );
      return listPrepend(
        [i, n.tu_han_che],
        $list.append(
          duoc_an,
          (() => {
            let _pipe$1 = $dict.get(bi_an, i);
            return $result.unwrap(_pipe$1, toList([]));
          })(),
        ),
      );
    },
  );
}

/**
 * Sinh khối ban đầu theo bậc: thực vật 50, ăn thực vật 2, bậc cao hơn 0,5.
 * Loài trong `bo` bắt đầu bằng 0. Trong GLV, loài bằng 0 sẽ mãi bằng 0,
 * nên đây chính là thí nghiệm "loại bỏ loài".
 */
export function khoi_dau(he, bo) {
  return $list.map(
    he,
    (n) => {
      let $ = $list.contains(bo, n.ma);
      let $1 = n.bac;
      if ($) {
        return 0.0;
      } else if ($1 === 1) {
        return 50.0;
      } else if ($1 === 2) {
        return 2.0;
      } else {
        return 0.5;
      }
    },
  );
}

/**
 * β·s(x)·x: lượng gặp được con mồi, giảm mạnh khi mồi hiếm (loại III).
 * 
 * @ignore
 */
function gap(n, beta, xq) {
  let $ = n.x_n > 0.0;
  if ($) {
    return divideFloat(((beta * xq) * xq), (xq + n.x_n));
  } else {
    return beta * xq;
  }
}

/**
 * Mẫu số của phản ứng chức năng: 1 + h·Σ β·s·x + c·x_p
 * (Arditi–Ginzburg: không có số hạng 1).
 * 
 * @ignore
 */
function mau_so(n, xp, gia_tri) {
  return ((() => {
    let $ = n.ty_le;
    if ($) {
      return 0.0;
    } else {
      return 1.0;
    }
  })() + (n.h * $list.fold(
    n.con_moi,
    0.0,
    (s, m) => { return s + gap(n, m[1], gia_tri(m[0])); },
  ))) + (n.can_tro * xp);
}

/**
 * Lợi ích hỗ sinh bình quân đầu người Mᵢ của loài `n`.
 * 
 * @ignore
 */
function phi(n, gia_tri, bb) {
  let _block;
  let _pipe = n.doi_tac;
  let _pipe$1 = $list.filter(_pipe, (d) => { return d[2] === bb; });
  _block = $list.fold(
    _pipe$1,
    [0.0, 0.0],
    (acc, d) => {
      let x = gia_tri(d[0]);
      return [acc[0] + (d[1] * x), acc[1] + ($float.absolute_value(d[1]) * x)];
    },
  );
  let $ = _block;
  let tu;
  let mau;
  tu = $[0];
  mau = $[1];
  return divideFloat(tu, (1.0 + (n.h_ho_sinh * mau)));
}

/**
 * Động vật phụ thuộc bắt buộc chỉ tiêu hóa được thức ăn nhờ đối tác (mối
 * cần nấm mối để phân giải cỏ khô): hiệu suất ε nhân với h_m·φ_bb ∈ [0, 1).
 * Với loài khác hệ số này là 1.
 */
export function tieu_hoa(n, gia_tri) {
  let $ = n.can_doi_tac;
  let $1 = n.con_moi;
  if ($ instanceof $Empty) {
    return 1.0;
  } else if ($1 instanceof $Empty) {
    return 1.0;
  } else {
    let p = phi(n, gia_tri, true);
    let $2 = n.h_ho_sinh > 0.0;
    if ($2) {
      return $float.clamp(n.h_ho_sinh * p, 0.0, 1.0);
    } else {
      return $float.clamp(p, 0.0, 1.0);
    }
  }
}

export function loi_ich_ho_sinh(n, gia_tri) {
  let $ = n.doi_tac;
  if ($ instanceof $Empty) {
    return 0.0;
  } else {
    let phi$1 = (bb) => { return phi(n, gia_tri, bb); };
    let phu = 0.5 * phi$1(false);
    let $1 = n.can_doi_tac;
    if ($1 instanceof $Empty) {
      return n.thang_ho_sinh * phu;
    } else {
      return (n.thang_ho_sinh * phi$1(true)) * (n.trong_so_bat_buoc + phu);
    }
  }
}

/**
 * Mᵢ của mọi loài ở trạng thái `x`.
 */
export function cac_loi_ich_ho_sinh(he, x) {
  let _block;
  let _pipe = x;
  let _pipe$1 = $list.index_map(_pipe, (v, i) => { return [i, v]; });
  _block = $dict.from_list(_pipe$1);
  let bang = _block;
  let gia_tri = (j) => { return $result.unwrap($dict.get(bang, j), 0.0); };
  return $list.map(
    he,
    (_capture) => { return loi_ich_ho_sinh(_capture, gia_tri); },
  );
}

/**
 * dxᵢ/dt của cả hệ.
 */
export function dao_ham(he, x) {
  let _block;
  let _pipe = x;
  let _pipe$1 = $list.index_map(_pipe, (v, i) => { return [i, v]; });
  _block = $dict.from_list(_pipe$1);
  let bang = _block;
  let gia_tri = (j) => { return $result.unwrap($dict.get(bang, j), 0.0); };
  let _block$1;
  let _pipe$2 = $list.zip(he, x);
  _block$1 = $list.index_fold(
    _pipe$2,
    [$dict.new$(), $dict.new$()],
    (acc, c, p) => {
      let n;
      let xp;
      n = c[0];
      xp = c[1];
      let $1 = n.con_moi;
      let $2 = xp > 0.0;
      if ($1 instanceof $Empty) {
        return acc;
      } else if ($2) {
        let gap$1 = (beta, xq) => { return gap(n, beta, xq); };
        let mau = mau_so(n, xp, gia_tri);
        let eps = n.hieu_suat * tieu_hoa(n, gia_tri);
        return $list.fold(
          n.con_moi,
          acc,
          (acc2, m) => {
            let q;
            let beta;
            q = m[0];
            beta = m[1];
            let f = divideFloat((gap$1(beta, gia_tri(q)) * xp), mau);
            let loi;
            let mat;
            loi = acc2[0];
            mat = acc2[1];
            return [
              $dict.upsert(
                loi,
                p,
                (cu) => { return $option.unwrap(cu, 0.0) + (eps * f); },
              ),
              $dict.upsert(
                mat,
                q,
                (cu) => { return $option.unwrap(cu, 0.0) + f; },
              ),
            ];
          },
        );
      } else {
        return acc;
      }
    },
  );
  let $ = _block$1;
  let loi;
  let mat;
  loi = $[0];
  mat = $[1];
  return $list.index_map(
    $list.zip(he, x),
    (c, i) => {
      let n;
      let xi;
      n = c[0];
      xi = c[1];
      return ((xi * ((n.r + (n.tu_han_che * xi)) + loi_ich_ho_sinh(n, gia_tri))) + $result.unwrap(
        $dict.get(loi, i),
        0.0,
      )) - $result.unwrap($dict.get(mat, i), 0.0);
    },
  );
}

/**
 * Tốc độ tăng trưởng KHI HIẾM của loài i (invasion growth rate):
 * lim (dxᵢ/dt)/xᵢ khi xᵢ → 0, các loài khác giữ nguyên. Dương nghĩa là
 * nếu bị đẩy xuống gần 0, loài đó tự hồi phục được.
 */
export function tang_truong_khi_hiem(he, x, i) {
  let eps = 1e-9;
  let x2 = $list.index_map(
    x,
    (v, j) => {
      let $ = j === i;
      if ($) {
        return eps;
      } else {
        return v;
      }
    },
  );
  let _block;
  let _pipe = dao_ham(he, x2);
  let _pipe$1 = $list.drop(_pipe, i);
  _block = $list.first(_pipe$1);
  let $ = _block;
  let d;
  if ($ instanceof Ok) {
    d = $[0];
  } else {
    throw makeError(
      "let_assert",
      FILEPATH,
      "sinh_quyen/luoi_dong",
      446,
      "tang_truong_khi_hiem",
      "Pattern match failed, no pattern matched the value.",
      {
        value: $,
        start: 16928,
        end: 16992,
        pattern_start: 16939,
        pattern_end: 16944
      }
    )
  }
  return divideFloat(d, eps);
}

function cong(x, k, h) {
  return $list.map2(x, k, (a, b) => { return a + (h * b); });
}

function buoc_rk4(he, x, h) {
  let k1 = dao_ham(he, x);
  let k2 = dao_ham(he, cong(x, k1, h / 2.0));
  let k3 = dao_ham(he, cong(x, k2, h / 2.0));
  let k4 = dao_ham(he, cong(x, k3, h));
  let _pipe = $list.zip($list.zip(x, k1), $list.zip($list.zip(k2, k3), k4));
  return $list.map(
    _pipe,
    (c) => {
      let xi;
      let a;
      let b;
      let c2;
      let d;
      xi = c[0][0];
      a = c[0][1];
      d = c[1][1];
      b = c[1][0][0];
      c2 = c[1][0][1];
      return xi + ((h / 6.0) * (((a + (2.0 * b)) + (2.0 * c2)) + d));
    },
  );
}

/**
 * Chuỗi thời gian của loài thứ `i`.
 */
export function chuoi(kq, i) {
  return $list.filter_map(
    kq.mau,
    (x) => {
      let _pipe = $list.drop(x, i);
      return $list.first(_pipe);
    },
  );
}

export function cuoi(kq) {
  let _pipe = $list.last(kq.mau);
  return $result.unwrap(_pipe, toList([]));
}

/**
 * Tổng sinh khối mỗi bậc dinh dưỡng ở trạng thái cuối: kim tự tháp sinh khối.
 */
export function kim_tu_thap(he, x) {
  let _pipe = $list.zip(he, x);
  let _pipe$1 = $list.fold(
    _pipe,
    $dict.new$(),
    (d, c) => {
      let n;
      let v;
      n = c[0];
      v = c[1];
      return $dict.upsert(
        d,
        n.bac,
        (cu) => {
          if (cu instanceof $option.Some) {
            let s = cu[0];
            return s + v;
          } else {
            return v;
          }
        },
      );
    },
  );
  let _pipe$2 = $dict.to_list(_pipe$1);
  return $list.sort(_pipe$2, (a, b) => { return $int.compare(a[0], b[0]); });
}

/**
 * Như `dung`, thêm các quan hệ hỗ sinh khi `ch.ho_sinh > 0`.
 */
export function dung_ho_sinh(luoi, ch, khai_thac, qs) {
  let _block;
  let $ = ch.ho_sinh > 0.0;
  if ($) {
    _block = qs;
  } else {
    _block = toList([]);
  }
  let qs$1 = _block;
  let _block$1;
  if (qs$1 instanceof $Empty) {
    _block$1 = thanh_vien(luoi);
  } else {
    _block$1 = thanh_vien_ho_sinh(luoi, qs$1);
  }
  let mas = _block$1;
  let _block$2;
  let _pipe = mas;
  let _pipe$1 = $list.index_map(_pipe, (m, i) => { return [m, i]; });
  _block$2 = $dict.from_list(_pipe$1);
  let chi_so = _block$2;
  let idx = (m) => {
    let $1 = $dict.get(chi_so, m);
    let i;
    if ($1 instanceof Ok) {
      i = $1[0];
    } else {
      throw makeError(
        "let_assert",
        FILEPATH,
        "sinh_quyen/luoi_dong",
        241,
        "dung_ho_sinh",
        "Pattern match failed, no pattern matched the value.",
        {
          value: $1,
          start: 9845,
          end: 9883,
          pattern_start: 9856,
          pattern_end: 9861
        }
      )
    }
    return i;
  };
  return $list.map(
    mas,
    (ma) => {
      let $1 = $dict.get(luoi, ma);
      let l;
      if ($1 instanceof Ok) {
        l = $1[0];
      } else {
        throw makeError(
          "let_assert",
          FILEPATH,
          "sinh_quyen/luoi_dong",
          245,
          "dung_ho_sinh",
          "Pattern match failed, no pattern matched the value.",
          {
            value: $1,
            start: 9923,
            end: 9960,
            pattern_start: 9934,
            pattern_end: 9939
          }
        )
      }
      let _block$3;
      let _pipe$2 = $list.key_find(khai_thac, ma);
      _block$3 = $result.unwrap(_pipe$2, 0.0);
      let e = _block$3;
      let doi = $cs.doi_tac(qs$1, ma);
      let _block$4;
      let _pipe$3 = doi;
      let _pipe$4 = $list.filter(
        _pipe$3,
        (d) => { return d.can && (d.nhan instanceof $cs.Loi); },
      );
      _block$4 = $list.map(_pipe$4, (d) => { return d.ma; });
      let can_doi_tac = _block$4;
      let bat_buoc = !isEqual(can_doi_tac, toList([]));
      let m = ch.chet * mu(ch.giam_chet_theo_bac, bac(luoi, ma) - 2);
      let thuc_vat = l.che_do_an instanceof TuDuong;
      let _block$5;
      if (thuc_vat) {
        _block$5 = [ch.r_thuc_vat, 1.0];
      } else {
        _block$5 = [m, 2.0];
      }
      let $2 = _block$5;
      let thang;
      let w_bb;
      thang = $2[0];
      w_bb = $2[1];
      let _block$6;
      let $4 = l.thuc_an;
      if (thuc_vat) {
        if (bat_buoc) {
          _block$6 = [
            r_bat_buoc_thuc_vat * ch.r_thuc_vat,
            0.0 - (divideFloat(ch.r_thuc_vat, ch.k_thuc_vat)),
          ];
        } else {
          _block$6 = [
            ch.r_thuc_vat,
            0.0 - (divideFloat(ch.r_thuc_vat, ch.k_thuc_vat)),
          ];
        }
      } else if (!bat_buoc && $4 instanceof $Empty) {
        _block$6 = [0.5 * m, 0.0 - ch.canh_tranh];
      } else {
        _block$6 = [0.0 - m, 0.0 - ch.canh_tranh];
      }
      let $3 = _block$6;
      let r;
      let tu_han_che;
      r = $3[0];
      tu_han_che = $3[1];
      let moi = l.thuc_an;
      let n_moi = $int.to_float($int.max($list.length(moi), 1));
      return new Nut(
        ma,
        r - e,
        tu_han_che,
        $list.map(moi, (q) => { return [idx(q), divideFloat(ch.san, n_moi)]; }),
        ch.hieu_suat,
        ch.thoi_gian_xu_ly,
        ch.nua_tim_kiem,
        ch.can_tro_ke_san,
        ch.ty_le,
        bac(luoi, ma),
        $list.filter_map(
          doi,
          (d) => {
            let bb = $list.contains(can_doi_tac, d.ma);
            let $5 = d.nhan;
            let $6 = $dict.get(chi_so, d.ma);
            if ($6 instanceof Ok) {
              if ($5 instanceof $cs.Loi) {
                let j = $6[0];
                return new Ok([j, ch.ho_sinh, bb]);
              } else if ($5 instanceof $cs.Hai) {
                let j = $6[0];
                return new Ok([j, 0.0 - (ch.ho_sinh / 5.0), bb]);
              } else {
                return new Error(undefined);
              }
            } else {
              return new Error(undefined);
            }
          },
        ),
        ch.bao_hoa_ho_sinh,
        thang,
        w_bb,
        can_doi_tac,
      );
    },
  );
}

/**
 * Dựng hệ GLV từ lưới thức ăn.
 * `khai_thac`: danh sách (mã loài, cường độ e), trừ thẳng vào rᵢ.
 */
export function dung(luoi, ch, khai_thac) {
  return dung_ho_sinh(luoi, ch, khai_thac, toList([]));
}

/**
 * Với mỗi kẻ săn còn sống, phần lượng ăn bị mất do cản trở lẫn nhau:
 * 1 − F(c)/F(c = 0) = c·x_p / (1 + h·Σβsx + c·x_p).
 */
export function mat_do_can_tro(he, x) {
  let _block;
  let _pipe = x;
  let _pipe$1 = $list.index_map(_pipe, (v, i) => { return [i, v]; });
  _block = $dict.from_list(_pipe$1);
  let bang = _block;
  let gia_tri = (j) => { return $result.unwrap($dict.get(bang, j), 0.0); };
  let _pipe$2 = $list.zip(he, x);
  let _pipe$3 = $list.filter(
    _pipe$2,
    (c) => { return (!isEqual(c[0].con_moi, toList([]))) && (c[1] > nguong); },
  );
  return $list.map(
    _pipe$3,
    (c) => {
      let n;
      let xp;
      n = c[0];
      xp = c[1];
      return [n, divideFloat((n.can_tro * xp), mau_so(n, xp, gia_tri))];
    },
  );
}

function lap(
  loop$he,
  loop$dt,
  loop$so_buoc,
  loop$moi_n,
  loop$i,
  loop$x,
  loop$acc,
  loop$mat
) {
  while (true) {
    let he = loop$he;
    let dt = loop$dt;
    let so_buoc = loop$so_buoc;
    let moi_n = loop$moi_n;
    let i = loop$i;
    let x = loop$x;
    let acc = loop$acc;
    let mat = loop$mat;
    let $ = i >= so_buoc;
    if ($) {
      return new KetQua($list.reverse(acc), mat, new $option.None());
    } else {
      let i$1 = i + 1;
      let t = $int.to_float(i$1) * dt;
      let x_moi = buoc_rk4(he, x, dt);
      let $1 = $list.all(x_moi, (v) => { return v < tran_bung_no; });
      if ($1) {
        let _block;
        let _pipe = $list.zip(x, x_moi);
        _block = $list.index_fold(
          _pipe,
          [toList([]), mat],
          (st, cap, j) => {
            let ds;
            let m;
            ds = st[0];
            m = st[1];
            let cu;
            let moi;
            cu = cap[0];
            moi = cap[1];
            let $3 = moi < nguong;
            if ($3) {
              if (cu > 0.0) {
                return [listPrepend(0.0, ds), $dict.insert(m, j, t)];
              } else {
                return [listPrepend(0.0, ds), m];
              }
            } else {
              return [listPrepend(moi, ds), m];
            }
          },
        );
        let $2 = _block;
        let x_moi$1;
        let mat$1;
        x_moi$1 = $2[0];
        mat$1 = $2[1];
        let x_moi$2 = $list.reverse(x_moi$1);
        let _block$1;
        let $3 = (remainderInt(i$1, moi_n)) === 0;
        if ($3) {
          _block$1 = listPrepend(x_moi$2, acc);
        } else {
          _block$1 = acc;
        }
        let acc$1 = _block$1;
        loop$he = he;
        loop$dt = dt;
        loop$so_buoc = so_buoc;
        loop$moi_n = moi_n;
        loop$i = i$1;
        loop$x = x_moi$2;
        loop$acc = acc$1;
        loop$mat = mat$1;
      } else {
        return new KetQua($list.reverse(acc), mat, new $option.Some(t));
      }
    }
  }
}

export function mo_phong(he, x0, nam, dt, so_mau) {
  let so_buoc = $float.round(divideFloat(nam, dt));
  let moi_n = $int.max(1, divideInt(so_buoc, $int.max(so_mau, 1)));
  return lap(he, dt, so_buoc, moi_n, 0, x0, toList([x0]), $dict.new$());
}
