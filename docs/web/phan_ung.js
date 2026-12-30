// Phần "đường cong ăn mồi từ thí nghiệm thật". Dữ liệu (gói R frair) và
// toàn bộ phép khớp hợp lý cực đại, AICc, Juliano là phan_ung.gleam đã biên
// dịch; tệp này lo giao diện, khớp từng mô hình một (nhường trình duyệt giữa
// các mô hình), nhớ kết quả và vẽ.
import * as pu from "./js/sinh_quyen/sinh_quyen/phan_ung.mjs";
import * as ca from "./js/sinh_quyen/sinh_quyen/du_lieu/cho_an.mjs";
import * as dd from "./js/sinh_quyen/sinh_quyen/doc_du_lieu.mjs";
import { Some, None } from "./js/gleam_stdlib/gleam/option.mjs";
import { chay_nhom } from "./nhom_tho.js";
import { MO_HINH as MH, dung_khop } from "./tinh.js";
import { so, esc, khung, duong, tip } from "./ve.js";

{
  const $ = (id) => document.getElementById(id);
  const LUU = "sinh-quyen:phan-ung:v1";
  const CO_SAN = ca.tat_ca().toArray();
  // Bộ dữ liệu của người dùng (nếu có) đứng sau các bộ có sẵn. Khóa nhóm:
  // mã nhóm, thêm "tep/" cho nhóm trong tệp để không trùng.
  let tep = null;
  const khoa = (bo, n) => (bo.ma === "tep" ? "tep/" : "") + n.ma;
  let BO = CO_SAN, NHOM = [];
  const dung_nhom = () => {
    BO = tep ? [...CO_SAN, tep.bo] : CO_SAN;
    NHOM = BO.flatMap((b) => b.nhom.toArray().map((n) => ({ bo: b, n, k: khoa(b, n) })));
  };
  dung_nhom();
  const MO_HINH = [
    { m: MH.I, ma: "I", ngan: "Loại I", ct: "không bão hòa", mau: "var(--xam)", dut: true },
    { m: MH.II, ma: "II", ngan: "Loại II", ct: "Rogers, a hằng", mau: "var(--s0)" },
    { m: MH.III, ma: "III", ngan: "Loại III", ct: "a = b·N₀", mau: "var(--s1)" },
    { m: MH.q, ma: "q", ngan: "Lũy thừa", ct: "a = b·N₀<sup>q</sup>", mau: "var(--s2)" },
  ];
  const ma_cua = (m) => MO_HINH.find((x) => x.m.constructor === m.constructor);
  const ngan = (m) => ma_cua(m).ngan;
  let tt = { nhom: "celticus", noi: null };
  try { tt = { ...tt, ...JSON.parse(localStorage.getItem(LUU) || "{}") }; } catch {}
  if (!NHOM.some((x) => x.k === tt.nhom)) tt.nhom = "celticus";

  // Nút chọn nhóm, gom theo bộ dữ liệu.
  function ve_nut() {
    $("pu-nhom").innerHTML = BO.map((b) =>
      (b.ma === "tep" ? `<p class="ghi" style="margin:4px 0 6px;font-size:13px">📂 ${esc(tep.ten)}</p>` : "") +
      `<div class="nut" role="group" aria-label="${esc(b.ten)}">${b.nhom.toArray().map((n) => `<button type="button" data-nhom="${esc(khoa(b, n))}">${esc(n.ten)}</button>`).join("")}</div>`).join("");
    document.querySelectorAll("#pu-nhom button").forEach((b) => b.addEventListener("click", () => {
      tt = { ...tt, nhom: b.dataset.nhom, noi: null };
      // Nhóm trong tệp không nhớ qua lần mở sau: tệp không được lưu lại.
      if (!tt.nhom.startsWith("tep/")) try { localStorage.setItem(LUU, JSON.stringify({ nhom: tt.nhom })); } catch {}
      chay();
    }));
  }
  ve_nut();

  // ── Dữ liệu của người dùng: đọc trong trình duyệt bằng doc_du_lieu.gleam ──
  const ghi_tep = (html, loi) => {
    const el = $("pu-tep-ghi");
    el.innerHTML = html;
    el.classList.toggle("loi", !!loi);
  };
  const GHI_GOC = $("pu-tep-ghi").innerHTML;
  async function nap_tep(f) {
    if (!f) return;
    if (f.size > 5e6) return ghi_tep(`❌ ${esc(f.name)} quá lớn (${so(f.size / 1e6, 1)} MB); giới hạn 5 MB.`, true);
    const van_ban = await f.text();
    const tv = $("puT").value.trim();
    const t = tv === "" ? new None() : new Some(+tv.replace(",", "."));
    if (tv !== "" && !(+tv.replace(",", ".") > 0)) return ghi_tep("❌ T phải là số giờ > 0.", true);
    const r = dd.doc(f.name, van_ban, t);
    if (!r.isOk()) return ghi_tep("❌ " + esc(r[0]) + "<br>" + GHI_GOC, true);
    for (const k of [...nho.keys()]) if (k.startsWith("tep/")) nho.delete(k);
    const bo = r[0];
    const so_lan = bo.nhom.toArray().reduce((s, n) => s + n.thi_nghiem.toArray().length, 0);
    tep = { bo, ten: f.name, t: bo.thoi_gian };
    dung_nhom();
    ve_nut();
    ghi_tep(`✅ Đã đọc <b>${esc(f.name)}</b>: ${bo.nhom.toArray().length} nhóm, ${so_lan} lần thí nghiệm, T = ${so(bo.thoi_gian, 2)} giờ. ` + GHI_GOC, false);
    tt = { ...tt, nhom: khoa(bo, bo.nhom.toArray()[0]), noi: null };
    da_chay = true;
    chay();
  }
  $("puTep").addEventListener("change", (e) => { nap_tep(e.target.files[0]); e.target.value = ""; });
  // Kéo thả tệp vào nút.
  const nut = document.querySelector(".pu .nut-tep");
  nut.addEventListener("dragover", (e) => { e.preventDefault(); nut.classList.add("keo"); });
  nut.addEventListener("dragleave", () => nut.classList.remove("keo"));
  nut.addEventListener("drop", (e) => { e.preventDefault(); nut.classList.remove("keo"); nap_tep(e.dataTransfer.files[0]); });
  // Tải tệp mẫu: ghi từ bộ dữ liệu có sẵn bằng sang_csv / sang_json.
  $("pu-tep-ghi").addEventListener("click", (e) => {
    const b = e.target.closest("button[data-mau]");
    if (!b) return;
    const json = b.dataset.mau === "json";
    const noi_dung = json ? dd.sang_json(ca.bythotrephes()) : dd.sang_csv(ca.gammarus());
    const a = document.createElement("a");
    a.href = URL.createObjectURL(new Blob([noi_dung], { type: json ? "application/json" : "text/csv" }));
    a.download = json ? "bythotrephes.json" : "gammarus.csv";
    document.body.append(a);
    a.click();
    setTimeout(() => { URL.revokeObjectURL(a.href); a.remove(); }, 0);
  });

  const so_g = (x) => {
    const a = Math.abs(x);
    if (a === 0) return "0";
    const e = Math.floor(Math.log10(a));
    if (e >= 5 || e <= -5) return so(x / 10 ** e, 2).replace("-", "−") + "×10" + String(e).replace(/./g, (c) => ({ "-": "⁻", 0: "⁰", 1: "¹", 2: "²", 3: "³", 4: "⁴", 5: "⁵", 6: "⁶", 7: "⁷", 8: "⁸", 9: "⁹" })[c]);
    return so(x, Math.max(0, Math.min(6, 2 - e))).replace("-", "−");
  };
  const ts_html = (bo, k) => pu.tham_so(k).toArray().map((t) => {
    if (t.ten === "h" && t.gia_tri < 1e-6 * bo.thoi_gian) return "h → 0 <small>(chạm biên: về loại I)</small>";
    const kc = t.duoi.isOk() && t.tren.isOk() ? ` <small>[${so_g(t.duoi[0])}; ${so_g(t.tren[0])}]</small>` : " <small>[—]</small>";
    return `${t.ten} = <b>${so_g(t.gia_tri)}</b>${kc}`;
  }).join(" · ");

  // Kết quả khớp được nhớ theo nhóm: khớp lại Gammarus mất ~2 giây.
  const nho = new Map();
  let nhom = null;
  async function chay() {
    nhom?.huy();
    document.querySelectorAll("#pu-nhom button").forEach((b) => {
      const on = b.dataset.nhom === tt.nhom;
      b.classList.toggle("chon", on);
      b.setAttribute("aria-pressed", String(on));
    });
    const { bo, n, k: kh } = NHOM.find((x) => x.k === tt.nhom);
    $("pu-lenh").textContent = bo.ma === "tep"
      ? `gleam run -- phan-ung tep=${tep.ten} T=${tep.t} nhom=${n.ma}`
      : `gleam run -- phan-ung ${bo.ma} nhom=${n.ma}`;
    let kq = nho.get(kh);
    if (!kq) {
      kq = { khop: [], juliano: pu.juliano(n.thi_nghiem) };
      ve(bo, n, kq, true);
      const du_lieu = n.thi_nghiem.toArray();
      nhom = chay_nhom(MO_HINH.map((x) => ["khop", x.ma, du_lieu, bo.thoi_gian]), (r) => {
        kq.khop.push(dung_khop(r));
        ve(bo, n, kq, kq.khop.length < MO_HINH.length);
      });
      if (!(await nhom.xong)) return;
      nho.set(kh, kq);
    }
    ve(bo, n, kq, false);
  }

  // Như pu.so_sanh: xếp theo AICc, Δ, trọng số Akaike.
  function xep(khop) {
    const ds = [...khop].sort((a, b) => a.aicc - b.aicc);
    if (!ds.length) return [];
    const tong = ds.reduce((s, k) => s + Math.exp(-(k.aicc - ds[0].aicc) / 2), 0);
    return ds.map((k) => ({ k, d: k.aicc - ds[0].aicc, w: Math.exp(-(k.aicc - ds[0].aicc) / 2) / tong }));
  }

  function ve(bo, n, kq, dang) {
    const xh = xep(kq.khop);
    const tn = n.thi_nghiem.toArray();
    $("pu-g").textContent = `${n.ten} · ${tn.length} lần thí nghiệm · ` + (bo.ma === "tep" ? `tệp ${tep.ten}, T = ${so(bo.thoi_gian, 2)} giờ` : `${bo.ke_san} ăn ${bo.con_moi} trong ${so(bo.thoi_gian)} giờ, mồi không thay`) + (dang ? ` · đang khớp ${kq.khop.length}/${MO_HINH.length} mô hình…` : "");
    $("pu-nguon").textContent = "Nguồn dữ liệu: " + bo.nguon.replace(/\.?$/, ".");
    // Số liệu tóm tắt: mô hình tiết kiệm nhất trong ΔAICc ≤ 2.
    if (!dang && xh.length) {
      const gan = xh.filter((x) => x.d <= 2);
      const chon = gan.reduce((a, c) => (c.k.k < a.k.k ? c : a));
      $("pu-tot").textContent = ngan(xh[0].k.mo_hinh);
      $("pu-tot-ghi").textContent = `w = ${so(xh[0].w, 2)}` + (gan.length > 1 ? ` · ${gan.length - 1} mô hình khác trong ΔAICc ≤ 2` : " · bỏ xa các mô hình khác");
      $("pu-chon").textContent = ngan(chon.k.mo_hinh);
      $("pu-chon-ghi").textContent = chon === xh[0] ? "cũng là mô hình ít tham số nhất trong nhóm gần" : `ít tham số hơn, chỉ kém ${so(chon.d, 2)} AICc`;
      const h = pu.thoi_gian_xu_ly(chon.k);
      const co_h = h.isOk() && h[0] > 1e-6 * bo.thoi_gian;
      $("pu-h").textContent = co_h ? so_g(h[0]) + " giờ" : "—";
      $("pu-toi-da").textContent = co_h ? so(bo.thoi_gian / h[0], 1) + " con" : "—";
      $("pu-h-ghi").textContent = co_h ? `mỗi con mồi, theo ${ngan(chon.k.mo_hinh)}` : "mô hình không có thời gian xử lý";
      if (tt.noi === null) tt.noi = ma_cua(chon.k.mo_hinh).ma;
    } else for (const id of ["pu-tot", "pu-chon", "pu-h", "pu-toi-da"]) $(id).textContent = "…";
    // Juliano: dấu hệ số bậc một của hồi quy logistic bậc ba.
    if (kq.juliano.isOk()) {
      const j = kq.juliano[0];
      const b1 = j.he_so.toArray()[1], s1 = j.sai_so.toArray()[1], z = b1 / s1;
      $("pu-jul").innerHTML = `<b>Phép thử Juliano (2001).</b> Hồi quy logistic bậc ba của tỉ lệ bị ăn theo N₀ có hệ số bậc một ${b1 >= 0 ? "+" : "−"}${so(Math.abs(b1), 2)} (z = ${z >= 0 ? "+" : "−"}${so(Math.abs(z), 1)}): ` +
        (z < -1.96 ? "âm rõ, tỉ lệ bị ăn giảm ngay từ mật độ thấp (kiểu loại II)." : z > 1.96 ? "dương rõ, tỉ lệ bị ăn tăng ở mật độ thấp (kiểu loại III)." : `${b1 > 0 ? "dương" : "âm"} nhưng chưa rõ (|z| < 1,96), nghiêng về loại ${b1 > 0 ? "III" : "II"}.`);
    }
    // Bảng xếp hạng.
    $("pu-bang").innerHTML = `<table><thead><tr><th>Mô hình</th><th>−ln L</th><th>k</th><th>AICc</th><th>ΔAICc</th><th>w</th><th style="text-align:left">Tham số (khoảng tin cậy 95%)</th></tr></thead><tbody>` +
      xh.map((x) => {
        const mh = ma_cua(x.k.mo_hinh);
        return `<tr class="pu-hang${mh.ma === tt.noi ? " chon" : ""}" data-ma="${mh.ma}" tabindex="0"><td><i class="pu-o" style="border-top-color:${mh.mau};${mh.dut ? "border-top-style:dashed" : ""}"></i>${mh.ngan}<br><small style="color:var(--ink2)">${mh.ct}</small></td><td>${so(x.k.nll, 2)}</td><td>${x.k.k}</td><td>${so(x.k.aicc, 2)}</td><td>${so(x.d, 2)}</td><td>${so(x.w, 3)}</td><td style="text-align:left">${ts_html(bo, x.k)}</td></tr>`;
      }).join("") + `</tbody></table>`;
    document.querySelectorAll("#pu-bang tr.pu-hang").forEach((r) => {
      const chon = () => { tt.noi = r.dataset.ma; ve(bo, n, kq, dang); };
      r.addEventListener("click", chon);
      r.addEventListener("keydown", (e) => { if (e.key === "Enter" || e.key === " ") { e.preventDefault(); chon(); } });
    });
    ve_bieu_do(bo, n, kq);
  }

  function ve_bieu_do(bo, n, kq) {
    const svg = $("bd-pu");
    if (!svg.getClientRects().length) return;
    const tn = n.thi_nghiem.toArray();
    const n_lon = Math.max(...tn.map((d) => d[0])), y_lon = Math.max(...tn.map((d) => d[1]));
    // Trục tung chứa cả dữ liệu lẫn mọi đường cong đã khớp.
    const dinh = Math.max(y_lon, ...kq.khop.map((kh) => pu.du_doan(kh.mo_hinh, kh.theta, n_lon * 1.05, bo.thoi_gian)));
    const y_den = Math.ceil((dinh + 0.5) / 5) * 5;
    const k = khung(svg, { cao: 320, x: { tu: 0, den: n_lon * 1.05 }, y: { tu: 0, den: y_den }, nhanX: "số mồi ban đầu N₀", nhanY: `số bị ăn trong ${so(bo.thoi_gian)} giờ` });
    let s = k.s;
    // Đường Nₑ = N₀: ăn hết.
    const m = Math.min(n_lon * 1.05, y_den);
    s += `<line x1="${k.px(0)}" y1="${k.py(0)}" x2="${k.px(m)}" y2="${k.py(m)}" stroke="var(--xam)" stroke-dasharray="2 4"><title>Ăn hết mọi con mồi</title></line>`;
    const ve_mh = (kh, dam) => {
      const mh = ma_cua(kh.mo_hinh);
      const d = [];
      for (let i = 0; i <= 80; i++) {
        const x = Math.max(0.05, (n_lon * 1.05 * i) / 80);
        d.push([x, pu.du_doan(kh.mo_hinh, kh.theta, x, bo.thoi_gian)]);
      }
      return duong(k, d, "duong" + (dam ? " pu-noi" : " pu-mo"), mh.mau).replace('style="', `style="${mh.dut ? "stroke-dasharray:5 4;" : ""}`);
    };
    for (const kh of kq.khop) if (ma_cua(kh.mo_hinh).ma !== tt.noi) s += ve_mh(kh, false);
    for (const kh of kq.khop) if (ma_cua(kh.mo_hinh).ma === tt.noi) s += ve_mh(kh, true);
    // Trung bình theo mật độ.
    for (const tb of pu.trung_binh_theo_mat_do(n.thi_nghiem).toArray())
      s += `<rect x="${k.px(tb[0]) - 7}" y="${k.py(tb[1]) - 1.5}" width="14" height="3" rx="1.5" style="fill:var(--ink)"><title>N₀ = ${tb[0]}: trung bình ${so(tb[1], 2)} con (${tb[2]} lần)</title></rect>`;
    // Chấm: gộp các lần trùng (N₀, số bị ăn), bán kính theo số lần.
    const dem = new Map();
    for (const [x, y] of tn) dem.set(x + "," + y, (dem.get(x + "," + y) || 0) + 1);
    for (const [kh, c] of dem) {
      const [x, y] = kh.split(",").map(Number);
      s += `<circle class="pu-cham" data-x="${x}" data-y="${y}" data-c="${c}" cx="${k.px(x)}" cy="${k.py(y)}" r="${2.5 + 2 * Math.sqrt(c - 1)}"/>`;
    }
    svg.setAttribute("viewBox", `0 0 ${k.W} ${k.H}`);
    svg.setAttribute("height", k.H);
    svg.innerHTML = s;
    const el = $("tip-pu"), the = svg.parentElement;
    svg.onpointermove = (e) => {
      const c = e.target.closest?.("circle.pu-cham");
      if (!c) { el.style.display = "none"; return; }
      const rr = the.getBoundingClientRect();
      const x = +c.dataset.x;
      const du = kq.khop.map((kh) => `${ngan(kh.mo_hinh)}: <b>${so(pu.du_doan(kh.mo_hinh, kh.theta, x, bo.thoi_gian), 2)}</b>`).join("<br>");
      tip(el, the, e.clientX - rr.left, e.clientY - rr.top, `N₀ = <b>${x}</b>, bị ăn <b>${c.dataset.y}</b> · ${c.dataset.c} lần thí nghiệm<br><small>Kỳ vọng ở N₀ này:</small><br>${du}`);
    };
    svg.onpointerleave = () => (el.style.display = "none");
  }

  // Chỉ khớp khi phần này lọt vào màn hình: Gammarus mất ~2 giây.
  const muc = document.querySelector("section.pu");
  let da_chay = false;
  const bat_dau = () => { if (!da_chay) { da_chay = true; chay(); } };
  if ("IntersectionObserver" in window)
    new IntersectionObserver((e, o) => { if (e.some((x) => x.isIntersecting)) { o.disconnect(); bat_dau(); } }, { rootMargin: "300px" }).observe(muc);
  else bat_dau();
  // Vẽ lại khi mở thẻ Mồi – kẻ săn hoặc khi đổi cỡ.
  const ve_lai = () => {
    const x = NHOM.find((v) => v.k === tt.nhom);
    const kq = nho.get(tt.nhom);
    if (kq) ve(x.bo, x.n, kq, false);
  };
  window.addEventListener("tab", (e) => { if (e.detail === 1) { bat_dau(); ve_lai(); } });
  new ResizeObserver(ve_lai).observe($("bd-pu"));
}
