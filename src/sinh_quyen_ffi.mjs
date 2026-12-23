// Hàm thuần, chạy được cả trong Node lẫn trình duyệt (trang docs/web).
import { Ok, Error } from "./gleam.mjs";
export function cos(x) { return Math.cos(x); }
export function atan2(y, x) { return Math.atan2(y, x); }
export function sin(x) { return Math.sin(x); }
export function exp(x) { return Math.exp(x); }

// JSON.parse → Dynamic (đối tượng JavaScript thuần), cho gleam/dynamic/decode.
export function json_doc(s) {
  try {
    return new Ok(JSON.parse(s));
  } catch (e) {
    return new Error(String(e.message || e));
  }
}

// Bỏ dấu tiếng Việt: "xâm hại" → "xam hai", "đ" → "d".
export function bo_dau(s) {
  return s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/đ/g, "d").replace(/Đ/g, "D");
}
