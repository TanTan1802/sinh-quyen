// In danh sách loài đang sống (ma, tên khoa học, tên, IUCN, lớp) cho tao_bao_ve.py.
//   gleam build && node scripts/bao_ve/xuat_loai.mjs > loai.tsv
const B = "../../build/dev/javascript/sinh_quyen/sinh_quyen/";
const dl = await import(new URL(B + "du_lieu.mjs", import.meta.url));
const lo = await import(new URL(B + "loai.mjs", import.meta.url));
for (const l of dl.tat_ca().toArray().filter((l) => lo.dang_song(l))) {
  const p = l.phan_loai;
  console.log([l.ma, p.chi + " " + p.loai, l.ten, lo.tinh_trang_ma(l.tinh_trang), p.lop].join("\t"));
}
