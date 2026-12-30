// Thẻ "Lưới 2 chiều": hoạt hình sóng xoắn ốc của mồi và kẻ săn trên lưới
// N × N ô. Mô phỏng chạy trong Web Worker (tho_luoi.js, luoi_may.js); tệp này
// ra lệnh cho nó, lo hoạt hình, vẽ và nút bấm.
import * as qt from "./js/sinh_quyen/sinh_quyen/quan_the.mjs";
import * as dl from "./js/sinh_quyen/sinh_quyen/du_lieu.mjs";
import { DT, tao_may } from "./luoi_may.js";
import { so_luong } from "./nhom_tho.js";
import { tham_so_san_moi } from "./tinh.js";
import { so, esc, khung, duong, chu_giai, tip } from "./ve.js";
import { KB } from "./kich_ban.js";

{
  const $ = (id) => document.getElementById(id);
  const loai = dl.tat_ca().toArray();
  const ten = (ma) => loai.find((l) => l.ma === ma)?.ten ?? ma;
  const DC = [0, 0.01, 0.03, 0.1, 0.3, 1, 3];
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
  // Tham số dạng thường, gửi được sang Worker; và dạng của quan_the.gleam.
  const ts_cua = () => {
    const k = kb();
    return { alpha: k.alpha, beta: k.beta, delta: k.delta, gamma: k.gamma, k: tt.k, h: tt.h };
  };
  const tham_so = () => tham_so_san_moi(ts_cua());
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

  // ── Trạng thái nhận từ Worker ────────────────────────────────────
  // luoi = { n, mat, tho }: mật độ [mồi, kẻ săn] từng ô, trải phẳng; null khi
  // cặp loài không có cân bằng chung. san_sang: đã có kết quả đầu tiên.
  let luoi = null, cb = [1, 1], buoc = 0, chuoi = [], da_tha = false, loi = null, ket = null;
  let san_sang = false;
  let chay = true, xem = 0; // 0: mồi, 1: kẻ săn
  const nam = () => buoc * DT;

  // Lệnh được làm lần lượt. Kết quả của phiên cũ (trước khi đổi thiết lập) bị bỏ.
  let phien = 0, dang_tien = false, gui_di = null, lenh_dau = null;
  const cho = []; // { tin, xong } của từng lệnh đã gửi, theo thứ tự; xong(false) = phiên cũ
  function gui(lenh, ds = [], dem_loi = true) {
    gui_di ??= mo_may();
    const tin = { phien, lenh, ds, dem_loi };
    if (lenh === "bat_dau") lenh_dau = tin;
    return new Promise((xong) => { cho.push({ tin, xong }); gui_di(tin); });
  }
  function mo_may() {
    const tai_cho = () => {
      const may = tao_may();
      return (tin) => setTimeout(() => nhan({ phien: tin.phien, kq: may(tin) }), 0);
    };
    if (so_luong === 0) return tai_cho();
    let w;
    try { w = new Worker(new URL("./tho_luoi.js", import.meta.url), { type: "module" }); } catch { return tai_cho(); }
    w.onmessage = ({ data }) => nhan(data);
    // Lỗi khi tính đã được bắt ở tho_luoi.js, nên đây là không nạp được Worker:
    // tính trên luồng chính, làm lại các lệnh còn chờ (kể từ đầu phiên).
    w.onerror = (e) => {
      e.preventDefault?.();
      w.terminate();
      gui_di = tai_cho();
      if (cho[0]?.tin.lenh !== "bat_dau") cho.unshift({ tin: lenh_dau, xong: () => {} });
      for (const c of cho) gui_di(c.tin);
    };
    return (tin) => w.postMessage(tin);
  }
  function nhan({ phien: p, kq, loi: hong }) {
    const { xong } = cho.shift();
    if (hong) throw new Error(hong);
    if (p === phien) {
      dat_kq(kq);
      dang_tien = false;
    }
    xong(p === phien);
  }
  function dat_kq(kq) {
    luoi = kq.mat && { n: kq.n, mat: kq.mat, tho: kq.tho ?? kq.mat };
    buoc = kq.buoc;
    no = Math.max(0, no - kq.da);
    if (kq.loi) loi = kq.loi;
    chuoi.push(...kq.them);
    // Giữ tối đa 100 năm gần nhất.
    const cuoi = chuoi.at(-1)?.[0] ?? 0;
    while (chuoi.length && chuoi[0][0] < cuoi - 100 - 1e-9) chuoi.shift();
    ve_lai = true;
    if (kq.ket && !ket) {
      ket = `${ten(kq.ket.loai === "moi" ? kb().moi : kb().san)} mất khỏi mọi ô ở năm ${so(kq.ket.nam, 1)}`;
      if (chay) dat_chay(false);
    }
  }

  function bat_dau() {
    phien++;
    dang_tien = false;
    const c = qt.can_bang(tham_so());
    cb = c.isOk() ? c[0] : [1, 1];
    chuoi = []; da_tha = false; loi = null; ket = null; no = 0;
    gui("bat_dau", [{ n: tt.n, dc: tt.dc, om: tt.om, dau: tt.dau, hat: tt.hat, nhieu: tt.nhieu, p: ts_cua() }]).then((dung) => {
      if (!dung) return;
      san_sang = true;
      ve_tat_ca();
    });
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
    const n = luoi.n;
    nho.width = n; nho.height = n;
    const g = nho.getContext("2d");
    const anh = g.createImageData(n, n);
    const [r1, g1, b1] = bang_mau.s[xem], [r0, g0, b0] = bang_mau.nen;
    const T = tran();
    for (let i = 0, j = xem; i < anh.data.length; j += 2) {
      const v = luoi.mat[j];
      const a = v > 0 ? 0.08 + 0.92 * Math.min(1, v / T) : 0;
      anh.data[i++] = r0 + (r1 - r0) * a;
      anh.data[i++] = g0 + (g1 - g0) * a;
      anh.data[i++] = b0 + (b1 - b0) * a;
      anh.data[i++] = 255;
    }
    g.putImageData(anh, 0, 0);
    const W = Math.round(cv.clientWidth * devicePixelRatio) || 560;
    if (cv.width !== W) { cv.width = W; cv.height = W; }
    const c = cv.getContext("2d");
    c.imageSmoothingEnabled = true;
    c.imageSmoothingQuality = "high";
    c.drawImage(nho, 0, 0, W, W);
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
    if (!san_sang) return;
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
    const qs = qt.on_dinh(tham_so());
    const tinh = qs instanceof qt.KhongOnDinh ? "mỗi ô tự dao động" : qs instanceof qt.HoiTu ? "mỗi ô hội tụ về cân bằng: sóng sẽ tắt dần" : qs instanceof qt.TrungTinh ? "chu kỳ trung tính" : "kẻ săn không thể tồn tại";
    $("lg1").textContent = `${tt.n} × ${tt.n} ô · di cư ${chu_dc(tt.dc)} · ${tinh}${tt.nhieu ? ` · có nhiễu (tau-leap), Ω = ${so(tt.om, 1)} mỗi ô, vẽ trung bình 3 × 3 ô` : " · tất định"} · bấm hoặc chạm vào cánh đồng để thả ${ten(km.san).toLowerCase()}`;
    chu_giai($("lcg1"), [[`${ten(xem === 0 ? km.moi : km.san)}: nhạt = ít, đậm = từ ${so(tran())} trở lên`, xem === 0 ? "var(--s0)" : "var(--s1)"]]);
  }

  function ve_tat_ca() {
    if ($("trang-4").hidden || !san_sang) return;
    ve_lai = false;
    ve_canh_dong();
    ve_chuoi();
    hien_so();
  }

  // ── Hoạt hình ────────────────────────────────────────────────────
  // Mỗi lúc chỉ có một lệnh "tien" đang chạy. Máy chậm thì Worker trả về sau
  // 30 ms với số bước đã kịp làm; trang vẫn mượt, chỉ thời gian trôi chậm lại.
  let truoc = 0, no = 0, ve_lai = false, lan_ve_so = 0, lan_dem_loi = 0;
  function tien_tiep() {
    if (!chay || !san_sang || !luoi || dang_tien || no < 1 || $("trang-4").hidden) return;
    dang_tien = true;
    const bay_gio = performance.now(), dem = bay_gio - lan_dem_loi > 250;
    if (dem) lan_dem_loi = bay_gio;
    gui("tien", [Math.floor(no), 30], dem).then(tien_tiep);
  }
  function khung_hinh(t) {
    requestAnimationFrame(khung_hinh);
    const dt_that = Math.min(0.1, (t - truoc) / 1000 || 0);
    truoc = t;
    if (!san_sang || $("trang-4").hidden) return;
    if (chay && luoi) {
      // Số bước còn nợ, không dồn quá 0,1 giây.
      const moi_giay = +$("l-tocdo").value / DT;
      no = Math.min(no + dt_that * moi_giay, Math.max(1, 0.1 * moi_giay));
      tien_tiep();
    }
    if (!ve_lai) return;
    ve_lai = false;
    ve_canh_dong();
    if (t - lan_ve_so > 250) { lan_ve_so = t; ve_chuoi(); hien_so(); }
  }
  requestAnimationFrame(khung_hinh);

  const dat_chay = (v) => {
    chay = v;
    $("l-chay").textContent = v ? "⏸ Dừng" : "▶ Chạy";
    $("l-chay").setAttribute("aria-pressed", String(v));
    no = 0;
    hien_so();
    // Dừng: đếm lõi xoáy đúng ở bước đang hiện.
    if (!v && san_sang && luoi) gui("tien", [0, 0]).then(ve_tat_ca);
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
    const n = luoi.n;
    const j = Math.floor(((e.clientX - r.left) / r.width) * n);
    const i = Math.floor(((e.clientY - r.top) / r.height) * n);
    return [Math.max(0, Math.min(n - 1, i)), Math.max(0, Math.min(n - 1, j))];
  };
  cv.addEventListener("click", (e) => {
    if (!luoi) return;
    da_tha = true;
    gui("tha", o_tai(e)).then(ve_tat_ca);
  });
  const el1 = $("ltip1"), the1 = cv.parentElement;
  cv.addEventListener("pointermove", (e) => {
    if (!luoi) return;
    const [i, j] = o_tai(e);
    const v = 2 * (i * luoi.n + j), o = [luoi.tho[v], luoi.tho[v + 1]];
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
  window.__luoi_toi = async (t) => {
    if (chay) dat_chay(false);
    await gui("toi", [t]);
    ve_tat_ca();
  };
}
