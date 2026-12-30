import * as $dynamic from "../../gleam_stdlib/gleam/dynamic.mjs";
import * as $decode from "../../gleam_stdlib/gleam/dynamic/decode.mjs";
import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import * as $option from "../../gleam_stdlib/gleam/option.mjs";
import { None, Some } from "../../gleam_stdlib/gleam/option.mjs";
import * as $result from "../../gleam_stdlib/gleam/result.mjs";
import * as $string from "../../gleam_stdlib/gleam/string.mjs";
import {
  Ok,
  Error,
  toList,
  Empty as $Empty,
  prepend as listPrepend,
  CustomType as $CustomType,
  makeError,
  isEqual,
} from "../gleam.mjs";
import * as $cho_an from "../sinh_quyen/du_lieu/cho_an.mjs";
import { BoDuLieu, Nhom } from "../sinh_quyen/du_lieu/cho_an.mjs";
import * as $so from "../sinh_quyen/so.mjs";
import { bo_dau, json_doc } from "../sinh_quyen_ffi.mjs";

const FILEPATH = "src/sinh_quyen/doc_du_lieu.gleam";

export class CotMatDo extends $CustomType {}
export const Cot$CotMatDo = () => new CotMatDo();
export const Cot$isCotMatDo = (value) => value instanceof CotMatDo;

export class CotBiAn extends $CustomType {}
export const Cot$CotBiAn = () => new CotBiAn();
export const Cot$isCotBiAn = (value) => value instanceof CotBiAn;

export class CotConSong extends $CustomType {}
export const Cot$CotConSong = () => new CotConSong();
export const Cot$isCotConSong = (value) => value instanceof CotConSong;

export class CotNhom extends $CustomType {}
export const Cot$CotNhom = () => new CotNhom();
export const Cot$isCotNhom = (value) => value instanceof CotNhom;

export class BanGhi extends $CustomType {
  constructor(mat_do, bi_an, con_song, nhom) {
    super();
    this.mat_do = mat_do;
    this.bi_an = bi_an;
    this.con_song = con_song;
    this.nhom = nhom;
  }
}
export const BanGhi$BanGhi = (mat_do, bi_an, con_song, nhom) =>
  new BanGhi(mat_do, bi_an, con_song, nhom);
export const BanGhi$isBanGhi = (value) => value instanceof BanGhi;
export const BanGhi$BanGhi$mat_do = (value) => value.mat_do;
export const BanGhi$BanGhi$0 = (value) => value.mat_do;
export const BanGhi$BanGhi$bi_an = (value) => value.bi_an;
export const BanGhi$BanGhi$1 = (value) => value.bi_an;
export const BanGhi$BanGhi$con_song = (value) => value.con_song;
export const BanGhi$BanGhi$2 = (value) => value.con_song;
export const BanGhi$BanGhi$nhom = (value) => value.nhom;
export const BanGhi$BanGhi$3 = (value) => value.nhom;

export class MangBanGhi extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}
export const DangJson$MangBanGhi = ($0) => new MangBanGhi($0);
export const DangJson$isMangBanGhi = (value) => value instanceof MangBanGhi;
export const DangJson$MangBanGhi$0 = (value) => value[0];

export class CoSieuDuLieu extends $CustomType {
  constructor(ten, thoi_gian, nguon, nhom) {
    super();
    this.ten = ten;
    this.thoi_gian = thoi_gian;
    this.nguon = nguon;
    this.nhom = nhom;
  }
}
export const DangJson$CoSieuDuLieu = (ten, thoi_gian, nguon, nhom) =>
  new CoSieuDuLieu(ten, thoi_gian, nguon, nhom);
export const DangJson$isCoSieuDuLieu = (value) => value instanceof CoSieuDuLieu;
export const DangJson$CoSieuDuLieu$ten = (value) => value.ten;
export const DangJson$CoSieuDuLieu$0 = (value) => value.ten;
export const DangJson$CoSieuDuLieu$thoi_gian = (value) => value.thoi_gian;
export const DangJson$CoSieuDuLieu$1 = (value) => value.thoi_gian;
export const DangJson$CoSieuDuLieu$nguon = (value) => value.nguon;
export const DangJson$CoSieuDuLieu$2 = (value) => value.nguon;
export const DangJson$CoSieuDuLieu$nhom = (value) => value.nhom;
export const DangJson$CoSieuDuLieu$3 = (value) => value.nhom;

const ten_mat_do = "density, n0, mat_do, so_moi";

const ten_bi_an = "eaten, an, bi_an, so_bi_an";

function bo_bom(s) {
  let $ = $string.starts_with(s, "\u{FEFF}");
  if ($) {
    return $string.drop_start(s, 1);
  } else {
    return s;
  }
}

function bo_ngoac(s) {
  let _pipe = $string.split(s, "\"");
  let _pipe$1 = $list.index_map(
    _pipe,
    (p, i) => {
      let $ = i % 2;
      if ($ === 0) {
        return p;
      } else {
        return "";
      }
    },
  );
  return $string.concat(_pipe$1);
}

/**
 * Dấu phân cách hay gặp nhất trên dòng đầu (ngoài ngoặc kép).
 */
export function doan_phan_cach(van_ban) {
  let _block;
  let _pipe = bo_bom(van_ban);
  let _pipe$1 = $string.split_once(_pipe, "\n");
  let _pipe$2 = $result.map(_pipe$1, (p) => { return p[0]; });
  _block = $result.unwrap(_pipe$2, van_ban);
  let dau = _block;
  let dem = (c) => { return $list.length($string.split(bo_ngoac(dau), c)) - 1; };
  let _pipe$3 = toList([",", ";", "\t"]);
  let _pipe$4 = $list.map(_pipe$3, (c) => { return [c, dem(c)]; });
  let _pipe$5 = $list.fold(
    _pipe$4,
    [",", 0],
    (m, x) => {
      let $ = x[1] > m[1];
      if ($) {
        return x;
      } else {
        return m;
      }
    },
  );
  return ((x) => { return x[0]; })(_pipe$5);
}

function tach_csv(
  loop$ky_tu,
  loop$pc,
  loop$trong_ngoac,
  loop$o,
  loop$dong,
  loop$ket_qua,
  loop$so_dong
) {
  while (true) {
    let ky_tu = loop$ky_tu;
    let pc = loop$pc;
    let trong_ngoac = loop$trong_ngoac;
    let o = loop$o;
    let dong = loop$dong;
    let ket_qua = loop$ket_qua;
    let so_dong = loop$so_dong;
    if (ky_tu instanceof $Empty) {
      if (trong_ngoac) {
        return new Error(
          ("CSV: dấu ngoặc kép mở ở dòng " + $int.to_string(so_dong)) + " không được đóng.",
        );
      } else {
        return new Ok(
          $list.reverse(
            listPrepend($list.reverse(listPrepend(o, dong)), ket_qua),
          ),
        );
      }
    } else if (trong_ngoac) {
      let $ = ky_tu.tail;
      if ($ instanceof $Empty) {
        let $1 = ky_tu.head;
        if ($1 === "\"") {
          let con = $;
          loop$ky_tu = con;
          loop$pc = pc;
          loop$trong_ngoac = false;
          loop$o = o;
          loop$dong = dong;
          loop$ket_qua = ket_qua;
          loop$so_dong = so_dong;
        } else {
          let c = $1;
          let con = $;
          let _block;
          let $2 = (c === "\n") || (c === "\r\n");
          if ($2) {
            _block = so_dong + 1;
          } else {
            _block = so_dong;
          }
          let sd = _block;
          loop$ky_tu = con;
          loop$pc = pc;
          loop$trong_ngoac = true;
          loop$o = o + c;
          loop$dong = dong;
          loop$ket_qua = ket_qua;
          loop$so_dong = sd;
        }
      } else {
        let $1 = ky_tu.head;
        if ($1 === "\"") {
          let $2 = $.head;
          if ($2 === "\"") {
            let con = $.tail;
            loop$ky_tu = con;
            loop$pc = pc;
            loop$trong_ngoac = true;
            loop$o = o + "\"";
            loop$dong = dong;
            loop$ket_qua = ket_qua;
            loop$so_dong = so_dong;
          } else {
            let con = $;
            loop$ky_tu = con;
            loop$pc = pc;
            loop$trong_ngoac = false;
            loop$o = o;
            loop$dong = dong;
            loop$ket_qua = ket_qua;
            loop$so_dong = so_dong;
          }
        } else {
          let c = $1;
          let con = $;
          let _block;
          let $2 = (c === "\n") || (c === "\r\n");
          if ($2) {
            _block = so_dong + 1;
          } else {
            _block = so_dong;
          }
          let sd = _block;
          loop$ky_tu = con;
          loop$pc = pc;
          loop$trong_ngoac = true;
          loop$o = o + c;
          loop$dong = dong;
          loop$ket_qua = ket_qua;
          loop$so_dong = sd;
        }
      }
    } else {
      let $ = ky_tu.head;
      if ($ === "\"" && o === "") {
        let con = ky_tu.tail;
        loop$ky_tu = con;
        loop$pc = pc;
        loop$trong_ngoac = true;
        loop$o = o;
        loop$dong = dong;
        loop$ket_qua = ket_qua;
        loop$so_dong = so_dong;
      } else {
        let c = $;
        if (c === pc) {
          let con = ky_tu.tail;
          loop$ky_tu = con;
          loop$pc = pc;
          loop$trong_ngoac = false;
          loop$o = "";
          loop$dong = listPrepend(o, dong);
          loop$ket_qua = ket_qua;
          loop$so_dong = so_dong;
        } else {
          let c = $;
          if (((c === "\n") || (c === "\r\n")) || (c === "\r")) {
            let con = ky_tu.tail;
            loop$ky_tu = con;
            loop$pc = pc;
            loop$trong_ngoac = false;
            loop$o = "";
            loop$dong = toList([]);
            loop$ket_qua = listPrepend(
              $list.reverse(listPrepend(o, dong)),
              ket_qua,
            );
            loop$so_dong = so_dong + 1;
          } else {
            let c = $;
            let con = ky_tu.tail;
            loop$ky_tu = con;
            loop$pc = pc;
            loop$trong_ngoac = false;
            loop$o = o + c;
            loop$dong = dong;
            loop$ket_qua = ket_qua;
            loop$so_dong = so_dong;
          }
        }
      }
    }
  }
}

/**
 * Tách văn bản CSV thành các dòng ô. Bỏ dòng trống; giữ nguyên khoảng trắng
 * trong ô (gọi string.trim nếu cần). Lỗi khi ngoặc kép không đóng.
 */
export function csv(van_ban, phan_cach) {
  let _block;
  let _pipe = van_ban;
  let _pipe$1 = bo_bom(_pipe);
  _block = $string.to_graphemes(_pipe$1);
  let ky_tu = _block;
  let _pipe$2 = tach_csv(ky_tu, phan_cach, false, "", toList([]), toList([]), 1);
  return $result.map(
    _pipe$2,
    (dong) => {
      return $list.filter(
        dong,
        (o) => {
          return (!isEqual(o, toList([""]))) && (!isEqual(o, toList([])));
        },
      );
    },
  );
}

/**
 * Ghi một ô CSV: đặt trong ngoặc kép khi cần.
 */
export function o_csv(s) {
  let $ = (($string.contains(s, ",") || $string.contains(s, "\"")) || $string.contains(
    s,
    "\n",
  )) || $string.contains(s, ";");
  if ($) {
    return ("\"" + $string.replace(s, "\"", "\"\"")) + "\"";
  } else {
    return s;
  }
}

function cot_cua(ten) {
  let $ = $string.lowercase($string.trim(ten));
  if ($ === "density") {
    return new Ok(new CotMatDo());
  } else if ($ === "n0") {
    return new Ok(new CotMatDo());
  } else if ($ === "n₀") {
    return new Ok(new CotMatDo());
  } else if ($ === "mat_do") {
    return new Ok(new CotMatDo());
  } else if ($ === "so_moi") {
    return new Ok(new CotMatDo());
  } else if ($ === "prey") {
    return new Ok(new CotMatDo());
  } else if ($ === "eaten") {
    return new Ok(new CotBiAn());
  } else if ($ === "an") {
    return new Ok(new CotBiAn());
  } else if ($ === "bi_an") {
    return new Ok(new CotBiAn());
  } else if ($ === "so_bi_an") {
    return new Ok(new CotBiAn());
  } else if ($ === "killed") {
    return new Ok(new CotBiAn());
  } else if ($ === "alive") {
    return new Ok(new CotConSong());
  } else if ($ === "con_song") {
    return new Ok(new CotConSong());
  } else if ($ === "con") {
    return new Ok(new CotConSong());
  } else if ($ === "group") {
    return new Ok(new CotNhom());
  } else if ($ === "nhom") {
    return new Ok(new CotNhom());
  } else if ($ === "spp") {
    return new Ok(new CotNhom());
  } else if ($ === "size") {
    return new Ok(new CotNhom());
  } else if ($ === "loai") {
    return new Ok(new CotNhom());
  } else if ($ === "treatment") {
    return new Ok(new CotNhom());
  } else {
    return new Error(undefined);
  }
}

function kiem_tra(b, noi) {
  let $ = b.mat_do < 1;
  let $1 = (b.bi_an < 0) || (b.bi_an > b.mat_do);
  let $2 = b.con_song;
  if ($) {
    return new Error(
      ((noi + ": N₀ = ") + $int.to_string(b.mat_do)) + " phải ≥ 1.",
    );
  } else if ($1) {
    return new Error(
      ((((noi + ": số bị ăn ") + $int.to_string(b.bi_an)) + " phải trong [0, N₀ = ") + $int.to_string(
        b.mat_do,
      )) + "].",
    );
  } else if ($2 instanceof Some) {
    let c = $2[0];
    if ((c + b.bi_an) !== b.mat_do) {
      return new Error(
        ((((noi + ": bị ăn + còn sống = ") + $int.to_string(b.bi_an + c)) + " khác N₀ = ") + $int.to_string(
          b.mat_do,
        )) + ".",
      );
    } else {
      return new Ok([b.nhom, [b.mat_do, b.bi_an]]);
    }
  } else {
    return new Ok([b.nhom, [b.mat_do, b.bi_an]]);
  }
}

function ma_cua(t, i) {
  let _block;
  let _pipe = $string.lowercase(bo_dau(t));
  let _pipe$1 = $string.to_graphemes(_pipe);
  let _pipe$2 = $list.map(
    _pipe$1,
    (c) => {
      let $ = $string.contains("abcdefghijklmnopqrstuvwxyz0123456789", c);
      if ($) {
        return c;
      } else {
        return "-";
      }
    },
  );
  let _pipe$3 = $string.concat(_pipe$2);
  let _pipe$4 = $string.split(_pipe$3, "-");
  let _pipe$5 = $list.filter(_pipe$4, (p) => { return p !== ""; });
  _block = $string.join(_pipe$5, "-");
  let ma = _block;
  if (ma === "") {
    return "nhom-" + $int.to_string(i + 1);
  } else {
    return ma;
  }
}

function kiem_tra_nhom(nhom) {
  return $list.try_each(
    nhom,
    (n) => {
      let _block;
      let _pipe = $list.map(n.thi_nghiem, (d) => { return d[0]; });
      _block = $list.unique(_pipe);
      let mat_do = _block;
      let $ = $list.length(n.thi_nghiem) < 5;
      let $1 = $list.length(mat_do) < 2;
      if ($) {
        return new Error(
          ((("Nhóm '" + n.ten) + "' chỉ có ") + $int.to_string(
            $list.length(n.thi_nghiem),
          )) + " lần thí nghiệm; cần ít nhất 5 để so bốn mô hình bằng AICc.",
        );
      } else if ($1) {
        return new Error(
          ("Nhóm '" + n.ten) + "' chỉ có một mật độ N₀; cần ít nhất 2 mật độ.",
        );
      } else {
        return new Ok(undefined);
      }
    },
  );
}

/**
 * Chia bản ghi theo nhóm (thứ tự xuất hiện) và ghép thành một bộ dữ liệu.
 */
export function tu_ban_ghi(ban_ghi, ten, thoi_gian, nguon) {
  return $result.try$(
    $list.try_map(ban_ghi, (x) => { return kiem_tra(x[1], x[0]); }),
    (da) => {
      if (da instanceof $Empty) {
        return new Error("Không có lần thí nghiệm nào.");
      } else {
        let _block;
        let _pipe = $list.map(da, (x) => { return x[0]; });
        _block = $list.unique(_pipe);
        let ten_nhom = _block;
        let nhom = $list.index_map(
          ten_nhom,
          (t, i) => {
            let _block$1;
            if (t === "") {
              _block$1 = "tat-ca";
            } else {
              _block$1 = ma_cua(t, i);
            }
            let ma = _block$1;
            let _block$2;
            if (t === "") {
              _block$2 = "tất cả";
            } else {
              _block$2 = t;
            }
            let hien = _block$2;
            return new Nhom(
              ma,
              hien,
              $list.filter_map(
                da,
                (x) => {
                  let $ = x[0] === t;
                  if ($) {
                    return new Ok(x[1]);
                  } else {
                    return new Error(undefined);
                  }
                },
              ),
            );
          },
        );
        let _pipe$1 = kiem_tra_nhom(nhom);
        return $result.map(
          _pipe$1,
          (_) => {
            return new BoDuLieu(
              "tep",
              ten,
              "kẻ săn trong tệp",
              "con mồi trong tệp",
              thoi_gian,
              nguon,
              nhom,
            );
          },
        );
      }
    },
  );
}

function so_nguyen(s) {
  let s$1 = $string.trim(s);
  let $ = $int.parse(s$1);
  if ($ instanceof Ok) {
    return $;
  } else {
    let $1 = $float.parse($string.replace(s$1, ",", "."));
    if ($1 instanceof Ok) {
      let f = $1[0];
      let $2 = f === $float.floor(f);
      if ($2) {
        return new Ok($float.round(f));
      } else {
        return new Error(undefined);
      }
    } else {
      return $1;
    }
  }
}

/**
 * Đọc số thực kiểu Việt hoặc kiểu Anh: "40", "40.5", "40,5".
 */
export function so_thuc(s) {
  let s$1 = $string.replace($string.trim(s), ",", ".");
  let $ = $float.parse(s$1);
  if ($ instanceof Ok) {
    return $;
  } else {
    let _pipe = $int.parse(s$1);
    return $result.map(_pipe, $int.to_float);
  }
}

/**
 * Giải JSON thành Dynamic (JSON.parse của JavaScript).
 */
export function json(van_ban) {
  let _pipe = json_doc(bo_bom(van_ban));
  return $result.map_error(_pipe, (e) => { return "JSON không hợp lệ: " + e; });
}

function so_nguyen_json() {
  return $decode.one_of(
    $decode.int,
    toList([
      (() => {
        let _pipe = $decode.float;
        return $decode.then$(
          _pipe,
          (f) => {
            let $ = f === $float.floor(f);
            if ($) {
              return $decode.success($float.round(f));
            } else {
              return $decode.failure(0, "số nguyên");
            }
          },
        );
      })(),
      (() => {
        let _pipe = $decode.string;
        return $decode.then$(
          _pipe,
          (s) => {
            let $ = so_nguyen(s);
            if ($ instanceof Ok) {
              let v = $[0];
              return $decode.success(v);
            } else {
              return $decode.failure(0, "số nguyên");
            }
          },
        );
      })(),
    ]),
  );
}

function so_thuc_json() {
  return $decode.one_of(
    $decode.float,
    toList([
      (() => {
        let _pipe = $decode.int;
        return $decode.map(_pipe, $int.to_float);
      })(),
    ]),
  );
}

function truong_tuy_chon(ten, bo_giai) {
  return $list.fold(
    ten,
    $decode.success(new None()),
    (acc, t) => {
      return $decode.then$(
        acc,
        (a) => {
          return $decode.optional_field(
            t,
            new None(),
            $decode.optional(bo_giai),
            (b) => { return $decode.success($option.or(a, b)); },
          );
        },
      );
    },
  );
}

function truong_bat_buoc(ten, bo_giai, gia_tri_gia) {
  return $decode.then$(
    truong_tuy_chon(ten, bo_giai),
    (v) => {
      if (v instanceof Some) {
        let x = v[0];
        return $decode.success(x);
      } else {
        let dau;
        if (ten instanceof $Empty) {
          throw makeError(
            "let_assert",
            FILEPATH,
            "sinh_quyen/doc_du_lieu",
            483,
            "truong_bat_buoc",
            "Pattern match failed, no pattern matched the value.",
            {
              value: ten,
              start: 15104,
              end: 15130,
              pattern_start: 15115,
              pattern_end: 15124
            }
          )
        } else {
          dau = ten.head;
        }
        return $decode.failure(gia_tri_gia, "trường " + dau);
      }
    },
  );
}

function ban_ghi_json() {
  return $decode.then$(
    truong_bat_buoc(
      toList(["density", "n0", "N0", "mat_do", "so_moi"]),
      so_nguyen_json(),
      0,
    ),
    (n) => {
      return $decode.then$(
        truong_bat_buoc(
          toList(["eaten", "an", "bi_an", "so_bi_an"]),
          so_nguyen_json(),
          0,
        ),
        (a) => {
          return $decode.then$(
            truong_tuy_chon(toList(["alive", "con_song"]), so_nguyen_json()),
            (s) => {
              return $decode.then$(
                truong_tuy_chon(
                  toList(["group", "nhom", "spp", "size", "loai"]),
                  $decode.one_of(
                    $decode.string,
                    toList([
                      (() => {
                        let _pipe = $decode.int;
                        return $decode.map(_pipe, $int.to_string);
                      })(),
                    ]),
                  ),
                ),
                (g) => {
                  return $decode.success(
                    new BanGhi(n, a, s, $option.unwrap(g, "")),
                  );
                },
              );
            },
          );
        },
      );
    },
  );
}

function nhom_json() {
  return $decode.then$(
    truong_tuy_chon(toList(["ma"]), $decode.string),
    (ma) => {
      return $decode.then$(
        truong_bat_buoc(toList(["ten", "name"]), $decode.string, ""),
        (ten) => {
          return $decode.field(
            "thi_nghiem",
            $decode.list(
              $decode.field(
                0,
                so_nguyen_json(),
                (n) => {
                  return $decode.field(
                    1,
                    so_nguyen_json(),
                    (a) => { return $decode.success([n, a]); },
                  );
                },
              ),
            ),
            (tn) => {
              return $decode.success(new Nhom($option.unwrap(ma, ten), ten, tn));
            },
          );
        },
      );
    },
  );
}

function dang_json(la_mang) {
  if (la_mang) {
    let _pipe = $decode.list(ban_ghi_json());
    return $decode.map(_pipe, (var0) => { return new MangBanGhi(var0); });
  } else {
    return $decode.then$(
      truong_tuy_chon(toList(["ten", "name"]), $decode.string),
      (ten) => {
        return $decode.then$(
          truong_tuy_chon(toList(["thoi_gian", "T"]), so_thuc_json()),
          (t) => {
            return $decode.then$(
              truong_tuy_chon(toList(["nguon", "source"]), $decode.string),
              (nguon) => {
                return $decode.field(
                  "nhom",
                  $decode.list(nhom_json()),
                  (nhom) => {
                    return $decode.success(
                      new CoSieuDuLieu(ten, t, nguon, nhom),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}

function ten_kieu(k) {
  if (k === "Int") {
    return "số nguyên";
  } else if (k === "Float") {
    return "số";
  } else if (k === "String") {
    return "chuỗi";
  } else if (k === "List") {
    return "mảng";
  } else if (k === "Dict") {
    return "đối tượng";
  } else if (k === "Object") {
    return "đối tượng";
  } else if (k === "Nil") {
    return "null";
  } else if (k === "Bool") {
    return "true/false";
  } else if (k === "Field") {
    return "trường";
  } else {
    return k;
  }
}

function duong_dan(p) {
  let _pipe = $list.map(
    p,
    (x) => {
      let $ = $int.parse(x);
      if ($ instanceof Ok) {
        let i = $[0];
        return ("[" + $int.to_string(i + 1)) + "]";
      } else {
        return "." + x;
      }
    },
  );
  let _pipe$1 = $string.concat(_pipe);
  return ((s) => {
    let $ = $string.starts_with(s, ".");
    if ($) {
      return $string.drop_start(s, 1);
    } else {
      return s;
    }
  })(_pipe$1);
}

function loi_giai_ma(ds) {
  if (ds instanceof $Empty) {
    return "JSON: không đúng dạng.";
  } else {
    let e = ds.head;
    return (((("JSON: cần " + ten_kieu(e.expected)) + ", gặp ") + ten_kieu(
      e.found,
    )) + (() => {
      let $ = e.path;
      if ($ instanceof $Empty) {
        return "";
      } else {
        let p = $;
        return " ở " + duong_dan(p);
      }
    })()) + ". Dạng nhận: mảng [{\"density\": 2, \"eaten\": 1}, …] hoặc {\"thoi_gian\": 40, \"nhom\": [{\"ten\": …, \"thi_nghiem\": [[2, 1], …]}]}.";
  }
}

function can_thoi_gian(t) {
  if (t instanceof Some) {
    let v = t[0];
    if (v > 0.0) {
      return new Ok(v);
    } else {
      return new Error("Thời gian thí nghiệm T phải > 0.");
    }
  } else {
    return new Error(
      "Cần thời gian thí nghiệm: thêm T=<giờ> (ví dụ T=24). Không có T thì không ước lượng được tốc độ tấn công và thời gian xử lý.",
    );
  }
}

/**
 * Đọc JSON. `thoi_gian` của dòng lệnh (nếu có) được ưu tiên hơn trong tệp.
 */
export function tu_json(van_ban, ten, thoi_gian) {
  return $result.try$(
    json(van_ban),
    (d) => {
      return $result.try$(
        (() => {
          let _pipe = $decode.run(
            d,
            dang_json(
              $result.is_ok($decode.run(d, $decode.list($decode.dynamic))),
            ),
          );
          return $result.map_error(_pipe, loi_giai_ma);
        })(),
        (dang) => {
          if (dang instanceof MangBanGhi) {
            let ds = dang[0];
            return $result.try$(
              can_thoi_gian(thoi_gian),
              (t) => {
                return tu_ban_ghi(
                  $list.index_map(
                    ds,
                    (b, i) => {
                      return ["JSON bản ghi " + $int.to_string(i + 1), b];
                    },
                  ),
                  ten,
                  t,
                  "tệp JSON của người dùng",
                );
              },
            );
          } else {
            let ten_tep = dang.ten;
            let t_tep = dang.thoi_gian;
            let nguon = dang.nguon;
            let nhom = dang.nhom;
            return $result.try$(
              can_thoi_gian($option.or(thoi_gian, t_tep)),
              (t) => {
                let ban_ghi = $list.flat_map(
                  nhom,
                  (n) => {
                    return $list.index_map(
                      n.thi_nghiem,
                      (d, i) => {
                        return [
                          (("JSON nhóm '" + n.ten) + "' lần ") + $int.to_string(
                            i + 1,
                          ),
                          new BanGhi(d[0], d[1], new None(), n.ten),
                        ];
                      },
                    );
                  },
                );
                return $result.try$(
                  tu_ban_ghi(
                    ban_ghi,
                    $option.unwrap(ten_tep, ten),
                    t,
                    $option.unwrap(nguon, "tệp JSON của người dùng"),
                  ),
                  (bo) => {
                    return new Ok(
                      new BoDuLieu(
                        bo.ma,
                        bo.ten,
                        bo.ke_san,
                        bo.con_moi,
                        bo.thoi_gian,
                        bo.nguon,
                        $list.map2(
                          bo.nhom,
                          nhom,
                          (a, b) => {
                            return new Nhom(b.ma, a.ten, a.thi_nghiem);
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            );
          }
        },
      );
    },
  );
}

/**
 * CSV dạng dài: density,eaten,alive,group.
 */
export function sang_csv(b) {
  let _pipe = listPrepend(
    "density,eaten,alive,group",
    $list.flat_map(
      b.nhom,
      (n) => {
        return $list.map(
          n.thi_nghiem,
          (d) => {
            return ((((($int.to_string(d[0]) + ",") + $int.to_string(d[1])) + ",") + $int.to_string(
              d[0] - d[1],
            )) + ",") + o_csv(n.ten);
          },
        );
      },
    ),
  );
  let _pipe$1 = $string.join(_pipe, "\n");
  return $string.append(_pipe$1, "\n");
}

function chuoi_json(s) {
  return ("\"" + (() => {
    let _pipe = $string.to_graphemes(s);
    let _pipe$1 = $list.map(
      _pipe,
      (c) => {
        if (c === "\"") {
          return "\\\"";
        } else if (c === "\\") {
          return "\\\\";
        } else if (c === "\n") {
          return "\\n";
        } else if (c === "\t") {
          return "\\t";
        } else if (c === "\r") {
          return "\\r";
        } else {
          return c;
        }
      },
    );
    return $string.concat(_pipe$1);
  })()) + "\"";
}

/**
 * JSON có siêu dữ liệu, đọc lại được bằng tu_json.
 */
export function sang_json(b) {
  let _block;
  let _pipe = $list.map(
    b.nhom,
    (n) => {
      return ((((("    {\"ma\": " + chuoi_json(n.ma)) + ", \"ten\": ") + chuoi_json(
        n.ten,
      )) + ",\n     \"thi_nghiem\": [") + (() => {
        let _pipe = $list.map(
          n.thi_nghiem,
          (d) => {
            return ((("[" + $int.to_string(d[0])) + ", ") + $int.to_string(d[1])) + "]";
          },
        );
        return $string.join(_pipe, ", ");
      })()) + "]}";
    },
  );
  _block = $string.join(_pipe, ",\n");
  let nhom = _block;
  return ((((((("{\n  \"ten\": " + chuoi_json(b.ten)) + ",\n  \"thoi_gian\": ") + $so.viet(
    b.thoi_gian,
  )) + ",\n  \"nguon\": ") + chuoi_json(b.nguon)) + ",\n  \"nhom\": [\n") + nhom) + "\n  ]\n}\n";
}

export function tu_csv(van_ban, ten, thoi_gian) {
  let pc = doan_phan_cach(van_ban);
  return $result.try$(
    csv(van_ban, pc),
    (dong) => {
      if (dong instanceof $Empty) {
        return new Error("CSV rỗng.");
      } else {
        let dau = dong.head;
        let than = dong.tail;
        let vi_tri = (c) => {
          let _pipe = $list.index_map(
            dau,
            (t, i) => { return [cot_cua(t), i]; },
          );
          return $list.find_map(
            _pipe,
            (x) => {
              let $ = isEqual(x[0], new Ok(c));
              if ($) {
                return new Ok(x[1]);
              } else {
                return new Error(undefined);
              }
            },
          );
        };
        let co_dau = $string.join(dau, pc);
        return $result.try$(
          (() => {
            let _pipe = vi_tri(new CotMatDo());
            return $result.replace_error(
              _pipe,
              (("CSV: không thấy cột N₀ (một trong: " + ten_mat_do) + "). Dòng đầu: ") + co_dau,
            );
          })(),
          (i_n) => {
            return $result.try$(
              (() => {
                let _pipe = vi_tri(new CotBiAn());
                return $result.replace_error(
                  _pipe,
                  (("CSV: không thấy cột số bị ăn (một trong: " + ten_bi_an) + "). Dòng đầu: ") + co_dau,
                );
              })(),
              (i_a) => {
                let i_s = vi_tri(new CotConSong());
                let i_g = vi_tri(new CotNhom());
                return $result.try$(
                  (() => {
                    let _pipe = $list.index_map(
                      than,
                      (o, k) => { return [o, k + 2]; },
                    );
                    return $list.try_map(
                      _pipe,
                      (x) => {
                        let o;
                        let so_dong;
                        o = x[0];
                        so_dong = x[1];
                        let noi = "CSV dòng " + $int.to_string(so_dong);
                        let lay = (i) => {
                          let _pipe$1 = $list.drop(o, i);
                          return $list.first(_pipe$1);
                        };
                        let so = (i, ten_cot) => {
                          let $ = lay(i);
                          if ($ instanceof Ok) {
                            let v = $[0];
                            let _pipe$1 = so_nguyen(v);
                            return $result.replace_error(
                              _pipe$1,
                              ((((noi + ": '") + $string.trim(v)) + "' ở cột ") + ten_cot) + " không phải số nguyên.",
                            );
                          } else {
                            return new Error(
                              ((noi + ": thiếu cột ") + ten_cot) + ".",
                            );
                          }
                        };
                        return $result.try$(
                          so(i_n, "N₀"),
                          (n) => {
                            return $result.try$(
                              so(i_a, "số bị ăn"),
                              (a) => {
                                return $result.try$(
                                  (() => {
                                    if (i_s instanceof Ok) {
                                      let i = i_s[0];
                                      let _pipe$1 = so(i, "còn sống");
                                      return $result.map(
                                        _pipe$1,
                                        (var0) => { return new Some(var0); },
                                      );
                                    } else {
                                      return new Ok(new None());
                                    }
                                  })(),
                                  (s) => {
                                    let _block;
                                    if (i_g instanceof Ok) {
                                      let i = i_g[0];
                                      let _pipe$1 = lay(i);
                                      let _pipe$2 = $result.map(
                                        _pipe$1,
                                        $string.trim,
                                      );
                                      _block = $result.unwrap(_pipe$2, "");
                                    } else {
                                      _block = "";
                                    }
                                    let g = _block;
                                    return new Ok([noi, new BanGhi(n, a, s, g)]);
                                  },
                                );
                              },
                            );
                          },
                        );
                      },
                    );
                  })(),
                  (ban_ghi) => {
                    return tu_ban_ghi(
                      ban_ghi,
                      ten,
                      thoi_gian,
                      "tệp CSV của người dùng",
                    );
                  },
                );
              },
            );
          },
        );
      }
    },
  );
}

/**
 * Đọc theo đuôi tệp: .json → JSON, còn lại → CSV.
 */
export function doc(duong_dan, van_ban, thoi_gian) {
  let _block;
  let $ = (() => {
    let _pipe = $string.split(duong_dan, "/");
    return $list.last(_pipe);
  })();
  if ($ instanceof Ok) {
    let t = $[0];
    _block = t;
  } else {
    _block = duong_dan;
  }
  let ten = _block;
  let $1 = $string.ends_with($string.lowercase(duong_dan), ".json");
  if ($1) {
    return tu_json(van_ban, ten, thoi_gian);
  } else {
    return $result.try$(
      can_thoi_gian(thoi_gian),
      (t) => { return tu_csv(van_ban, ten, t); },
    );
  }
}
