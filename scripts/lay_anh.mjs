// Lấy ảnh thật cho từng loài từ Wikipedia / Wikimedia Commons.
//
//   node scripts/lay_anh.mjs [--wiki]   (cần mạng tới *.wikipedia.org, *.wikimedia.org; khoảng 20 phút)
//
// - Ảnh đại diện của bài Wikipedia tiếng Anh (tra theo tên khoa học); không
//   có thì tìm trên Commons.
// - CHỈ nhận ảnh có giấy phép tự do (CC0, phạm vi công cộng, CC BY, CC BY-SA)
//   và ghi lại tác giả, giấy phép, trang gốc: điều kiện của các giấy phép đó.
// - National Geographic giữ bản quyền ảnh của họ, nên chỉ ghi đường dẫn bài
//   viết (nếu có), không tải ảnh.
// - Ảnh thu nhỏ rộng 480 px lưu ở docs/anh/<mã>.jpg; nguồn ở docs/anh/nguon.json.
// - Chạy lại thì giữ ảnh đã có (xóa tệp để lấy lại).
import fs from "node:fs";
import * as dl from "../build/dev/javascript/sinh_quyen/sinh_quyen/du_lieu.mjs";

const UA = "SinhQuyenBot/0.2 (https://github.com/TanTan1802/sinh-quyen; educational species gallery)";
const THU_MUC = "docs/anh";
const RONG = 480;
const ngu = (ms) => new Promise((r) => setTimeout(r, ms));

// Wikimedia giới hạn tần suất theo địa chỉ mạng: mọi yêu cầu cách nhau ít
// nhất KHOANG ms; gặp 429 thì chờ lâu dần rồi thử lại.
const KHOANG = 3000;
let lan_cuoi = 0;
async function lay(url, kieu = "json", lan = 0) {
  const cho = lan_cuoi + KHOANG - Date.now();
  if (cho > 0) await ngu(cho);
  lan_cuoi = Date.now();
  const r = await fetch(url, { headers: { "User-Agent": UA, "Api-User-Agent": UA } });
  if (r.status === 429 && lan < 40) {
    const giay = Math.min(300, 30 * (lan + 1));
    console.log(`  (429, chờ ${giay} giây)`);
    await ngu(giay * 1000);
    return lay(url, kieu, lan + 1);
  }
  if (!r.ok) throw new Error(`${r.status} ${url}`);
  if (kieu !== "json") return Buffer.from(await r.arrayBuffer());
  const j = await r.json();
  if (j.error) throw new Error(`${j.error.code}: ${j.error.info}`);
  return j;
}
const api = (host, q) =>
  lay(`https://${host}/w/api.php?format=json&formatversion=2&origin=*&` + new URLSearchParams(q));

const loai = dl.tat_ca().toArray().map((l) => ({
  ma: l.ma,
  ten: l.ten,
  kh: `${l.phan_loai.chi} ${l.phan_loai.loai}`.trim(),
}));
const cu = fs.existsSync(`${THU_MUC}/nguon.json`) ? JSON.parse(fs.readFileSync(`${THU_MUC}/nguon.json`)) : {};
fs.mkdirSync(THU_MUC, { recursive: true });

// 1. Bài Wikipedia tiếng Anh: ảnh đại diện + liên kết tiếng Việt, 40 tên mỗi lần.
const bai = {};
// Wikipedia hay giới hạn tần suất với địa chỉ mạng dùng chung: thử một lần,
// không được thì chỉ dùng Commons (liên kết Wikipedia tra theo tên khoa học).
const co_wiki = process.argv.includes("--wiki");
if (!co_wiki) console.log("Chỉ tìm trên Commons (thêm --wiki để lấy ảnh đại diện của bài Wikipedia).");
for (let i = 0; co_wiki && i < loai.length; i += 40) {
  const nhom = loai.slice(i, i + 40);
  const r = await api("en.wikipedia.org", {
    action: "query", redirects: 1, prop: "pageimages|langlinks|info", inprop: "url",
    piprop: "name", lllang: "vi", lllimit: "max", titles: nhom.map((l) => l.kh).join("|"),
  });
  const doi = {};
  for (const d of [...(r.query.normalized ?? []), ...(r.query.redirects ?? [])]) doi[d.to] = d.from;
  const goc = (t) => { let x = t; while (doi[x]) x = doi[x]; return x; };
  for (const p of r.query.pages ?? []) {
    if (p.missing) continue;
    bai[goc(p.title)] = { anh: p.pageimage, url: p.fullurl, vi: p.langlinks?.[0]?.title };
  }
  await ngu(1500);
}

const TU_DO = /^(cc0|public domain|pd|cc by(-sa)? [\d.]+|cc by(-sa)?$|cc-by(-sa)?-[\d.]+)/i;
const sach = (h) => (h ?? "").replace(/<[^>]+>/g, "").replace(/\s+/g, " ").trim();

const II = { prop: "imageinfo", iiprop: "url|extmetadata|mime", iiurlwidth: RONG };

// Từ imageinfo của một tệp: null nếu không phải ảnh hoặc giấy phép không tự do.
function doc_anh(p) {
  const ii = p?.imageinfo?.[0];
  if (!ii || !/jpeg|png/.test(ii.mime)) return null;
  const m = ii.extmetadata ?? {};
  const gp = sach(m.LicenseShortName?.value);
  if (!TU_DO.test(gp)) return null;
  return {
    tep: p.title.replace(/^File:/, ""),
    anh: ii.thumburl,
    trang: ii.descriptionurl,
    tac_gia: sach(m.Artist?.value) || "không rõ",
    giay_phep: gp,
    link_giay_phep: m.LicenseUrl?.value ?? "",
  };
}

async function thong_tin(tep) {
  const r = await api("commons.wikimedia.org", { action: "query", titles: `File:${tep}`, ...II });
  return doc_anh(r.query?.pages?.[0]);
}

// Đọc thẳng hạng mục "Category:<tên khoa học>" trên Commons (không dùng máy
// tìm kiếm, vốn hay quá tải). Ưu tiên ảnh được cộng đồng bình chọn
// (Featured, Quality, Valued), rồi tới ảnh lớn nhất. Bỏ bản đồ, hộp sọ,
// tranh vẽ, tem, mẫu bảo tàng. Không có hạng mục thì mới tìm kiếm thường.
const BO = /map|range|distribution|skull|skeleton|stamp|drawing|illustration|plate|herbarium|specimen|museum|label|bản đồ|\bcoa\b|\.png$/i;
const DIEM = { "Category:Featured pictures on Wikimedia Commons": 3, "Category:Quality images": 2, "Category:Valued images sorted by promotion date": 1 };
const II2 = { ...II, iiprop: "url|extmetadata|mime|size", prop: "imageinfo|categories", clshow: "!hidden", cllimit: "max",
  clcategories: Object.keys(DIEM).join("|") };
function chon(pages) {
  const ds = (pages ?? []).filter((p) => !BO.test(p.title) && p.imageinfo).map((p) => {
    const ii = p.imageinfo[0];
    const d = Math.max(0, ...(p.categories ?? []).map((c) => DIEM[c.title] ?? 0));
    return { p, diem: d * 1e9 + Math.min(ii.width * ii.height, 9e8) };
  }).sort((a, b) => b.diem - a.diem);
  for (const { p } of ds) { const tt = doc_anh(p); if (tt) return tt; }
  return null;
}
async function tim_commons(kh) {
  const r = await api("commons.wikimedia.org", {
    action: "query", generator: "categorymembers", gcmtitle: `Category:${kh}`, gcmtype: "file", gcmlimit: 50, ...II2,
  });
  const tt = chon(r.query?.pages);
  if (tt) return tt;
  const r2 = await api("commons.wikimedia.org", {
    action: "query", generator: "search", gsrnamespace: 6, gsrlimit: 10, gsrsearch: `"${kh}" filetype:bitmap`, ...II2,
  });
  return chon(r2.query?.pages);
}

// Trang trưng bày (gallery) trên Commons mang tên khoa học thường có ảnh
// đại diện chọn sẵn. Gộp 40 loài mỗi yêu cầu, rồi imageinfo cả nhóm một lần:
// ít yêu cầu, đỡ bị giới hạn tần suất.
const san = {};
const can = loai.filter((l) => !(cu[l.ma]?.anh && fs.existsSync(`${THU_MUC}/${l.ma}.jpg`)) && !bai[l.kh]?.anh);
for (let i = 0; i < can.length; i += 40) {
  const nhom = can.slice(i, i + 40);
  try {
    const r = await api("commons.wikimedia.org", {
      action: "query", redirects: 1, prop: "pageimages", piprop: "name", titles: nhom.map((l) => l.kh).join("|"),
    });
    const doi = {};
    for (const d of [...(r.query.normalized ?? []), ...(r.query.redirects ?? [])]) doi[d.to] = d.from;
    const goc = (t) => { let x = t; while (doi[x]) x = doi[x]; return x; };
    const tep = {};
    for (const p of r.query.pages ?? []) if (p.pageimage && !BO.test(p.pageimage)) tep[goc(p.title)] = p.pageimage;
    const ds = Object.values(tep);
    if (ds.length) {
      const r2 = await api("commons.wikimedia.org", { action: "query", titles: ds.map((t) => "File:" + t).join("|"), ...II });
      const theo = {};
      for (const p of r2.query.pages ?? []) theo[p.title.replace(/^File:/, "")] = doc_anh(p);
      for (const d of r2.query.normalized ?? []) theo[d.from.replace(/^File:/, "")] = theo[d.to.replace(/^File:/, "")];
      for (const [kh, t] of Object.entries(tep)) if (theo[t]) san[kh] = theo[t];
    }
  } catch (e) {
    console.error("  gallery: " + e.message);
  }
}
console.log(`Trang trưng bày Commons: ${Object.keys(san).length}/${can.length} loài có ảnh tự do chọn sẵn.`);

const kq = {};
let moi = 0;
for (const l of loai) {
  const b = bai[l.kh] ?? {};
  const co = cu[l.ma];
  if (co && fs.existsSync(`${THU_MUC}/${l.ma}.jpg`)) {
    kq[l.ma] = { ...co, wiki: b.url ?? co.wiki, wiki_vi: b.vi ?? co.wiki_vi };
    continue;
  }
  let tt = null;
  try {
    tt = san[l.kh] ?? null;
    if (!tt && b.anh) tt = await thong_tin(b.anh);
    if (!tt) tt = await tim_commons(l.kh);
    if (tt) {
      fs.writeFileSync(`${THU_MUC}/${l.ma}.jpg`, await lay(tt.anh, "bytes"));
      moi++;
    }
  } catch (e) {
    console.error(`  ${l.ma}: ${e.message}`);
  }
  const wiki = b.url ?? `https://en.wikipedia.org/wiki/${encodeURIComponent(l.kh.replace(/ /g, "_"))}`;
  kq[l.ma] = { ...(tt ?? {}), anh: tt ? `${l.ma}.jpg` : undefined, wiki, wiki_vi: b.vi };
  console.log(`${tt ? "✓" : "·"} ${l.ma.padEnd(22)} ${l.kh.padEnd(32)} ${tt ? tt.giay_phep + " · " + tt.tac_gia.slice(0, 40) : "không có ảnh tự do"}`);
  // Ghi dần, để dừng giữa chừng vẫn giữ được phần đã lấy.
  fs.writeFileSync(`${THU_MUC}/nguon.json`, JSON.stringify(kq, null, 1) + "\n");
}
fs.writeFileSync(`${THU_MUC}/nguon.json`, JSON.stringify(kq, null, 1) + "\n");
const co_anh = Object.values(kq).filter((x) => x.anh).length;
console.log(`\n${co_anh}/${loai.length} loài có ảnh (${moi} ảnh mới) → ${THU_MUC}`);
