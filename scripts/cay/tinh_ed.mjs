// Tính ED thật (fair proportion, Isaac và cộng sự 2007) cho các loài của dự
// án trên cây phát sinh có định tuổi đã công bố, rồi ghi
// src/sinh_quyen/du_lieu/ed_cay.gleam. Thuật toán là cay_phat_sinh.gleam đã
// biên dịch; tệp này chỉ đọc tệp, ghép tên và tổng hợp qua các cây.
//
//   gleam build && node scripts/cay/tinh_ed.mjs <thư mục .nwk>
//
// Thư mục .nwk: mỗi dòng một cây Newick, do scripts/cay/rda_luong.py
// chuyển từ các tệp .rda của gói R megatrees (xem scripts/cay/README.md).
import * as fs from "node:fs";
import * as path from "node:path";
import * as readline from "node:readline";
const B = "../../build/dev/javascript/sinh_quyen/sinh_quyen/";
const cps = await import(new URL(B + "cay_phat_sinh.mjs", import.meta.url));
const dl = await import(new URL(B + "du_lieu.mjs", import.meta.url));
const lo = await import(new URL(B + "loai.mjs", import.meta.url));
const S = await import(new URL("../../build/dev/javascript/gleam_stdlib/gleam/set.mjs", import.meta.url));
const D = await import(new URL("../../build/dev/javascript/gleam_stdlib/gleam/dict.mjs", import.meta.url));
const { toList } = await import(new URL("../../build/dev/javascript/sinh_quyen/gleam.mjs", import.meta.url));

const thu_muc = process.argv[2];
if (!thu_muc) throw new Error("Cần thư mục chứa các tệp .nwk");

// Nguồn cây: mã, tệp, nhóm, trích dẫn.
const NGUON = [
  { ma: "thu", tep: "tree_mammal_n100_vertlife", ten: "Thú (Mammalia)", lop: ["Mammalia"],
    trich: "Upham NS, Esselstyn JA & Jetz W (2019). Inferring the mammal tree: species-level sets of phylogenies for questions in ecology, evolution, and conservation. PLoS Biology 17: e3000494" },
  { ma: "chim", tep: "tree_bird_n100", ten: "Chim (Aves)", lop: ["Aves"],
    trich: "Jetz W, Thomas GH, Joy JB, Hartmann K & Mooers AO (2012). The global diversity of birds in space and time. Nature 491: 444–448" },
  { ma: "bo-sat-co-vay", tep: "tree_reptile_n100", ten: "Bò sát có vảy (Squamata)", lop: ["Reptilia"], bo: ["Squamata"],
    trich: "Tonini JFR, Beard KH, Ferreira RB, Jetz W & Pyron RA (2016). Fully-sampled phylogenies of squamates reveal evolutionary patterns in threat status. Biological Conservation 204: 23–31" },
  { ma: "rua", tep: "turtle_thomson2021", ten: "Rùa (Testudines)", lop: ["Reptilia"], bo: ["Testudines"],
    trich: "Thomson RC, Spinks PQ & Shaffer HB (2021). A global phylogeny of turtles reveals a burst of climate-associated diversification on continental margins. PNAS 118: e2012215118 (100 cây hậu nghiệm, Dryad doi:10.5061/dryad.jh9w0vt8w; 286 loài, chưa phủ hết)" },
  { ma: "ca-sau", tep: "crocodylia_oaks2011", ten: "Cá sấu (Crocodylia)", lop: ["Reptilia"], bo: ["Crocodylia"],
    trich: "Oaks JR (2011). A time-calibrated species tree of Crocodylia reveals a recent radiation of the true crocodiles. Evolution 65: 3285–3297 (1 cây, bản của TimeTree)" },
  { ma: "luong-cu", tep: "tree_amphibian_n100", ten: "Lưỡng cư (Amphibia)", lop: ["Amphibia"],
    trich: "Jetz W & Pyron RA (2018). The interplay of past diversification and evolutionary isolation with present imperilment across the amphibian tree of life. Nature Ecology & Evolution 2: 850–858" },
  { ma: "ca-sun", tep: "tree_shark_ray_n100", ten: "Cá sụn (Chondrichthyes)", lop: ["Chondrichthyes"],
    trich: "Stein RW, Mull CG, Kuhn TS và cộng sự (2018). Global priorities for conserving the evolutionary history of sharks, rays and chimaeras. Nature Ecology & Evolution 2: 288–298" },
  { ma: "ca-vay-tia", tep: "tree_fish_12k", ten: "Cá vây tia (Actinopterygii)", lop: ["Actinopterygii"],
    trich: "Rabosky DL, Chang J, Title PO và cộng sự (2018). An inverse latitudinal gradient in speciation rate for marine fishes. Nature 559: 392–395 (cây 11 638 loài có dữ liệu gen)" },
  { ma: "thuc-vat", tep: "tree_plant_n100_Carruthers", ten: "Dương xỉ và thực vật có hạt (Euphyllophyta)",
    lop: ["Magnoliopsida", "Liliopsida", "Pinopsida", "Ginkgoopsida", "Cycadopsida", "Polypodiopsida"],
    trich: "Carruthers T, Baker WJ, Eiserhardt WL, Forest F, Zuntini AR, Miller JT & Smith SA (2026). A large phylogenetic tree for euphyllophytes. Applications in Plant Sciences e70092 (100 cây chọn ngẫu nhiên trong 1000 cây bootstrap có định tuổi)" },
];
// Tên trên cây khác tên dùng trong dự án: chỉ ghép khi có cơ sở phân loại.
const DONG_NGHIA = {
  "seu-dau-do": ["Grus_antigone", "Jetz 2012 vẫn xếp sếu đầu đỏ vào chi Grus (nay tách thành Antigone)"],
  "trau": ["Bubalus_arnee", "trâu nhà là dạng thuần hóa của trâu rừng B. arnee; cây Upham chỉ có loài hoang dã"],
  "rua-hoan-kiem": ["Rafetus_sp", "lá 'Rafetus_sp' (mẫu AMNH 200163) được ghi là Rafetus swinhoei trong cây đầy đủ của cùng bộ dữ liệu"],
  "doi-moi": ["Eretmocelys_imbricata", "cây ghi sai chính tả 'Eretmocelys'"],
};
// Cây không phủ hết loài (Thomson 2021: 286 loài rùa): thiếu họ hàng gần thì
// nhánh chung chỉ chia cho ít loài hơn, nên ED bị đánh giá cao. Ghi rõ, không sửa số.
const THIEU_HO_HANG = {
  "rua-hoan-kiem": "cây thiếu Rafetus euphraticus, loài duy nhất cùng chi, nên ED cao hơn thực tế",
  "rua-xanh": "cây thiếu Natator depressus (rùa lưng phẳng), cùng tộc Chelonini, nên ED có thể cao hơn thực tế",
  "doi-moi": "cây thiếu Lepidochelys kempii, nên ED có thể hơi cao hơn thực tế",
};
// Nhóm có loài trong dự án nhưng không có cây.
const LY_DO_LOP = {};

const loai = dl.tat_ca().toArray().filter((l) => lo.dang_song(l));
const ket_qua = [], khong_co = [], nguon_ra = [];
for (const ng of NGUON) {
  const tep = path.join(thu_muc, ng.tep + ".nwk");
  // Đọc từng dòng: tệp thực vật 100 cây nặng ~475 MB, quá giới hạn một chuỗi.
  const cac_cay = readline.createInterface({ input: fs.createReadStream(tep), crlfDelay: Infinity });
  let so_cay = 0;
  const ung_vien = loai.filter((l) => ng.lop.includes(l.phan_loai.lop) && (!ng.bo || ng.bo.includes(l.phan_loai.bo)));
  const t0 = performance.now();
  let dau = null, so_la = 0;
  const gom = new Map();          // ma → [[ed, hạng], …]
  for await (const dong of cac_cay) {
    if (!dong.trim()) continue;
    const i = so_cay++;
    const r = cps.doc_newick(dong);
    if (!r.isOk()) throw new Error(`${ng.tep} cây ${i + 1}: ${r[0]}`);
    const cay = r[0];
    if (i === 0) {
      dau = new Set(cps.ten_la(cay).toArray());
      so_la = cps.so_la(cay);
    }
    const ten = ung_vien.map((l) => [l, (DONG_NGHIA[l.ma] || [`${l.phan_loai.chi}_${l.phan_loai.loai}`])[0]]).filter(([, t]) => dau.has(t));
    const kq = cps.ed_cua(cay, S.from_list(toList(ten.map(([, t]) => t))));
    for (const [l, t] of ten) {
      const v = D.get(kq, t);
      if (!v.isOk()) throw new Error(`${t} mất trên cây ${i + 1}`);
      if (!gom.has(l.ma)) gom.set(l.ma, { l, t, ds: [] });
      gom.get(l.ma).ds.push(v[0]);
    }
  }
  for (const l of ung_vien) {
    if (gom.has(l.ma)) continue;
    khong_co.push([l.ma, `không có ${l.phan_loai.chi} ${l.phan_loai.loai} trên cây ${ng.ten}`]);
  }
  const pv = (ds, p) => cps.phan_vi(toList(ds), p);
  for (const { l, t, ds } of gom.values()) {
    const e = ds.map((x) => x[0]), h = ds.map((x) => x[1]);
    ket_qua.push({ ma: l.ma, t, nguon: ng.ma, tv: pv(e, 0.5), duoi: pv(e, 0.025), tren: pv(e, 0.975), hang: pv(h, 0.5),
      ghi: [DONG_NGHIA[l.ma]?.[1], THIEU_HO_HANG[l.ma]].filter(Boolean).join("; ") });
  }
  nguon_ra.push({ ...ng, so_cay, so_la });
  console.log(`${ng.ten}: ${so_cay} cây × ${so_la} lá, ${gom.size}/${ung_vien.length} loài, ${((performance.now() - t0) / 1000).toFixed(1)} s`);
}
const da_xet = new Set(NGUON.flatMap((n) => n.lop));
for (const l of loai) {
  if (ket_qua.some((k) => k.ma === l.ma) || khong_co.some((k) => k[0] === l.ma)) continue;
  khong_co.push([l.ma, LY_DO_LOP[l.phan_loai.lop] ?? (da_xet.has(l.phan_loai.lop) ? "không có trên cây" : `chưa có cây phát sinh định tuổi cho lớp ${l.phan_loai.lop} trong nguồn đã dùng`)]);
}

// ── Ghi Gleam ──
const q = (s) => JSON.stringify(s);
const f = (x) => { const s = x.toPrecision(6); return /[.e]/.test(s) ? (s.includes("e") ? Number(s).toFixed(12).replace(/0+$/, "") : s) : s + ".0"; };
const ma = [];
ma.push(`//// ED thật (fair proportion) của các loài trong dự án, tính trên cây phát
//// sinh có định tuổi đã công bố. ED tính bằng triệu năm; với nhóm có 100 cây
//// hậu nghiệm thì lấy trung vị và khoảng 2,5–97,5%. "hang" là trung vị thứ hạng
//// phần trăm: tỉ lệ loài trên cả cây có ED nhỏ hơn.
////
//// Sinh tự động bằng scripts/cay/tinh_ed.mjs (thuật toán: cay_phat_sinh.gleam),
//// đừng sửa tay. Phần lớn cây lấy qua gói R megatrees 1.0.4 (Daijiang Li, MIT);
//// cây rùa từ Dryad (Thomson 2021), cây cá sấu từ TimeTree (Oaks 2011).

pub type NguonCay {
  NguonCay(ma: String, ten: String, trich_dan: String, so_cay: Int, so_la: Int)
}

pub type EdLoai {
  EdLoai(
    ma_loai: String,
    ten_tren_cay: String,
    nguon: String,
    trung_vi: Float,
    duoi: Float,
    tren: Float,
    hang: Float,
    ghi_chu: String,
  )
}

pub fn nguon() -> List(NguonCay) {
  [
${nguon_ra.map((n) => `    NguonCay(${q(n.ma)}, ${q(n.ten)}, ${q(n.trich)}, ${n.so_cay}, ${n.so_la}),`).join("\n")}
  ]
}

pub fn tat_ca() -> List(EdLoai) {
  [
${ket_qua.sort((a, b) => b.tv - a.tv).map((k) => `    EdLoai(${q(k.ma)}, ${q(k.t)}, ${q(k.nguon)}, ${f(k.tv)}, ${f(k.duoi)}, ${f(k.tren)}, ${f(k.hang)}, ${q(k.ghi)}),`).join("\n")}
  ]
}

/// Loài đang sống của dự án chưa có ED thật, kèm lý do.
pub fn khong_co() -> List(#(String, String)) {
  [
${khong_co.map(([m, l]) => `    #(${q(m)}, ${q(l)}),`).join("\n")}
  ]
}
`);
const ra = new URL("../../src/sinh_quyen/du_lieu/ed_cay.gleam", import.meta.url);
fs.writeFileSync(ra, ma.join(""));
console.log(`Đã ghi ${ket_qua.length} loài có ED, ${khong_co.length} loài chưa có vào src/sinh_quyen/du_lieu/ed_cay.gleam`);
