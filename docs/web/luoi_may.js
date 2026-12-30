// "Máy" chạy lưới 2 chiều: giữ trạng thái mô phỏng, nhận lệnh và trả dữ liệu
// thường để vẽ. Chạy trong Web Worker (tho_luoi.js), hoặc trên luồng chính khi
// không có Worker. Mô phỏng là luoi_2d.gleam và luoi_ngau_nhien.gleam đã biên
// dịch, cùng bước với lệnh `quan-the ... luoi`.
import * as l2 from "./js/sinh_quyen/sinh_quyen/luoi_2d.mjs";
import * as lnn from "./js/sinh_quyen/sinh_quyen/luoi_ngau_nhien.mjs";
import * as ns from "./js/sinh_quyen/sinh_quyen/ngau_so.mjs";
import * as qt from "./js/sinh_quyen/sinh_quyen/quan_the.mjs";
import { toList } from "./js/sinh_quyen/gleam.mjs";
import { tham_so_san_moi } from "./tinh.js";

export const DT = 0.1; // năm mỗi bước, như lệnh CLI
export const MAU_MOI = 0.5; // ghi chuỗi mỗi nửa năm

const khoi_dau = (s) =>
  s.dau === "ngau-nhien" ? new l2.NgauNhien(s.hat) : s.dau === "diem" ? new l2.MotDiem() : s.dau === "dong" ? new l2.DongBo() : new l2.GaySong();

// Lưới (danh sách các hàng, mỗi ô [mồi, kẻ săn]) → mảng phẳng dài 2n².
function phang(luoi, n) {
  const a = new Float64Array(2 * n * n);
  let i = 0;
  for (const hang of luoi) for (const o of hang) { a[i++] = o[0]; a[i++] = o[1]; }
  return a;
}

export function tao_may() {
  // Hai mô hình chung một giao diện: tất định (luoi_2d) và có nhiễu
  // (luoi_ngau_nhien, số cá thể nguyên mỗi ô, dòng ngẫu nhiên `hat`).
  let s = null, c = null, luoi = null, cb = [1, 1], buoc = 0, hat = null, ket = null, chuoi = [];

  const TAT_DINH = {
    tao: (p) => new l2.CauHinh(p, s.n, s.dc, s.dc, DT),
    ban_dau: () => l2.ban_dau(c, khoi_dau(s)),
    tien: (k) => (luoi = l2.tien(c, luoi, k)),
    do_tai: (t) => l2.do_tai(c, luoi, t),
    loi: () => l2.loi_xoay(luoi, cb),
    anh: () => ({ mat: phang(luoi, s.n), tho: null }),
    tha: (o) => [o[0], Math.max(o[1], cb[1] * 3)],
  };
  const NGAU_NHIEN = {
    tao: (p) => new lnn.CauHinh(p, s.n, s.om, s.dc, s.dc, DT),
    ban_dau: () => lnn.ban_dau(c, khoi_dau(s)),
    tien: (k) => ([luoi, hat] = lnn.tien(c, luoi, k, hat)),
    do_tai: (t) => lnn.do_tai(c, luoi, t),
    loi: () => lnn.loi_xoay(c, luoi),
    // Vẽ trung bình 3 × 3 ô; `tho` là mật độ thật của từng ô, để rê chuột xem.
    anh: () => { const m = lnn.mat_do(c, luoi); return { mat: phang(l2.lam_min(m), s.n), tho: phang(m, s.n) }; },
    tha: (o) => [o[0], Math.max(o[1], Math.round(cb[1] * 3 * c.quy_mo))],
  };
  let mh = TAT_DINH;

  function ghi() {
    const d = mh.do_tai(buoc * DT);
    // Có nhiễu: một loài có thể mất khỏi mọi ô.
    if (!ket && (d.moi === 0 || d.san === 0)) ket = { loai: d.moi === 0 ? "moi" : "san", nam: d.nam };
    chuoi.push([d.nam, d.moi, d.san, d.moi_giua, d.san_giua]);
  }
  // Tối đa k bước, mỗi lần nhiều nhất nửa năm để ghi chuỗi. Dừng khi một loài
  // vừa mất, hoặc quá `han` ms.
  function tien(k, han) {
    const het = performance.now() + han, da_mat = ket !== null;
    const moi = Math.round(MAU_MOI / DT);
    let da = 0;
    while (da < k) {
      const b = Math.min(k - da, moi - (buoc % moi));
      mh.tien(b);
      buoc += b; da += b;
      if (buoc % moi === 0) ghi();
      if ((ket && !da_mat) || performance.now() > het) break;
    }
    return da;
  }

  const LENH = {
    bat_dau(moi) {
      s = moi;
      mh = s.nhieu ? NGAU_NHIEN : TAT_DINH;
      const p = tham_so_san_moi(s.p);
      c = mh.tao(p);
      // Cùng hạt với lệnh CLI: tach(tao(hat), 1000).
      hat = ns.tach(ns.tao(s.hat), 1000);
      const r_cb = qt.can_bang(p);
      cb = r_cb.isOk() ? r_cb[0] : [1, 1];
      const r = mh.ban_dau();
      luoi = r.isOk() ? r[0] : null;
      buoc = 0; ket = null; chuoi = [];
      if (luoi) ghi();
      return 0;
    },
    tien: (k, han) => tien(k, han),
    // Chạy thẳng tới năm t, dừng nếu một loài mất.
    toi: (t) => (ket ? 0 : tien(Math.round(t / DT) - buoc, Infinity)),
    // Thả kẻ săn trong một đĩa nhỏ quanh ô (i0, j0).
    tha(i0, j0) {
      const R = Math.max(2, s.n / 20);
      const m = luoi.toArray().map((h) => h.toArray());
      for (let i = 0; i < s.n; i++)
        for (let j = 0; j < s.n; j++)
          if ((i - i0) ** 2 + (j - j0) ** 2 <= R * R) m[i][j] = mh.tha(m[i][j]);
      luoi = toList(m.map((h) => toList(h)));
      return 0;
    },
  };

  // { lenh, ds, dem_loi } → trạng thái mới để vẽ.
  return ({ lenh, ds, dem_loi }) => {
    const co = lenh === "bat_dau" || luoi !== null;
    const da = co ? LENH[lenh](...ds) : 0;
    const them = chuoi;
    chuoi = [];
    if (!luoi) return { n: s.n, da, buoc, ket, them, loi: null, mat: null, tho: null };
    const l = dem_loi ? mh.loi() : null;
    return { n: s.n, da, buoc, ket, them, loi: l && [l[0], l[1]], ...mh.anh() };
  };
}
