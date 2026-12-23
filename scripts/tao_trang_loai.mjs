// Sinh docs/loai/<mã>.md cho từng loài (ảnh, hồ sơ, bài viết, nguồn) và
// docs/loai/README.md làm mục lục, để đọc thẳng trên GitHub không cần chạy gì.
//
//   gleam build && node scripts/tao_trang_loai.mjs
//
// Đọc dữ liệu đã biên dịch (du_lieu, anh, bai_viet) nên luôn khớp với lệnh `xem`.
import fs from "node:fs";
import * as dl from "../build/dev/javascript/sinh_quyen/sinh_quyen/du_lieu.mjs";
import * as lo from "../build/dev/javascript/sinh_quyen/sinh_quyen/loai.mjs";
import * as dc from "../build/dev/javascript/sinh_quyen/sinh_quyen/dia_chat.mjs";
import * as anh from "../build/dev/javascript/sinh_quyen/sinh_quyen/du_lieu/anh.mjs";
import * as bv from "../build/dev/javascript/sinh_quyen/sinh_quyen/du_lieu/bai_viet.mjs";
import * as ed from "../build/dev/javascript/sinh_quyen/sinh_quyen/du_lieu/ed_cay.mjs";
import * as bvn from "../build/dev/javascript/sinh_quyen/sinh_quyen/du_lieu/bao_ve_vn.mjs";
import * as bt from "../build/dev/javascript/sinh_quyen/sinh_quyen/bao_ton.mjs";

const ds = dl.tat_ca().toArray();
const theo_ma = Object.fromEntries(ds.map((l) => [l.ma, l]));
const anh_cua = Object.fromEntries(anh.tat_ca().toArray().map((a) => [a.ma, a]));
const bai_cua = Object.fromEntries(bv.tat_ca().toArray().map((b) => [b.ma, b]));
const ed_cua = Object.fromEntries(ed.tat_ca().toArray().map((e) => [e.ma_loai, e]));
const nguon_ed = Object.fromEntries(ed.nguon().toArray().map((n) => [n.ma, n]));
const so3 = (x) => (x >= 100 ? Math.round(x).toString() : x >= 10 ? x.toFixed(1) : x.toFixed(2));
// "Upham NS, Esselstyn JA & Jetz W (2019). Tiêu đề…" → "Upham và cộng sự 2019"
const tac_gia_ngan = (t) => {
  const m = t.match(/^([^,&(]+?)\s+[A-Z]{1,3}\b.*?\((\d{4})\)/);
  if (!m) return t;
  const nhieu = /,|&|cộng sự/.test(t.slice(0, t.indexOf("(")));
  return `${m[1]}${nhieu ? " và cộng sự" : ""} ${m[2]}`;
};
const dong_ed = (l) => {
  const e = ed_cua[l.ma];
  if (!e) return "";
  const n = nguon_ed[e.nguon];
  const khoang = e.tren > e.duoi ? ` [${so3(e.duoi)}–${so3(e.tren)}]` : "";
  const pt = e.hang * 100 >= 99.9 ? (Math.floor(e.hang * 1e5) / 1e3).toString() : (e.hang * 100).toFixed(1);
  return `| Khác biệt tiến hóa (ED) | ${so3(e.trung_vi)} triệu năm${khoang}, hơn ${pt}% trong ${n.so_la} loài trên cây ${n.ten.split(" (")[0].toLowerCase()} (${tac_gia_ngan(n.trich_dan)}${n.so_cay > 1 ? `, ${n.so_cay} cây` : ""})${e.ghi_chu ? `; ${e.ghi_chu}` : ""} |`;
};
const bao_ve_cua = Object.fromEntries(bvn.tat_ca().toArray().map((b) => [b.ma_loai, b]));
const VB = bvn.nguon();
const dong_bao_ve = (l) => {
  if (!lo.dang_song(l)) return "";
  const b = bao_ve_cua[l.ma];
  const nguon = `[TT ${VB.so}](${VB.tep_phu_luc})`;
  if (!b) return `| Bảo vệ tại VN | Không có tên trong Phụ lục I, ${nguon} |`;
  const muc = b.muc.toArray().map((m) => `${bt.mo_ta_muc(m)}, ${m.phan.toLowerCase()} mục ${m.tt}`).join("; ");
  return `| Bảo vệ tại VN | ${muc} (Phụ lục I, ${nguon})${b.ghi_chu ? `; ${b.ghi_chu}` : ""} |`;
};
const TRANG = "https://tantan1802.github.io/sinh-quyen/";
const lien = (ma) => `[${theo_ma[ma]?.ten ?? ma}](${ma}.md)`;
const NHOM = { DongVat: "🐾 Động vật", ThucVat: "🌿 Thực vật", Nam: "🍄 Nấm" };
const gioi = (l) => l.phan_loai.gioi.constructor.name;

const DIR = "docs/loai";
fs.rmSync(DIR, { recursive: true, force: true });
fs.mkdirSync(DIR, { recursive: true });

for (const l of ds) {
  const p = l.phan_loai;
  const a = anh_cua[l.ma];
  const tam = a ? a.anh.toArray() : [];
  const b = bai_cua[l.ma];
  const an = l.thuc_an.toArray();
  const bi_an = ds.filter((x) => x.thuc_an.toArray().includes(l.ma)).map((x) => x.ma);
  const [tu, den] = dc.khoang(l);
  const nien = l.nien_dai.constructor.name === "HienDai" ? "" :
    lo.dang_song(l) ? `Dòng dõi có từ khoảng ${dc.dinh_dang(tu)} triệu năm trước (hoá thạch sống)` :
      `Sống khoảng ${dc.dinh_dang(tu)}–${dc.dinh_dang(den)} triệu năm trước`;
  const dong = [
    `# ${l.ten}`,
    "",
    `*${lo.ten_khoa_hoc(l)}* · ${lo.tinh_trang_sang_chuoi(l.tinh_trang)}${l.dac_huu_vn ? " · ★ đặc hữu Việt Nam" : ""}`,
    "",
    tam.length
      ? tam.map((t) => `<img src="../anh/${t.tep}" height="180" alt="${l.ten}">`).join(" ")
      : "_Chưa tìm được ảnh có giấy phép mở._",
    "",
    b ? `> ${b.tom_tat}` : "",
    "",
    "| | |",
    "|---|---|",
    ...[
    `| Phân loại | ${lo.gioi_sang_chuoi(p.gioi)} › ${p.nganh} › ${p.lop} › ${p.bo} › ${p.ho} |`,
    dong_bao_ve(l),
    `| Dinh dưỡng | ${lo.che_do_an_sang_chuoi(l.che_do_an)} |`,
    an.length ? `| Ăn | ${an.map(lien).join(", ")} |` : "",
    bi_an.length ? `| Bị ăn bởi | ${bi_an.map(lien).join(", ")} |` : "",
    nien ? `| Niên đại | ${nien} |` : "",
    dong_ed(l),
    ].filter(Boolean),
    "",
  ].filter((x, i, xs) => x !== "" || xs[i - 1] !== "");
  if (b) for (const [t, n] of b.muc.toArray()) dong.push(`## ${t}`, "", n, "");
  dong.push("## Ảnh và nguồn", "");
  for (const [i, t] of tam.entries())
    dong.push(`${i + 1}. [${t.tep}](../anh/${t.tep}): ${t.tac_gia}, [${t.giay_phep}](${t.link_giay_phep}), [${t.nguon}](${t.trang})`);
  if (!tam.length) dong.push("Chưa có ảnh.");
  dong.push("");
  if (a) {
    const doc = [a.wiki && `[Wikipedia](${a.wiki})`, a.wiki_vi && `[Wikipedia tiếng Việt](${a.wiki_vi})`, a.natgeo && `[National Geographic](${a.natgeo})`].filter(Boolean);
    if (doc.length) dong.push(`Đọc thêm: ${doc.join(" · ")}`, "");
  }
  dong.push(`Trên trang tương tác: [${TRANG}#loai/${l.ma}](${TRANG}#loai/${l.ma}) · dòng lệnh: \`gleam run -- xem ${l.ma}\``, "", "[← Mục lục các loài](README.md)", "");
  fs.writeFileSync(`${DIR}/${l.ma}.md`, dong.join("\n"));
}

// Mục lục: theo giới, loài tiền sử riêng.
const muc = ["# Các loài trong Sinh Quyển", "", `${ds.length} loài, mỗi loài một trang: ảnh, hồ sơ, bài viết và nguồn. Sinh bởi \`scripts/tao_trang_loai.mjs\`.`, ""];
const nhom = [
  ...Object.entries(NHOM).map(([g, ten]) => [ten, ds.filter((l) => lo.dang_song(l) && gioi(l) === g)]),
  ["🦴 Tiền sử", ds.filter((l) => !lo.dang_song(l))],
];
for (const [ten, xs] of nhom) {
  if (!xs.length) continue;
  muc.push(`## ${ten} (${xs.length})`, "", "| Loài | Tên khoa học | IUCN |", "|---|---|---|");
  for (const l of xs) muc.push(`| [${l.ten}](${l.ma}.md)${l.dac_huu_vn ? " ★" : ""} | *${lo.ten_khoa_hoc(l)}* | ${lo.tinh_trang_ma(l.tinh_trang)} |`);
  muc.push("");
}
fs.writeFileSync(`${DIR}/README.md`, muc.join("\n"));
console.log(`Đã ghi ${ds.length} trang loài vào ${DIR}/`);
