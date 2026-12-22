// Thẻ "Lưới 2 chiều": hoạt hình sóng xoắn ốc của mồi và kẻ săn trên lưới
// N × N ô. Mô phỏng là luoi_2d.gleam đã biên dịch (cùng bước với lệnh
// `quan-the ... luoi`); tệp này lo hoạt hình, vẽ và nút bấm.
import * as l2 from "./js/sinh_quyen/sinh_quyen/luoi_2d.mjs";
import * as lnn from "./js/sinh_quyen/sinh_quyen/luoi_ngau_nhien.mjs";
import * as ns from "./js/sinh_quyen/sinh_quyen/ngau_so.mjs";
import * as qt from "./js/sinh_quyen/sinh_quyen/quan_the.mjs";
import * as dl from "./js/sinh_quyen/sinh_quyen/du_lieu.mjs";
import { Some, None } from "./js/gleam_stdlib/gleam/option.mjs";
import { toList } from "./js/sinh_quyen/gleam.mjs";
import { so, esc, khung, duong, chu_giai, tip } from "./ve.js";
import { KB } from "./kich_ban.js";

{
  const $ = (id) => document.getElementById(id);
  const loai = dl.tat_ca().toArray();
  const ten = (ma) => loai.find((l) => l.ma === ma)?.ten ?? ma;
  const DC = [0, 0.01, 0.03, 0.1, 0.3, 1, 3];
  const DT = 0.1; // năm mỗi bước, như lệnh CLI
  const MAU_MOI = 0.5; // ghi chuỗi mỗi nửa năm
  const LUU = "sinh-quyen:luoi:v1";
  const OM = [0.3, 1, 3, 10];
  const MAC_DINH = { cap: 0, dau: "xoay", n: 60, dc: 0.1, k: 300, h: 0.2, hat: 1, nhieu: false, om: 1 };
  const k_tu = (v) => Math.round(20 * 100 ** (v / 100)); // 20..2000
  const k_sang = (k) => Math.round((Math.log(k / 20) / Math.log(100)) * 100);

  let tt = { ...MAC_DINH };
  const lich_su = [];
  {
    const sel = $("l-cap");
    KB.forEach((k, i) => {
      const o = document.createElement("option");
      o.value = i;
      o.textContent = `${ten(k.moi)} ← ${ten(k.san)}`;
      sel.append(o);
    });
  }
  const kb = () => KB[tt.cap];
  const tham_so = () => {
    const k = kb();
    return new qt.ThamSo(k.alpha, k.beta, k.delta, k.gamma, new Some(tt.k), 0, tt.h, 0, 0, false);
  };
  const khoi_dau = () =>
    tt.dau === "ngau-nhien" ? new l2.NgauNhien(tt.hat) : tt.dau === "diem" ? new l2.MotDiem() : tt.dau === "dong" ? new l2.DongBo() : new l2.GaySong();
  const chu_dc = (v) => (v ? so(v, 2) : "0 (không di cư)");
  const chu_h = (v) => (v ? so(v, 2) : "0 (loại I)");

  function lenh() {
    const k = kb();
    const p = [`gleam run -- quan-the ${k.moi} ${k.san} luoi${tt.nhieu ? " ngau-nhien" : ""}`];
    if (tt.dau !== "xoay") p.push(`dau=${tt.dau}`);
    if (tt.n !== (tt.nhieu ? 40 : 60)) p.push(`n=${tt.n}`);
    if (tt.nhieu && tt.om !== 1) p.push(`quy-mo=${tt.om}`);
    if (tt.dc !== 0.1) p.push(`di-cu=${tt.dc}`);
    if (tt.k !== 300 || tt.h !== 0.2) p.push(`k=${tt.k}`, `h=${+tt.h.toFixed(2)}`);
    if ((tt.dau === "ngau-nhien" || tt.nhieu) && tt.hat !== 1) p.push(`hat=${tt.hat}`);
    return p.join(" ");
  }
  function hien_dk() {
    $("l-cap").value = tt.cap;
    $("l-dau").value = tt.dau;
    $("l-n").value = tt.n;
    $("l-n-ra").textContent = `${tt.n} × ${tt.n}`;
    $("l-dc").value = Math.max(0, DC.indexOf(tt.dc));
    $("l-dc-ra").textContent = chu_dc(tt.dc);
    $("l-k").value = k_sang(tt.k);
    $("l-k-ra").textContent = so(tt.k);
    $("l-h").value = tt.h;
    $("l-h-ra").textContent = chu_h(tt.h);
    $("l-hat").value = tt.hat;
    $("l-hat-dk").hidden = tt.dau !== "ngau-nhien" && !tt.nhieu;
    $("l-nhieu-tat").setAttribute("aria-pressed", String(!tt.nhieu));
    $("l-nhieu-bat").setAttribute("aria-pressed", String(tt.nhieu));
    $("l-om-dk").hidden = $("l-om-ghi").hidden = !tt.nhieu;
    $("l-om").value = Math.max(0, OM.indexOf(tt.om));
    $("l-om-ra").textContent = so(tt.om, 1);
    ghi_om();
    $("l-hoan-tac").disabled = !lich_su.length;
    $("l-lenh").textContent = lenh();
    $("l-giua-nhan").textContent = `${ten(kb().moi).toLowerCase()} ở ô giữa`;
    $("l-vung-nhan").textContent = `${ten(kb().moi).toLowerCase()} trung bình cả vùng`;
    $("l-xem-moi").textContent = ten(kb().moi);
    $("l-xem-san").textContent = ten(kb().san);
  }
  const luu = () => { try { localStorage.setItem(LUU, JSON.stringify(tt)); } catch {} };
  const doi = (moi) => {
    lich_su.push({ ...tt });
    if (lich_su.length > 50) lich_su.shift();
    tt = { ...tt, ...moi };
    hien_dk(); luu(); bat_dau();
  };
  const doc = {
    n: () => +$("l-n").value,
    dc: () => DC[+$("l-dc").value],
    k: () => k_tu(+$("l-k").value),
    h: () => +$("l-h").value,
  };
  doc.om = () => OM[+$("l-om").value];
  const ra = { n: (v) => `${v} × ${v}`, dc: chu_dc, k: (v) => so(v), h: chu_h, om: (v) => so(v, 1) };
  function ghi_om(om = tt.om) {
    const c = qt.can_bang(tham_so());
    if (!c.isOk()) return;
    const [x, y] = c[0];
    $("l-om-ghi").textContent = `Lúc cân bằng, mỗi ô có khoảng ${so(x * om)} ${ten(kb().moi).toLowerCase()} và ${so(y * om, y * om < 10 ? 1 : 0)} ${ten(kb().san).toLowerCase()}. Ω càng nhỏ, may rủi càng mạnh. Ảnh vẽ trung bình 3 × 3 ô.`;
  }
  $("l-om").addEventListener("input", () => ghi_om(doc.om()));
  // Bản có nhiễu chậm hơn khoảng 5 lần, nên mặc định nhỏ hơn (40 × 40, như CLI).
  $("l-nhieu-tat").addEventListener("click", () => tt.nhieu && doi({ nhieu: false, n: tt.n === 40 ? 60 : tt.n }));
  $("l-nhieu-bat").addEventListener("click", () => !tt.nhieu && doi({ nhieu: true, n: tt.n === 60 ? 40 : tt.n }));
  for (const id of Object.keys(doc)) {
    $("l-" + id).addEventListener("input", () => ($("l-" + id + "-ra").textContent = ra[id](doc[id]())));
    $("l-" + id).addEventListener("change", () => doi({ [id]: doc[id]() }));
  }
  $("l-cap").addEventListener("change", (e) => doi({ cap: +e.target.value }));
  $("l-dau").addEventListener("change", (e) => doi({ dau: e.target.value }));
  $("l-hat").addEventListener("change", (e) => doi({ hat: Math.max(0, Math.min(999999999, Math.round(+e.target.value || 0))) }));
  $("l-hat-moi").addEventListener("click", () => doi({ hat: Math.floor(Math.random() * 1e6) }));
  $("l-hoan-tac").addEventListener("click", () => {
    if (!lich_su.length) return;
    tt = lich_su.pop();
    hien_dk(); luu(); bat_dau();
  });
  $("l-dat-lai").addEventListener("click", () => doi({ ...MAC_DINH }));
  $("l-lai").addEventListener("click", () => bat_dau());
  $("l-sao-chep").addEventListener("click", async () => {
    try { await navigator.clipboard.writeText(lenh()); $("l-sao-chep").textContent = "Đã chép"; }
    catch { $("l-sao-chep").textContent = "Không chép được"; }
    setTimeout(() => ($("l-sao-chep").textContent = "Sao chép"), 1500);
  });

  // ── Trạng thái mô phỏng ──────────────────────────────────────────
  let ch = null, luoi = null, cb = [1, 1], buoc = 0, chuoi = [], da_tha = false, loi = null, loi_buoc = -1;
  let chay = true, xem = 0; // 0: mồi, 1: kẻ săn
  const nam = () => buoc * DT;

  // Hai mô hình chung một giao diện: tất định (luoi_2d) và có nhiễu
  // (luoi_ngau_nhien, số cá thể nguyên mỗi ô, dòng ngẫu nhiên `hat`).
  let mh = null, hat = null, ket = null;
  const TAT_DINH = {
    tao: () => new l2.CauHinh(tham_so(), tt.n, tt.dc, tt.dc, DT),
    ban_dau: (c) => l2.ban_dau(c, khoi_dau()),
    tien: (c, l, k) => l2.tien(c, l, k),
    do_tai: (c, l, t) => l2.do_tai(c, l, t),
    loi: (c, l) => l2.loi_xoay(l, cb),
    mat_do: (c, l) => l,
    o_tai: (c, l, i, j) => l2.o_tai(l, i, j),
    tha: (c, o) => [o[0], Math.max(o[1], cb[1] * 3)],
  };
  const NGAU_NHIEN = {
    tao: () => new lnn.CauHinh(tham_so(), tt.n, tt.om, tt.dc, tt.dc, DT),
    ban_dau: (c) => lnn.ban_dau(c, khoi_dau()),
    tien: (c, l, k) => { const r = lnn.tien(c, l, k, hat); hat = r[1]; return r[0]; },
    do_tai: (c, l, t) => lnn.do_tai(c, l, t),
    loi: (c, l) => lnn.loi_xoay(c, l),
    mat_do: (c, l) => l2.lam_min(lnn.mat_do(c, l)),
    o_tai: (c, l, i, j) => l2.o_tai(lnn.mat_do(c, l), i, j),
    tha: (c, o) => [o[0], Math.max(o[1], Math.round(cb[1] * 3 * c.quy_mo))],
  };
  let anh = null; // mật độ để vẽ, tính lại khi lưới đổi
  const lay_anh = () => (anh ??= mh.mat_do(ch, luoi));

  function bat_dau() {
    mh = tt.nhieu ? NGAU_NHIEN : TAT_DINH;
    ch = mh.tao();
    // Cùng hạt với lệnh CLI: tach(tao(hat), 1000).
    hat = ns.tach(ns.tao(tt.hat), 1000);
    const c = qt.can_bang(ch.p);
    cb = c.isOk() ? c[0] : [1, 1];
    const r = mh.ban_dau(ch);
    luoi = r.isOk() ? r[0] : null;
    anh = null; ket = null;
    buoc = 0; chuoi = []; da_tha = false; loi = null; loi_buoc = -1;
    if (luoi) ghi();
    ve_tat_ca();
  }
  function tien(k) {
    luoi = mh.tien(ch, luoi, k);
    anh = null;
    buoc += k;
  }
  function ghi() {
    const d = mh.do_tai(ch, luoi, nam());
    // Có nhiễu: một loài có thể mất khỏi mọi ô.
    if (!ket && (d.moi === 0 || d.san === 0)) {
      ket = d.moi === 0 ? `${ten(kb().moi)} mất khỏi mọi ô ở năm ${so(d.nam, 1)}` : `${ten(kb().san)} mất khỏi mọi ô ở năm ${so(d.nam, 1)}`;
      dat_chay(false);
    }
    chuoi.push([d.nam, d.moi, d.san, d.moi_giua, d.san_giua]);
    // Giữ tối đa 100 năm gần nhất.
    while (chuoi.length && chuoi[0][0] < d.nam - 100 - 1e-9) chuoi.shift();
  }

  // ── Vẽ cánh đồng ─────────────────────────────────────────────────
  const cv = $("l-canvas"), nho = document.createElement("canvas");
  const mau_css = (v) => {
    const el = document.createElement("span");
    el.style.color = v;
    document.body.append(el);
    const c = getComputedStyle(el).color.match(/[\d.]+/g).map(Number);
    el.remove();
    return c;
  };
  let bang_mau = null;
  const lay_mau = () => (bang_mau = { s: [mau_css("var(--s0)"), mau_css("var(--s1)")], nen: mau_css("var(--nen-bieu-do)") });
  matchMedia("(prefers-color-scheme: dark)").addEventListener("change", () => { bang_mau = null; ve_tat_ca(); });

  const tran = () => (xem === 0 ? tt.k * 0.8 : Math.max(cb[1] * 3, 1e-6));
  function ve_canh_dong() {
    if (!luoi) return;
    if (!bang_mau) lay_mau();
    const n = tt.n;
    nho.width = n; nho.height = n;
    const g = nho.getContext("2d");
    const anh = g.createImageData(n, n);
    const [r1, g1, b1] = bang_mau.s[xem], [r0, g0, b0] = bang_mau.nen;
    const T = tran();
    let i = 0;
    for (const hang of lay_anh()) {
      for (const o of hang) {
        const v = o[xem];
        const a = v > 0 ? 0.08 + 0.92 * Math.min(1, v / T) : 0;
        anh.data[i++] = r0 + (r1 - r0) * a;
        anh.data[i++] = g0 + (g1 - g0) * a;
        anh.data[i++] = b0 + (b1 - b0) * a;
        anh.data[i++] = 255;
      }
    }
    g.putImageData(anh, 0, 0);
    const W = Math.round(cv.clientWidth * devicePixelRatio) || 560;
    if (cv.width !== W) { cv.width = W; cv.height = W; }
    const c = cv.getContext("2d");
    c.imageSmoothingEnabled = true;
    c.imageSmoothingQuality = "high";
    c.drawImage(nho, 0, 0, W, W);
  }

  function dem_loi() {
    if (loi_buoc === buoc || !luoi) return;
    const r = mh.loi(ch, luoi);
    loi = [r[0], r[1]];
    loi_buoc = buoc;
  }

  function ve_chuoi() {
    const svg = $("lbd2");
    const cfg = { cao: 240, x: { tu: Math.max(0, nam() - 100), den: Math.max(100, nam()) }, y: { tu: 0.1, den: 1000, log: true }, nhanX: "năm", nhanY: "mật độ (log)" };
    const lon = Math.max(10, ...chuoi.map((d) => Math.max(d[1], d[3])));
    cfg.y.den = 10 ** Math.ceil(Math.log10(lon * 1.05));
    const k = khung(svg, cfg);
    const lay = (i) => chuoi.map((d) => [d[0], Math.max(d[i], 0.1)]);
    let s = k.s;
    s += `<g style="opacity:.45">${duong(k, lay(3), "duong", "var(--s0)")}</g>`;
    s += duong(k, lay(1), "duong", "var(--s0)");
    s += duong(k, lay(2), "duong", "var(--s1)");
    s += `<g id="lch2"></g><rect id="lhit2" x="${k.m.l}" y="${k.m.t}" width="${k.w}" height="${k.h}" fill="transparent"/>`;
    svg.setAttribute("viewBox", `0 0 ${k.W} ${k.H}`);
    svg.setAttribute("height", k.H);
    svg.innerHTML = s;
    const km = kb();
    chu_giai($("lcg2"), [[`${ten(km.moi)} ở ô giữa`, "color-mix(in srgb, var(--s0) 45%, transparent)"], [`${ten(km.moi)}, trung bình vùng`, "var(--s0)"], [`${ten(km.san)}, trung bình vùng`, "var(--s1)"]]);
    const el = $("ltip2"), the = svg.parentElement, cht = $("lch2");
    const di = (e) => {
      if (!chuoi.length) return;
      const r = svg.getBoundingClientRect();
      const t = cfg.x.tu + ((e.clientX - r.left - k.m.l) / k.w) * (cfg.x.den - cfg.x.tu);
      let d = chuoi[0];
      for (const x of chuoi) if (Math.abs(x[0] - t) < Math.abs(d[0] - t)) d = x;
      cht.innerHTML = `<line x1="${k.px(d[0])}" x2="${k.px(d[0])}" y1="${k.m.t}" y2="${k.m.t + k.h}" stroke="var(--truc)"/>`;
      const rr = the.getBoundingClientRect();
      tip(el, the, e.clientX - rr.left, e.clientY - rr.top, `Năm <b>${so(d[0], 1)}</b><br>${esc(ten(km.moi))} ô giữa: <b>${so(d[3], 1)}</b><br>${esc(ten(km.moi))} cả vùng: <b>${so(d[1], 1)}</b><br>${esc(ten(km.san))} cả vùng: <b>${so(d[2], 1)}</b>`);
    };
    $("lhit2").addEventListener("pointermove", di);
    $("lhit2").addEventListener("pointerdown", di);
    $("lhit2").addEventListener("pointerleave", () => { el.style.display = "none"; cht.innerHTML = ""; });
  }

  function hien_so() {
    const km = kb();
    $("l-nam").textContent = so(Math.floor(nam()));
    $("l-nam-ghi").textContent = !luoi ? "cặp này không có cân bằng chung" : ket ? ket : da_tha ? "đã thả thêm kẻ săn: khác lệnh CLI" : (chay ? "đang chạy" : "đang dừng") + (tt.nhieu ? ` · có nhiễu, Ω = ${so(tt.om, 1)}` : "");
    if (loi) {
      $("l-loi").textContent = so(loi[0] + loi[1]);
      $("l-loi-ghi").textContent = `${loi[0]} quay thuận, ${loi[1]} quay nghịch`;
    }
    // Biên độ trong 50 năm gần nhất (bỏ giai đoạn đầu).
    const gan = chuoi.filter((d) => d[0] >= nam() - 50);
    const du = nam() >= 50;
    const tam = (i) => [Math.min(...gan.map((d) => d[i])), Math.max(...gan.map((d) => d[i]))];
    const chu = ([a, b]) => `${so(a, a < 10 ? 1 : 0)} – ${so(b)}`;
    const lan = ([a, b]) => (a > 0 ? `gấp ${so(b / a, b / a < 10 ? 1 : 0)} lần, trong 50 năm gần nhất` : "chạm 0, trong 50 năm gần nhất");
    if (du && gan.length) {
      $("l-giua").textContent = chu(tam(3)); $("l-giua-ghi").textContent = lan(tam(3));
      $("l-vung").textContent = chu(tam(1)); $("l-vung-ghi").textContent = lan(tam(1));
    } else {
      $("l-giua").textContent = "…"; $("l-giua-ghi").textContent = "chờ đủ 50 năm";
      $("l-vung").textContent = "…"; $("l-vung-ghi").textContent = "chờ đủ 50 năm";
    }
    const qs = qt.on_dinh(ch.p);
    const tinh = qs instanceof qt.KhongOnDinh ? "mỗi ô tự dao động" : qs instanceof qt.HoiTu ? "mỗi ô hội tụ về cân bằng: sóng sẽ tắt dần" : qs instanceof qt.TrungTinh ? "chu kỳ trung tính" : "kẻ săn không thể tồn tại";
    $("lg1").textContent = `${tt.n} × ${tt.n} ô · di cư ${chu_dc(tt.dc)} · ${tinh}${tt.nhieu ? ` · có nhiễu (tau-leap), Ω = ${so(tt.om, 1)} mỗi ô, vẽ trung bình 3 × 3 ô` : " · tất định"} · bấm hoặc chạm vào cánh đồng để thả ${ten(km.san).toLowerCase()}`;
    chu_giai($("lcg1"), [[`${ten(xem === 0 ? km.moi : km.san)}: nhạt = ít, đậm = từ ${so(tran())} trở lên`, xem === 0 ? "var(--s0)" : "var(--s1)"]]);
  }

  function ve_tat_ca() {
    if ($("trang-4").hidden) return;
    if (luoi) { ve_canh_dong(); dem_loi(); }
    ve_chuoi();
    hien_so();
  }

  // ── Hoạt hình ────────────────────────────────────────────────────
  let truoc = 0, no = 0, lan_ve_so = 0;
  function khung_hinh(t) {
    requestAnimationFrame(khung_hinh);
    const dt_that = Math.min(0.1, (t - truoc) / 1000 || 0);
    truoc = t;
    if (!chay || !luoi || $("trang-4").hidden) return;
    no += (dt_that * +$("l-tocdo").value) / DT;
    const bat = performance.now();
    let da = 0;
    // Mỗi lần nửa năm, để ghi chuỗi; dừng nếu quá 25 ms cho khung hình này.
    const moi = Math.round(MAU_MOI / DT);
    while (no >= 1 && performance.now() - bat < 25) {
      const k = Math.min(Math.floor(no), moi - (buoc % moi));
      tien(k);
      no -= k; da += k;
      if (buoc % moi === 0) ghi();
      if (!chay) break;
    }
    if (no > 5) no = 0; // máy chậm: bỏ bớt, không dồn
    if (!da) return;
    ve_canh_dong();
    if (t - lan_ve_so > 250) { lan_ve_so = t; dem_loi(); ve_chuoi(); hien_so(); }
  }
  requestAnimationFrame(khung_hinh);

  const dat_chay = (v) => {
    chay = v;
    $("l-chay").textContent = v ? "⏸ Dừng" : "▶ Chạy";
    $("l-chay").setAttribute("aria-pressed", String(v));
    hien_so();
  };
  $("l-chay").addEventListener("click", () => dat_chay(!chay));
  const dat_xem = (v) => {
    xem = v;
    $("l-xem-moi").setAttribute("aria-pressed", String(v === 0));
    $("l-xem-san").setAttribute("aria-pressed", String(v === 1));
    ve_canh_dong(); hien_so();
  };
  $("l-xem-moi").addEventListener("click", () => dat_xem(0));
  $("l-xem-san").addEventListener("click", () => dat_xem(1));

  // Bấm vào cánh đồng: thả kẻ săn trong một đĩa nhỏ quanh chỗ bấm.
  const o_tai = (e) => {
    const r = cv.getBoundingClientRect();
    const j = Math.floor(((e.clientX - r.left) / r.width) * tt.n);
    const i = Math.floor(((e.clientY - r.top) / r.height) * tt.n);
    return [Math.max(0, Math.min(tt.n - 1, i)), Math.max(0, Math.min(tt.n - 1, j))];
  };
  cv.addEventListener("click", (e) => {
    if (!luoi) return;
    const [i0, j0] = o_tai(e);
    const R = Math.max(2, tt.n / 20);
    const m = luoi.toArray().map((h) => h.toArray());
    for (let i = 0; i < tt.n; i++)
      for (let j = 0; j < tt.n; j++)
        if ((i - i0) ** 2 + (j - j0) ** 2 <= R * R) m[i][j] = mh.tha(ch, m[i][j]);
    luoi = toList(m.map((h) => toList(h)));
    anh = null;
    da_tha = true;
    loi_buoc = -1;
    ve_tat_ca();
  });
  const el1 = $("ltip1"), the1 = cv.parentElement;
  cv.addEventListener("pointermove", (e) => {
    if (!luoi) return;
    const [i, j] = o_tai(e);
    const o = mh.o_tai(ch, luoi, i, j);
    const rr = the1.getBoundingClientRect(), km = kb();
    tip(el1, the1, e.clientX - rr.left, e.clientY - rr.top, `Ô hàng ${i + 1}, cột ${j + 1}<br>${esc(ten(km.moi))}: <b>${so(o[0], 1)}</b> · ${esc(ten(km.san))}: <b>${so(o[1], 1)}</b><br><small>Bấm để thả ${esc(ten(km.san).toLowerCase())}</small>`);
  });
  cv.addEventListener("pointerleave", () => (el1.style.display = "none"));

  new ResizeObserver(() => ve_tat_ca()).observe(cv);

  let da_mo = false;
  window.addEventListener("tab", (e) => {
    if (e.detail !== 3) return;
    if (!da_mo) {
      da_mo = true;
      try { tt = { ...MAC_DINH, ...JSON.parse(localStorage.getItem(LUU) || "{}") }; } catch {}
      for (const k of Object.keys(tt)) if (!(k in MAC_DINH)) delete tt[k];
      if (!KB[tt.cap]) tt.cap = 0;
      if (!DC.includes(tt.dc)) tt.dc = 0.1;
      if (!["xoay", "ngau-nhien", "diem", "dong"].includes(tt.dau)) tt.dau = "xoay";
      if (!OM.includes(tt.om)) tt.om = 1;
      tt.nhieu = tt.nhieu === true;
      hien_dk();
      bat_dau();
    } else ve_tat_ca();
  });
  // Dùng trong kiểm tra tự động: chạy tới năm t, không hoạt hình.
  window.__luoi_toi = (t) => {
    dat_chay(false);
    const k = Math.round(t / DT) - buoc;
    const moi = Math.round(MAU_MOI / DT);
    for (let i = 0; i < k && !ket; i++) { tien(1); if (buoc % moi === 0) ghi(); }
    loi_buoc = -1;
    ve_tat_ca();
  };
}
