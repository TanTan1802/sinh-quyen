// Chỉ dùng trong Node (dòng lệnh): đọc argv, kiểm tra terminal, ghi tệp.
// Tách riêng để các module mô phỏng không kéo theo "node:fs" khi chạy
// trong trình duyệt.
import { toList, Ok, Error } from "./gleam.mjs";
import * as fs from "node:fs";
import * as path from "node:path";

export function argv() { return toList(process.argv.slice(2)); }

// Màu ANSI chỉ khi in ra terminal thật (không khi chạy test hay bị pipe),
// theo quy ước NO_COLOR / FORCE_COLOR.
export function co_mau() {
  if (process.env.NO_COLOR) return false;
  if (process.env.FORCE_COLOR) return true;
  return !!(process.stdout && process.stdout.isTTY);
}

export function ghi_tep(p, noi_dung) {
  try {
    fs.mkdirSync(path.dirname(p), { recursive: true });
    fs.writeFileSync(p, noi_dung);
    return new Ok(undefined);
  } catch (e) {
    return new Error(String(e.message || e));
  }
}

export function doc_tep(p) {
  try {
    return new Ok(fs.readFileSync(p, "utf8"));
  } catch (e) {
    return new Error(String(e.message || e));
  }
}
