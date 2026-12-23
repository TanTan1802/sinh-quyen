// Chép các module JavaScript mà Gleam biên dịch ra, chỉ những module trang
// docs/web cần (đi theo chuỗi import từ các điểm vào), vào docs/web/js.
// Không gộp, không nén: trang chạy đúng mã của dự án.
//
//   gleam build && node scripts/xay_web.mjs
import * as fs from "node:fs";
import * as path from "node:path";

const goc = "build/dev/javascript";
const dich = "docs/web/js";
const diem_vao = [
  "sinh_quyen/sinh_quyen/gillespie.mjs",
  "sinh_quyen/sinh_quyen/can_huyet.mjs",
  "sinh_quyen/sinh_quyen/on_dinh_luoi.mjs",
  "sinh_quyen/sinh_quyen/cau_truc.mjs",
  "sinh_quyen/sinh_quyen/phan_ung.mjs",
  "sinh_quyen/sinh_quyen/du_lieu/cho_an.mjs",
  "sinh_quyen/sinh_quyen/doc_du_lieu.mjs",
  "sinh_quyen/sinh_quyen/gillespie_san_moi.mjs",
  "sinh_quyen/sinh_quyen/manh_song.mjs",
  "sinh_quyen/sinh_quyen/luoi_2d.mjs",
  "sinh_quyen/sinh_quyen/luoi_ngau_nhien.mjs",
  "sinh_quyen/sinh_quyen/quan_the.mjs",
  "sinh_quyen/sinh_quyen/ngau_so.mjs",
  "sinh_quyen/sinh_quyen/du_lieu.mjs",
  "sinh_quyen/sinh_quyen/loai.mjs",
  "sinh_quyen/sinh_quyen/dia_chat.mjs",
  "sinh_quyen/sinh_quyen/du_lieu/anh.mjs",
  "sinh_quyen/sinh_quyen/du_lieu/bai_viet.mjs",
  "sinh_quyen/sinh_quyen/du_lieu/bao_ve_vn.mjs",
  "gleam_stdlib/gleam/option.mjs",
];

const da_thay = new Set();
const hang_doi = [...diem_vao];
while (hang_doi.length) {
  const tep = hang_doi.pop();
  if (da_thay.has(tep)) continue;
  da_thay.add(tep);
  const ma = fs.readFileSync(path.join(goc, tep), "utf8");
  if (/from "node:/.test(ma)) throw new Error(`${tep} dùng module của Node`);
  for (const [, nguon] of ma.matchAll(/from "([^"]+)"/g)) {
    if (!nguon.startsWith(".")) continue;
    hang_doi.push(path.normalize(path.join(path.dirname(tep), nguon)));
  }
}

fs.rmSync(dich, { recursive: true, force: true });
let tong = 0;
for (const tep of [...da_thay].sort()) {
  const ra = path.join(dich, tep);
  fs.mkdirSync(path.dirname(ra), { recursive: true });
  // Bỏ dòng sourceMappingURL: không chép tệp .map.
  const ma = fs.readFileSync(path.join(goc, tep), "utf8").replace(/\n\/\/# sourceMappingURL=.*\n?$/, "\n");
  fs.writeFileSync(ra, ma);
  tong += ma.length;
}
console.log(`Đã chép ${da_thay.size} module (${Math.round(tong / 1024)} KB) vào ${dich}`);
