// Tìm bài "Facts" của National Geographic cho từng loài động vật, ghi đường
// dẫn vào docs/anh/nguon.json (trường natgeo). Chỉ lấy ĐƯỜNG DẪN: ảnh của
// National Geographic có bản quyền nên không tải về.
//
//   node scripts/lay_natgeo.mjs        (chạy sau scripts/lay_anh.mjs)
import fs from "node:fs";
import * as dl from "../build/dev/javascript/sinh_quyen/sinh_quyen/du_lieu.mjs";

const UA = "SinhQuyenBot/0.2 (https://github.com/TanTan1802/sinh-quyen; educational species gallery)";
const TEP = "docs/anh/nguon.json";
const ngu = (ms) => new Promise((r) => setTimeout(r, ms));
const nhom = {
  Mammalia: "mammals", Aves: "birds", Reptilia: "reptiles", Amphibia: "amphibians",
  Actinopterygii: "fish", Chondrichthyes: "fish", Sarcopterygii: "fish", Insecta: "invertebrates",
  Arachnida: "invertebrates", Malacostraca: "invertebrates", Cephalopoda: "invertebrates",
  Gastropoda: "invertebrates", Bivalvia: "invertebrates", Anthozoa: "invertebrates", Merostomata: "invertebrates",
};
const nguon = JSON.parse(fs.readFileSync(TEP));
const slug = (s) => s.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/['’]/g, "").replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");

let tim = 0;
for (const l of dl.tat_ca().toArray()) {
  const n = nguon[l.ma];
  if (!n || !n.wiki) continue;
  if (l.phan_loai.gioi.constructor.name !== "DongVat") continue;
  const lop = nhom[l.phan_loai.lop.split(" ")[0]];
  if (!lop) continue;
  // Tên tiếng Anh: tiêu đề bài Wikipedia (vd. ".../wiki/Asian_elephant").
  const ten = decodeURIComponent(n.wiki.split("/wiki/")[1] ?? "").replace(/_/g, " ").replace(/\s*\(.*\)$/, "");
  const ung_vien = [...new Set([ten, ten.split(" ").slice(-1)[0], ten.replace(/^(Asian|Indochinese|Sunda|Chinese) /, "")])];
  delete n.natgeo;
  for (const t of ung_vien) {
    const url = `https://www.nationalgeographic.com/animals/${lop}/facts/${slug(t)}`;
    const r = await fetch(url, { method: "HEAD", headers: { "User-Agent": UA }, redirect: "follow" }).catch(() => null);
    await ngu(700);
    if (r?.ok) { n.natgeo = r.url || url; tim++; console.log(`✓ ${l.ma.padEnd(22)} ${n.natgeo}`); break; }
  }
}
fs.writeFileSync(TEP, JSON.stringify(nguon, null, 1) + "\n");
console.log(`\n${tim} loài có bài National Geographic`);
