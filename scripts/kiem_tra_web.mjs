// Kiểm tra các module trong docs/web/js chạy được ngoài Node (không import
// "node:*") và cho cùng kết quả với lệnh `ngau-nhien vuon-cao-vit n=20 th=0.05`.
import * as fs from "node:fs";
import * as g from "../docs/web/js/sinh_quyen/sinh_quyen/gillespie.mjs";
import * as ns from "../docs/web/js/sinh_quyen/sinh_quyen/ngau_so.mjs";
import * as gsm from "../docs/web/js/sinh_quyen/sinh_quyen/gillespie_san_moi.mjs";
import * as qt from "../docs/web/js/sinh_quyen/sinh_quyen/quan_the.mjs";
import { None } from "../docs/web/js/gleam_stdlib/gleam/option.mjs";

const p = new g.ThamSo(0.2, 0.12, 20, 0, 0.05, 0.5);
const tk = g.nhieu_lan(p, 20, 100, 500, ns.tach(ns.tao(1), 1));
if (tk.so_tuyet_chung !== 228) throw new Error(`Mong đợi 228, được ${tk.so_tuyet_chung}`);
for (const tep of fs.readdirSync("docs/web/js", { recursive: true }))
  if (String(tep).endsWith(".mjs") && /from "node:/.test(fs.readFileSync("docs/web/js/" + tep, "utf8")))
    throw new Error(`${tep} dùng module của Node`);
// Mồi – kẻ săn: như `quan-the chuot-dong ran-rao ngau-nhien` (139 / 61).
const pq = new qt.ThamSo(1.0, 0.1, 0.02, 0.5, new None(), 0, 0, 0, 0, false);
const sm = gsm.nhieu_lan(pq, 1, 40, 8, 400, 200, ns.tach(ns.tao(1), 1));
const [m, s] = [sm.moi_truoc.toArray().length, sm.san_truoc.toArray().length];
if (m !== 139 || s !== 61) throw new Error(`Mồi – kẻ săn: mong đợi 139/61, được ${m}/${s}`);
console.log(`Trang web, mồi – kẻ săn: ${m} lần mồi mất trước, ${s} lần kẻ săn mất trước, khớp dòng lệnh`);
console.log(`Trang web: ${tk.so_tuyet_chung}/500 lần tuyệt chủng, khớp dòng lệnh`);
// Nhiều mảnh sống: như `quan-the chuot-dong ran-rao manh-song` (8 mảnh nối nhau: 3/20 mất, 1 / 2).
import * as ms from "../docs/web/js/sinh_quyen/sinh_quyen/manh_song.mjs";
import { Some } from "../docs/web/js/gleam_stdlib/gleam/option.mjs";
const pm = new qt.ThamSo(1.0, 0.1, 0.02, 0.5, new Some(300), 0, 0.2, 0, 0, false);
const ch = new ms.CauHinh(pm, 0.5, 8, 0.1, 0.1);
const mm = ms.nhieu_lan(ch, ms.ban_dau(ch, 40, 8, true), 100, 20, ns.tach(ns.tao(1), 4));
if (mm.moi_truoc !== 1 || mm.san_truoc !== 2) throw new Error(`Nhiều mảnh: mong đợi 1/2, được ${mm.moi_truoc}/${mm.san_truoc}`);
console.log(`Trang web, nhiều mảnh: ${mm.moi_truoc + mm.san_truoc}/20 lần mất một loài, khớp dòng lệnh`);
// Lưới 2 chiều: như `quan-the chuot-dong ran-rao luoi` (năm 100: 1 lõi thuận, 1 lõi nghịch).
import * as l2 from "../docs/web/js/sinh_quyen/sinh_quyen/luoi_2d.mjs";
const cl = new l2.CauHinh(pm, 60, 0.1, 0.1, 0.1);
const ll = l2.tien(cl, l2.ban_dau(cl, new l2.GaySong())[0], 1000);
const lx = l2.loi_xoay(ll, qt.can_bang(pm)[0]);
if (lx[0] !== 1 || lx[1] !== 1) throw new Error(`Lưới 2 chiều: mong đợi 1/1 lõi, được ${lx[0]}/${lx[1]}`);
console.log(`Trang web, lưới 2 chiều: ${lx[0] + lx[1]} lõi xoáy ở năm 100, khớp dòng lệnh`);
// Lưới ngẫu nhiên: như `quan-the chuot-dong ran-rao luoi ngau-nhien` (năm 100: 47 lõi).
import * as lnn from "../docs/web/js/sinh_quyen/sinh_quyen/luoi_ngau_nhien.mjs";
const cn = new lnn.CauHinh(pm, 40, 1, 0.1, 0.1, 0.1);
const rn = lnn.tien(cn, lnn.ban_dau(cn, new l2.GaySong())[0], 1000, ns.tach(ns.tao(1), 1000));
const ln2 = lnn.loi_xoay(cn, rn[0]);
if (ln2[0] + ln2[1] !== 47) throw new Error(`Lưới ngẫu nhiên: mong đợi 47 lõi, được ${ln2[0] + ln2[1]}`);
console.log(`Trang web, lưới ngẫu nhiên: ${ln2[0] + ln2[1]} lõi xoáy ở năm 100, khớp dòng lệnh`);
// Ảnh: mỗi ảnh trong nguon.json có tệp gốc và bản thu nhỏ (scripts/tao_anh_nho.py).
import * as fs_anh from "node:fs";
const nguon_anh = JSON.parse(fs_anh.readFileSync("docs/anh/nguon.json", "utf8"));
const thieu = Object.values(nguon_anh).flatMap((v) => v.anh).map((t) => t.tep)
  .filter((t) => !fs_anh.existsSync("docs/anh/" + t) || !fs_anh.existsSync("docs/anh/nho/" + t));
if (thieu.length) throw new Error(`Thiếu ảnh hoặc ảnh thu nhỏ: ${thieu.slice(0, 5).join(", ")}`);
console.log(`Trang web, ảnh: đủ tệp gốc và thu nhỏ cho ${Object.values(nguon_anh).flatMap((v) => v.anh).length} ảnh`);
// Cận huyết: như `can-huyet n=50 nam=200 nhap=2 lan=300` (kịch bản 3: 46% = 138/300).
import * as chy from "../docs/web/js/sinh_quyen/sinh_quyen/can_huyet.mjs";
const pc = new g.ThamSo(0.2, 0.12, 50, 0, 0, 0.5);
const kc = chy.nhieu_lan(pc, new chy.DiTruyen(3, 0.5, 5, 2), 50, 200, 300, ns.tach(ns.tao(1), 5));
if (kc.tk.so_tuyet_chung !== 138) throw new Error(`Cận huyết: mong đợi 138, được ${kc.tk.so_tuyet_chung}`);
console.log(`Trang web, cận huyết: ${kc.tk.so_tuyet_chung}/300 lần tuyệt chủng khi có nhập cư, khớp dòng lệnh`);
// Phổ trị riêng: như `on-dinh ngau-nhien pm=1` (λ₁ = 3.7395, 13 trị riêng có Re > 0).
import * as odl from "../docs/web/js/sinh_quyen/sinh_quyen/on_dinh_luoi.mjs";
const kp = odl.tinh_pho(new odl.PhoNgauNhien(50, 0.2, 0.5, 1, 1, 11));
const l1 = kp.pho.toArray()[0][0];
if (Math.abs(l1 - 3.7395) > 1e-4 || kp.so_duong !== 13) throw new Error(`Phổ: mong đợi λ₁ = 3.7395 và 13, được ${l1} và ${kp.so_duong}`);
console.log(`Trang web, phổ trị riêng: λ₁ = ${l1.toFixed(4)}, ${kp.so_duong}/50 có Re > 0, khớp dòng lệnh`);
// Cấu trúc mạng: như `cau-truc ho-sinh` (trục lồng, t = 1: độ bền 99.2%).
import * as cst from "../docs/web/js/sinh_quyen/sinh_quyen/cau_truc.mjs";
const dct = cst.diem(cst.thi_nghiem_mac_dinh(), new cst.HoSinh(), cst.mac_dinh(new cst.HoSinh()), new cst.Long(), 1, ns.tach(ns.tao(1), 1));
if (Math.abs(dct.ben - 0.9917) > 1e-3) throw new Error(`Cấu trúc: mong đợi độ bền 99.2%, được ${dct.ben}`);
console.log(`Trang web, cấu trúc mạng: hỗ sinh lồng hoàn hảo giữ ${(dct.ben * 100).toFixed(1)}% loài, khớp dòng lệnh`);
// Phản ứng chức năng: như `phan-ung bythotrephes nhom=nho` (loại III thắng, AICc 84.50).
import * as pu_w from "../docs/web/js/sinh_quyen/sinh_quyen/phan_ung.mjs";
import * as ca_w from "../docs/web/js/sinh_quyen/sinh_quyen/du_lieu/cho_an.mjs";
const nho_w = ca_w.bythotrephes().nhom.toArray()[0];
const xh_w = pu_w.so_sanh(nho_w.thi_nghiem, 12).toArray();
if (!(xh_w[0].khop.mo_hinh instanceof pu_w.LoaiIII) || Math.abs(xh_w[0].khop.aicc - 84.50) > 0.01)
  throw new Error(`Phản ứng: mong đợi loại III, AICc 84.50, được ${pu_w.ten(xh_w[0].khop.mo_hinh)}, ${xh_w[0].khop.aicc}`);
console.log(`Trang web, phản ứng chức năng: Bythotrephes mồi nhỏ chọn ${pu_w.ten(xh_w[0].khop.mo_hinh)}, AICc ${xh_w[0].khop.aicc.toFixed(2)}, khớp dòng lệnh`);
// Đọc dữ liệu: CSV ghi ra từ Gammarus đọc lại y nguyên, chạy được ngoài Node.
import * as dd_w from "../docs/web/js/sinh_quyen/sinh_quyen/doc_du_lieu.mjs";
const g_w = ca_w.gammarus();
const r_w = dd_w.tu_csv(dd_w.sang_csv(g_w), "g.csv", 40);
if (!r_w.isOk() || JSON.stringify(r_w[0].nhom.toArray().map((n) => n.thi_nghiem.toArray())) !== JSON.stringify(g_w.nhom.toArray().map((n) => n.thi_nghiem.toArray())))
  throw new Error("Đọc CSV: không đọc lại được dữ liệu Gammarus");
// Các mẻ tính gửi sang Web Worker (docs/web/tinh.js): đối số và kết quả phải
// chép được giữa các luồng, và gộp các mẻ lại phải ra đúng số của dòng lệnh.
import { HAM, dung_khop } from "../docs/web/tinh.js";
const goi = (ten, ...ds) => structuredClone(HAM[ten](...structuredClone(ds)));
const me = (tong, co, f) => Array.from({ length: tong / co }, (_, i) => f(i * co, (i + 1) * co)).reverse().flat();
const bang = (ten, duoc, doi) => { if (JSON.stringify(duoc) !== JSON.stringify(doi)) throw new Error(`Mẻ ${ten}: mong đợi ${JSON.stringify(doi)}, được ${JSON.stringify(duoc)}`); };
const dem_kc = (ds) => ["moi", "san"].map((l) => ds.filter((d) => d[0] === l).length);
bang("tuyet_chung", me(500, 10, (a, b) => goi("tuyet_chung", [0.2, 0.12, 20, 0, 0.05, 0.5], 20, 100, [1, 1], a, b)).filter((t) => t !== null).length, 228);
bang("can_huyet", me(300, 15, (a, b) => goi("can_huyet", [0.2, 0.12, 50, 0, 0, 0.5], [3, 0.5, 5, 2], 50, 200, [1, 5], a, b)).filter((t) => t !== null).length, 138);
const ts_w = { alpha: 1, beta: 0.1, delta: 0.02, gamma: 0.5, k: null, h: 0 };
bang("san_moi", dem_kc(me(200, 5, (a, b) => goi("san_moi", ts_w, 1, 40, 8, 400, [1, 1], a, b))), [139, 61]);
bang("manh_song", dem_kc(me(20, 1, (a, b) => goi("manh_song", { p: { ...ts_w, k: 300, h: 0.2 }, om: 0.5, manh: 8, dc: 0.1 }, 40, 8, 100, [1, 4], a, b))), [1, 2]);
bang("cau_truc", Array.from({ length: 8 }, (_, i) => goi("cau_truc", "ho-sinh", "long", 1, 3, [1, 1], i)).reduce((s, b) => s + b, 0) / 8, dct.ben);
bang("pho", goi("pho", 50, 0.2, 0.5, 1, 1, 11).pho[0][0], l1);
const kh_w = dung_khop(goi("khop", "III", nho_w.thi_nghiem.toArray(), 12));
bang("khop", JSON.stringify(pu_w.tham_so(kh_w).toArray()), JSON.stringify(pu_w.tham_so(xh_w[0].khop).toArray()));
console.log("Trang web, Web Worker: 7 loại mẻ tính khớp dòng lệnh");
// Máy của thẻ Lưới 2 chiều, chia thành nhiều lệnh nhỏ, phải ra đúng lưới của CLI.
import { tao_may } from "../docs/web/luoi_may.js";
const toi_100 = (nhieu, n) => {
  const may = tao_may();
  const s = { n, dc: 0.1, om: 1, dau: "xoay", hat: 1, nhieu, p: { ...ts_w, k: 300, h: 0.2 } };
  may(structuredClone({ lenh: "bat_dau", ds: [s] }));
  for (const k of [3, 0, 7, 390]) may({ lenh: "tien", ds: [k, Infinity] });
  return structuredClone(may({ lenh: "toi", ds: [100], dem_loi: true }));
};
const phang = (l) => l.toArray().flatMap((h) => h.toArray().flatMap((o) => [o[0], o[1]]));
const m1 = toi_100(false, 60), m2 = toi_100(true, 40);
bang("lưới", [m1.buoc, m1.loi, [...m1.mat]], [1000, [lx[0], lx[1]], phang(ll)]);
bang("lưới có nhiễu", [m2.buoc, [...m2.tho]], [1000, phang(lnn.mat_do(cn, rn[0]))]);
console.log("Trang web, Worker của lưới 2 chiều: khớp dòng lệnh, có và không có nhiễu");
console.log(`Trang web, đọc dữ liệu: CSV Gammarus ${r_w[0].nhom.toArray().map((n) => n.thi_nghiem.toArray().length).join(" + ")} lần đọc lại y nguyên`);
