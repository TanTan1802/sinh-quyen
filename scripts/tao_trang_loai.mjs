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

const ds = dl.tat_ca().toArray();
const theo_ma = Object.fromEntries(ds.map((l) => [l.ma, l]));
const anh_cua = Object.fromEntries(anh.tat_ca().toArray().map((a) => [a.ma, a]));
const bai_cua = Object.fromEntries(bv.tat_ca().toArray().map((b) => [b.ma, b]));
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
    `| Phân loại | ${lo.gioi_sang_chuoi(p.gioi)} › ${p.nganh} › ${p.lop} › ${p.bo} › ${p.ho} |`,
    `| Dinh dưỡng | ${lo.che_do_an_sang_chuoi(l.che_do_an)} |`,
    an.length ? `| Ăn | ${an.map(lien).join(", ")} |` : "",
    bi_an.length ? `| Bị ăn bởi | ${bi_an.map(lien).join(", ")} |` : "",
    nien ? `| Niên đại | ${nien} |` : "",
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
