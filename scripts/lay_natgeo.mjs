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
// Tên tiếng Anh thường gặp: Nat Geo đặt đường dẫn theo tên này, không theo tên khoa học.
const EN = {
  ho: ["tiger", "bengal-tiger"], "bao-hoa-mai": ["leopard"], "gau-ngua": ["asiatic-black-bear", "asian-black-bear"],
  voi: ["asian-elephant"], "te-giac-java": ["javan-rhinoceros", "javan-rhino"], "sao-la": ["saola"],
  "bo-tot": ["gaur"], "bo-xam": ["kouprey"], trau: ["water-buffalo"], "huou-sao": ["sika-deer"],
  "vooc-mui-hech": ["tonkin-snub-nosed-monkey"], "cha-va-chan-nau": ["red-shanked-douc", "douc-langur"],
  "vuon-cao-vit": ["cao-vit-gibbon"], "te-te": ["pangolins", "pangolin", "sunda-pangolin"],
  "seu-dau-do": ["sarus-crane"], "co-trang": ["little-egret"], "dieu-hau": ["black-kite"],
  "rua-hoan-kiem": ["yangtze-giant-softshell-turtle"], "doi-moi": ["hawksbill-sea-turtle"],
  "ca-sau-xiem": ["siamese-crocodile"], "ran-ho-mang-chua": ["king-cobra"], "ca-chep": ["common-carp", "carp"],
  sam: ["horseshoe-crab", "horseshoe-crabs"], "chau-chau": ["locust", "migratory-locust"], "kien-vang": ["weaver-ant"],
  "ong-mat": ["honeybee", "asian-honeybee"], "cu-li-nho": ["slow-loris", "pygmy-slow-loris"], "bao-gam": ["clouded-leopard"],
  nai: ["sambar", "sambar-deer"], "heo-rung": ["wild-boar"], cong: ["green-peafowl", "peacock"], moi: ["termites", "termite"],
  "gau-cho": ["sun-bear"], "cho-soi-lua": ["dhole"], "tran-dat": ["burmese-python"], "khi-duoi-dai": ["crab-eating-macaque", "long-tailed-macaque"],
  "co-thia": ["black-faced-spoonbill", "spoonbill"], "ca-thoi-loi": ["mudskipper"], "ca-sau-nuoc-man": ["saltwater-crocodile"],
  "bo-bien": ["dugong"], "rua-xanh": ["green-sea-turtle"], "ca-map-ho": ["tiger-shark"], "ca-map-voi": ["whale-shark"],
  "san-ho": ["coral", "staghorn-coral"], "chim-hong-hoang": ["great-hornbill", "hornbill"], "doi-cho-canh-ngan": ["fruit-bat", "flying-fox"],
  "ech-dong": ["frog"], "rai-ca-long-mui": ["otter", "hairy-nosed-otter"], "chim-hut-mat": ["sunbird"],
  "voi-ma-mut": ["woolly-mammoth"], "t-rex": ["tyrannosaurus-rex"], megalodon: ["megalodon"], "archaeopteryx": ["archaeopteryx"],
  mosasaurus: ["mosasaur", "mosasaurus"], titanoboa: ["titanoboa"], "bo-ba-thuy": ["trilobite", "trilobites"],
};
const LOP_EN = { "voi-ma-mut": "prehistoric", "t-rex": "prehistoric", megalodon: "prehistoric", archaeopteryx: "prehistoric",
  mosasaurus: "prehistoric", titanoboa: "prehistoric", "bo-ba-thuy": "prehistoric" };
const slug = (s) => s.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/['’]/g, "").replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");

let tim = 0;
for (const l of dl.tat_ca().toArray()) {
  const n = nguon[l.ma];
  if (!n || !EN[l.ma]) continue;
  const lop = LOP_EN[l.ma] ?? nhom[l.phan_loai.lop.split(" ")[0]];
  if (!lop) continue;
  // Tên tiếng Anh: tiêu đề bài Wikipedia (vd. ".../wiki/Asian_elephant").
  const ung_vien = EN[l.ma];
  delete n.natgeo;
  for (const t of ung_vien) {
    const url = `https://www.nationalgeographic.com/animals/${lop}/facts/${slug(t)}`;
    const r = await fetch(url, { method: "HEAD", headers: { "User-Agent": UA }, redirect: "follow" }).catch(() => null);
    await ngu(700);
    if (r?.ok && (r.url || url).includes("/facts/")) { n.natgeo = r.url || url; tim++; console.log(`✓ ${l.ma.padEnd(22)} ${n.natgeo}`); break; }
  }
}
fs.writeFileSync(TEP, JSON.stringify(nguon, null, 1) + "\n");
console.log(`\n${tim} loài có bài National Geographic`);
