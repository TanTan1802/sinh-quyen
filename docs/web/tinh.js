// Các phép tính nặng của trang, mỗi hàm là một mẻ nhỏ. Chạy trong Web Worker
// (tho.js), hoặc ngay trên luồng chính khi trình duyệt không có Worker.
//
// Đối số và kết quả là dữ liệu thường (số, mảng, đối tượng) để gửi được giữa
// các luồng; thuật toán vẫn là mã Gleam đã biên dịch.
import * as g from "./js/sinh_quyen/sinh_quyen/gillespie.mjs";
import * as ch from "./js/sinh_quyen/sinh_quyen/can_huyet.mjs";
import * as gsm from "./js/sinh_quyen/sinh_quyen/gillespie_san_moi.mjs";
import * as ms from "./js/sinh_quyen/sinh_quyen/manh_song.mjs";
import * as qt from "./js/sinh_quyen/sinh_quyen/quan_the.mjs";
import * as ct from "./js/sinh_quyen/sinh_quyen/cau_truc.mjs";
import * as od from "./js/sinh_quyen/sinh_quyen/on_dinh_luoi.mjs";
import * as pu from "./js/sinh_quyen/sinh_quyen/phan_ung.mjs";
import * as ns from "./js/sinh_quyen/sinh_quyen/ngau_so.mjs";
import { Some, None } from "./js/gleam_stdlib/gleam/option.mjs";
import { Ok, Error as Loi, toList } from "./js/sinh_quyen/gleam.mjs";

// Hạt ngẫu nhiên gửi bằng đường đi [hạt, i, j, …] = tach(tach(tao(hạt), i), j).
const hat = ([goc, ...nhanh]) => nhanh.reduce((h, i) => ns.tach(h, i), ns.tao(goc));
const day = (tu, den, f) => Array.from({ length: den - tu }, (_, i) => f(tu + i));
const tc = (o) => (o instanceof Some ? o[0] : null);

// Tham số mồi – kẻ săn: { alpha, beta, delta, gamma, k (null = không có), h }.
export const tham_so_san_moi = (s) =>
  new qt.ThamSo(s.alpha, s.beta, s.delta, s.gamma, s.k === null ? new None() : new Some(s.k), 0, s.h, 0, 0, false);
export const loai_ket_cuc = (kc) =>
  kc instanceof gsm.MoiMatTruoc ? ["moi", kc.nam]
  : kc instanceof gsm.SanMatTruoc ? ["san", kc.nam]
  : kc instanceof gsm.MoiBungNo ? ["no", kc.nam]
  : ["con", null];
export const cau_hinh_manh = (c) => new ms.CauHinh(tham_so_san_moi(c.p), c.om, c.manh, c.dc, c.dc);
export const MO_HINH = { I: new pu.LoaiI(), II: new pu.LoaiII(), III: new pu.LoaiIII(), q: new pu.LuyThua() };
// Dựng lại pu.Khop từ kết quả của `khop` dưới đây.
export const dung_khop = (r) =>
  new pu.Khop(MO_HINH[r.ma], toList(r.theta), r.nll, r.k, r.n, r.aic, r.aicc, r.sai_so ? new Ok(toList(r.sai_so)) : new Loi(undefined));

export const HAM = {
  // Năm tuyệt chủng (null = còn sống) của các lần tu..den−1.
  tuyet_chung(p, n, nam, h, tu, den) {
    const ts = new g.ThamSo(...p), h0 = hat(h);
    return day(tu, den, (i) => tc(g.tuyet_chung(ts, n, nam, ns.tach(h0, i))));
  },
  can_huyet(p, dt, n, nam, h, tu, den) {
    const ts = new g.ThamSo(...p), d = new ch.DiTruyen(...dt), h0 = hat(h);
    return day(tu, den, (i) => tc(ch.chay(ts, d, n, nam, ns.tach(h0, i)).tuyet_chung));
  },
  // [kết cục, năm] của từng lần.
  san_moi(p, om, x0, y0, nam, h, tu, den) {
    const ts = tham_so_san_moi(p), h0 = hat(h);
    return day(tu, den, (i) => loai_ket_cuc(gsm.ket_cuc(ts, om, x0, y0, nam, ns.tach(h0, i))));
  },
  manh_song(c, x0, y0, nam, h, tu, den) {
    const cc = cau_hinh_manh(c), s = ms.ban_dau(cc, x0, y0, true), h0 = hat(h);
    return day(tu, den, (i) => loai_ket_cuc(ms.ket_cuc(cc, s, nam, ns.tach(h0, i))));
  },
  // Độ bền của mạng thứ i trên trục `truc`, như một lần lặp của ct.diem.
  cau_truc(tt, truc, t, khoi, h, i) {
    const d = ct.thi_nghiem_mac_dinh();
    const tn = new ct.ThiNghiem(d.so_cay, d.so_con, d.ket_noi, khoi, d.lap, d.nam);
    const loai = tt === "ho-sinh" ? new ct.HoSinh() : new ct.SanMoi();
    const h0 = hat(h);
    const m = ct.tao_mang(tn.so_cay, tn.so_con, ct.so_lk(tn), tn.so_khoi, truc === "long" ? new ct.Long() : new ct.MoDun(), t, ns.tach(h0, i));
    return ct.chay(ct.cong_dong(m, loai, ct.mac_dinh(loai), ns.tach(h0, 1000 + i)), tn.nam).ben;
  },
  pho(s, c, sigma, pm, d, h) {
    const r = od.tinh_pho(new od.PhoNgauNhien(s, c, sigma, pm, d, h));
    return {
      pho: r.pho.toArray().map(([x, y]) => [x, y]),
      e: { tam: r.elip.tam, ngang: r.elip.ngang, doc: r.elip.doc },
      dd: r.du_doan, trong: r.trong_elip, duong: r.so_duong, thuc: r.so_thuc,
    };
  },
  khop(ma, du_lieu, t) {
    const k = pu.khop(MO_HINH[ma], toList(du_lieu), t);
    return { ma, theta: k.theta.toArray(), nll: k.nll, k: k.k, n: k.n, aic: k.aic, aicc: k.aicc, sai_so: k.sai_so.isOk() ? k.sai_so[0].toArray() : null };
  },
};
