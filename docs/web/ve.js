// Định dạng số và vẽ biểu đồ SVG, dùng chung cho các thẻ của trang.
// ── Định dạng số kiểu Việt Nam ───────────────────────────────────
export const so = (x, le = 0) => x.toLocaleString("vi-VN", { maximumFractionDigits: le, minimumFractionDigits: 0 });
export const pt = (x) => so(x * 100, 1) + "%";
export const mu = { 0: "⁰", 1: "¹", 2: "²", 3: "³", 4: "⁴", 5: "⁵", 6: "⁶", 7: "⁷", 8: "⁸", 9: "⁹", "-": "⁻" };
export const nam_chu = (x) => {
  if (!isFinite(x)) return "vô cùng";
  if (x < 1e5) return so(Math.round(x)) + " năm";
  const k = Math.floor(Math.log10(x));
  return so(x / 10 ** k, 1) + " × 10" + String(k).split("").map((c) => mu[c]).join("") + " năm";
};
export const esc = (s) => String(s).replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);


// ── Vẽ biểu đồ SVG ───────────────────────────────────────────────
export const log10 = Math.log10;
export function vach(t) {
  if (t.log) {
    const a = Math.floor(log10(t.tu)), b = Math.ceil(log10(t.den));
    const out = [];
    for (let k = a; k <= b; k++) for (const m of b - a > 3 ? [1] : [1, 2, 5]) out.push(m * 10 ** k);
    return out.filter((v) => v >= t.tu * 0.999 && v <= t.den * 1.001);
  }
  const tho = (t.den - t.tu) / 5;
  const p = 10 ** Math.floor(log10(tho || 1));
  const f = tho / p;
  const buoc = (f <= 1 ? 1 : f <= 2 ? 2 : f <= 5 ? 5 : 10) * p;
  const out = [];
  for (let v = Math.ceil(t.tu / buoc - 1e-9) * buoc; v <= t.den + buoc * 1e-6; v += buoc) out.push(+v.toFixed(10));
  return out;
}
export const tran_dep = (x) => {
  const t = vach({ tu: 0, den: x });
  const buoc = t[1] - t[0] || 1;
  return Math.ceil(x / buoc - 1e-9) * buoc;
};
export const nhan_so = (v) => (Math.abs(v) >= 1e4 ? so(v) : so(v, 3));

export function khung(svg, cfg) {
  const W = svg.clientWidth || 600, H = cfg.cao;
  const m = { l: 52, r: 14, t: 12, b: 44 };
  const w = W - m.l - m.r, h = H - m.t - m.b;
  const ti = (t, v) => {
    const f = (x) => (t.log ? log10(x) : x);
    return Math.max(0, Math.min(1, (f(v) - f(t.tu)) / (f(t.den) - f(t.tu) || 1)));
  };
  const px = (v) => m.l + ti(cfg.x, v) * w;
  const py = (v) => m.t + h - ti(cfg.y, v) * h;
  let s = "";
  for (const v of vach(cfg.y))
    s += `<line class="luoi" x1="${m.l}" x2="${m.l + w}" y1="${py(v)}" y2="${py(v)}"/><text x="${m.l - 8}" y="${py(v) + 4}" text-anchor="end">${nhan_so(v)}</text>`;
  s += `<line class="truc" x1="${m.l}" x2="${m.l + w}" y1="${m.t + h}" y2="${m.t + h}"/>`;
  let het = -1e9;
  for (const v of vach(cfg.x)) {
    const x = px(v), chu = nhan_so(v);
    if (x - chu.length * 3.6 < het + 6) continue;
    het = x + chu.length * 3.6;
    s += `<line class="truc" x1="${x}" x2="${x}" y1="${m.t + h}" y2="${m.t + h + 4}"/><text x="${x}" y="${m.t + h + 18}" text-anchor="middle">${chu}</text>`;
  }
  s += `<text x="${m.l + w / 2}" y="${H - 4}" text-anchor="middle">${esc(cfg.nhanX)}</text>`;
  s += `<text transform="translate(12,${m.t + h / 2}) rotate(-90)" text-anchor="middle">${esc(cfg.nhanY)}</text>`;
  return { W, H, m, w, h, px, py, s };
}
export const duong = (k, diem, lop, mau, buoc = false) => {
  if (!diem.length) return "";
  let d = "";
  diem.forEach(([x, y], i) => {
    if (i === 0) d += `M${k.px(x).toFixed(1)},${k.py(y).toFixed(1)}`;
    else if (buoc) d += `H${k.px(x).toFixed(1)}V${k.py(y).toFixed(1)}`;
    else d += `L${k.px(x).toFixed(1)},${k.py(y).toFixed(1)}`;
  });
  return `<path class="${lop}" d="${d}" style="stroke:${mau}"/>`;
};
export const chu_giai = (el, ds) => {
  el.innerHTML = ds.map(([ten, mau, dut]) => `<span><i style="border-top-color:${mau};${dut ? "border-top-style:dashed" : ""}"></i>${esc(ten)}</span>`).join("");
};
export function tip(el, the, x, y, html) {
  el.innerHTML = html;
  el.style.display = "block";
  const r = the.getBoundingClientRect();
  const w = el.offsetWidth;
  el.style.left = Math.max(4, Math.min(x + 14, r.width - w - 4)) + "px";
  el.style.top = Math.max(4, y - el.offsetHeight - 10) + "px";
}

