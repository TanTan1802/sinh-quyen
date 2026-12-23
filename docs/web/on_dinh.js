// Phần "elip trị riêng" của thẻ Mồi – kẻ săn: phổ đầy đủ của một ma trận
// cộng đồng ngẫu nhiên. Ma trận, phổ (ma_tran.pho) và elip là mã Gleam của
// on_dinh_luoi.gleam đã biên dịch; tệp này chỉ lo giao diện và vẽ.
import * as od from "./js/sinh_quyen/sinh_quyen/on_dinh_luoi.mjs";
import { so, pt, vach, nhan_so, tip, chu_giai } from "./ve.js";

{
  const $ = (id) => document.getElementById(id);
  const MAC_DINH = { odS: 50, odC: 0.2, odSigma: 0.5, odPm: 0, odD: 1, odHat: 11 };
  const LUU = "sinh-quyen:on-dinh:v1";
  const DK = [
    ["odS", (v) => so(v)],
    ["odC", (v) => so(v, 2)],
    ["odSigma", (v) => so(v, 2)],
    ["odPm", (v) => pt(v)],
    ["odD", (v) => so(v, 1)],
  ];
  let tt = { ...MAC_DINH };
  try { tt = { ...tt, ...JSON.parse(localStorage.getItem(LUU) || "{}") }; } catch {}
  for (const k of Object.keys(tt)) if (!(k in MAC_DINH)) delete tt[k];
  let kq = null, hen = null;

  const lenh = () => {
    const p = ["gleam run -- on-dinh ngau-nhien"];
    for (const [id, ten] of [["odS", "s"], ["odC", "c"], ["odSigma", "sigma"], ["odPm", "pm"], ["odD", "d"], ["odHat", "hat"]])
      if (tt[id] !== MAC_DINH[id]) p.push(ten + "=" + tt[id]);
    return p.join(" ");
  };
  function hien_dk() {
    for (const [id, f] of DK) {
      $(id).value = tt[id];
      $(id + "-ra").textContent = f(tt[id]);
    }
    $("odHat").value = tt.odHat;
    $("od-lenh").textContent = lenh();
    document.querySelectorAll("#od-kb button").forEach((b) => {
      const on = +b.dataset.pm === tt.odPm;
      b.classList.toggle("chon", on);
      b.setAttribute("aria-pressed", String(on));
    });
  }
  const doi = (moi) => {
    tt = { ...tt, ...moi };
    try { localStorage.setItem(LUU, JSON.stringify(tt)); } catch {}
    hien_dk();
    clearTimeout(hen);
    hen = setTimeout(tinh, 60);
  };
  for (const [id] of DK) $(id).addEventListener("input", (e) => doi({ [id]: +e.target.value }));
  $("odHat").addEventListener("change", (e) => doi({ odHat: Math.max(1, Math.round(+e.target.value || 1)) }));
  document.querySelectorAll("#od-kb button").forEach((b) => b.addEventListener("click", () => doi({ odPm: +b.dataset.pm })));

  function tinh() {
    const p = new od.PhoNgauNhien(tt.odS, tt.odC, tt.odSigma, tt.odPm, tt.odD, tt.odHat);
    const r = od.tinh_pho(p);
    kq = {
      pho: r.pho.toArray().map(([x, y]) => [x, y]),
      e: r.elip,
      dd: r.du_doan,
      trong: r.trong_elip,
      duong: r.so_duong,
      thuc: r.so_thuc,
    };
    hien_so();
    ve();
  }

  function hien_so() {
    const l1 = kq.pho[0];
    const on = l1[0] < 0;
    $("od-l1").textContent = so(l1[0], 3);
    $("od-o1").className = on ? "" : "xau";
    $("od-l1-ghi").textContent = (on ? "âm: cộng đồng ổn định" : "dương: nhiễu bị khuếch đại") + (Math.abs(l1[1]) > 1e-9 ? ` · ± ${so(Math.abs(l1[1]), 3)}i` : "");
    $("od-dd").textContent = so(kq.dd, 3);
    $("od-trong").textContent = pt(kq.trong);
    $("od-trong-ghi").textContent = `${kq.thuc} thực, ${(kq.pho.length - kq.thuc) / 2} cặp phức liên hợp`;
    $("od-duong").textContent = `${kq.duong}/${kq.pho.length}`;
    const may = tt.odSigma * Math.sqrt(tt.odS * tt.odC) - tt.odD;
    $("od-may").textContent = `May: σ√(SC) − d = ${so(may, 2)} → ${may < 0 ? "dự đoán ổn định" : "dự đoán bất ổn"}`;
  }

  // Mặt phẳng phức cùng tỉ lệ hai trục, để elip không bị méo.
  function ve() {
    if (!kq) return;
    const svg = $("bd-od");
    const W = svg.clientWidth || 600;
    if (!svg.clientWidth && !svg.getClientRects().length) return; // thẻ đang ẩn
    const m = { l: 52, r: 14, t: 12, b: 44 };
    const w = W - m.l - m.r;
    const e = kq.e;
    const xs = kq.pho.map((z) => z[0]).concat([e.tam - e.ngang, e.tam + e.ngang, 0]);
    const ys = kq.pho.map((z) => Math.abs(z[1])).concat([e.doc]);
    let x0 = Math.min(...xs), x1 = Math.max(...xs), Y = Math.max(...ys, 1e-6);
    const le = 0.06 * Math.max(x1 - x0, 2 * Y);
    x0 -= le; x1 += le; Y += le;
    let h = Math.max(220, Math.min(460, (w * 2 * Y) / (x1 - x0)));
    if ((w * 2 * Y) / (x1 - x0) > h) {
      const them = (2 * Y * w) / h - (x1 - x0);
      x0 -= them / 2; x1 += them / 2;
    } else Y = ((x1 - x0) * h) / w / 2;
    const H = h + m.t + m.b;
    const px = (x) => m.l + ((x - x0) / (x1 - x0)) * w;
    const py = (y) => m.t + h / 2 - (y / Y) * (h / 2);
    let s = "";
    for (const v of vach({ tu: -Y, den: Y }))
      s += `<line class="luoi" x1="${m.l}" x2="${m.l + w}" y1="${py(v)}" y2="${py(v)}"/><text x="${m.l - 8}" y="${py(v) + 4}" text-anchor="end">${nhan_so(v)}</text>`;
    s += `<line class="truc" x1="${m.l}" x2="${m.l + w}" y1="${m.t + h}" y2="${m.t + h}"/>`;
    let het = -1e9;
    for (const v of vach({ tu: x0, den: x1 })) {
      const x = px(v), chu = nhan_so(v);
      if (x - chu.length * 3.6 < het + 6) continue;
      het = x + chu.length * 3.6;
      s += `<line class="truc" x1="${x}" x2="${x}" y1="${m.t + h}" y2="${m.t + h + 4}"/><text x="${x}" y="${m.t + h + 18}" text-anchor="middle">${chu}</text>`;
    }
    s += `<text x="${m.l + w / 2}" y="${H - 4}" text-anchor="middle">phần thực Re λ</text>`;
    s += `<text transform="translate(12,${m.t + h / 2}) rotate(-90)" text-anchor="middle">phần ảo Im λ</text>`;
    // Vùng bất ổn bên phải đường 0.
    if (px(0) < m.l + w) s += `<rect x="${px(0)}" y="${m.t}" width="${m.l + w - px(0)}" height="${h}" style="fill:var(--s1);fill-opacity:.06"/>`;
    s += `<ellipse class="elip" cx="${px(e.tam)}" cy="${py(0)}" rx="${Math.abs(px(e.tam + e.ngang) - px(e.tam))}" ry="${Math.abs(py(e.doc) - py(0))}"/>`;
    s += `<line class="dut" x1="${px(0)}" x2="${px(0)}" y1="${m.t}" y2="${m.t + h}" style="stroke:var(--ink2)"/><text x="${px(0) + 4}" y="${m.t + 12}" style="fill:var(--ink)">Re λ = 0</text>`;
    if (tt.odPm > 0 && e.ngoai_lai > e.tam + e.ngang)
      s += `<line x1="${px(e.ngoai_lai)}" x2="${px(e.ngoai_lai)}" y1="${py(0) - 9}" y2="${py(0) + 9}" style="stroke:var(--s2);stroke-width:2"/>`;
    kq.pho.forEach(([x, y]) => (s += `<circle class="tr" r="3.5" cx="${px(x).toFixed(1)}" cy="${py(y).toFixed(1)}"/>`));
    s += `<rect id="hit-od" x="${m.l}" y="${m.t}" width="${w}" height="${h}" fill="transparent"/>`;
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = s;
    $("od-g1").textContent = `S = ${tt.odS} · C = ${so(tt.odC, 2)} · σ = ${so(tt.odSigma, 2)} · hỗ sinh ${pt(tt.odPm)} · d = ${so(tt.odD, 1)} · hạt ${tt.odHat}`;
    const cg = [["Trị riêng", "var(--s1)"], ["Elip dự đoán", "var(--s2)", true]];
    if (tt.odPm > 0 && e.ngoai_lai > e.tam + e.ngang) cg.push(["Ngoại lai dự đoán (S − 1)μ − d", "var(--s2)"]);
    chu_giai($("od-cg"), cg);
    const el = $("tip-od"), the = svg.parentElement;
    const di = (ev) => {
      const r = svg.getBoundingClientRect();
      const sx = ((ev.clientX - r.left) / r.width) * W, sy = ((ev.clientY - r.top) / r.height) * H;
      let tot = -1, kc = 1e9;
      kq.pho.forEach(([x, y], i) => {
        const d = Math.hypot(px(x) - sx, py(y) - sy);
        if (d < kc) { kc = d; tot = i; }
      });
      const cham = svg.querySelectorAll("circle.tr");
      cham.forEach((c, i) => c.classList.toggle("chon", i === tot && kc <= 30));
      if (tot < 0 || kc > 30) { el.style.display = "none"; return; }
      const [x, y] = kq.pho[tot];
      const rr = the.getBoundingClientRect();
      const ao = Math.abs(y) > 1e-9;
      tip(el, the, ev.clientX - rr.left, ev.clientY - rr.top,
        `λ = <b>${so(x, 3)}</b>${ao ? ` ${y < 0 ? "−" : "+"} <b>${so(Math.abs(y), 3)}</b>i` : ""}<br>` +
        (x < 0 ? `Nhiễu tắt dần, còn 1/e sau <b>${so(-1 / x, 1)}</b> năm` : `Nhiễu tăng ×e sau <b>${so(1 / x, 1)}</b> năm`) +
        (ao ? `<br>Dao động chu kỳ <b>${so((2 * Math.PI) / Math.abs(y), 1)}</b> năm` : "<br>Không dao động"));
    };
    $("hit-od").addEventListener("pointermove", di);
    $("hit-od").addEventListener("pointerdown", di);
    $("hit-od").addEventListener("pointerleave", () => {
      el.style.display = "none";
      svg.querySelectorAll("circle.chon").forEach((c) => c.classList.remove("chon"));
    });
  }

  let da_mo = false;
  window.addEventListener("tab", (e) => {
    if (e.detail !== 1) return;
    if (!da_mo) { da_mo = true; hien_dk(); tinh(); }
    else ve();
  });
  new ResizeObserver(() => ve()).observe($("bd-od"));
}
