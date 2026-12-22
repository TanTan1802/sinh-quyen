// Kiểm tra các module trong docs/web/js chạy được ngoài Node (không import
// "node:*") và cho cùng kết quả với lệnh `ngau-nhien vuon-cao-vit n=20 th=0.05`.
import * as fs from "node:fs";
import * as g from "../docs/web/js/sinh_quyen/sinh_quyen/gillespie.mjs";
import * as ns from "../docs/web/js/sinh_quyen/sinh_quyen/ngau_so.mjs";

const p = new g.ThamSo(0.2, 0.12, 20, 0, 0.05, 0.5);
const tk = g.nhieu_lan(p, 20, 100, 500, ns.tach(ns.tao(1), 1));
if (tk.so_tuyet_chung !== 228) throw new Error(`Mong đợi 228, được ${tk.so_tuyet_chung}`);
for (const tep of fs.readdirSync("docs/web/js", { recursive: true }))
  if (String(tep).endsWith(".mjs") && /from "node:/.test(fs.readFileSync("docs/web/js/" + tep, "utf8")))
    throw new Error(`${tep} dùng module của Node`);
console.log(`Trang web: ${tk.so_tuyet_chung}/500 lần tuyệt chủng, khớp dòng lệnh`);
