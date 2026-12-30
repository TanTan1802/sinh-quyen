// Chạy cùng một loạt lệnh trên hai bản biên dịch (JavaScript/Node và
// Erlang/BEAM) rồi so đầu ra và tệp SVG/CSV từng ký tự một.
//
//   gleam build --target javascript && gleam build --target erlang
//   node scripts/so_sanh_dich.mjs
//
// Danh sách lệnh: mọi dòng "gleam run -- …" trong .github/workflows/test.yml,
// `xem` cho từng loài, các lệnh tra cứu và vài lệnh thêm bên dưới.
import { execFile } from "node:child_process";
import * as fs from "node:fs";
import * as os from "node:os";
import * as path from "node:path";
import * as du_lieu from "../build/dev/javascript/sinh_quyen/sinh_quyen/du_lieu.mjs";

const THEM = [
  "", "tim rùa", "luoi-dong", "luoi-dong h=0.00001", "quan-the", "ho-sinh", "phan-ung", "phan-ung bythotrephes",
  "phan-ung tep=khong-co.csv", "phan-ung tep=README.md", "phan-ung tep=package.json",
  "can-huyet", "cau-truc", "on-dinh ngau-nhien",
  // Tệp xuất ra
  "phan-ung gammarus svg=@/pu.svg", "on-dinh svg=@/od.svg",
  "phan-ung gammarus xuat=@/g.csv", "phan-ung gammarus xuat=@/g.json",
  "quan-the chuot-dong ran-rao luoi svg=@/l2.svg",
  "quan-the chuot-dong ran-rao manh-song svg=@/ms.svg",
  "quan-the chuot-dong ran-rao nguon-hut svg=@/nh.svg",
];
const ci = [...fs.readFileSync(".github/workflows/test.yml", "utf8")
  .matchAll(/gleam run -- (.*?)(?: \||$)/gm)].map((m) => m[1].trim());
// Lệnh tra cứu nhẹ: gộp hết vào một tiến trình.
const NHE = [
  "danh-sach", "danh-sach dong-vat", "danh-sach thuc-vat", "danh-sach nam", "danh-sach tien-su",
  "xem khong-co", "tim hổ", "do-vui 42", "cay", "cay dong-vat", "cay thuc-vat", "ho-hang ho sao-la",
  "chuoi-dai-nhat", "tuyet-chung lua", "then-chot", "cong-sinh", "cong-sinh ong-mat", "thu-phan",
  "dong-thoi-gian", "ky phan-trang", "cung-thoi ho sao-la", "hoa-thach-song", "sach-do", "sach-do CR",
  "de-doa", "tuyet-chung-vn", "can-huyet tro-giup", "ngau-nhien tro-giup", "cau-truc tro-giup",
  "phan-ung tro-giup", "on-dinh tro-giup", "luoi-dong tro-giup",
];
const xem = du_lieu.tat_ca().toArray().map((l) => "xem " + l.ma);
// Mỗi việc là một tiến trình. Lệnh nặng chạy trước để các luồng xong cùng
// lúc.
const NANG = /^(cau-truc|on-dinh|quan-the .*(ngau-nhien|luoi|manh|nguon))/;
const rieng = [...new Set([...ci, ...THEM])].sort((a, b) => NANG.test(b) - NANG.test(a));
rieng.sort((a, b) => b.startsWith("cau-truc") - a.startsWith("cau-truc"));
const viec = [...rieng.map((l) => [l]), [...NHE, ...xem]];

const goc = fs.mkdtempSync(path.join(os.tmpdir(), "so-sanh-"));
const ebin = fs.readdirSync("build/dev/erlang")
  .map((d) => `build/dev/erlang/${d}/ebin`).filter((d) => fs.existsSync(d));
const GOC_JS = path.resolve("build/dev/javascript");
const JS = `import("${GOC_JS}/sinh_quyen/sinh_quyen.mjs").then((m) => m.main())`;
// Nhiều lệnh trong một tiến trình: gọi thẳng chay/1, ngăn nhau bằng ký tự 0x1e.
const JS_GOP = `import("${GOC_JS}/sinh_quyen/sinh_quyen.mjs").then(async (m) => {
  const { toList } = await import("${GOC_JS}/prelude.mjs");
  process.stdout.write(process.argv.slice(2).map((l) => m.chay(toList(l.split(" ")))).join("\\x1e"));
})`;
const ERL = "sinh_quyen:main(), init:stop()";
const ERL_GOP = `io:put_chars(lists:join([16#1e], [sinh_quyen:chay(string:split(
  L, " ", all)) || L <- sinh_quyen_ffi:argv()])), init:stop()`;

function chay(dich, nhom, i) {
  // Mỗi bản ghi tệp vào thư mục riêng; tên thư mục được che khi so.
  const thu = path.join(goc, `${i}-${dich}`);
  fs.mkdirSync(thu);
  const gop = nhom.length > 1;
  const ds = gop ? nhom : nhom[0].split(" ").filter(Boolean).map((a) =>
    a.replace("=@/", `=${thu}/`).replace(/^svg=build\/ci\//, `svg=${thu}/`));
  const [ct, ts] = dich === "js"
    ? [process.execPath, ["-e", gop ? JS_GOP : JS, "--", "sinh_quyen", ...ds]]
    : ["erl", ["+S", "1", "-pa", ...ebin, "-noshell", "-eval",
      "io:setopts([{encoding,unicode}]), " + (gop ? ERL_GOP : ERL), "-extra", ...ds]];
  const t0 = performance.now();
  return new Promise((ok) =>
    execFile(ct, ts, { maxBuffer: 1 << 28, env: { ...process.env, NO_COLOR: "1", SINH_QUYEN_LUONG: "3" } }, (loi, ra, err) => {
      const tep = fs.readdirSync(thu).sort()
        .map((f) => `\n### ${f}\n` + fs.readFileSync(path.join(thu, f), "utf8")).join("");
      ok({ ra: ((loi ? `[mã thoát ${loi.code}] ${err}` : "") + ra + tep).replaceAll(thu, "@"),
        ms: performance.now() - t0, loi: !!loi });
    }));
}

// Bản Erlang chia 3 luồng (SINH_QUYEN_LUONG) dù mỗi máy ảo chỉ dùng 1 nhân: đủ
// để thứ tự xong việc xáo trộn, mà không tranh CPU với các tiến trình khác.
const chay_xong = viec.map(() => ({}));
const hang_doi = viec.flatMap((nhom, i) => [["erl", nhom, i], ["js", nhom, i]]);
const kq = [];
let k = 0;
await Promise.all(Array.from({ length: os.availableParallelism() }, async () => {
  while (k < hang_doi.length) {
    const [dich, nhom, i] = hang_doi[k++];
    chay_xong[i][dich] = await chay(dich, nhom, i);
  }
}));
viec.forEach((nhom, i) => {
  const { js, erl } = chay_xong[i];
  if (nhom.length === 1) { kq.push({ l: nhom[0], js, erl }); return; }
  const a = js.ra.split("\x1e"), b = erl.ra.split("\x1e");
  if (a.length !== nhom.length || b.length !== nhom.length) js.loi = true;
  nhom.forEach((l, j) => kq.push({
    l, js: { ...js, ra: a[j], ms: 0 }, erl: { ...erl, ra: b[j], ms: 0 },
  }));
});
fs.rmSync(goc, { recursive: true });

let khac = 0, hong = 0;
for (const { l, js, erl } of kq) {
  if (js.loi || erl.loi) { hong++; console.log(`✗ ${l || "(trợ giúp)"}: lệnh dừng vì lỗi`); }
  if (js.ra === erl.ra) continue;
  khac++;
  const a = js.ra.split("\n"), b = erl.ra.split("\n");
  const d = [...Array(Math.max(a.length, b.length)).keys()].filter((i) => a[i] !== b[i]);
  console.log(`≠ ${l || "(trợ giúp)"}: ${d.length} dòng khác`);
  for (const i of d.slice(0, 3)) console.log(`    js  ${i + 1}: ${(a[i] ?? "∅").slice(0, 160)}\n    erl ${i + 1}: ${(b[i] ?? "∅").slice(0, 160)}`);
}
const lau = [...kq].sort((x, y) => y.js.ms + y.erl.ms - x.js.ms - x.erl.ms).slice(0, 5);
console.log("Lâu nhất (giây, JavaScript / BEAM, kể cả khởi động):");
for (const { l, js, erl } of lau) console.log(`  ${(js.ms / 1000).toFixed(1).padStart(5)} / ${(erl.ms / 1000).toFixed(1).padStart(5)}  ${l}`);
console.log(`${kq.length} lệnh: ${kq.length - khac} giống từng ký tự, ${khac} khác, ${hong} dừng vì lỗi`);
process.exit(khac || hong ? 1 : 0);
