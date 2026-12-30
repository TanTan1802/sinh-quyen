// Mở trang bằng Chromium thật và so bản sắp đưa lên Pages (đã gộp, nén) với
// bản tệp rời trong repo. Phải giống nhau từng ký tự ở cả 6 thẻ, không lỗi
// JavaScript, không tràn ngang, dùng được khi mất mạng và không chậm đi.
//
//   node scripts/gop_web.mjs _site
//   node scripts/kiem_tra_trinh_duyet.mjs _site [thư mục lưu ảnh chụp khi hỏng]
//
// Cần Playwright (`playwright` hoặc `playwright-core`, tìm qua NODE_PATH).
// TRINH_DUYET=chrome để dùng Chrome cài sẵn trên máy.
import { createServer } from "node:http";
import { createRequire } from "node:module";
import { existsSync, mkdirSync, readFileSync, statSync } from "node:fs";
import { extname, join, resolve } from "node:path";

const can = createRequire(import.meta.url);
const { chromium } = (() => { try { return can("playwright"); } catch { return can("playwright-core"); } })();

const goc = resolve(import.meta.dirname, "..");
const site = resolve(process.argv[2] ?? "_site");
const noi_chup = process.argv[3] && resolve(process.argv[3]);
if (!existsSync(join(site, "index.html"))) throw new Error(`Chưa có ${site}: chạy scripts/gop_web.mjs trước`);

const KIEU = { ".html": "text/html", ".js": "text/javascript", ".mjs": "text/javascript", ".jpg": "image/jpeg", ".png": "image/png", ".webmanifest": "application/manifest+json" };
const phuc_vu = (thu_muc) => new Promise((ok) => {
  const s = createServer((q, r) => {
    let f = join(thu_muc, decodeURIComponent(new URL(q.url, "http://x").pathname));
    if (f.endsWith("/")) f += "index.html";
    if (!existsSync(f) || !statSync(f).isFile()) { r.writeHead(404); return r.end(); }
    r.writeHead(200, { "content-type": KIEU[extname(f)] ?? "text/plain" });
    r.end(readFileSync(f));
  }).listen(0, "127.0.0.1", () => ok({ s, cong: s.address().port }));
});
const [may_roi, may_gop] = await Promise.all([phuc_vu(join(goc, "docs")), phuc_vu(site)]);
const ROI = `http://localhost:${may_roi.cong}/web/`, GOP = `http://localhost:${may_gop.cong}/`;

const hong = [];
const kiem = (ten, dung, them = "") => {
  console.log(`${dung ? "✓" : "✗"} ${ten}${them && ` · ${them}`}`);
  if (!dung) hong.push(ten);
};
const b = await chromium.launch(process.env.TRINH_DUYET ? { channel: process.env.TRINH_DUYET } : {});
const HAN = 90000;

async function mo(dia_chi, tuy_chon = {}) {
  const x = await b.newContext({ viewport: { width: 1280, height: 900 }, serviceWorkers: "block", ...tuy_chon });
  const p = await x.newPage();
  p.setDefaultTimeout(30000);
  p.loi = [];
  p.on("pageerror", (e) => p.loi.push(e.message));
  // Chỉ tính tệp của trang; font ngoài không tải được thì không sao.
  p.on("response", (r) => r.status() >= 400 && r.url().startsWith(new URL(dia_chi).origin) && p.loi.push(`${r.status()} ${r.url()}`));
  // Ngẫu nhiên cố định, để đố vui và "loài khác" ra như nhau ở hai bản.
  await p.addInitScript(() => { let s = 7; Math.random = () => (s = (s * 16807) % 2147483647) / 2147483647; });
  await p.goto(dia_chi);
  return p;
}
const html = (p, id) => p.evaluate((i) => document.getElementById(i).innerHTML.replaceAll("../anh/", "anh/"), id);
const chu = (p, id) => p.textContent("#" + id);

// Điều kiện "đã tính xong hết" của ba thẻ mô phỏng.
const XONG = {
  1: () => document.getElementById("g3").textContent.startsWith("Mô phỏng") && document.getElementById("so-ci").textContent.endsWith("· 500 lần")
    && ["ch-p0", "ch-p1", "ch-p2"].every((i) => document.getElementById(i + "-ghi").textContent.endsWith("· 300 lần")),
  2: () => document.getElementById("mg4").textContent.startsWith("Trung vị") && document.getElementById("m-ci").textContent.includes("200/200")
    && document.getElementById("ct-g2").textContent.includes("trung bình 8 mạng") && document.getElementById("pu-tot").textContent !== "…" && document.getElementById("od-l1").textContent.length > 1,
  3: () => document.getElementById("ng4").textContent.startsWith("Mô phỏng"),
};
async function mo_phong(goc_trang, i) {
  const t0 = Date.now();
  const p = await mo(goc_trang + ["", "", "#moi-san", "#manh-song"][i]);
  await p.waitForFunction(XONG[i], null, { polling: 50, timeout: HAN });
  const ms = Date.now() - t0;
  await p.waitForTimeout(200); // lần vẽ cuối
  const kq = [await html(p, "trang-" + i)];
  const so = i === 1 ? await chu(p, "so-ty-le") : i === 3 ? await chu(p, "n-noi") : "";
  return { p, kq, ms, so };
}
async function luoi(goc_trang) {
  const p = await mo(goc_trang + "#luoi");
  await p.waitForFunction(() => /\d/.test(document.getElementById("l-nam").textContent));
  await p.evaluate(() => window.__luoi_toi(60));
  const kq = [await html(p, "trang-4")];
  const nam = await chu(p, "l-nam");
  await p.click("#l-nhieu-bat");
  await p.evaluate(() => window.__luoi_toi(30));
  kq.push(await html(p, "trang-4"));
  return { p, kq, so: `năm ${nam} và ${await chu(p, "l-nam")}`, tho: p.workers().length };
}
async function cac_loai(goc_trang) {
  const p = await mo(goc_trang + "#loai");
  await p.waitForSelector(".the-loai");
  const kq = [await html(p, "trang-5")];
  for (const v of await p.$$eval("#lo-muc option", (ds) => ds.map((o) => o.value))) {
    await p.selectOption("#lo-muc", v);
    kq.push(await html(p, "lo-luoi"));
  }
  await p.selectOption("#lo-muc", "");
  for (const n of await p.$$(".lo-loc button")) { await n.click(); kq.push(await html(p, "lo-luoi")); }
  await p.click(".lo-loc button >> nth=0");
  const ma = await p.$$eval(".the-loai", (ds) => ds.map((e) => e.dataset.ma));
  for (const m of ma.filter((_, i) => i % 8 === 0)) {
    await p.evaluate((h) => (location.hash = h), "#loai/" + m);
    await p.waitForSelector("#lo-hop[open]");
    kq.push(await html(p, "lo-noi-dung"));
    await p.keyboard.press("Escape");
    // Trang đặt lại địa chỉ ngay sau khi đóng: chờ xong mới mở hồ sơ kế tiếp.
    await p.waitForFunction(() => !document.getElementById("lo-hop").open && location.hash === "#loai");
  }
  for (const [x, y] of [["ho", "sao-la"], ["t-rex", "ho"], ["t-rex", "ca-sau-xiem"]]) {
    await p.selectOption("#ct-a", x);
    await p.selectOption("#ct-b", y);
    kq.push(await html(p, "ct-kq"));
  }
  await p.waitForTimeout(500);
  const anh_hong = await p.evaluate(() => [...document.querySelectorAll("#trang-5 img")].filter((i) => i.complete && i.src && !i.naturalWidth).length);
  return { p, kq, so: `${ma.length} loài`, anh_hong };
}
async function do_vui(goc_trang) {
  const p = await mo(goc_trang + "#do-vui");
  await p.waitForSelector("#dv-chon button");
  const kq = [];
  for (let i = 0; i < 10; i++) {
    await p.waitForFunction(() => document.getElementById("dv-img").naturalWidth > 0);
    await p.click(`#dv-chon button >> nth=${i % 4}`);
    kq.push(await html(p, "trang-6"));
    if (i < 9) await p.click("#dv-tiep");
  }
  return { p, kq, so: `${await chu(p, "dv-diem")} điểm` };
}

async function so_hai_ban(ten, chay, mong_doi, cung_luc = true) {
  const [r, g] = cung_luc ? await Promise.all([chay(ROI), chay(GOP)]) : [await chay(ROI), await chay(GOP)];
  const khac = r.kq.flatMap((v, i) => (v === g.kq[i] ? [] : [i + 1]));
  kiem(`${ten}: bản gộp giống bản rời`, khac.length === 0 && r.kq.length === g.kq.length, `${r.kq.length} lần so${khac.length ? `, khác ở lần ${khac}` : ""}${g.so && ` · ${g.so}`}`);
  if (mong_doi) kiem(`${ten}: số liệu như dòng lệnh`, g.so === mong_doi, `mong đợi ${mong_doi}`);
  kiem(`${ten}: không lỗi`, r.p.loi.length + g.p.loi.length === 0, [...r.p.loi, ...g.p.loi].join(" | ").slice(0, 400));
  return [r, g];
}
const dong = (...ds) => Promise.all(ds.map((d) => d.p.context().close()));

// Mỗi nhóm hỏng riêng, các nhóm sau vẫn chạy.
async function nhom(ten, f) {
  try { await f(); } catch (e) {
    kiem(`${ten}: chạy được tới hết`, false, String(e.message).replace(/\x1b\[\d+m/g, "").split("\n").slice(0, 3).join(" ").slice(0, 300));
    if (noi_chup) {
      mkdirSync(noi_chup, { recursive: true });
      const ds = b.contexts().flatMap((x) => x.pages());
      for (const [i, p] of ds.entries()) await p.screenshot({ path: join(noi_chup, `${ten.replace(/\W+/g, "-")}-${i}.png`), timeout: 10000 }).catch(() => {});
      for (const p of ds) if (p.loi?.length) console.log("  lỗi trong trang:", p.loi.join(" | ").slice(0, 400));
    }
    for (const x of b.contexts()) await x.close().catch(() => {});
  }
}

const TEN = { 1: "Một quần thể", 2: "Mồi – kẻ săn", 3: "Nhiều mảnh" };
for (const [i, mong] of [[1, "45,6%"], [2, null], [3, "17/20"]])
  await nhom(TEN[i], async () => {
    // Lần lượt, để đo thời gian không lẫn nhau.
    const [r, g] = await so_hai_ban(TEN[i], (u) => mo_phong(u, i), mong, false);
    // Rộng tay vì máy CI chạy lúc nhanh lúc chậm; đủ bắt lỗi kiểu chậm 5–9 lần.
    kiem(`${TEN[i]}: không chậm đi`, g.ms < r.ms * 2.5 + 2000, `rời ${r.ms} ms, gộp ${g.ms} ms`);
    await dong(r, g);
  });
await nhom("Lưới 2 chiều", async () => {
  const [r, g] = await so_hai_ban("Lưới 2 chiều", luoi);
  kiem("Lưới 2 chiều: chạy trong Web Worker", g.tho > 0, `${g.tho} luồng`);
  await dong(r, g);
});
await nhom("Các loài", async () => {
  const [r, g] = await so_hai_ban("Các loài", cac_loai);
  kiem("Các loài: ảnh tải được", g.anh_hong === 0, g.anh_hong ? `${g.anh_hong} ảnh hỏng` : "");
  await dong(r, g);
});
await nhom("Đố vui", async () => dong(...(await so_hai_ban("Đố vui", do_vui))));

await nhom("Không có Web Worker", async () => {
  const p = await mo(GOP + "?luong=0");
  await p.waitForFunction(XONG[1], null, { timeout: HAN });
  kiem("Không có Web Worker: vẫn ra đúng số", (await chu(p, "so-ty-le")) === "45,6%" && !p.workers().length && !p.loi.length);
  await p.context().close();
});
await nhom("Màn hình hẹp", async () => {
  for (const w of [320, 390]) {
    const p = await mo(GOP, { viewport: { width: w, height: 740 } });
    const tran = [];
    for (let i = 1; i <= 6; i++) {
      await p.click("#tab-" + i);
      await p.waitForTimeout(400);
      tran.push(await p.evaluate(() => document.documentElement.scrollWidth - innerWidth));
    }
    kiem(`Màn hình ${w} px: không tràn ngang`, tran.every((t) => t <= 0), tran.join(" "));
    await p.context().close();
  }
});
await nhom("Mất mạng", async () => {
  const p = await mo(GOP, { serviceWorkers: "allow" });
  await p.waitForFunction(XONG[1], null, { timeout: HAN });
  await p.evaluate(() => navigator.serviceWorker.ready);
  await p.reload(); // lần này mọi tệp đi qua service worker và được lưu
  await p.waitForFunction(XONG[1], null, { timeout: HAN });
  await p.waitForTimeout(500);
  await p.context().setOffline(true);
  await p.reload();
  await p.waitForFunction(XONG[1], null, { timeout: HAN });
  kiem("Mất mạng: vẫn dùng được", (await chu(p, "so-ty-le")) === "45,6%" && !p.loi.length, p.loi.join(" | ").slice(0, 300));
  await p.context().close();
});

await b.close();
may_roi.s.close();
may_gop.s.close();
console.log(hong.length ? `\n${hong.length} kiểm tra HỎNG:\n- ${hong.join("\n- ")}` : "\nMọi kiểm tra bằng trình duyệt đều qua");
process.exit(hong.length ? 1 : 0);
