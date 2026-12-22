// Thẻ "Nhiều mảnh": cặp mồi – kẻ săn trên M mảnh xếp thành vòng, nối
// nhau bằng di cư (thí nghiệm Huffaker). Mô phỏng là manh_song.gleam và
// gillespie_san_moi.gleam đã biên dịch; tệp này lo giao diện và vẽ.
import * as ms from "./js/sinh_quyen/sinh_quyen/manh_song.mjs";
import * as gsm from "./js/sinh_quyen/sinh_quyen/gillespie_san_moi.mjs";
import * as qt from "./js/sinh_quyen/sinh_quyen/quan_the.mjs";
import * as ns from "./js/sinh_quyen/sinh_quyen/ngau_so.mjs";
import * as dl from "./js/sinh_quyen/sinh_quyen/du_lieu.mjs";
import { Some } from "./js/gleam_stdlib/gleam/option.mjs";
import { so, pt, esc, khung, duong, chu_giai, tip } from "./ve.js";
import { KB } from "./kich_ban.js";

{
  const $ = (id) => document.getElementById(id);
  const loai = dl.tat_ca().toArray();
  const ten = (ma) => loai.find((l) => l.ma === ma)?.ten ?? ma;
  const DC = [0, 0.003, 0.01, 0.03, 0.1, 0.3, 1, 3];
  const OM = [0.25, 0.5, 1, 2];
  const LUOI_DC = [0.003, 0.01, 0.03, 0.1, 0.3, 1, 3]; // như `quet` của CLI
  const LAN = 20; // như mặc định của lệnh CLI
  const LUU = "sinh-quyen:manh-song:v1";
  const MAC_DINH = { cap: 0, manh: 8, dc: 0.1, om: 0.5, k: 300, h: 0.2, hat: 1 };
  const k_tu = (v) => Math.round(20 * 100 ** (v / 100)); // 20..2000
  const k_sang = (k) => Math.round((Math.log(k / 20) / Math.log(100)) * 100);
  const MAU = { moi: "var(--s0)", san: "var(--s1)" };

  let tt = { ...MAC_DINH };
  const lich_su = [];
  {
    const sel = $("n-cap");
    KB.forEach((k, i) => {
      const o = document.createElement("option");
      o.value = i;
      o.textContent = `${ten(k.moi)} ← ${ten(k.san)}`;
      sel.append(o);
    });
  }
  const kb = () => KB[tt.cap];
  const han = () => kb().nam * 2.5;
  const dem = (v, om) => Math.max(1, Math.round(v * om));
  const tham_so = () => {
    const k = kb();
    return new qt.ThamSo(k.alpha, k.beta, k.delta, k.gamma, new Some(tt.k), 0, tt.h, 0, 0, false);
  };
  const cau_hinh = (dc) => new ms.CauHinh(tham_so(), tt.om, tt.manh, dc, dc);
  const chu_dc = (v) => (v ? so(v, 3) : "0 (tách biệt)");

  function lenh() {
    const k = kb();
    const p = [`gleam run -- quan-the ${k.moi} ${k.san} manh-song`];
    if (tt.manh !== 8) p.push(`manh=${tt.manh}`);
    if (tt.dc !== 0.1) p.push(`di-cu=${tt.dc}`);
    if (tt.om !== 0.5) p.push(`quy-mo=${tt.om}`);
    // CLI chỉ dùng K = 300, h = 0.2 khi không đặt cả hai.
    if (tt.k !== 300 || tt.h !== 0.2) p.push(`k=${tt.k}`, `h=${+tt.h.toFixed(2)}`);
    if (tt.hat !== 1) p.push(`hat=${tt.hat}`);
    return p.join(" ");
  }
  function hien_dk() {
    $("n-cap").value = tt.cap;
    $("n-manh").value = tt.manh;
    $("n-manh-ra").textContent = tt.manh;
    $("n-dc").value = Math.max(0, DC.indexOf(tt.dc));
    $("n-dc-ra").textContent = chu_dc(tt.dc);
    $("n-om").value = Math.max(0, OM.indexOf(tt.om));
    $("n-om-ra").textContent = so(tt.om, 2);
    $("n-k").value = k_sang(tt.k);
    $("n-k-ra").textContent = so(tt.k);
    $("n-h").value = tt.h;
    $("n-h-ra").textContent = tt.h ? so(tt.h, 2) : "0 (loại I)";
    $("n-hat").value = tt.hat;
    const k = kb();
    $("n-n0").textContent = `Mỗi mảnh bắt đầu quanh ${so(dem(k.x0, tt.om))} ${ten(k.moi).toLowerCase()}, ${so(dem(k.y0, tt.om))} ${ten(k.san).toLowerCase()}, lệch pha nhau. Tổng: ${so(dem(k.x0, tt.om * tt.manh))} và ${so(dem(k.y0, tt.om * tt.manh))}.`;
    $("n-noi-nhan").textContent = `${tt.manh} mảnh nối nhau còn đủ hai loài`;
    $("n-hoan-tac").disabled = !lich_su.length;
    $("n-lenh").textContent = lenh();
  }
  const luu = () => { try { localStorage.setItem(LUU, JSON.stringify(tt)); } catch {} };
  const doi = (moi) => {
    lich_su.push({ ...tt });
    if (lich_su.length > 50) lich_su.shift();
    tt = { ...tt, ...moi };
    hien_dk(); luu(); hen_chay();
  };
  const doc = {
    manh: () => +$("n-manh").value,
    dc: () => DC[+$("n-dc").value],
    om: () => OM[+$("n-om").value],
    k: () => k_tu(+$("n-k").value),
    h: () => +$("n-h").value,
  };
  const ra = { manh: (v) => v, dc: chu_dc, om: (v) => so(v, 2), k: (v) => so(v), h: (v) => (v ? so(v, 2) : "0 (loại I)") };
  for (const id of Object.keys(doc)) {
    $("n-" + id).addEventListener("input", () => ($("n-" + id + "-ra").textContent = ra[id](doc[id]())));
    $("n-" + id).addEventListener("change", () => doi({ [id]: doc[id]() }));
  }
  $("n-cap").addEventListener("change", (e) => doi({ cap: +e.target.value }));
  $("n-hat").addEventListener("change", (e) => doi({ hat: Math.max(0, Math.min(999999999, Math.round(+e.target.value || 0))) }));
  $("n-hat-moi").addEventListener("click", () => doi({ hat: Math.floor(Math.random() * 1e6) }));
  $("n-hoan-tac").addEventListener("click", () => {
    if (!lich_su.length) return;
    tt = lich_su.pop();
    hien_dk(); luu(); hen_chay();
  });
  $("n-dat-lai").addEventListener("click", () => doi({ ...MAC_DINH }));
  $("n-sao-chep").addEventListener("click", async () => {
    try { await navigator.clipboard.writeText(lenh()); $("n-sao-chep").textContent = "Đã chép"; }
    catch { $("n-sao-chep").textContent = "Không chép được"; }
    setTimeout(() => ($("n-sao-chep").textContent = "Sao chép"), 1500);
  });

  // ── Kết quả ──────────────────────────────────────────────────────
  let kq = null;
  const loai_kc = (kc) =>
    kc instanceof gsm.MoiMatTruoc ? ["moi", kc.nam]
    : kc instanceof gsm.SanMatTruoc ? ["san", kc.nam]
    : kc instanceof gsm.MoiBungNo ? ["no", kc.nam]
    : ["con", null];
  const trung_vi = (a) => (a.length ? [...a].sort((x, y) => x - y)[a.length >> 1] : null);
  const tong = (s) => s.reduce((a, m) => [a[0] + m[0], a[1] + m[1]], [0, 0]);
  const tai = (t) => {
    let s = kq.qd[0][1];
    for (const [x, st] of kq.qd) { if (x > t) break; s = st; }
    return s;
  };

  function ve1() {
    const svg = $("nbd1");
    const tg = kq.qd.map(([t, s]) => [t, ...tong(s)]);
    const lon = Math.max(10, ...tg.map((d) => Math.max(d[1], d[2])));
    const cfg = { cao: Math.max(220, Math.min(320, svg.clientWidth * 0.38)), x: { tu: 0, den: kq.het }, y: { tu: 1, den: 10 ** Math.ceil(Math.log10(lon * 1.05)), log: true }, nhanX: "năm", nhanY: "số cá thể (log)" };
    const k = khung(svg, cfg);
    let s = k.s;
    s += duong(k, tg.map((d) => [d[0], Math.max(d[1], 1)]), "duong", MAU.moi);
    s += duong(k, tg.map((d) => [d[0], Math.max(d[2], 1)]), "duong", MAU.san);
    s += `<g id="nch1"></g><rect id="nhit1" x="${k.m.l}" y="${k.m.t}" width="${k.w}" height="${k.h}" fill="transparent"/>`;
    svg.setAttribute("viewBox", `0 0 ${k.W} ${k.H}`);
    svg.setAttribute("height", k.H);
    svg.innerHTML = s;
    const km = kb();
    $("ng1").textContent = `Mô phỏng ngẫu nhiên Gillespie · ${tt.manh} mảnh · di cư ${chu_dc(tt.dc)} · hạt ${tt.hat} · ${kq.ket_chu} · trục đứng thang log`;
    chu_giai($("ncg1"), [[ten(km.moi) + " (con mồi)", MAU.moi], [ten(km.san) + " (kẻ săn)", MAU.san]]);
    const el = $("ntip1"), the = svg.parentElement, ch = $("nch1");
    const di = (e) => {
      const r = svg.getBoundingClientRect();
      const t = Math.max(0, Math.min(kq.het, ((e.clientX - r.left - k.m.l) / k.w) * kq.het));
      const st = tai(t), [x, y] = tong(st);
      const con_moi = st.filter((m) => m[0] > 0).length;
      ch.innerHTML = `<line x1="${k.px(t)}" x2="${k.px(t)}" y1="${k.m.t}" y2="${k.m.t + k.h}" stroke="var(--truc)"/>` +
        `<circle cx="${k.px(t)}" cy="${k.py(Math.max(x, 1))}" r="4.5" fill="${MAU.moi}" stroke="var(--nen-bieu-do)" stroke-width="2"/>` +
        `<circle cx="${k.px(t)}" cy="${k.py(Math.max(y, 1))}" r="4.5" fill="${MAU.san}" stroke="var(--nen-bieu-do)" stroke-width="2"/>`;
      const rr = the.getBoundingClientRect();
      tip(el, the, e.clientX - rr.left, e.clientY - rr.top, `Năm <b>${so(t, 1)}</b><br>${esc(ten(km.moi))}: <b>${so(x)}</b> · ${esc(ten(km.san))}: <b>${so(y)}</b><br>Mảnh còn mồi: <b>${con_moi}/${tt.manh}</b>`);
    };
    $("nhit1").addEventListener("pointermove", di);
    $("nhit1").addEventListener("pointerdown", di);
    $("nhit1").addEventListener("pointerleave", () => { el.style.display = "none"; ch.innerHTML = ""; });
  }

  function ve2() {
    const svg = $("nbd2");
    const W = svg.clientWidth || 600, M = tt.manh;
    const m = { l: 64, r: 14, t: 8, b: 40 };
    const hang = Math.max(12, Math.min(26, 260 / M));
    const H = m.t + hang * M + m.b, w = W - m.l - m.r;
    const cot = Math.max(40, Math.min(160, Math.floor(w / 5)));
    const tran = (tt.k * tt.om) / 2;
    const cw = w / cot;
    let s = "";
    const luoi_o = [];
    for (let j = 0; j < cot; j++) luoi_o.push(tai((kq.het * (j + 0.5)) / cot));
    for (let i = 0; i < M; i++) {
      const y = m.t + i * hang;
      for (let j = 0; j < cot; j++) {
        const v = luoi_o[j][i][0];
        if (v > 0) s += `<rect x="${(m.l + j * cw).toFixed(1)}" y="${y.toFixed(1)}" width="${(cw + 0.4).toFixed(1)}" height="${(hang - 1).toFixed(1)}" fill="${MAU.moi}" fill-opacity="${(0.08 + 0.92 * Math.min(1, v / tran)).toFixed(2)}"/>`;
      }
      s += `<text x="${m.l - 8}" y="${y + hang / 2 + 4}" text-anchor="end">mảnh ${i + 1}</text>`;
    }
    const day = m.t + hang * M;
    s += `<line class="truc" x1="${m.l}" x2="${m.l + w}" y1="${day}" y2="${day}"/>`;
    const buoc = kq.het > 150 ? 50 : kq.het > 60 ? 20 : 10;
    for (let v = 0; v <= kq.het + 1e-9; v += buoc) {
      const x = m.l + (v / kq.het) * w;
      s += `<line class="truc" x1="${x}" x2="${x}" y1="${day}" y2="${day + 4}"/><text x="${x}" y="${day + 18}" text-anchor="middle">${so(v)}</text>`;
    }
    s += `<text x="${m.l + w / 2}" y="${H - 4}" text-anchor="middle">năm</text>`;
    s += `<g id="nch2"></g><rect id="nhit2" x="${m.l}" y="${m.t}" width="${w}" height="${hang * M}" fill="transparent"/>`;
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = s;
    $("ncg2").innerHTML = `<span>${esc(ten(kb().moi))}: 0</span>` + [0, 0.25, 0.5, 0.75, 1].map((d) => `<span style="display:inline-block;width:22px;height:12px;border-radius:2px;background:${MAU.moi};opacity:${0.08 + 0.92 * d};margin-right:-14px"></span>`).join("") + `<span style="margin-left:14px">${so(tran)} trở lên</span>`;
    const el = $("ntip2"), the = svg.parentElement, ch = $("nch2");
    const di = (e) => {
      const r = svg.getBoundingClientRect();
      const j = Math.max(0, Math.min(cot - 1, Math.floor((e.clientX - r.left - m.l) / cw)));
      const i = Math.max(0, Math.min(M - 1, Math.floor((e.clientY - r.top - m.t) / hang)));
      const t = (kq.het * (j + 0.5)) / cot;
      const [x, y] = luoi_o[j][i];
      ch.innerHTML = `<rect x="${m.l + j * cw}" y="${m.t + i * hang}" width="${cw}" height="${hang - 1}" fill="none" stroke="var(--ink)" stroke-width="1.5"/>`;
      const rr = the.getBoundingClientRect();
      tip(el, the, e.clientX - rr.left, e.clientY - rr.top, `Mảnh <b>${i + 1}</b> · năm <b>${so(t, 1)}</b><br>${esc(ten(kb().moi))}: <b>${so(x)}</b> · ${esc(ten(kb().san))}: <b>${so(y)}</b>${x === 0 ? "<br>Mảnh đã mất hết mồi" : ""}`);
    };
    $("nhit2").addEventListener("pointermove", di);
    $("nhit2").addEventListener("pointerdown", di);
    $("nhit2").addEventListener("pointerleave", () => { el.style.display = "none"; ch.innerHTML = ""; });
  }

  const ten_tk = () => ["Một mảnh nhỏ", "Một mảnh lớn cùng tổng số", `${tt.manh} mảnh tách biệt`, `${tt.manh} mảnh nối nhau`];
  const song = (d) => d.xong - d.tg.length - d.no;

  function ve3() {
    const svg = $("nbd3");
    const W = svg.clientWidth || 400;
    const m = { l: 12, r: 56, t: 6 }, hang = 52, H = m.t + hang * 4 + 8;
    const w = W - m.l - m.r;
    let s = "";
    kq.tk.forEach((d, i) => {
      const y = m.t + i * hang;
      const p = d.xong ? song(d) / d.xong : 0;
      const mau = i === 3 ? "var(--s1)" : "var(--s0)";
      s += `<text x="${m.l}" y="${y + 14}" style="fill:var(--ink)">${esc(ten_tk()[i])}</text>`;
      s += `<rect x="${m.l}" y="${y + 22}" width="${w}" height="18" rx="4" fill="var(--luoi)"/>`;
      if (p > 0) s += `<rect x="${m.l}" y="${y + 22}" width="${Math.max(4, w * p)}" height="18" rx="4" fill="${mau}"/>`;
      s += `<text x="${m.l + w + 8}" y="${y + 36}" style="fill:var(--ink);font-weight:600">${d.xong < LAN ? "…" : `${song(d)}/${LAN}`}</text>`;
      s += `<rect class="o3" data-i="${i}" x="0" y="${y}" width="${W}" height="${hang}" fill="transparent"/>`;
    });
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = s;
    $("ng3").textContent = `Số lần còn đủ hai loài sau ${so(han())} năm, trong ${LAN} lần · cùng hạt giống với lệnh CLI`;
    const el = $("ntip3"), the = svg.parentElement;
    svg.querySelectorAll(".o3").forEach((o) => {
      const hien = (e) => {
        const d = kq.tk[+o.dataset.i], rr = the.getBoundingClientRect();
        const tv = d.tg.length * 2 > d.xong ? trung_vi(d.tg) : null;
        tip(el, the, e.clientX - rr.left, e.clientY - rr.top, `<b>${esc(ten_tk()[+o.dataset.i])}</b><br>${esc(d.mo_ta)}<br>Còn đủ hai loài: <b>${song(d)}/${d.xong}</b> lần<br>Trung vị năm mất loài: <b>${tv === null ? `> ${so(han())}` : so(tv)}</b><br>Mồi mất trước ${d.moi} · kẻ săn mất trước ${d.san}${d.no ? ` · mồi bùng nổ ${d.no}` : ""}`);
      };
      o.addEventListener("pointermove", hien);
      o.addEventListener("pointerdown", hien);
      o.addEventListener("pointerleave", () => (el.style.display = "none"));
    });
  }

  function ve4() {
    const svg = $("nbd4");
    const cfg = { cao: 260, x: { tu: 0.003, den: 3, log: true }, y: { tu: 0, den: 1 }, nhanX: "di cư / cá thể / năm (thang log)", nhanY: "P(cả hai còn)" };
    const k = khung(svg, cfg);
    let s = k.s;
    const lon = kq.tk[1];
    if (lon.xong === LAN) {
      const p = song(lon) / LAN;
      s += `<line class="dut" x1="${k.m.l}" x2="${k.m.l + k.w}" y1="${k.py(p)}" y2="${k.py(p)}"/><text x="${k.m.l + k.w - 4}" y="${p < 0.12 ? k.py(p) - 8 : k.py(p) + 16}" text-anchor="end">một mảnh lớn: ${pt(p)}</text>`;
    }
    if (tt.dc > 0) s += `<line x1="${k.px(tt.dc)}" x2="${k.px(tt.dc)}" y1="${k.m.t}" y2="${k.m.t + k.h}" stroke="var(--nhan)" stroke-width="1.5"/><text x="${k.px(tt.dc) + 6}" y="${k.m.t + 12}" style="fill:var(--ink)">di cư hiện tại</text>`;
    const ds = kq.quet.map((v, i) => (v === null ? null : [LUOI_DC[i], v])).filter(Boolean);
    s += duong(k, ds, "duong", MAU.moi);
    for (const [x, y] of ds) s += `<circle cx="${k.px(x)}" cy="${k.py(y)}" r="4.5" fill="${MAU.moi}" stroke="var(--nen-bieu-do)" stroke-width="2"/>`;
    s += `<rect id="nhit4" x="${k.m.l}" y="${k.m.t}" width="${k.w}" height="${k.h}" fill="transparent"/>`;
    svg.setAttribute("viewBox", `0 0 ${k.W} ${k.H}`);
    svg.setAttribute("height", k.H);
    svg.innerHTML = s;
    const xong = ds.length;
    $("ng4").textContent = !kq.bat_dau_quet ? "Chờ bảng so sánh xong…" : xong < LUOI_DC.length ? `Đang tính ${xong}/${LUOI_DC.length} mức di cư…` : `Mô phỏng ngẫu nhiên, ${LAN} lần mỗi điểm, ${so(han())} năm · như tùy chọn quet của CLI`;
    chu_giai($("ncg4"), [[`${tt.manh} mảnh nối nhau`, MAU.moi], ["Một mảnh lớn cùng tổng số", "var(--xam)", true]]);
    const el = $("ntip4"), the = svg.parentElement;
    const di = (e) => {
      const r = svg.getBoundingClientRect(), x = e.clientX - r.left;
      let i = 0, gan = 1e9;
      LUOI_DC.forEach((v, j) => { const d = Math.abs(k.px(v) - x); if (d < gan) { gan = d; i = j; } });
      const rr = the.getBoundingClientRect();
      tip(el, the, e.clientX - rr.left, e.clientY - rr.top, `Di cư <b>${so(LUOI_DC[i], 3)}</b> / cá thể / năm<br>P(cả hai còn): <b>${kq.quet[i] === null ? "đang tính" : pt(kq.quet[i])}</b>`);
    };
    $("nhit4").addEventListener("pointermove", di);
    $("nhit4").addEventListener("pointerdown", di);
    $("nhit4").addEventListener("pointerleave", () => (el.style.display = "none"));
  }

  function hien_so() {
    const o = (d) => (d.xong < LAN ? "…" : `${song(d)}/${LAN}`);
    const tv = (d) => {
      if (d.xong < LAN) return " ";
      const t = d.tg.length * 2 > d.xong ? trung_vi(d.tg) : null;
      return `trung vị năm mất loài: ${t === null ? `> ${so(han())}` : so(t)}`;
    };
    const [mot, lon, tach, noi] = kq.tk;
    $("n-noi").textContent = o(noi);
    $("n-noi-ghi").textContent = tv(noi);
    $("n-lon").textContent = o(lon);
    $("n-lon-ghi").textContent = tv(lon);
    $("n-tach").textContent = o(tach);
    $("n-mot").textContent = o(mot);
    $("n-mot-ghi").textContent = tv(mot);
    const dong = kq.tk.map((d, i) => {
      const t = d.tg.length * 2 > d.xong ? trung_vi(d.tg) : null;
      return `<tr><td>${esc(ten_tk()[i])}</td><td>${esc(d.mo_ta)}</td><td>${d.xong < LAN ? "…" : `${song(d)}/${LAN}`}</td><td>${d.xong < LAN ? "…" : t === null ? `> ${so(han())}` : so(t)}</td><td>${d.moi} / ${d.san}</td></tr>`;
    }).join("");
    const quet = LUOI_DC.map((v, i) => `<tr><td>${so(v, 3)}</td><td>${kq.quet[i] === null ? "…" : pt(kq.quet[i])}</td></tr>`).join("");
    $("n-bang").innerHTML = `<table><thead><tr><th>Thiết kế</th><th></th><th>Còn đủ hai loài</th><th>Trung vị năm mất loài</th><th>Mồi / săn mất trước</th></tr></thead><tbody>${dong}</tbody></table><br><table><thead><tr><th>Di cư</th><th>P(cả hai còn sau ${so(han())} năm)</th></tr></thead><tbody>${quet}</tbody></table>`;
  }

  function ve_tat_ca() {
    if (!kq || $("trang-3").hidden) return;
    ve1(); ve2(); ve3(); ve4(); hien_so();
  }

  // ── Chạy theo từng phần ──────────────────────────────────────────
  let phien = 0, hen = null;
  const hen_chay = () => { clearTimeout(hen); hen = setTimeout(chay, 60); };
  const nghi = () => new Promise((r) => setTimeout(r, 0));

  async function chay() {
    const id = ++phien;
    const p = tham_so(), km = kb(), H = han(), M = tt.manh, om = tt.om;
    const h = ns.tao(tt.hat);
    const ch = cau_hinh(tt.dc);
    const s0 = ms.ban_dau(ch, km.x0, km.y0, true);
    // 1. Một quỹ đạo của cả hệ (cùng hạt với lệnh CLI).
    const q = ms.quy_dao(ch, s0, H, H / 200, ns.tach(h, 1000));
    const qd = q.diem.toArray().map(([t, s]) => [t, s.toArray().map((m) => [m[0], m[1]])]);
    const [l, t] = loai_kc(q.ket_cuc);
    const ket_chu = {
      con: () => `cả hai loài còn sau ${so(H)} năm`,
      moi: () => `${ten(km.moi)} mất khỏi mọi mảnh ở năm ${so(t, 1)}`,
      san: () => `${ten(km.san)} mất khỏi mọi mảnh ở năm ${so(t, 1)}`,
      no: () => `${ten(km.moi)} bùng nổ ở năm ${so(t, 1)}`,
    }[l]();
    const tk = (mo_ta) => ({ mo_ta, xong: 0, tg: [], moi: 0, san: 0, no: 0 });
    kq = {
      qd, ket_chu, het: Math.max(1, qd[qd.length - 1][0]),
      tk: [
        tk(`${so(dem(km.x0, om))} mồi, ${so(dem(km.y0, om))} kẻ săn`),
        tk(`${so(dem(km.x0, om * M))} mồi, ${so(dem(km.y0, om * M))} kẻ săn trong một mảnh`),
        tk(`mỗi mảnh ${so(dem(km.x0, om))} mồi, ${so(dem(km.y0, om))} kẻ săn, không di cư`),
        tk(`mỗi mảnh ${so(dem(km.x0, om))} mồi, ${so(dem(km.y0, om))} kẻ săn, di cư ${chu_dc(tt.dc)}`),
      ],
      quet: LUOI_DC.map(() => null),
      bat_dau_quet: false,
    };
    ve_tat_ca();
    let moc = performance.now();
    const cho = async () => {
      if (performance.now() - moc > 40) {
        await nghi();
        if (id !== phien) return false;
        moc = performance.now();
      }
      return true;
    };
    const ghi = (d, kc) => {
      const [l, t] = loai_kc(kc);
      if (l === "moi") { d.tg.push(t); d.moi++; }
      else if (l === "san") { d.tg.push(t); d.san++; }
      else if (l === "no") d.no++;
      d.xong++;
    };
    // 2. Bốn cách chia, cùng hạt với lệnh CLI.
    const c0 = cau_hinh(0);
    const viec = [
      (i) => gsm.ket_cuc(p, om, dem(km.x0, om), dem(km.y0, om), H, ns.tach(ns.tach(h, 1), i)),
      (i) => gsm.ket_cuc(p, om * M, dem(km.x0, om * M), dem(km.y0, om * M), H, ns.tach(ns.tach(h, 2), i)),
      (i) => ms.ket_cuc(c0, ms.ban_dau(c0, km.x0, km.y0, true), H, ns.tach(ns.tach(h, 3), i)),
      (i) => ms.ket_cuc(ch, s0, H, ns.tach(ns.tach(h, 4), i)),
    ];
    for (let j = 0; j < 4; j++) {
      for (let i = 0; i < LAN; i++) {
        ghi(kq.tk[j], viec[j](i));
        if (!(await cho())) return;
        ve3(); hien_so();
      }
    }
    ve4();
    // 3. Quét tốc độ di cư (như `quet` của CLI).
    kq.bat_dau_quet = true;
    for (let i = 0; i < LUOI_DC.length; i++) {
      const c = cau_hinh(LUOI_DC[i]);
      const s = ms.ban_dau(c, km.x0, km.y0, true);
      const hh = ns.tach(h, 500 + i);
      const d = tk("");
      for (let r = 0; r < LAN; r++) {
        ghi(d, ms.ket_cuc(c, s, H, ns.tach(hh, r)));
        if (!(await cho())) return;
      }
      kq.quet[i] = song(d) / LAN;
      ve4(); hien_so();
    }
  }

  new ResizeObserver(() => ve_tat_ca()).observe($("nbd1"));

  let da_mo = false;
  window.addEventListener("tab", (e) => {
    if (e.detail !== 2) return;
    if (!da_mo) {
      da_mo = true;
      try { tt = { ...MAC_DINH, ...JSON.parse(localStorage.getItem(LUU) || "{}") }; } catch {}
      for (const k of Object.keys(tt)) if (!(k in MAC_DINH)) delete tt[k];
      if (!KB[tt.cap]) tt.cap = 0;
      if (!DC.includes(tt.dc)) tt.dc = 0.1;
      if (!OM.includes(tt.om)) tt.om = 0.5;
      hien_dk();
      chay();
    } else ve_tat_ca();
  });
}
