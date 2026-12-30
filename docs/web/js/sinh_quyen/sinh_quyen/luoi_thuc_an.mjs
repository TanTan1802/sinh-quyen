import * as $dict from "../../gleam_stdlib/gleam/dict.mjs";
import * as $float from "../../gleam_stdlib/gleam/float.mjs";
import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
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
  makeError,
  divideFloat,
  isEqual,
} from "../gleam.mjs";
import * as $loai from "../sinh_quyen/loai.mjs";
import { TuDuong } from "../sinh_quyen/loai.mjs";

const FILEPATH = "src/sinh_quyen/luoi_thuc_an.gleam";

export function tao(ds) {
  let _pipe = ds;
  let _pipe$1 = $list.map(_pipe, (l) => { return [l.ma, l]; });
  return $dict.from_list(_pipe$1);
}

/**
 * Những loài mà `ma` ăn.
 */
export function con_moi(luoi, ma) {
  let $ = $dict.get(luoi, ma);
  if ($ instanceof Ok) {
    let l = $[0];
    return l.thuc_an;
  } else {
    return toList([]);
  }
}

/**
 * Những loài ăn `ma`.
 */
export function ke_an(luoi, ma) {
  let _pipe = luoi;
  let _pipe$1 = $dict.values(_pipe);
  let _pipe$2 = $list.filter(
    _pipe$1,
    (l) => { return $list.contains(l.thuc_an, ma); },
  );
  let _pipe$3 = $list.map(_pipe$2, (l) => { return l.ma; });
  return $list.sort(_pipe$3, $string.compare);
}

function tinh_bac(luoi, ma, dang_xet) {
  return $result.try$(
    $dict.get(luoi, ma),
    (l) => {
      let $ = l.che_do_an;
      let $1 = l.thuc_an;
      if ($ instanceof TuDuong) {
        return new Ok(1.0);
      } else if ($1 instanceof $Empty) {
        return new Error(undefined);
      } else {
        let moi = $1;
        let dang_xet$1 = $set.insert(dang_xet, ma);
        let _block;
        let _pipe = moi;
        let _pipe$1 = $list.filter(
          _pipe,
          (m) => { return !$set.contains(dang_xet$1, m); },
        );
        _block = $list.filter_map(
          _pipe$1,
          (m) => { return tinh_bac(luoi, m, dang_xet$1); },
        );
        let cac_bac = _block;
        if (cac_bac instanceof $Empty) {
          return new Error(undefined);
        } else {
          return new Ok(
            1.0 + (divideFloat(
              $float.sum(cac_bac),
              $int.to_float($list.length(cac_bac))
            )),
          );
        }
      }
    },
  );
}

/**
 * Bậc dinh dưỡng (trophic level), theo công thức thường dùng trong
 * sinh thái học: sinh vật sản xuất = 1, sinh vật tiêu thụ = 1 + trung bình
 * bậc của các con mồi. Trả `Error` nếu chưa có dữ liệu thức ăn.
 */
export function bac_dinh_duong(luoi, ma) {
  return tinh_bac(luoi, ma, $set.new$());
}

function bfs(loop$luoi, loop$dich, loop$hang_doi, loop$da_tham) {
  while (true) {
    let luoi = loop$luoi;
    let dich = loop$dich;
    let hang_doi = loop$hang_doi;
    let da_tham = loop$da_tham;
    if (hang_doi instanceof $Empty) {
      return new Error(undefined);
    } else {
      let duong = hang_doi.head;
      let con_lai = hang_doi.tail;
      let hien_tai;
      if (duong instanceof $Empty) {
        throw makeError(
          "let_assert",
          FILEPATH,
          "sinh_quyen/luoi_thuc_an",
          85,
          "bfs",
          "Pattern match failed, no pattern matched the value.",
          {
            value: duong,
            start: 2728,
            end: 2761,
            pattern_start: 2739,
            pattern_end: 2753
          }
        )
      } else {
        hien_tai = duong.head;
      }
      let $ = hien_tai === dich;
      if ($) {
        return new Ok($list.reverse(duong));
      } else {
        let _block;
        let _pipe = ke_an(luoi, hien_tai);
        _block = $list.filter(
          _pipe,
          (k) => { return !$set.contains(da_tham, k); },
        );
        let ke = _block;
        let moi = $list.map(ke, (k) => { return listPrepend(k, duong); });
        let da_tham$1 = $list.fold(ke, da_tham, $set.insert);
        loop$luoi = luoi;
        loop$dich = dich;
        loop$hang_doi = $list.append(con_lai, moi);
        loop$da_tham = da_tham$1;
      }
    }
  }
}

/**
 * Tìm chuỗi thức ăn ngắn nhất (BFS) theo chiều dòng năng lượng:
 * từ `tu` (bị ăn) tới `den` (kẻ ăn).
 */
export function chuoi(luoi, tu, den) {
  return bfs(luoi, den, toList([toList([tu])]), $set.from_list(toList([tu])));
}

function dfs_dai_nhat(luoi, ma, da_tham) {
  let da_tham$1 = $set.insert(da_tham, ma);
  let _block;
  let _pipe = ke_an(luoi, ma);
  let _pipe$1 = $list.filter(
    _pipe,
    (k) => { return !$set.contains(da_tham$1, k); },
  );
  let _pipe$2 = $list.map(
    _pipe$1,
    (k) => { return dfs_dai_nhat(luoi, k, da_tham$1); },
  );
  _block = $list.fold(
    _pipe$2,
    toList([]),
    (tot, c) => {
      let $ = $list.length(c) > $list.length(tot);
      if ($) {
        return c;
      } else {
        return tot;
      }
    },
  );
  let duoi = _block;
  return listPrepend(ma, duoi);
}

/**
 * Chuỗi thức ăn dài nhất trong lưới, bắt đầu từ một sinh vật sản xuất.
 */
export function chuoi_dai_nhat(luoi) {
  let _pipe = luoi;
  let _pipe$1 = $dict.values(_pipe);
  let _pipe$2 = $list.filter(
    _pipe$1,
    (l) => { return l.che_do_an instanceof TuDuong; },
  );
  let _pipe$3 = $list.sort(
    _pipe$2,
    (a, b) => { return $string.compare(a.ma, b.ma); },
  );
  let _pipe$4 = $list.map(
    _pipe$3,
    (l) => { return dfs_dai_nhat(luoi, l.ma, $set.new$()); },
  );
  return $list.fold(
    _pipe$4,
    toList([]),
    (tot_nhat, c) => {
      let $ = $list.length(c) > $list.length(tot_nhat);
      if ($) {
        return c;
      } else {
        return tot_nhat;
      }
    },
  );
}

function lan_truyen(loop$luoi, loop$da_mat, loop$ket_qua) {
  while (true) {
    let luoi = loop$luoi;
    let da_mat = loop$da_mat;
    let ket_qua = loop$ket_qua;
    let _block;
    let _pipe = luoi;
    let _pipe$1 = $dict.values(_pipe);
    let _pipe$2 = $list.filter(
      _pipe$1,
      (l) => {
        return (!$set.contains(da_mat, l.ma) && (!isEqual(l.thuc_an, toList([])))) && $list.all(
          l.thuc_an,
          (m) => { return $set.contains(da_mat, m); },
        );
      },
    );
    let _pipe$3 = $list.map(_pipe$2, (l) => { return l.ma; });
    _block = $list.sort(_pipe$3, $string.compare);
    let dot_moi = _block;
    if (dot_moi instanceof $Empty) {
      return ket_qua;
    } else {
      loop$luoi = luoi;
      loop$da_mat = $list.fold(dot_moi, da_mat, $set.insert);
      loop$ket_qua = $list.append($list.reverse(dot_moi), ket_qua);
    }
  }
}

/**
 * Mô phỏng tuyệt chủng dây chuyền: xóa `ma` khỏi hệ sinh thái, rồi lặp
 * lại việc xóa mọi loài đã mất *toàn bộ* nguồn thức ăn, tới khi ổn định.
 * Trả về các loài bị kéo theo, theo thứ tự biến mất.
 */
export function tuyet_chung_day_chuyen(luoi, ma) {
  let _pipe = lan_truyen(luoi, $set.from_list(toList([ma])), toList([]));
  return $list.reverse(_pipe);
}

/**
 * Xếp hạng "loài then chốt" (keystone): loài nào biến mất thì kéo theo
 * nhiều loài nhất. Hòa thì xét số loài trực tiếp ăn nó.
 */
export function loai_then_chot(luoi) {
  let _pipe = luoi;
  let _pipe$1 = $dict.keys(_pipe);
  let _pipe$2 = $list.map(
    _pipe$1,
    (ma) => {
      return [
        ma,
        $list.length(tuyet_chung_day_chuyen(luoi, ma)),
        $list.length(ke_an(luoi, ma)),
      ];
    },
  );
  return $list.sort(
    _pipe$2,
    (a, b) => {
      let _pipe$3 = $int.compare(b[1], a[1]);
      let _pipe$4 = $order.break_tie(_pipe$3, $int.compare(b[2], a[2]));
      return $order.break_tie(_pipe$4, $string.compare(a[0], b[0]));
    },
  );
}
