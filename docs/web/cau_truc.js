// Phần "mạng lồng hay mô-đun" của thẻ Mồi – kẻ săn. Sinh mạng, động lực học,
// cân bằng và phổ là cau_truc.gleam đã biên dịch; tệp này lo giao diện, chạy
// đường quét từng mạng một (nhường trình duyệt giữa các mạng) và vẽ.
import * as ct from "./js/sinh_quyen/sinh_quyen/cau_truc.mjs";
import * as ns from "./js/sinh_quyen/sinh_quyen/ngau_so.mjs";
import { so, pt, khung, duong, chu_giai, tip } from "./ve.js";

{
  const $ = (id) => document.getElementById(id);
  const MAC_DINH = { tt: "ho-sinh", truc: "long", ctT: 1, ctKhoi: 3, ctHat: 1 };
  const LUU = "sinh-quyen:cau-truc:v1";
  const CAC_T = [0, 0.25, 0.5, 0.75, 1];
  const MAU = { long: "var(--s0, #257de0)", "mo-dun": "var(--s1)" };
  let tt = { ...MAC_DINH };
  try { tt = { ...tt, ...JSON.parse(localStorage.getItem(LUU) || "{}") }; } catch {}
  for (const k of Object.keys(tt)) if (!(k in MAC_DINH)) delete tt[k];

  const tuong_tac = () => (tt.tt === "ho-sinh" ? new ct.HoSinh() : new ct.SanMoi());
  const truc_cua = (t) => (t === "long" ? new ct.Long() : new ct.MoDun());
  const thi_nghiem = () => { const d = ct.thi_nghiem_mac_dinh(); return new ct.ThiNghiem(d.so_cay, d.so_con, d.ket_noi, tt.ctKhoi, d.lap, d.nam); };
  // Như lenh_cau_truc.hat_cua: hỗ sinh tach(…, 1), săn mồi tach(…, 2).
  const hat = () => ns.tach(ns.tao(tt.ctHat), tt.tt === "ho-sinh" ? 1 : 2);

  const lenh = () => {
    const p = ["gleam run -- cau-truc", tt.tt];
    if (tt.ctKhoi !== 3) p.push("khoi=" + tt.ctKhoi);
    if (tt.ctHat !== 1) p.push("hat=" + tt.ctHat);
    return p.join(" ");
  };
  function hien_dk() {
    $("ctT").value = tt.ctT;
    $("ctT-ra").textContent = so(tt.ctT, 2) + (tt.ctT === 0 ? " (ngẫu nhiên)" : tt.ctT === 1 ? " (hoàn hảo)" : "");
    $("ctKhoi").value = tt.ctKhoi;
    $("ctKhoi-ra").textContent = so(tt.ctKhoi);
    $("ctHat").value = tt.ctHat;
    $("ct-lenh").textContent = lenh();
    for (const [nhom, khoa] of [["ct-tt", "tt"], ["ct-truc", "truc"]])
      document.querySelectorAll(`#${nhom} button`).forEach((b) => {
        const on = b.dataset[khoa] === tt[khoa];
        b.classList.toggle("chon", on);
        b.setAttribute("aria-pressed", String(on));
      });
  }

  let hen = null, quet = null, phien = 0;
  const doi = (moi) => {
    const cu = tt;
    tt = { ...tt, ...moi };
    try { localStorage.setItem(LUU, JSON.stringify(tt)); } catch {}
    hien_dk();
    clearTimeout(hen);
    // Chỉ đổi t hoặc trục: đường quét giữ nguyên.
    const can_quet = cu.tt !== tt.tt || cu.ctKhoi !== tt.ctKhoi || cu.ctHat !== tt.ctHat || !quet;
    hen = setTimeout(() => { mau_mang(); if (can_quet) chay_quet(); else ve_quet(); }, 60);
  };
  $("ctT").addEventListener("input", (e) => doi({ ctT: +e.target.value }));
  $("ctKhoi").addEventListener("input", (e) => doi({ ctKhoi: +e.target.value }));
  $("ctHat").addEventListener("change", (e) => doi({ ctHat: Math.max(1, Math.round(+e.target.value || 1)) }));
  document.querySelectorAll("#ct-tt button").forEach((b) => b.addEventListener("click", () => doi({ tt: b.dataset.tt })));
  document.querySelectorAll("#ct-truc button").forEach((b) => b.addEventListener("click", () => doi({ truc: b.dataset.truc })));

  // ── Mạng mẫu: mạng số 1 của điểm (trục, t) trên dòng lệnh ─────────
  let mau = null;
  function mau_mang() {
    const tn = thi_nghiem();
    const h = hat();
    const m = ct.tao_mang(tn.so_cay, tn.so_con, ct.so_lk(tn), tn.so_khoi, truc_cua(tt.truc), tt.ctT, ns.tach(h, 0));
    const cd = ct.cong_dong(m, tuong_tac(), ct.mac_dinh(tuong_tac()), ns.tach(h, 1000));
    const kq = ct.chay(cd, tn.nam);
    mau = {
      o: m.o.toArray().map((r) => r.toArray()),
      x: kq.mat_do.toArray(),
      nc: tn.so_cay, nd: tn.so_con, k: tn.so_khoi,
      nodf: ct.nodf(m), q: ct.do_mo_dun(m),
      ben: kq.ben, song: kq.so_song, dh: kq.dan_hoi.isOk() ? kq.dan_hoi[0] : null,
    };
    $("ct-nodf").textContent = so(mau.nodf);
    $("ct-q").textContent = so(mau.q, 2);
    $("ct-q-ghi").textContent = `Barber 2007, ${tn.so_khoi} khối đã cài`;
    $("ct-ben").textContent = pt(mau.ben);
    $("ct-ben-ghi").textContent = `${mau.song}/${mau.nc + mau.nd} loài ở cuối`;
    $("ct-dh").textContent = mau.dh === null ? "—" : so(mau.dh, 3);
    $("ct-dh-ghi").textContent = mau.dh === null ? "không có cân bằng ổn định (dao động)" : `hồi phục sau ≈ ${so(1 / mau.dh)} năm`;
    ve_mang();
  }

  function ve_mang() {
    if (!mau) return;
    const svg = $("bd-ct");
    const W = svg.clientWidth || 360;
    if (!svg.getClientRects().length) return;
    const { o, x, nc, nd, k } = mau;
    const le = 26;
    const o_c = Math.max(8, Math.min(20, Math.floor((W - le - 6) / nd)));
    const H = le + nc * o_c + 6;
    const x0 = le + Math.max(0, (W - le - nd * o_c) / 2);
    const lon = Math.max(1e-9, ...x);
    const r = (v) => (v > 0 ? 2 + 5 * Math.sqrt(v / lon) : 3);
    let s = "";
    // Ranh giới khối (trục mô-đun).
    if (tt.truc === "mo-dun")
      for (let b = 0; b < k; b++) {
        const i0 = Math.ceil((b * nc) / k), i1 = Math.ceil(((b + 1) * nc) / k);
        const j0 = Math.ceil((b * nd) / k), j1 = Math.ceil(((b + 1) * nd) / k);
        s += `<rect x="${x0 + j0 * o_c - 1}" y="${le + i0 * o_c - 1}" width="${(j1 - j0) * o_c + 2}" height="${(i1 - i0) * o_c + 2}" fill="none" stroke="var(--s2)" stroke-dasharray="3 3"/>`;
      }
    for (let i = 0; i < nc; i++) {
      const chet_i = x[i] <= 0;
      s += `<circle class="loai${chet_i ? " chet" : ""}" cx="${x0 - 12}" cy="${le + i * o_c + o_c / 2}" r="${r(x[i])}"/>`;
      for (let j = 0; j < nd; j++) {
        const co = o[i][j];
        const chet = chet_i || x[nc + j] <= 0;
        s += `<rect class="o${co ? " co" : ""}${co && chet ? " chet" : ""}" data-i="${i}" data-j="${j}" x="${x0 + j * o_c + 1}" y="${le + i * o_c + 1}" width="${o_c - 2}" height="${o_c - 2}" rx="2"${co ? "" : ' style="fill-opacity:.35"'}/>`;
      }
    }
    for (let j = 0; j < nd; j++) {
      const v = x[nc + j];
      s += `<circle class="loai${v <= 0 ? " chet" : ""}" cx="${x0 + j * o_c + o_c / 2}" cy="${12}" r="${r(v)}"/>`;
    }
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = s;
    $("ct-g1").textContent = `Hàng: cây · cột: động vật · chấm: mật độ cuối (rỗng = đã chết) · ${tt.truc === "long" ? "lồng" : "mô-đun"}, t = ${so(tt.ctT, 2)}`;
    const el = $("tip-ct"), the = svg.parentElement;
    svg.onpointermove = (e) => {
      const c = e.target.closest?.("rect.o");
      if (!c) { el.style.display = "none"; return; }
      const i = +c.dataset.i, j = +c.dataset.j;
      const bac_i = o[i].filter(Boolean).length, bac_j = o.filter((h) => h[j]).length;
      const rr = the.getBoundingClientRect();
      const tinh = (v) => (v > 0 ? `mật độ <b>${so(v, 2)}</b>` : "<b>đã chết</b>");
      tip(el, the, e.clientX - rr.left, e.clientY - rr.top,
        `Cây ${i + 1} (${bac_i} đối tác): ${tinh(x[i])}<br>Động vật ${j + 1} (${bac_j} đối tác): ${tinh(x[nc + j])}<br>${o[i][j] ? "Có tương tác" : "Không tương tác"}`);
    };
    svg.onpointerleave = () => (el.style.display = "none");
  }

  // ── Đường quét: như ct.diem, từng mạng một ────────────────────────
  const nghi = () => new Promise((r) => setTimeout(r, 0));
  async function chay_quet() {
    const id = ++phien;
    const tn = thi_nghiem();
    const h = hat();
    const p = ct.mac_dinh(tuong_tac());
    quet = { long: CAC_T.map(() => ({ tong: 0, xong: 0 })), "mo-dun": CAC_T.map(() => ({ tong: 0, xong: 0 })), lap: tn.lap };
    ve_quet();
    let moc = performance.now();
    for (let i = 0; i < tn.lap; i++)
      for (const truc of ["long", "mo-dun"])
        for (let a = 0; a < CAC_T.length; a++) {
          // t = 0 giống nhau ở hai trục: tính một lần.
          if (truc === "mo-dun" && a === 0) {
            quet[truc][0] = quet.long[0];
            continue;
          }
          const m = ct.tao_mang(tn.so_cay, tn.so_con, ct.so_lk(tn), tn.so_khoi, truc_cua(truc), CAC_T[a], ns.tach(h, i));
          const cd = ct.cong_dong(m, tuong_tac(), p, ns.tach(h, 1000 + i));
          const kq = ct.chay(cd, tn.nam);
          quet[truc][a].tong += kq.ben;
          quet[truc][a].xong++;
          if (performance.now() - moc > 120) {
            ve_quet();
            await nghi();
            if (id !== phien) return;
            moc = performance.now();
          }
        }
    ve_quet();
  }

  function ve_quet() {
    if (!quet) return;
    const svg = $("bd-ct2");
    if (!svg.getClientRects().length) return;
    const k = khung(svg, { cao: 280, x: { tu: 0, den: 1 }, y: { tu: 0, den: 100 }, nhanX: "độ cấu trúc t", nhanY: "% loài còn sống" });
    let s = k.s;
    s += `<line x1="${k.px(tt.ctT)}" x2="${k.px(tt.ctT)}" y1="${k.m.t}" y2="${k.m.t + k.h}" stroke="var(--truc)" stroke-dasharray="3 3"/>`;
    for (const truc of ["long", "mo-dun"]) {
      const d = CAC_T.map((t, a) => [t, quet[truc][a]]).filter(([, q]) => q.xong > 0).map(([t, q]) => [t, (100 * q.tong) / q.xong]);
      s += duong(k, d, "duong", MAU[truc]);
      d.forEach(([t, v]) => (s += `<circle cx="${k.px(t)}" cy="${k.py(v)}" r="4.5" style="fill:${MAU[truc]};stroke:var(--nen-bieu-do);stroke-width:2"><title>${truc === "long" ? "Lồng" : "Mô-đun"}, t = ${so(t, 2)}: ${so(v, 1)}%</title></circle>`));
    }
    svg.setAttribute("viewBox", `0 0 ${k.W} ${k.H}`);
    svg.setAttribute("height", k.H);
    svg.innerHTML = s;
    const xong = Math.min(...["long", "mo-dun"].flatMap((tr) => quet[tr].map((q) => q.xong)));
    $("ct-g2").textContent = (tt.tt === "ho-sinh" ? "Hỗ sinh" : "Săn mồi") + ` · trung bình ${xong < quet.lap ? `${xong}/${quet.lap}` : quet.lap} mạng mỗi điểm` + (xong < quet.lap ? " · đang tính…" : "");
    chu_giai($("ct-cg"), [["Lồng", MAU.long], ["Mô-đun", MAU["mo-dun"]]]);
    const el = $("tip-ct2"), the = svg.parentElement;
    svg.onpointermove = (e) => {
      const r = svg.getBoundingClientRect();
      const t = ((e.clientX - r.left) / r.width * k.W - k.m.l) / k.w;
      const a = Math.round(Math.max(0, Math.min(1, t)) * 4);
      const gt = (tr) => (quet[tr][a].xong ? so((100 * quet[tr][a].tong) / quet[tr][a].xong, 1) + "%" : "…");
      const rr = the.getBoundingClientRect();
      tip(el, the, e.clientX - rr.left, e.clientY - rr.top, `t = <b>${so(CAC_T[a], 2)}</b><br>Lồng: <b>${gt("long")}</b><br>Mô-đun: <b>${gt("mo-dun")}</b>`);
    };
    svg.onpointerleave = () => (el.style.display = "none");
  }

  let da_mo = false;
  window.addEventListener("tab", (e) => {
    if (e.detail !== 1) return;
    if (!da_mo) { da_mo = true; hien_dk(); mau_mang(); chay_quet(); }
    else { ve_mang(); ve_quet(); }
  });
  new ResizeObserver(() => { ve_mang(); ve_quet(); }).observe($("bd-ct2"));
}
