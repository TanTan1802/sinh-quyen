import * as $int from "../../gleam_stdlib/gleam/int.mjs";
import * as $list from "../../gleam_stdlib/gleam/list.mjs";
import { toList, prepend as listPrepend } from "../gleam.mjs";

/**
 * Như `list.map`, nhưng chia cho nhiều tiến trình khi chạy trên BEAM. `f` phải
 * là hàm thuần. Gọi lồng nhau thì chỉ tầng ngoài chạy song song. Số luồng là
 * số nhân CPU, hoặc theo biến môi trường SINH_QUYEN_LUONG.
 */
export function anh_xa(xs, f) {
  return $list.map(xs, f);
}

/**
 * [f(0), f(1), …, f(n − 1)].
 */
export function lap(n, f) {
  let _pipe = $int.range(
    0,
    n,
    toList([]),
    (acc, i) => { return listPrepend(i, acc); },
  );
  let _pipe$1 = $list.reverse(_pipe);
  return anh_xa(_pipe$1, f);
}
