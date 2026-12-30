// Trang tương tác "Quần thể nhỏ và may rủi".
// Mô phỏng là mã Gleam của dự án (gillespie.gleam, ngau_so.gleam) đã biên
// dịch sang JavaScript; tệp này chỉ lo giao diện và vẽ biểu đồ.
import * as g from "./js/sinh_quyen/sinh_quyen/gillespie.mjs";
import * as ch from "./js/sinh_quyen/sinh_quyen/can_huyet.mjs";
import * as ns from "./js/sinh_quyen/sinh_quyen/ngau_so.mjs";
import * as dl from "./js/sinh_quyen/sinh_quyen/du_lieu.mjs";
import * as L from "./js/sinh_quyen/sinh_quyen/loai.mjs";
import { Some } from "./js/gleam_stdlib/gleam/option.mjs";
import { toList } from "./js/sinh_quyen/gleam.mjs";
import { chay_nhom, chia_me, ve_thua } from "./nhom_tho.js";
import { so, pt, nam_chu, esc, tran_dep, khung, duong, chu_giai, tip } from "./ve.js";

{
  const $ = (id) => document.getElementById(id);
  const MAC_DINH = { loai: "", n: 20, k: 20, kTheo: true, b: 0.2, d: 0.12, mt: 0, th: 0.05, thm: 0.5, nam: 100, hat: 1, chB: 3, chNe: 0.5, chG: 5, chNhap: 0 };
  const LUU = "sinh-quyen:ngau-nhien:v1";
  const SO_QD = 12;
  const SO_LAN = 500; // như mặc định của lệnh CLI, để kết quả trùng nhau
  const LAN_MVP = 100;
  const LUOI_N = [5, 10, 20, 50, 100, 200, 500, 1000];

  // ── Thanh trượt log cho số cá thể: 0..100 ↔ 5..1000 ──────────────
  const tu_truot = (v) => Math.round(5 * 200 ** (v / 100));
  const sang_truot = (n) => Math.round((Math.log(n / 5) / Math.log(200)) * 100);

  // ── Loài từ dữ liệu Gleam ────────────────────────────────────────
  const NHOM = [
    [L.CucKyNguyCap, "Cực kỳ nguy cấp (CR): N₀ = 50", 50],
    [L.NguyCap, "Nguy cấp (EN): N₀ = 250", 250],
    [L.SapNguyCap, "Sắp nguy cấp (VU): N₀ = 1000", 1000],
  ];
  const cac_loai = dl.tat_ca().toArray().filter((l) => L.dang_song(l));
  const n_loai = {};
  {
    const sel = $("loai");
    const o = document.createElement("option");
    o.value = "";
    o.textContent = "Quần thể giả định";
    sel.append(o);
    for (const [kieu, ten, n] of NHOM) {
      const grp = document.createElement("optgroup");
      grp.label = ten;
      cac_loai
        .filter((l) => l.tinh_trang instanceof kieu)
        .sort((a, b) => a.ten.localeCompare(b.ten, "vi"))
        .forEach((l) => {
          const op = document.createElement("option");
          op.value = l.ma;
          op.textContent = l.ten;
          grp.append(op);
          n_loai[l.ma] = n;
        });
      sel.append(grp);
    }
  }
  const ten_loai = (ma) => cac_loai.find((l) => l.ma === ma)?.ten ?? "Quần thể giả định";

  // ── Trạng thái, hoàn tác, ghi nhớ ────────────────────────────────
  let tt = { ...MAC_DINH };
  const lich_su = [];
  const luu = () => {
    try { localStorage.setItem(LUU, JSON.stringify(tt)); } catch {}
  };
  const doi = (moi) => {
    lich_su.push({ ...tt });
    if (lich_su.length > 50) lich_su.shift();
    tt = { ...tt, ...moi };
    if (tt.kTheo) tt.k = tt.n;
    if (tt.d >= tt.b) tt.d = Math.max(0, +(tt.b - 0.01).toFixed(2));
    hien_dk();
    luu();
    if (Object.keys(moi).every((k) => k.startsWith("ch"))) hen_ch();
    else hen_chay();
  };

  const DK = [
    ["b", (v) => so(v, 2)],
    ["d", (v) => so(v, 2)],
    ["mt", (v) => (v ? so(v, 2) : "không")],
    ["th", (v) => (v ? pt(v) + "/năm" : "không")],
    ["thm", (v) => pt(v)],
    ["nam", (v) => so(v) + " năm"],
  ];
  const CH = [
    ["chB", (v) => (v ? so(v, 1) : "tắt")],
    ["chNe", (v) => so(v, 2)],
    ["chG", (v) => so(v) + " năm"],
    ["chNhap", (v) => (v ? so(v, 1) + " cá thể" : "không")],
  ];
  function lenh_ch() {
    const p = ["gleam run -- can-huyet"]; // lan=300 như trang, để số trùng khớp
    if (tt.loai) p.push(tt.loai);
    const n_md = tt.loai ? n_loai[tt.loai] : 50;
    if (tt.n !== n_md) p.push("n=" + tt.n);
    if (tt.k !== tt.n) p.push("k=" + tt.k);
    for (const [id, md] of [["b", 0.2], ["d", 0.12], ["mt", 0], ["th", 0], ["thm", 0.5], ["nam", 100], ["hat", 1]])
      if (tt[id] !== md) p.push(id + "=" + tt[id]);
    for (const [id, ten, md] of [["chB", "B", 3], ["chNe", "ne", 0.5], ["chG", "g", 5], ["chNhap", "nhap", 0]])
      if (tt[id] !== md) p.push(ten + "=" + tt[id]);
    p.push("lan=" + LAN_CH);
    return p.join(" ");
  }
  function hien_dk() {
    for (const [id, f] of CH) {
      $(id).value = tt[id];
      $(id + "-ra").textContent = f(tt[id]);
    }
    $("ch-lenh").textContent = lenh_ch();
    $("loai").value = tt.loai;
    $("n").value = sang_truot(tt.n);
    $("n-ra").textContent = so(tt.n);
    $("k").value = sang_truot(tt.k);
    $("k").disabled = tt.kTheo;
    $("k-ra").textContent = so(tt.k);
    $("k-theo").checked = tt.kTheo;
    for (const [id, f] of DK) {
      $(id).value = tt[id];
      $(id + "-ra").textContent = f(tt[id]);
    }
    $("hat").value = tt.hat;
    $("hoan-tac").disabled = lich_su.length === 0;
    const kb = { nk: tt.mt === 0 && tt.th === 0, mt: tt.mt === 0.5 && tt.th === 0, th: tt.mt === 0 && tt.th === 0.05 && tt.thm === 0.5 };
    document.querySelectorAll("#kich-ban button").forEach((b) => {
      b.classList.toggle("chon", kb[b.dataset.kb]);
      b.setAttribute("aria-pressed", kb[b.dataset.kb] ? "true" : "false");
    });
    $("nhan-ty-le").textContent = "tuyệt chủng trong " + so(tt.nam) + " năm";
    $("lenh").textContent = lenh_cli();
  }

  function lenh_cli() {
    const p = ["gleam run -- ngau-nhien"];
    if (tt.loai) p.push(tt.loai);
    const n_md = tt.loai ? n_loai[tt.loai] : 50;
    if (tt.n !== n_md) p.push("n=" + tt.n);
    if (tt.k !== tt.n) p.push("k=" + tt.k);
    for (const [id, md] of [["b", 0.2], ["d", 0.12], ["mt", 0], ["th", 0], ["thm", 0.5], ["nam", 100], ["hat", 1]])
      if (tt[id] !== md) p.push(id + "=" + tt[id]);
    return p.join(" ");
  }

  // Thanh trượt: hiện giá trị ngay khi kéo, chạy lại khi thả tay.
  const doc_truot = (id) => (id === "n" || id === "k" ? tu_truot(+$(id).value) : +$(id).value);
  for (const id of ["n", "k", ...DK.map((x) => x[0])]) {
    $(id).addEventListener("input", () => {
      const v = doc_truot(id);
      $(id + "-ra").textContent = id === "n" || id === "k" ? so(v) : DK.find((x) => x[0] === id)[1](v);
      if (id === "n" && tt.kTheo) $("k-ra").textContent = so(v);
    });
    $(id).addEventListener("change", () => {
      const moi = { [id]: doc_truot(id) };
      if (id === "n" && tt.loai && moi.n !== n_loai[tt.loai]) moi.loai = "";
      doi(moi);
    });
  }
  for (const [id, f] of CH) {
    $(id).addEventListener("input", () => ($(id + "-ra").textContent = f(+$(id).value)));
    $(id).addEventListener("change", () => doi({ [id]: +$(id).value }));
  }
  $("k-theo").addEventListener("change", (e) => doi({ kTheo: e.target.checked }));
  $("loai").addEventListener("change", (e) => {
    const ma = e.target.value;
    doi(ma ? { loai: ma, n: n_loai[ma] } : { loai: "" });
  });
  $("hat").addEventListener("change", (e) => {
    const v = Math.max(0, Math.min(999999999, Math.round(+e.target.value || 0)));
    doi({ hat: v });
  });
  $("hat-moi").addEventListener("click", () => doi({ hat: Math.floor(Math.random() * 1e6) }));
  $("kich-ban").addEventListener("click", (e) => {
    const kb = e.target.closest("button")?.dataset.kb;
    if (kb === "nk") doi({ mt: 0, th: 0 });
    if (kb === "mt") doi({ mt: 0.5, th: 0 });
    if (kb === "th") doi({ mt: 0, th: 0.05, thm: 0.5 });
  });
  $("hoan-tac").addEventListener("click", () => {
    if (!lich_su.length) return;
    tt = lich_su.pop();
    hien_dk();
    luu();
    hen_chay();
  });
  $("dat-lai").addEventListener("click", () => doi({ ...MAC_DINH }));
  $("sao-chep").addEventListener("click", async () => {
    try {
      await navigator.clipboard.writeText(lenh_cli());
      $("sao-chep").textContent = "Đã chép";
    } catch {
      $("sao-chep").textContent = "Không chép được";
    }
    setTimeout(() => ($("sao-chep").textContent = "Sao chép"), 1500);
  });

  // ── Kết quả hiện tại ─────────────────────────────────────────────
  let kq = null;

  function tham_so(s = tt) {
    return new g.ThamSo(s.b, s.d, s.k, s.mt, s.th, s.thm);
  }
  const gia_tri_tai = (diem, t) => {
    let v = diem[0][1];
    for (const [x, y] of diem) {
      if (x > t) break;
      v = y;
    }
    return v;
  };

  function ve1() {
    if (!kq) return;
    const svg = $("bd1");
    const lon = Math.max(tt.k, ...kq.qd.flatMap((q) => q.diem.map((p) => p[1])));
    const cfg = { cao: Math.max(260, Math.min(420, svg.clientWidth * 0.55)), x: { tu: 0, den: tt.nam }, y: { tu: 0, den: tran_dep(lon * 1.02) }, nhanX: "năm", nhanY: "số cá thể" };
    const k = khung(svg, cfg);
    let s = k.s;
    kq.qd.forEach((q, i) => { if (i !== kq.xui) s += duong(k, q.diem, "mo", "var(--s0)", true); });
    s += duong(k, kq.td, "dut", "var(--xam)");
    s += duong(k, kq.qd[kq.xui].diem, "duong", "var(--s1)", true);
    s += `<g id="ch1"></g><rect x="${k.m.l}" y="${k.m.t}" width="${k.w}" height="${k.h}" fill="transparent" id="hit1"/>`;
    svg.setAttribute("viewBox", `0 0 ${k.W} ${k.H}`);
    svg.setAttribute("height", k.H);
    svg.innerHTML = s;
    const so_mat = kq.qd.filter((q) => q.tc !== null).length;
    $("t1").textContent = `${SO_QD} quỹ đạo ngẫu nhiên · ${so_mat} lần chạm 0`;
    $("g1").textContent = `Mô phỏng ngẫu nhiên Gillespie, hạt ${tt.hat} · ${ten_loai(tt.loai)} · N₀ = ${so(tt.n)}, K = ${so(tt.k)}`;
    chu_giai($("cg1"), [
      ["Các quỹ đạo khác", "var(--s0)"],
      [so_mat ? "Quỹ đạo tuyệt chủng sớm nhất" : "Quỹ đạo xuống thấp nhất", "var(--s1)"],
      ["Tất định (logistic)", "var(--xam)", true],
    ]);
    const hit = $("hit1"), ch = $("ch1"), el = $("tip1"), the = svg.parentElement;
    const di = (e) => {
      const r = svg.getBoundingClientRect();
      const x = e.clientX - r.left;
      const t = Math.max(0, Math.min(tt.nam, ((x - k.m.l) / k.w) * tt.nam));
      const vs = kq.qd.map((q) => (q.tc !== null && t >= q.tc ? 0 : gia_tri_tai(q.diem, t))).sort((a, b) => a - b);
      const xu = kq.qd[kq.xui];
      const vx = xu.tc !== null && t >= xu.tc ? 0 : gia_tri_tai(xu.diem, t);
      const vtd = g.logistic(tham_so(), tt.n, t);
      ch.innerHTML = `<line x1="${k.px(t)}" x2="${k.px(t)}" y1="${k.m.t}" y2="${k.m.t + k.h}" stroke="var(--truc)"/><circle cx="${k.px(t)}" cy="${k.py(vx)}" r="5" fill="var(--s1)" stroke="var(--nen-bieu-do)" stroke-width="2"/>`;
      tip(el, the, e.clientX - the.getBoundingClientRect().left, e.clientY - the.getBoundingClientRect().top,
        `Năm <b>${so(t, 1)}</b><br>Quỹ đạo nổi bật: <b>${so(vx)}</b> cá thể<br>${SO_QD} quỹ đạo: thấp nhất <b>${so(vs[0])}</b> · trung vị <b>${so(vs[SO_QD >> 1])}</b> · cao nhất <b>${so(vs[SO_QD - 1])}</b><br>Tất định: <b>${so(vtd, 1)}</b>`);
    };
    hit.addEventListener("pointermove", di);
    hit.addEventListener("pointerdown", di);
    hit.addEventListener("pointerleave", () => { el.style.display = "none"; ch.innerHTML = ""; });
  }

  function ve2() {
    if (!kq) return;
    const svg = $("bd2");
    const so_khoang = 10;
    const buoc = tt.nam / so_khoang;
    const dem = Array(so_khoang).fill(0);
    for (const t of kq.tg) dem[Math.min(so_khoang - 1, Math.floor(t / buoc))]++;
    const cfg = { cao: 260, x: { tu: 0, den: tt.nam }, y: { tu: 0, den: tran_dep(Math.max(5, ...dem)) }, nhanX: "năm tuyệt chủng", nhanY: "số lần" };
    const k = khung(svg, cfg);
    let s = k.s;
    const rw = k.w / so_khoang;
    dem.forEach((c, i) => {
      const x = k.m.l + i * rw + 1, w = rw - 2, y = k.py(c), day = k.m.t + k.h;
      const r = Math.min(4, w / 2, day - y);
      if (c) s += `<path d="M${x},${day}V${y + r}Q${x},${y} ${x + r},${y}H${x + w - r}Q${x + w},${y} ${x + w},${y + r}V${day}Z" fill="var(--s1)"/>`;
      s += `<rect class="o2" data-i="${i}" x="${x - 1}" y="${k.m.t}" width="${rw}" height="${k.h}" fill="transparent"/>`;
    });
    svg.setAttribute("viewBox", `0 0 ${k.W} ${k.H}`);
    svg.setAttribute("height", k.H);
    svg.innerHTML = s;
    $("g2").textContent = kq.xong < SO_LAN
      ? `Đang chạy ${so(kq.xong)}/${so(SO_LAN)} lần…`
      : `${so(kq.tg.length)} trong ${so(SO_LAN)} lần chạy tuyệt chủng trước năm ${so(tt.nam)}`;
    const el = $("tip2"), the = svg.parentElement;
    svg.querySelectorAll(".o2").forEach((o) => {
      const hien = (e) => {
        const i = +o.dataset.i, rr = the.getBoundingClientRect();
        tip(el, the, e.clientX - rr.left, e.clientY - rr.top, `Năm ${so(i * buoc)}–${so((i + 1) * buoc)}<br><b>${so(dem[i])}</b> lần tuyệt chủng (${pt(dem[i] / Math.max(1, kq.xong))} số lần chạy)`);
      };
      o.addEventListener("pointermove", hien);
      o.addEventListener("pointerdown", hien);
      o.addEventListener("pointerleave", () => (el.style.display = "none"));
    });
    kq.dem = dem;
  }

  function ve3() {
    if (!kq) return;
    const svg = $("bd3");
    const cfg = { cao: 260, x: { tu: 5, den: 1000, log: true }, y: { tu: 0, den: 1 }, nhanX: "N₀ = K (thang log)", nhanY: "P(còn sống)" };
    const k = khung(svg, cfg);
    let s = k.s;
    s += `<line class="dut" x1="${k.m.l}" x2="${k.m.l + k.w}" y1="${k.py(0.95)}" y2="${k.py(0.95)}"/><text x="${k.m.l + k.w - 4}" y="${k.py(0.95) + 16}" text-anchor="end">95%: ngưỡng MVP</text>`;
    s += `<line x1="${k.px(tt.n)}" x2="${k.px(tt.n)}" y1="${k.m.t}" y2="${k.m.t + k.h}" stroke="var(--nhan)" stroke-width="1.5"/><text x="${k.px(tt.n) + 6}" y="${k.m.t + k.h - 8}" style="fill:var(--ink)">N₀ hiện tại</text>`;
    const loat = [["nen", "var(--xam)", true], ["hien", "var(--s0)", false]];
    for (const [ten, mau, dut] of loat) {
      const ds = kq.mvp[ten].filter((v) => v !== null).map((v, i) => [LUOI_N[i], v]);
      s += duong(k, ds, dut ? "dut" : "duong", mau);
      for (const [x, y] of ds) s += `<circle cx="${k.px(x)}" cy="${k.py(y)}" r="4.5" fill="${mau}" stroke="var(--nen-bieu-do)" stroke-width="2"/>`;
    }
    s += `<rect id="hit3" x="${k.m.l}" y="${k.m.t}" width="${k.w}" height="${k.h}" fill="transparent"/>`;
    svg.setAttribute("viewBox", `0 0 ${k.W} ${k.H}`);
    svg.setAttribute("height", k.H);
    svg.innerHTML = s;
    const xong = LUOI_N.filter((_, i) => kq.mvp.hien[i] !== null && kq.mvp.nen[i] !== null).length;
    $("g3").textContent = xong < LUOI_N.length
      ? `Đang tính ${xong}/${LUOI_N.length} mức N₀…`
      : `Mô phỏng ngẫu nhiên, ${LAN_MVP} lần mỗi điểm, ${so(tt.nam)} năm`;
    chu_giai($("cg3"), [["Thiết lập hiện tại", "var(--s0)"], ["Chỉ nhân khẩu (không môi trường, không thảm họa)", "var(--xam)", true]]);
    const el = $("tip3"), the = svg.parentElement;
    const di = (e) => {
      const r = svg.getBoundingClientRect();
      const x = e.clientX - r.left;
      let i = 0, gan = 1e9;
      LUOI_N.forEach((n, j) => { const d = Math.abs(k.px(n) - x); if (d < gan) { gan = d; i = j; } });
      const a = kq.mvp.hien[i], b = kq.mvp.nen[i];
      const rr = the.getBoundingClientRect();
      tip(el, the, e.clientX - rr.left, e.clientY - rr.top, `N₀ = K = <b>${so(LUOI_N[i])}</b><br>Thiết lập hiện tại: <b>${a === null ? "đang tính" : pt(a)}</b> còn sống<br>Chỉ nhân khẩu: <b>${b === null ? "đang tính" : pt(b)}</b>`);
    };
    $("hit3").addEventListener("pointermove", di);
    $("hit3").addEventListener("pointerdown", di);
    $("hit3").addEventListener("pointerleave", () => (el.style.display = "none"));
  }

  function hien_so() {
    if (!kq) return;
    const n = kq.xong, m = kq.tg.length;
    if (n) {
      const st = new g.ThongKe(n, m, toList([]));
      const [a, b] = g.wilson(st);
      $("so-ty-le").textContent = pt(m / n);
      $("so-ci").textContent = `khoảng tin cậy 95%: ${pt(a)} – ${pt(b)}` + (n < SO_LAN ? ` · ${so(n)}/${so(SO_LAN)} lần` : ` · ${so(SO_LAN)} lần`);
    }
    if (m) {
      const tg = [...kq.tg].sort((x, y) => x - y);
      $("so-trung-vi").textContent = "năm " + so(tg[tg.length >> 1]);
      $("so-som").textContent = "sớm nhất năm " + so(tg[0]);
    } else {
      $("so-trung-vi").textContent = n ? "—" : "…";
      $("so-som").textContent = n ? "chưa lần nào tuyệt chủng" : " ";
    }
    const mvp_i = kq.mvp.hien.findIndex((v) => v !== null && v >= 0.95);
    const xong = kq.mvp.hien.every((v) => v !== null);
    $("so-mvp").textContent = mvp_i >= 0 ? "≈ " + so(LUOI_N[mvp_i]) : xong ? "> 1.000" : "…";
    $("so-t").textContent = kq.t === null ? "—" : nam_chu(kq.t);
    $("so-t-ghi").textContent = kq.t === null ? "có môi trường / thảm họa: không có công thức đóng" : "tính chính xác từ chuỗi sinh – tử";
    // Bảng số liệu (để đọc khi không dùng được biểu đồ).
    const hang = LUOI_N.map((nn, i) => `<tr><td>${so(nn)}</td><td>${kq.mvp.hien[i] === null ? "…" : pt(kq.mvp.hien[i])}</td><td>${kq.mvp.nen[i] === null ? "…" : pt(kq.mvp.nen[i])}</td></tr>`).join("");
    const buoc = tt.nam / 10;
    const hang2 = (kq.dem || []).map((c, i) => `<tr><td>${so(i * buoc)}–${so((i + 1) * buoc)}</td><td>${so(c)}</td></tr>`).join("");
    $("bang").innerHTML = `<table><thead><tr><th>N₀ = K</th><th>P(còn sống), thiết lập hiện tại</th><th>P(còn sống), chỉ nhân khẩu</th></tr></thead><tbody>${hang}</tbody></table><br><table><thead><tr><th>Năm tuyệt chủng</th><th>Số lần</th></tr></thead><tbody>${hang2}</tbody></table>`;
  }

  // ── Chạy mô phỏng trong Web Worker, không làm đứng trang ────────
  let nhom = null, hen = null;
  const ve_tk = ve_thua(() => { ve2(); hien_so(); });
  const ve_mvp = ve_thua(() => { ve3(); hien_so(); });
  const hen_chay = () => { clearTimeout(hen); hen = setTimeout(chay, 60); };
  const tc_cua = (o) => (o instanceof Some ? o[0] : null);

  function chay() {
    nhom?.huy();
    const p = tham_so();
    const h = ns.tao(tt.hat);
    // 1. Quỹ đạo: nhanh, vẽ ngay (cùng hạt với lệnh CLI).
    const qd = [];
    for (let i = 0; i < SO_QD; i++) {
      const q = g.quy_dao(p, tt.n, tt.nam, tt.nam / 100, ns.tach(h, 1000 + i));
      qd.push({ diem: q.diem.toArray().map(([t, n]) => [t, n]), tc: tc_cua(q.tuyet_chung) });
    }
    let xui = 0, tot = Infinity;
    qd.forEach((q, i) => {
      const diem = q.tc !== null ? q.tc - 1e6 : Math.min(...q.diem.map((d) => d[1]));
      if (diem < tot) { tot = diem; xui = i; }
    });
    const td = Array.from({ length: 51 }, (_, i) => { const t = (tt.nam * i) / 50; return [t, g.logistic(p, tt.n, t)]; });
    hen_ch();
    kq = { qd, xui, td, tg: [], xong: 0, mvp: { hien: LUOI_N.map(() => null), nen: LUOI_N.map(() => null) }, t: g.tat_dinh(p) ? g.thoi_gian_trung_binh(p, tt.n) : null };
    ve1(); ve2(); ve3(); hien_so();
    // 2. Nguy cơ tuyệt chủng: 500 lần. 3. Quần thể tối thiểu: thiết lập hiện
    // tại và chỉ nhân khẩu. Cùng hạt với lệnh CLI.
    const ts = [tt.b, tt.d, tt.k, tt.mt, tt.th, tt.thm];
    const nen = [tt.b, tt.d, 1, 0, 0, tt.thm];
    const kq_nay = kq;
    const viec = [], nhan = [];
    for (const [tu, den] of chia_me(SO_LAN, 10)) {
      viec.push(["tuyet_chung", ts, tt.n, tt.nam, [tt.hat, 1], tu, den]);
      nhan.push((ds) => {
        kq_nay.tg.push(...ds.filter((t) => t !== null));
        kq_nay.xong += ds.length;
        ve_tk();
      });
    }
    LUOI_N.forEach((n, i) => {
      for (const [ten, goc, j] of [["hien", ts, 1], ["nen", nen, 0]]) {
        const pn = goc.map((v, a) => (a === 2 ? n : v));
        let chet = 0, xong = 0;
        for (const [tu, den] of chia_me(LAN_MVP, n >= 200 ? 5 : 20)) {
          viec.push(["tuyet_chung", pn, n, tt.nam, [tt.hat, 50 + j * 97 + n], tu, den]);
          nhan.push((ds) => {
            chet += ds.filter((t) => t !== null).length;
            xong += ds.length;
            if (xong < LAN_MVP) return;
            kq_nay.mvp[ten][i] = 1 - chet / LAN_MVP;
            ve_mvp();
          });
        }
      }
    });
    nhom = chay_nhom(viec, (ds, i) => nhan[i](ds));
  }

  // ── Cận huyết: vòng xoáy tuyệt chủng (can_huyet.gleam) ──────────
  const LAN_CH = 300;
  let kch = null, nhom_ch = null, hen_c = null;
  const ve_ch = ve_thua(() => hien_ch());
  function hen_ch() { clearTimeout(hen_c); hen_c = setTimeout(chay_ch, 80); }
  const di_truyen = (s = tt, sua = {}) => {
    const o = { b: s.chB, ne: s.chNe, g: s.chG, m: s.chNhap, ...sua };
    return new ch.DiTruyen(o.b, o.ne, o.g, o.m);
  };
  const nhap_cuu = () => (tt.chNhap > 0 ? tt.chNhap : 1);

  function ve5() {
    if (!kch) return;
    const svg = $("bd5");
    const lon = Math.max(tt.k, ...kch.qd.flatMap((q) => q.diem.map((p) => p[1])));
    const cfg = { cao: 260, x: { tu: 0, den: tt.nam }, y: { tu: 0, den: tran_dep(lon * 1.02) }, nhanX: "năm", nhanY: "số cá thể" };
    const k = khung(svg, cfg);
    let s = k.s;
    kch.qd.forEach((q) => (s += duong(k, q.diem, "mo", "var(--s1)", true)));
    s += `<g id="ch5"></g><rect id="hit5" x="${k.m.l}" y="${k.m.t}" width="${k.w}" height="${k.h}" fill="transparent"/>`;
    svg.setAttribute("viewBox", `0 0 ${k.W} ${k.H}`);
    svg.setAttribute("height", k.H);
    svg.innerHTML = s;
    const mat = kch.qd.filter((q) => q.tc !== null).length;
    $("ch-t1").textContent = `12 quỹ đạo có cận huyết · ${mat} lần chạm 0`;
    $("ch-g1").textContent = `Gillespie + cận huyết, hạt ${tt.hat} · N₀ = ${so(tt.n)}, K = ${so(tt.k)}, B = ${so(tt.chB, 1)}`;
    const el = $("tip5"), the = svg.parentElement;
    const di = (e) => {
      const r = svg.getBoundingClientRect();
      const t = Math.max(0, Math.min(tt.nam, ((e.clientX - r.left - k.m.l) / k.w) * tt.nam));
      const vs = kch.qd.map((q) => (q.tc !== null && t >= q.tc ? 0 : gia_tri_tai(q.diem, t))).sort((a, b) => a - b);
      $("ch5").innerHTML = `<line x1="${k.px(t)}" x2="${k.px(t)}" y1="${k.m.t}" y2="${k.m.t + k.h}" stroke="var(--truc)"/>`;
      const rr = the.getBoundingClientRect();
      tip(el, the, e.clientX - rr.left, e.clientY - rr.top, `Năm <b>${so(t, 1)}</b><br>12 quỹ đạo: thấp nhất <b>${so(vs[0])}</b> · trung vị <b>${so(vs[6])}</b> · cao nhất <b>${so(vs[11])}</b><br>Còn sống: <b>${vs.filter((v) => v > 0).length}</b>/12`);
    };
    $("hit5").addEventListener("pointermove", di);
    $("hit5").addEventListener("pointerdown", di);
    $("hit5").addEventListener("pointerleave", () => { el.style.display = "none"; $("ch5").innerHTML = ""; });
  }

  function ve6() {
    if (!kch) return;
    const svg = $("bd6");
    const cfg = { cao: 260, x: { tu: 0, den: tt.nam }, y: { tu: 0, den: 1 }, nhanX: "năm", nhanY: "F" };
    const k = khung(svg, cfg);
    let s = k.s;
    if (kch.ng !== null && kch.ng < 1)
      s += `<line class="dut" x1="${k.m.l}" x2="${k.m.l + k.w}" y1="${k.py(kch.ng)}" y2="${k.py(kch.ng)}" style="stroke:var(--s1)"/><text x="${k.m.l + k.w - 4}" y="${k.py(kch.ng) - 6}" text-anchor="end" style="fill:var(--ink)">ngưỡng F = ${so(kch.ng, 2)}</text>`;
    kch.qd.forEach((q) => (s += duong(k, q.f, "mo", "var(--s1)")));
    s += duong(k, kch.kv, "dut", "var(--xam)");
    s += `<g id="ch6"></g><rect id="hit6" x="${k.m.l}" y="${k.m.t}" width="${k.w}" height="${k.h}" fill="transparent"/>`;
    svg.setAttribute("viewBox", `0 0 ${k.W} ${k.H}`);
    svg.setAttribute("height", k.H);
    svg.innerHTML = s;
    $("ch-g2").textContent = `Nₑ/N = ${so(tt.chNe, 2)} · thế hệ ${so(tt.chG)} năm` + (tt.chNhap ? ` · nhập cư ${so(tt.chNhap, 1)}/thế hệ` : " · cô lập");
    chu_giai($("cg6"), [["Từng quỹ đạo", "var(--s1)"], [`Nếu đứng yên ở N₀ = ${so(tt.n)}`, "var(--xam)", true]]);
    const el = $("tip6"), the = svg.parentElement;
    const di = (e) => {
      const r = svg.getBoundingClientRect();
      const t = Math.max(0, Math.min(tt.nam, ((e.clientX - r.left - k.m.l) / k.w) * tt.nam));
      const fs = kch.qd.map((q) => gia_tri_tai(q.f, t)).sort((a, b) => a - b);
      $("ch6").innerHTML = `<line x1="${k.px(t)}" x2="${k.px(t)}" y1="${k.m.t}" y2="${k.m.t + k.h}" stroke="var(--truc)"/>`;
      const rr = the.getBoundingClientRect();
      tip(el, the, e.clientX - rr.left, e.clientY - rr.top, `Năm <b>${so(t, 1)}</b><br>F, 12 quỹ đạo: <b>${so(fs[0], 2)}</b> – <b>${so(fs[11], 2)}</b>, trung vị <b>${so(fs[6], 2)}</b><br>Nếu đứng yên ở N₀: <b>${so(gia_tri_tai(kch.kv, t), 2)}</b>`);
    };
    $("hit6").addEventListener("pointermove", di);
    $("hit6").addEventListener("pointerdown", di);
    $("hit6").addEventListener("pointerleave", () => { el.style.display = "none"; $("ch6").innerHTML = ""; });
  }

  function hien_ch() {
    if (!kch) return;
    const o = [["ch-p0", 0], ["ch-p1", 1], ["ch-p2", 2]];
    for (const [id, i] of o) {
      const r = kch.kb[i];
      $(id).textContent = r.xong ? pt(r.chet / r.xong) : "…";
      $(id + "-ghi").textContent = `tuyệt chủng trong ${so(tt.nam)} năm` + (r.xong < LAN_CH ? ` · ${so(r.xong)}/${so(LAN_CH)} lần` : ` · ${so(LAN_CH)} lần`);
    }
    $("ch-p2-nhan").textContent = `cận huyết + ${so(nhap_cuu(), 1)} nhập cư/thế hệ`;
    $("ch-ng").textContent = kch.ng === null ? "không có" : so(kch.ng, 2);
  }

  function chay_ch() {
    nhom_ch?.huy();
    const p = tham_so();
    const dt = di_truyen();
    const h = ns.tao(tt.hat);
    const qd = [];
    for (let i = 0; i < 12; i++) {
      const q = ch.quy_dao(p, dt, tt.n, tt.nam, ns.tach(h, 2000 + i));
      qd.push({ diem: q.diem.toArray().map(([t, n]) => [t, n]), f: q.can_huyet.toArray().map(([t, f]) => [t, f]), tc: tc_cua(q.tuyet_chung) });
    }
    const kv = Array.from({ length: Math.floor(tt.nam) + 1 }, (_, t) => [t, ch.f_on_dinh(dt, tt.n, t)]);
    const ngr = ch.nguong_f(p, dt);
    const ng = ngr.isOk() ? ngr[0] : null;
    const kb = [di_truyen(tt, { b: 0, m: 0 }), di_truyen(tt, { m: 0 }), di_truyen(tt, { m: nhap_cuu() })].map((d) => ({ d, chet: 0, xong: 0 }));
    kch = { qd, kv, ng, kb };
    ve5(); ve6(); hien_ch();
    // Cùng hạt với lệnh CLI: kịch bản j dùng tach(h, 3 + j), lần i dùng tach(…, i).
    const ts = [tt.b, tt.d, tt.k, tt.mt, tt.th, tt.thm];
    const viec = kb.flatMap((r, j) => chia_me(LAN_CH, 15).map(([tu, den]) =>
      ["can_huyet", ts, [r.d.gay_chet, r.d.ne_n, r.d.the_he, r.d.nhap_cu], tt.n, tt.nam, [tt.hat, 3 + j], tu, den]));
    const me = viec.length / kb.length;
    nhom_ch = chay_nhom(viec, (ds, i) => {
      const r = kb[Math.floor(i / me)];
      r.chet += ds.filter((t) => t !== null).length;
      r.xong += ds.length;
      ve_ch();
    });
  }

  const ro = new ResizeObserver(() => { ve1(); ve2(); ve3(); ve5(); ve6(); });
  ro.observe($("bd1"));

  // ── Khởi động: khôi phục thiết lập đã lưu ───────────────────────
  const hot = window.claude?.hot;
  hot?.snapshot?.(() => tt);
  const start = (data) => {
    let da_luu = {};
    try { da_luu = JSON.parse(localStorage.getItem(LUU) || "{}"); } catch {}
    tt = { ...MAC_DINH, ...da_luu, ...(data || {}) };
    for (const k of Object.keys(tt)) if (!(k in MAC_DINH)) delete tt[k];
    hien_dk();
    chay();
  };
  hot?.ready ? hot.ready(start) : start(hot?.data ?? {});
}
