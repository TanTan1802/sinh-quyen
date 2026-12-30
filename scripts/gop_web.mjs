// Dựng trang để đưa lên GitHub Pages: chép docs/web và docs/anh vào _site, rồi
// gộp và nén các module JavaScript bằng esbuild (trong repo vẫn là tệp rời).
// Mở lần đầu trên mạng chậm nhanh hơn hẳn: khoảng 40 yêu cầu thay vì 190.
//
//   node scripts/gop_web.mjs [thư mục ra, mặc định _site]
import { execFileSync } from "node:child_process";
import { cpSync, existsSync, mkdirSync, readFileSync, readdirSync, rmSync, writeFileSync } from "node:fs";
import { join, resolve } from "node:path";

const ESBUILD = "esbuild@0.28.2";
const goc = resolve(import.meta.dirname, "..");
const ra = resolve(process.argv[2] ?? "_site");
if (existsSync(ra)) throw new Error(`${ra} đã có, hãy xóa hoặc chọn thư mục khác`);
mkdirSync(ra, { recursive: true });
cpSync(join(goc, "docs/web"), ra, { recursive: true });
cpSync(join(goc, "docs/anh"), join(ra, "anh"), { recursive: true });
const doc = (f) => readFileSync(join(ra, f), "utf8");
const loi = (s) => { throw new Error(s); };

// Trong repo ảnh nằm ở ../anh so với docs/web; trên trang thì ở anh/.
// Nén làm đổi tên lớp, nên constructor.name sẽ sai (dùng kieu.js).
const tep_js = readdirSync(ra).filter((f) => f.endsWith(".js") && f !== "sw.js");
for (const f of ["loai.js", "do_vui.js"]) {
  const s = doc(f);
  if (!s.includes('const GOC = "../anh/";')) loi(`${f}: không thấy đường dẫn ảnh`);
  writeFileSync(join(ra, f), s.replace('const GOC = "../anh/";', 'const GOC = "anh/";'));
}

for (const f of tep_js) if (/\.constructor\.name/.test(doc(f).replace(/^\s*\/\/.*$/gm, ""))) loi(`${f}: dùng ten_kieu() trong kieu.js thay cho constructor.name`);

// Điểm vào: các module trong index.html và các tệp Web Worker.
const vao = [
  ...[...doc("index.html").matchAll(/<script type="module" src="([^"]+)"/g)].map((m) => m[1]),
  ...tep_js.flatMap((f) => [...doc(f).matchAll(/new URL\("\.\/([^"]+)", import\.meta\.url\)/g)].map((m) => m[1])),
];
const tam = join(ra, ".gop");
// Không dùng --keep-names: nó làm các vòng lặp mô phỏng chậm đi 5–9 lần.
execFileSync("npx", ["--yes", ESBUILD, ...vao, "--bundle", "--splitting", "--format=esm", "--minify", "--target=es2022",
  "--chunk-names=goi-[hash]", "--outdir=.gop", "--log-level=warning"], { cwd: ra, stdio: "inherit" });
for (const f of tep_js) rmSync(join(ra, f));
rmSync(join(ra, "js"), { recursive: true });
cpSync(tam, ra, { recursive: true });
rmSync(tam, { recursive: true });

// Tệp goi-*.js đổi tên theo nội dung: ghi danh sách vào sw.js để dọn gói cũ.
const goi = readdirSync(ra).filter((f) => /^goi-.*\.js$/.test(f));
const sw = doc("sw.js");
if (!sw.includes("const GOI = [];")) loi("sw.js: không thấy danh sách gói");
writeFileSync(join(ra, "sw.js"), sw.replace("const GOI = [];", `const GOI = ${JSON.stringify(goi)};`));

// Mọi tệp được nhắc tới phải có thật.
for (const f of [...vao, ...goi]) {
  const s = doc(f);
  if (s.includes('"../anh/')) loi(`${f}: còn đường dẫn ../anh/`);
  for (const [, t] of s.matchAll(/["']\.\/([\w-]+\.m?js)["']/g)) if (!existsSync(join(ra, t))) loi(`${f} cần ${t} nhưng không có`);
}
console.log(`Đã dựng ${ra}: ${vao.length} điểm vào, ${goi.length} gói chung, ${Math.round([...vao, ...goi].reduce((t, f) => t + doc(f).length, 0) / 1024)} KB JavaScript`);
