// Thẻ "Mồi – kẻ săn": bản ngẫu nhiên (Gillespie) của Lotka–Volterra.
// Mô phỏng là gillespie_san_moi.gleam và quan_the.gleam đã biên dịch;
// tệp này lo giao diện, chạy từng phần và vẽ biểu đồ.
import * as gsm from "./js/sinh_quyen/sinh_quyen/gillespie_san_moi.mjs";
import * as qt from "./js/sinh_quyen/sinh_quyen/quan_the.mjs";
import * as g from "./js/sinh_quyen/sinh_quyen/gillespie.mjs";
import * as ns from "./js/sinh_quyen/sinh_quyen/ngau_so.mjs";
import * as dl from "./js/sinh_quyen/sinh_quyen/du_lieu.mjs";
import { Some, None } from "./js/gleam_stdlib/gleam/option.mjs";
import { Ok, toList } from "./js/sinh_quyen/gleam.mjs";
import { so, pt, esc, tran_dep, khung, duong, chu_giai, tip } from "./ve.js";

{
  const $ = (id) => document.getElementById(id);

  // ── Thẻ (tab) ────────────────────────────────────────────────────
  const tabs = [
    [$("tab-1"), $("trang-1"), $("dau-1")],
    [$("tab-2"), $("trang-2"), $("dau-2")],
  ];
  let da_mo = false;
  const chon_tab = (i, ghi = true) => {
    tabs.forEach(([b, p, d], j) => {
      b.setAttribute("aria-selected", String(i === j));
      b.tabIndex = i === j ? 0 : -1;
      p.hidden = i !== j;
      d.hidden = i !== j;
    });
    if (ghi) history.replaceState(null, "", i === 1 ? "#moi-san" : location.pathname + location.search);
    if (i === 1 && !da_mo) { da_mo = true; khoi_dong(); }
    else if (i === 1) ve_tat_ca();
  };
  tabs.forEach(([b], i) => {
    b.addEventListener("click", () => chon_tab(i));
    b.addEventListener("keydown", (e) => {
      if (e.key === "ArrowRight" || e.key === "ArrowLeft") {
        const j = (i + 1) % 2;
        chon_tab(j);
        tabs[j][0].focus();
      }
    });
  });

  // ── Kịch bản: giống kich_ban() trong lenh_quan_the.gleam ─────────
  const KB = [
    { moi: "chuot-dong", san: "ran-rao", alpha: 1.0, beta: 0.1, delta: 0.02, gamma: 0.5, x0: 40, y0: 8, nam: 40 },
    { moi: "huou-sao", san: "ho", alpha: 0.4, beta: 0.05, delta: 0.004, gamma: 0.2, x0: 80, y0: 5, nam: 100 },
    { moi: "chau-chau", san: "ech-dong", alpha: 2.0, beta: 0.05, delta: 0.01, gamma: 1.0, x0: 150, y0: 30, nam: 20 },
    { moi: "ca-chep", san: "co-trang", alpha: 0.8, beta: 0.04, delta: 0.01, gamma: 0.4, x0: 60, y0: 15, nam: 50 },
  ];
  const loai = dl.tat_ca().toArray();
  const ten = (ma) => loai.find((l) => l.ma === ma)?.ten ?? ma;
  const OM = [0.25, 0.5, 1, 2, 3, 5, 8, 10];
  const LUOI_OM = [0.5, 1, 2, 5]; // như lệnh CLI
  const LAN = 200, LAN_QUET = 50;
  const LUU = "sinh-quyen:moi-san:v1";
  const k_tu = (v) => Math.round(20 * 100 ** (v / 100)); // 20..2000
  const k_sang = (k) => Math.round((Math.log(k / 20) / Math.log(100)) * 100);

  const mac_dinh = (i) => ({ cap: i, om: 1, coK: false, k: 100, h: 0, alpha: KB[i].alpha, beta: KB[i].beta, delta: KB[i].delta, gamma: KB[i].gamma, hat: 1 });
  let tt = mac_dinh(0);
  const lich_su = [];

  {
    const sel = $("m-cap");
    KB.forEach((k, i) => {
      const o = document.createElement("option");
      o.value = i;
      o.textContent = `${ten(k.moi)} ← ${ten(k.san)}`;
      sel.append(o);
    });
  }
  const kb = () => KB[tt.cap];
  const han = () => kb().nam * 10;
  const dem = (v, om = tt.om) => Math.max(1, Math.round(v * om));
  const tham_so = (s = tt, k = s.coK ? new Some(s.k) : new None()) =>
    new qt.ThamSo(s.alpha, s.beta, s.delta, s.gamma, k, 0, s.h, 0, 0, false);
  const lam_tron = (x) => +x.toFixed(4);

  const DK = [
    ["h", (v) => (v ? so(v, 2) : "0 (loại I)")],
    ["alpha", (v) => so(v, 2)],
    ["beta", (v) => so(v, 3)],
    ["delta", (v) => so(v, 3)],
    ["gamma", (v) => so(v, 2)],
  ];
  function hien_dk() {
    $("m-cap").value = tt.cap;
    $("m-om").value = Math.max(0, OM.indexOf(tt.om));
    $("m-om-ra").textContent = so(tt.om, 2);
    $("m-n0").textContent = `Bắt đầu ${so(dem(kb().x0))} ${ten(kb().moi).toLowerCase()}, ${so(dem(kb().y0))} ${ten(kb().san).toLowerCase()}`;
    $("m-co-k").checked = tt.coK;
    $("m-k").disabled = !tt.coK;
    $("m-k").value = k_sang(tt.k);
    $("m-k-ra").textContent = tt.coK ? so(tt.k) : "không có";
    for (const [id, f] of DK) {
      $("m-" + id).value = tt[id];
      $("m-" + id + "-ra").textContent = f(tt[id]);
    }
    $("m-hat").value = tt.hat;
    $("m-hoan-tac").disabled = !lich_su.length;
    $("m-lenh").textContent = lenh();
  }
  function lenh() {
    const k = kb();
    const p = [`gleam run -- quan-the ${k.moi} ${k.san} ngau-nhien`];
    for (const id of ["alpha", "beta", "delta", "gamma"]) if (lam_tron(tt[id]) !== k[id]) p.push(`${id}=${lam_tron(tt[id])}`);
    if (tt.coK) p.push(`k=${tt.k}`);
    if (tt.h) p.push(`h=${lam_tron(tt.h)}`);
    if (tt.om !== 1) p.push(`quy-mo=${tt.om}`);
    if (tt.hat !== 1) p.push(`hat=${tt.hat}`);
    return p.join(" ");
  }
  const luu = () => { try { localStorage.setItem(LUU, JSON.stringify(tt)); } catch {} };
  const doi = (moi) => {
    lich_su.push({ ...tt });
    if (lich_su.length > 50) lich_su.shift();
    tt = { ...tt, ...moi };
    hien_dk(); luu(); hen_chay();
  };

  const doc = (id) => (id === "m-om" ? OM[+$(id).value] : id === "m-k" ? k_tu(+$(id).value) : +$(id).value);
  for (const id of ["om", "k", ...DK.map((x) => x[0])]) {
    const el = $("m-" + id);
    el.addEventListener("input", () => {
      const v = doc("m-" + id);
      $("m-" + id + "-ra").textContent = id === "om" ? so(v, 2) : id === "k" ? so(v) : DK.find((x) => x[0] === id)[1](v);
    });
    el.addEventListener("change", () => doi({ [id]: doc("m-" + id) }));
  }
  $("m-cap").addEventListener("change", (e) => doi({ ...mac_dinh(+e.target.value), om: tt.om, hat: tt.hat }));
  $("m-co-k").addEventListener("change", (e) => doi({ coK: e.target.checked }));
  $("m-hat").addEventListener("change", (e) => doi({ hat: Math.max(0, Math.min(999999999, Math.round(+e.target.value || 0))) }));
  $("m-hat-moi").addEventListener("click", () => doi({ hat: Math.floor(Math.random() * 1e6) }));
  $("m-hoan-tac").addEventListener("click", () => {
    if (!lich_su.length) return;
    tt = lich_su.pop();
    hien_dk(); luu(); hen_chay();
  });
  $("m-dat-lai").addEventListener("click", () => doi({ ...mac_dinh(tt.cap) }));
  $("m-sao-chep").addEventListener("click", async () => {
    try { await navigator.clipboard.writeText(lenh()); $("m-sao-chep").textContent = "Đã chép"; }
    catch { $("m-sao-chep").textContent = "Không chép được"; }
    setTimeout(() => ($("m-sao-chep").textContent = "Sao chép"), 1500);
  });

  // ── Kết quả ──────────────────────────────────────────────────────
  let kq = null;
  const ket_cuc = (kc) =>
    kc instanceof gsm.MoiMatTruoc ? ["moi", kc.nam]
    : kc instanceof gsm.SanMatTruoc ? ["san", kc.nam]
    : kc instanceof gsm.MoiBungNo ? ["no", kc.nam]
    : ["con", null];
  const trung_vi = (a) => (a.length ? [...a].sort((x, y) => x - y)[a.length >> 1] : null);
  const MAU = { moi: "var(--s0)", san: "var(--s1)", khac: "var(--s2)" };

  function bien_the() {
    // Như lệnh CLI: có K thì so với cổ điển; không có K thì thêm K = 4x*.
    if (tt.coK) return { p: tham_so(tt, new None()), ten: "không có sức chứa (cổ điển)" };
    const cb = qt.can_bang(tham_so());
    if (!(cb instanceof Ok)) return null;
    const k = 4 * cb[0][0];
    return { p: tham_so(tt, new Some(k)), ten: `có sức chứa K = 4x* = ${so(k)}` };
  }
  const ten_hien = () => (tt.coK ? `có sức chứa K = ${so(tt.k)}` : "không có sức chứa (cổ điển)");

  function ve1() {
    const svg = $("mbd1");
    const d = kq.qd;
    const lon = Math.max(1, ...d.map((x) => Math.max(x[1], x[2])));
    const cfg = { cao: Math.max(240, Math.min(360, svg.clientWidth * 0.45)), x: { tu: 0, den: tran_dep(kq.het) }, y: { tu: 0, den: tran_dep(lon * 1.05) }, nhanX: "năm", nhanY: "số cá thể" };
    const k = khung(svg, cfg);
    let s = k.s;
    s += duong(k, d.map((x) => [x[0], x[1]]), "duong", MAU.moi);
    s += duong(k, d.map((x) => [x[0], x[2]]), "duong", MAU.san);
    s += `<g id="mch1"></g><rect id="mhit1" x="${k.m.l}" y="${k.m.t}" width="${k.w}" height="${k.h}" fill="transparent"/>`;
    svg.setAttribute("viewBox", `0 0 ${k.W} ${k.H}`);
    svg.setAttribute("height", k.H);
    svg.innerHTML = s;
    const km = kb();
    $("mg1").textContent = `Mô phỏng ngẫu nhiên Gillespie · Ω = ${so(tt.om, 2)} · hạt ${tt.hat} · ${kq.ket_chu}`;
    chu_giai($("mcg1"), [[ten(km.moi) + " (con mồi)", MAU.moi], [ten(km.san) + " (kẻ săn)", MAU.san]]);
    const el = $("mtip1"), the = svg.parentElement, ch = $("mch1");
    const di = (e) => {
      const r = svg.getBoundingClientRect();
      const t = Math.max(0, Math.min(cfg.x.den, ((e.clientX - r.left - k.m.l) / k.w) * cfg.x.den));
      let p = d[0];
      for (const x of d) { if (x[0] > t) break; p = x; }
      ch.innerHTML = `<line x1="${k.px(t)}" x2="${k.px(t)}" y1="${k.m.t}" y2="${k.m.t + k.h}" stroke="var(--truc)"/>` +
        `<circle cx="${k.px(t)}" cy="${k.py(p[1])}" r="4.5" fill="${MAU.moi}" stroke="var(--nen-bieu-do)" stroke-width="2"/>` +
        `<circle cx="${k.px(t)}" cy="${k.py(p[2])}" r="4.5" fill="${MAU.san}" stroke="var(--nen-bieu-do)" stroke-width="2"/>`;
      const rr = the.getBoundingClientRect();
      tip(el, the, e.clientX - rr.left, e.clientY - rr.top, `Năm <b>${so(t, 1)}</b><br>${esc(ten(km.moi))}: <b>${so(p[1])}</b><br>${esc(ten(km.san))}: <b>${so(p[2])}</b>`);
    };
    $("mhit1").addEventListener("pointermove", di);
    $("mhit1").addEventListener("pointerdown", di);
    $("mhit1").addEventListener("pointerleave", () => { el.style.display = "none"; ch.innerHTML = ""; });
  }

  function ve2() {
    const svg = $("mbd2");
    const nn = kq.qd.map((x) => [x[1], x[2]]);
    const td = kq.td;
    const lon_x = Math.max(1, ...nn.map((p) => p[0]), ...td.map((p) => p[0]));
    const lon_y = Math.max(1, ...nn.map((p) => p[1]), ...td.map((p) => p[1]));
    const cfg = { cao: 300, x: { tu: 0, den: tran_dep(lon_x * 1.05) }, y: { tu: 0, den: tran_dep(lon_y * 1.05) }, nhanX: ten(kb().moi) + " (con mồi)", nhanY: ten(kb().san) + " (kẻ săn)" };
    const k = khung(svg, cfg);
    let s = k.s + duong(k, nn, "duong", MAU.moi) + duong(k, td, "dut", "var(--xam)");
    const [x0, y0] = nn[0], [x1, y1] = nn[nn.length - 1];
    s += `<circle cx="${k.px(x0)}" cy="${k.py(y0)}" r="4.5" fill="${MAU.moi}" stroke="var(--nen-bieu-do)" stroke-width="2"><title>Bắt đầu: ${so(x0)} con mồi, ${so(y0)} kẻ săn</title></circle>`;
    s += `<circle cx="${k.px(x1)}" cy="${k.py(y1)}" r="4.5" fill="${MAU.san}" stroke="var(--nen-bieu-do)" stroke-width="2"><title>Kết thúc: ${so(x1)} con mồi, ${so(y1)} kẻ săn</title></circle>`;
    svg.setAttribute("viewBox", `0 0 ${k.W} ${k.H}`);
    svg.setAttribute("height", k.H);
    svg.innerHTML = s;
    chu_giai($("mcg2"), [["Ngẫu nhiên (Gillespie)", MAU.moi], ["Tất định (Lotka–Volterra)", "var(--xam)", true], ["Điểm kết thúc", MAU.san]]);
  }

  function ve3() {
    const svg = $("mbd3");
    const tg = [...kq.moi, ...kq.san];
    const lon = tran_dep(Math.max(1, ...tg));
    const n = 10, buoc = lon / n;
    const dem_k = Array(n).fill(0);
    for (const t of tg) dem_k[Math.min(n - 1, Math.floor(t / buoc))]++;
    kq.dem = { dem_k, buoc };
    const cfg = { cao: 300, x: { tu: 0, den: lon }, y: { tu: 0, den: tran_dep(Math.max(5, ...dem_k)) }, nhanX: "năm mất loài đầu tiên", nhanY: "số lần" };
    const k = khung(svg, cfg);
    let s = k.s;
    const rw = k.w / n;
    dem_k.forEach((c, i) => {
      const x = k.m.l + i * rw + 1, w = rw - 2, y = k.py(c), day = k.m.t + k.h;
      const r = Math.min(4, w / 2, day - y);
      if (c) s += `<path d="M${x},${day}V${y + r}Q${x},${y} ${x + r},${y}H${x + w - r}Q${x + w},${y} ${x + w},${y + r}V${day}Z" fill="var(--s1)"/>`;
      s += `<rect class="mo3" data-i="${i}" x="${x - 1}" y="${k.m.t}" width="${rw}" height="${k.h}" fill="transparent"/>`;
    });
    svg.setAttribute("viewBox", `0 0 ${k.W} ${k.H}`);
    svg.setAttribute("height", k.H);
    svg.innerHTML = s;
    $("mg3").textContent = kq.xong < LAN ? `Đang chạy ${so(kq.xong)}/${so(LAN)} lần…` : `${so(tg.length)} trong ${so(LAN)} lần mất một loài trước năm ${so(han())}`;
    const el = $("mtip3"), the = svg.parentElement;
    svg.querySelectorAll(".mo3").forEach((o) => {
      const hien = (e) => {
        const i = +o.dataset.i, rr = the.getBoundingClientRect();
        tip(el, the, e.clientX - rr.left, e.clientY - rr.top, `Năm ${so(i * buoc)}–${so((i + 1) * buoc)}<br><b>${so(dem_k[i])}</b> lần`);
      };
      o.addEventListener("pointermove", hien);
      o.addEventListener("pointerdown", hien);
      o.addEventListener("pointerleave", () => (el.style.display = "none"));
    });
  }

  function ve4() {
    const svg = $("mbd4");
    const H = han();
    const loat = [["hien", ten_hien(), MAU.moi], ...(kq.khac ? [["khac", kq.khac.ten, MAU.khac]] : [])];
    const diem = (ten) => kq.quet[ten].map((d, i) => (d && !d.no ? [LUOI_OM[i], d.tv ?? H] : null)).filter(Boolean);
    const tat_ca = loat.flatMap(([t]) => diem(t).map((p) => p[1]));
    const nho = Math.max(1, Math.min(H, ...tat_ca));
    const cfg = { cao: 280, x: { tu: 0.5, den: 5, log: true }, y: { tu: 10 ** Math.floor(Math.log10(nho)), den: 10 ** Math.ceil(Math.log10(H * 1.001)), log: true }, nhanX: "quy mô Ω (thang log)", nhanY: "năm (thang log)" };
    const k = khung(svg, cfg);
    let s = k.s + `<line class="dut" x1="${k.m.l}" x2="${k.m.l + k.w}" y1="${k.py(H)}" y2="${k.py(H)}"/><text x="${k.m.l + 6}" y="${k.py(H) - 6}">hết ${so(H)} năm mô phỏng</text>`;
    for (const [t, , mau] of loat) {
      const ds = diem(t);
      s += duong(k, ds, "duong", mau);
      for (const [x, y] of ds) s += `<circle cx="${k.px(x)}" cy="${k.py(y)}" r="4.5" fill="${mau}" stroke="var(--nen-bieu-do)" stroke-width="2"/>`;
    }
    s += `<rect id="mhit4" x="${k.m.l}" y="${k.m.t}" width="${k.w}" height="${k.h}" fill="transparent"/>`;
    svg.setAttribute("viewBox", `0 0 ${k.W} ${k.H}`);
    svg.setAttribute("height", k.H);
    svg.innerHTML = s;
    const xong = kq.quet.hien.filter(Boolean).length;
    $("mg4").textContent = xong < LUOI_OM.length ? `Đang tính ${xong}/${LUOI_OM.length} mức Ω…` : `Trung vị năm mất loài đầu tiên · mô phỏng ngẫu nhiên, ${LAN_QUET} lần mỗi điểm · Ω nhân cả số cá thể ban đầu`;
    chu_giai($("mcg4"), loat.map(([, t, m]) => [t, m]));
    const o = (d) => (!d ? "đang tính" : d.no ? "con mồi bùng nổ" : d.tv === null ? `> ${so(H)} năm` : `năm ${so(d.tv)}`);
    const el = $("mtip4"), the = svg.parentElement;
    const di = (e) => {
      const r = svg.getBoundingClientRect(), x = e.clientX - r.left;
      let i = 0, gan = 1e9;
      LUOI_OM.forEach((om, j) => { const dd = Math.abs(k.px(om) - x); if (dd < gan) { gan = dd; i = j; } });
      const rr = the.getBoundingClientRect();
      tip(el, the, e.clientX - rr.left, e.clientY - rr.top, `Ω = <b>${so(LUOI_OM[i], 2)}</b> · ${so(dem(kb().x0, LUOI_OM[i]))} mồi, ${so(dem(kb().y0, LUOI_OM[i]))} kẻ săn<br>${loat.map(([t, ten_l]) => `${esc(ten_l)}: <b>${o(kq.quet[t][i])}</b>`).join("<br>")}`);
    };
    $("mhit4").addEventListener("pointermove", di);
    $("mhit4").addEventListener("pointerdown", di);
    $("mhit4").addEventListener("pointerleave", () => (el.style.display = "none"));
  }

  function hien_so() {
    const n = kq.xong, mat = kq.moi.length + kq.san.length;
    $("m-nhan-ty-le").textContent = `mất ít nhất một loài trong ${so(han())} năm`;
    if (n) {
      const [a, b] = g.wilson(new g.ThongKe(n, mat, toList([])));
      $("m-ty-le").textContent = pt(mat / n);
      $("m-ci").textContent = `khoảng tin cậy 95%: ${pt(a)} – ${pt(b)} · ${so(n)}/${so(LAN)} lần` + (kq.no ? ` · ${so(kq.no)} lần mồi bùng nổ` : "");
    }
    const tv = trung_vi([...kq.moi, ...kq.san]);
    $("m-trung-vi").textContent = tv === null ? (n ? "—" : "…") : "năm " + so(tv);
    $("m-som").textContent = tv === null ? " " : "sớm nhất năm " + so(Math.min(...kq.moi, ...kq.san));
    $("m-ai").textContent = mat ? pt(kq.moi.length / mat) : "—";
    $("m-ai-ghi").textContent = mat ? `${so(kq.moi.length)} lần mồi mất trước, ${so(kq.san.length)} lần kẻ săn mất trước` : " ";
    if (!tt.coK && !tt.h) {
      $("m-chu-ky-nhan").textContent = "chu kỳ tất định";
      $("m-chu-ky").textContent = so(qt.chu_ky_ly_thuyet(tham_so()), 1) + " năm";
      $("m-chu-ky-ghi").textContent = "2π/√(αγ): trên giấy, dao động mãi";
    } else {
      $("m-chu-ky-nhan").textContent = "mô hình tất định";
      $("m-chu-ky").textContent = tt.coK ? "xoắn về" : "dao động";
      $("m-chu-ky-ghi").textContent = tt.coK ? "có sức chứa: cân bằng hút (nếu h nhỏ)" : "Holling II không có K";
    }
    const H = han();
    const o = (d) => (!d ? "…" : d.no ? "bùng nổ" : d.tv === null ? `> ${so(H)}` : so(d.tv));
    $("m-bang").innerHTML = `<table><thead><tr><th>Ω</th><th>N₀ (mồi, kẻ săn)</th><th>Trung vị năm mất loài: ${esc(ten_hien())}</th>${kq.khac ? `<th>${esc(kq.khac.ten)}</th>` : ""}</tr></thead><tbody>` +
      LUOI_OM.map((om, i) => `<tr><td>${so(om, 2)}</td><td>(${so(dem(kb().x0, om))}, ${so(dem(kb().y0, om))})</td><td>${o(kq.quet.hien[i])}</td>${kq.khac ? `<td>${o(kq.quet.khac[i])}</td>` : ""}</tr>`).join("") + "</tbody></table>";
  }

  function ve_tat_ca() {
    if (!kq || $("trang-2").hidden) return;
    ve1(); ve2(); ve3(); ve4(); hien_so();
  }

  // ── Chạy theo từng phần ──────────────────────────────────────────
  let phien = 0, hen = null;
  const hen_chay = () => { clearTimeout(hen); hen = setTimeout(chay, 60); };
  const nghi = () => new Promise((r) => setTimeout(r, 0));

  async function chay() {
    const id = ++phien;
    const p = tham_so(), km = kb(), H = han();
    const x0 = dem(km.x0), y0 = dem(km.y0);
    const h = ns.tao(tt.hat);
    // 1. Một quỹ đạo trọn đời (cùng hạt với lệnh CLI).
    const hq = ns.tach(h, 1000);
    const [loai_kc, t_kc] = ket_cuc(gsm.ket_cuc(p, tt.om, x0, y0, H, hq));
    const het = loai_kc === "con" ? H : Math.max(t_kc, 1);
    const q = gsm.quy_dao(p, tt.om, x0, y0, het, het / 300, hq);
    const ket_chu = {
      moi: `${ten(km.moi)} mất ở năm ${so(t_kc, 1)}, ${ten(km.san)} sẽ chết đói theo`,
      san: `${ten(km.san)} mất ở năm ${so(t_kc, 1)}, ${ten(km.moi)} ${tt.coK ? "tăng tới sức chứa" : "tăng không giới hạn"}`,
      no: `${ten(km.moi)} bùng nổ ở năm ${so(t_kc, 1)}: kẻ săn đã no, không kìm được mồi`,
      con: `cả hai loài còn sau ${so(H)} năm`,
    }[loai_kc];
    const td = qt.mo_phong(p, km.x0, km.y0, km.nam, 0.01, 600).diem.toArray().map((d) => [d.x * tt.om, d.y * tt.om]);
    const khac = bien_the();
    kq = { qd: q.diem.toArray(), het, ket_chu, td, moi: [], san: [], no: 0, xong: 0, khac, quet: { hien: LUOI_OM.map(() => null), khac: LUOI_OM.map(() => null) } };
    ve_tat_ca();
    // 2. 200 lần.
    const h1 = ns.tach(h, 1);
    let moc = performance.now();
    for (let i = 0; i < LAN; i++) {
      const [l, t] = ket_cuc(gsm.ket_cuc(p, tt.om, x0, y0, H, ns.tach(h1, i)));
      if (l === "moi") kq.moi.push(t);
      else if (l === "san") kq.san.push(t);
      else if (l === "no") kq.no++;
      kq.xong = i + 1;
      if (performance.now() - moc > 40) {
        ve3(); hien_so();
        await nghi();
        if (id !== phien) return;
        moc = performance.now();
      }
    }
    ve3(); hien_so();
    // 3. Quét Ω (cùng hạt với lệnh CLI).
    for (let i = 0; i < LUOI_OM.length; i++) {
      const om = LUOI_OM[i];
      for (const [ten_l, pp, j] of [["hien", p, 0], ...(khac ? [["khac", khac.p, 1]] : [])]) {
        const hh = ns.tach(h, 77 + j * 31 + Math.round(om * 8));
        const tg = [];
        let no = 0;
        for (let r = 0; r < LAN_QUET; r++) {
          const [l, t] = ket_cuc(gsm.ket_cuc(pp, om, dem(km.x0, om), dem(km.y0, om), H, ns.tach(hh, r)));
          if (l === "moi" || l === "san") tg.push(t);
          else if (l === "no") no++;
          if (performance.now() - moc > 40) {
            await nghi();
            if (id !== phien) return;
            moc = performance.now();
          }
        }
        kq.quet[ten_l][i] = { tv: tg.length * 2 > LAN_QUET ? trung_vi(tg) : null, no: no * 2 > LAN_QUET };
      }
      ve4(); hien_so();
    }
  }

  new ResizeObserver(() => ve_tat_ca()).observe($("mbd1"));

  function khoi_dong() {
    try { tt = { ...tt, ...JSON.parse(localStorage.getItem(LUU) || "{}") }; } catch {}
    if (!KB[tt.cap]) tt = mac_dinh(0);
    if (!OM.includes(tt.om)) tt.om = 1;
    hien_dk();
    chay();
  }

  if (location.hash === "#moi-san") chon_tab(1, false);
}
