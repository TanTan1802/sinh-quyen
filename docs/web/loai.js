// Thẻ "Các loài": ảnh thật của từng loài (iNaturalist, Wikimedia Commons,
// giấy phép Creative Commons), lọc theo giới, mức đe dọa, tìm theo tên; bấm
// để xem bộ ảnh, bài viết chi tiết và nguồn. Dữ liệu là du_lieu.gleam,
// du_lieu/anh.gleam và du_lieu/bai_viet.gleam đã biên dịch.
import * as dl from "./js/sinh_quyen/sinh_quyen/du_lieu.mjs";
import * as lo from "./js/sinh_quyen/sinh_quyen/loai.mjs";
import * as anh from "./js/sinh_quyen/sinh_quyen/du_lieu/anh.mjs";
import * as bv from "./js/sinh_quyen/sinh_quyen/du_lieu/bai_viet.mjs";
import * as bvn from "./js/sinh_quyen/sinh_quyen/du_lieu/bao_ve_vn.mjs";
import * as dc from "./js/sinh_quyen/sinh_quyen/dia_chat.mjs";
import { Some } from "./js/gleam_stdlib/gleam/option.mjs";
import { ten_kieu } from "./kieu.js";
import { esc } from "./ve.js";

{
  const $ = (id) => document.getElementById(id);
  const ds = dl.tat_ca().toArray();
  const theo_anh = Object.fromEntries(anh.tat_ca().toArray().map((a) => [a.ma, { ...a, anh: a.anh.toArray() }]));
  const theo_bai = Object.fromEntries(bv.tat_ca().toArray().map((b) => [b.ma, b]));
  const dd = (ma) => theo_anh[ma]?.anh[0];
  // Nhóm bảo vệ theo Phụ lục I, Thông tư 85/2025/TT-BNNMT (du_lieu/bao_ve_vn.gleam).
  const VB = bvn.nguon();
  const theo_bvn = Object.fromEntries(bvn.tat_ca().toArray().map((b) => [b.ma_loai, { ...b, muc: b.muc.toArray() }]));
  const nhom_vn = (ma) => {
    const b = theo_bvn[ma];
    return b ? Math.min(...b.muc.map((m) => m.nhom)) : 0;
  };
  const LA_MA = { 1: "I", 2: "II" };
  const mo_ta_muc = (m) =>
    [`Nhóm ${LA_MA[m.nhom]}`, m.uu_tien && "ưu tiên bảo vệ", m.rung].filter(Boolean).join(" · ") +
    (m.dieu_kien ? ` (${m.dieu_kien})` : "") + `, ${m.phan.toLowerCase()} mục ${m.tt}`;
  // Toàn văn bài viết (viết thường) để ô tìm khớp cả nội dung.
  const chu_bai = (ma) => {
    const b = theo_bai[ma];
    return b ? (b.tom_tat + " " + b.muc.toArray().map((m) => m[0] + " " + m[1]).join(" ")).toLowerCase() : "";
  };
  const ten = (ma) => ds.find((l) => l.ma === ma)?.ten ?? ma;
  const gioi = (l) => ten_kieu(l.phan_loai.gioi); // DongVat | ThucVat | Nam
  const tt = (l) => ten_kieu(l.tinh_trang);
  const song = (l) => lo.dang_song(l);
  const MUC = {
    TuyetChung: ["EX", "Tuyệt chủng"], CucKyNguyCap: ["CR", "Cực kỳ nguy cấp"], NguyCap: ["EN", "Nguy cấp"],
    SapNguyCap: ["VU", "Sắp nguy cấp"], GanBiDeDoa: ["NT", "Gần bị đe dọa"], ItQuanTam: ["LC", "Ít quan tâm"],
    ThieuDuLieu: ["DD", "Thiếu dữ liệu"], ChuaXacMinh: ["?", "Chưa xác minh"],
  };
  // Ảnh nằm ở docs/anh (README dùng chung). Bản gộp một tệp đổi thành "anh/".
  const GOC = "../anh/";
  const BIEU = { DongVat: "🐾", ThucVat: "🌿", Nam: "🍄" };
  const nho = (v) => (v instanceof Some ? v[0] : null);

  let loc = { gioi: "tat-ca", muc: "", tu: "" };
  const hop = (l) => {
    if (loc.gioi === "tien-su" ? song(l) : loc.gioi !== "tat-ca" && gioi(l) !== loc.gioi) return false;
    if (loc.gioi !== "tien-su" && loc.gioi !== "tat-ca" && !song(l)) return false;
    if (loc.muc === "de-doa" && !["CucKyNguyCap", "NguyCap", "SapNguyCap"].includes(tt(l))) return false;
    if (loc.muc === "dac-huu" && !l.dac_huu_vn) return false;
    if (loc.muc === "vn-1" && nhom_vn(l.ma) !== 1) return false;
    if (loc.muc === "vn-12" && !nhom_vn(l.ma)) return false;
    if (loc.muc === "co-anh" && !dd(l.ma)) return false;
    const q = loc.tu.trim().toLowerCase();
    if (q && !(`${l.ten} ${lo.ten_khoa_hoc(l)} ${l.ma} ${l.phan_loai.ho}`.toLowerCase().includes(q) || chu_bai(l.ma).includes(q))) return false;
    return true;
  };

  function the(l) {
    const a = dd(l.ma);
    const [m] = MUC[tt(l)];
    const so = theo_anh[l.ma]?.anh.length ?? 0;
    const hinh = a
      ? `<img src="${GOC}nho/${esc(a.tep)}" alt="${esc(l.ten)}" loading="lazy" decoding="async">${so > 1 ? `<span class="so-anh" title="${so} ảnh">▦ ${so}</span>` : ""}`
      : `<span class="khong-anh" aria-hidden="true">${BIEU[gioi(l)]}</span>`;
    return `<button type="button" class="the-loai" data-ma="${esc(l.ma)}">
      <span class="khung-anh">${hinh}<span class="muc muc-${m === "?" ? "x" : m}" title="${esc(MUC[tt(l)][1])}">${m}</span></span>
      <span class="ten-loai">${esc(l.ten)}${l.dac_huu_vn ? ' <span class="dh" title="Đặc hữu Việt Nam">★</span>' : ""}${nhom_vn(l.ma) ? ` <span class="vn vn-${nhom_vn(l.ma)}" title="Nhóm ${LA_MA[nhom_vn(l.ma)]} bảo vệ tại Việt Nam (TT ${VB.so})">VN ${LA_MA[nhom_vn(l.ma)]}</span>` : ""}</span>
      <i>${esc(lo.ten_khoa_hoc(l))}</i></button>`;
  }

  // Sắp xếp: thứ tự dữ liệu (theo nhóm), tên A–Z, mức đe doạ, hoặc cổ xưa nhất.
  const BAC = ["CucKyNguyCap", "NguyCap", "SapNguyCap", "GanBiDeDoa", "ThieuDuLieu", "ChuaXacMinh", "ItQuanTam", "TuyetChung"];
  const sap = (xs) => {
    const k = $("lo-sap").value;
    if (k === "ten") return [...xs].sort((a, b) => a.ten.localeCompare(b.ten, "vi"));
    if (k === "de-doa") return [...xs].sort((a, b) => BAC.indexOf(tt(a)) - BAC.indexOf(tt(b)));
    if (k === "co") return [...xs].sort((a, b) => dc.khoang(b)[0] - dc.khoang(a)[0]);
    return xs;
  };
  function ve() {
    const hien = sap(ds.filter(hop));
    $("lo-luoi").innerHTML = hien.map(the).join("") || `<p class="ghi-nho">Không có loài nào khớp bộ lọc.</p>`;
    $("lo-dem").textContent = `${hien.length} / ${ds.length} loài · ${hien.filter((l) => dd(l.ma)).length} có ảnh`;
  }

  const dlg = $("lo-hop");
  function mo(ma) {
    const l = ds.find((x) => x.ma === ma);
    if (!l) return;
    const a = theo_anh[ma] ?? {};
    const p = l.phan_loai;
    const [m, muc] = MUC[tt(l)];
    const an = l.thuc_an.toArray();
    const bi_an = ds.filter((x) => x.thuc_an.toArray().includes(ma)).map((x) => x.ma);
    const nut_loai = (ms) => ms.map((x) => `<button type="button" class="lk-loai" data-ma="${esc(x)}">${esc(ten(x))}</button>`).join(", ");
    const ghi = nho(l.ghi_chu);
    const lien = [
      a.wiki && `<a href="${esc(a.wiki)}" target="_blank" rel="noopener">Wikipedia</a>`,
      a.wiki_vi && `<a href="${esc(a.wiki_vi)}" target="_blank" rel="noopener">Wikipedia tiếng Việt</a>`,
      a.natgeo && `<a href="${esc(a.natgeo)}" target="_blank" rel="noopener">National Geographic</a>`,
    ].filter(Boolean).join(" · ");
    const tam = a.anh ?? [];
    const b = theo_bai[ma];
    const ghi_anh = (t) =>
      `Ảnh: ${esc(t.tac_gia)} · ${t.link_giay_phep ? `<a href="${esc(t.link_giay_phep)}" target="_blank" rel="noopener">${esc(t.giay_phep)}</a>` : esc(t.giay_phep)}` +
      ` · <a href="${esc(t.trang)}" target="_blank" rel="noopener">${esc(t.nguon)}</a>`;
    $("lo-noi-dung").innerHTML = `
      <div class="bo-anh">
        ${tam.length ? `<img class="anh-lon" id="lo-anh" src="${GOC}${esc(tam[0].tep)}" alt="${esc(l.ten)}">` : `<div class="anh-lon khong-anh">${BIEU[gioi(l)]}</div>`}
        ${tam.length > 1 ? `<div class="anh-nho" role="group" aria-label="Chọn ảnh">${tam.map((t, i) =>
          `<button type="button" data-i="${i}" aria-pressed="${i === 0}" aria-label="Ảnh ${i + 1}"><img src="${GOC}nho/${esc(t.tep)}" alt="" loading="lazy"></button>`).join("")}</div>` : ""}
        <p class="ghi-anh" id="lo-ghi-anh">${tam.length ? ghi_anh(tam[0]) : "Chưa tìm được ảnh có giấy phép mở cho loài này."}</p>
      </div>
      <div class="hs">
        <h2 id="lo-tieu-de">${esc(l.ten)}</h2>
        <p class="kh"><i>${esc(lo.ten_khoa_hoc(l))}</i> · ${esc(p.lop)} · họ ${esc(p.ho)}</p>
        <p><span class="muc muc-${m === "?" ? "x" : m}">${m}</span> ${esc(muc)}${l.dac_huu_vn ? " · ★ đặc hữu Việt Nam" : ""}</p>
        ${song(l) ? `<p><b>Bảo vệ tại VN:</b> ${theo_bvn[ma]
          ? esc(theo_bvn[ma].muc.map(mo_ta_muc).join("; ")) + (theo_bvn[ma].ghi_chu ? ` <small>(${esc(theo_bvn[ma].ghi_chu)})</small>` : "")
          : "không có tên trong Phụ lục I"} · <a href="${esc(VB.tep_phu_luc)}" target="_blank" rel="noopener">TT ${esc(VB.so)}</a></p>` : ""}
        ${b ? `<p class="tom">${esc(b.tom_tat)}</p>` : ""}
        ${an.length ? `<p><b>Ăn:</b> ${nut_loai(an)}</p>` : ""}
        ${bi_an.length ? `<p><b>Bị ăn bởi:</b> ${nut_loai(bi_an)}</p>` : ""}
        ${ghi ? `<p>💡 ${esc(ghi)}</p>` : ""}
        ${b ? `<div class="bai">${b.muc.toArray().map(([t, n]) => `<h3>${esc(t)}</h3><p>${esc(n)}</p>`).join("")}</div>` : ""}
        ${lien ? `<p><b>Đọc thêm:</b> ${lien}</p>` : ""}
        <p><button type="button" id="lo-chep">🔗 Chép liên kết tới loài này</button> <span class="ghi-nho" id="lo-chep-ghi" aria-live="polite"></span></p>
        <p class="ghi-anh">Dòng lệnh: <code>gleam run -- xem ${esc(l.ma)}</code></p>
      </div>`;
    for (const nut of $("lo-noi-dung").querySelectorAll(".anh-nho button")) {
      nut.addEventListener("click", () => {
        const t = tam[+nut.dataset.i];
        $("lo-anh").src = GOC + t.tep;
        $("lo-ghi-anh").innerHTML = ghi_anh(t);
        for (const c of $("lo-noi-dung").querySelectorAll(".anh-nho button")) c.setAttribute("aria-pressed", String(c === nut));
      });
    }
    for (const nut of $("lo-noi-dung").querySelectorAll(".lk-loai")) nut.addEventListener("click", () => mo(nut.dataset.ma));
    $("lo-chep").addEventListener("click", async () => {
      const url = location.href.split("#")[0] + "#loai/" + ma;
      try {
        await navigator.clipboard.writeText(url);
        $("lo-chep-ghi").textContent = "Đã chép.";
      } catch {
        $("lo-chep-ghi").textContent = url;
      }
    });
    if (!dlg.open) dlg.showModal();
    dlg.scrollTop = 0;
    history.replaceState(null, "", "#loai/" + ma);
  }
  $("lo-luoi").addEventListener("click", (e) => {
    const b = e.target.closest(".the-loai");
    if (b) mo(b.dataset.ma);
  });
  $("lo-dong").addEventListener("click", () => dlg.close());
  // "#loai/<mã>" mở thẳng hồ sơ loài (từ đố vui hoặc đường dẫn chia sẻ).
  const mo_theo_hash = () => {
    const [goc, ma] = location.hash.split("/");
    if (goc === "#loai" && ma && ds.some((l) => l.ma === decodeURIComponent(ma))) mo(decodeURIComponent(ma));
  };
  window.addEventListener("hashchange", () => da_mo && mo_theo_hash());
  dlg.addEventListener("close", () => history.replaceState(null, "", "#loai"));
  // Phím "/" nhảy tới ô tìm (khi đang ở thẻ Các loài và không gõ chữ ở đâu khác).
  document.addEventListener("keydown", (e) => {
    if (e.key !== "/" || dlg.open || $("trang-5").hidden) return;
    if (/^(INPUT|SELECT|TEXTAREA)$/.test(document.activeElement?.tagName)) return;
    e.preventDefault();
    $("lo-tim").focus();
  });
  // Phím ← → đổi ảnh trong bộ ảnh.
  document.addEventListener("keydown", (e) => {
    if (!dlg.open || (e.key !== "ArrowLeft" && e.key !== "ArrowRight")) return;
    const nut = [...$("lo-noi-dung").querySelectorAll(".anh-nho button")];
    if (!nut.length) return;
    const i = nut.findIndex((b) => b.getAttribute("aria-pressed") === "true");
    nut[(i + (e.key === "ArrowRight" ? 1 : -1) + nut.length) % nut.length].click();
    e.preventDefault();
  });
  dlg.addEventListener("click", (e) => { if (e.target === dlg) dlg.close(); });

  for (const b of document.querySelectorAll("#lo-gioi button")) {
    b.addEventListener("click", () => {
      loc.gioi = b.dataset.gioi;
      for (const c of document.querySelectorAll("#lo-gioi button")) c.setAttribute("aria-pressed", String(c === b));
      ve();
    });
  }
  $("lo-muc").addEventListener("change", (e) => { loc.muc = e.target.value; ve(); });
  $("lo-sap").addEventListener("change", ve);
  $("lo-tim").addEventListener("input", (e) => { loc.tu = e.target.value; ve(); });

  // Số ở đầu trang.
  const sng = ds.filter(song);
  $("lo-so-anh").textContent = ds.filter((l) => dd(l.ma)).length;
  $("lo-so-anh-ghi").textContent = `${Object.values(theo_anh).reduce((s, a) => s + a.anh.length, 0)} ảnh · ${ds.length} bài viết`;
  $("lo-so-cr").textContent = sng.filter((l) => tt(l) === "CucKyNguyCap").length;
  $("lo-so-dh").textContent = sng.filter((l) => l.dac_huu_vn).length;
  $("lo-so-ts").textContent = ds.filter((l) => !song(l)).length;

  // Dòng thời gian: trục tuyến tính 538,8 Ma → 0, mỗi loài một hàng.
  const ve_dong_tg = () => {
    const TONG = 538.8;
    const x = (ma) => ((TONG - ma) / TONG) * 100;
    const ky = dc.cac_ky().toArray();
    const loai_tg = ds
      .map((l) => ({ l, k: dc.khoang(l) }))
      .filter(({ l }) => ten_kieu(l.nien_dai) !== "HienDai")
      .sort((a, b) => b.k[0] - a.k[0]);
    const vach = loai_tg.map(({ l, k: [tu, den] }) => {
      const a = dd(l.ma);
      const trai = x(tu), phai = x(den);
      // Nhãn đặt sau thanh; thanh ở nửa phải thì nhãn đặt trước.
      // Thanh dài bắt đầu sát trái (dòng dõi còn sống): nhãn nằm trên thanh.
      const vi_tri = phai < 62 ? `left:calc(${phai}% + 4px)` : trai > 32 ? `right:calc(${100 - trai}% + 4px)` : `left:calc(${trai}% + 6px)`;
      const tren = phai >= 62 && trai <= 32;
      const nhan = `${esc(l.ten)} · ${den > 0 ? `${dc.dinh_dang(tu)}–${dc.dinh_dang(den)}` : `từ ${dc.dinh_dang(tu)}`} tr. năm trước`;
      return `<div class="tg-dong"><span class="tg-thanh${song(l) ? " song" : ""}" style="left:${trai}%;width:${phai - trai}%"></span><button type="button" class="tg-nhan${tren ? " tren" : ""}" data-ma="${esc(l.ma)}" style="${vi_tri}">${a ? `<img src="${GOC}nho/${esc(a.tep)}" alt="" loading="lazy">` : ""}${nhan}</button></div>`;
    });
    const dtc = dc.dai_tuyet_chung().toArray();
    const chet = dtc.map((d) => `<div class="tg-chet" style="left:${x(d.thoi_diem)}%"></div>`);
    const ten_chet = `<div class="tg-chet-ten">${dtc.map((d) => `<span style="left:${x(d.thoi_diem)}%" title="${esc(d.mo_ta)}">${esc(d.ten.split(" (")[0])}</span>`).join("")}</div>`;
    $("tg").innerHTML =
      `<div class="tg-ky">${ky.map((k) => `<div style="width:${((k.bat_dau - k.ket_thuc) / TONG) * 100}%" title="${esc(k.ten)}: ${dc.dinh_dang(k.bat_dau)}–${dc.dinh_dang(k.ket_thuc)} triệu năm trước">${esc(k.ten)}<small>${dc.dinh_dang(k.bat_dau)}</small></div>`).join("")}</div>` +
      ten_chet + vach.join("") + chet.join("");
    // Cùng thời: mọi loài (cả loài hiện đại, sống "từ 0") so với nhau.
    const sx = [...ds].sort((a, b) => dc.khoang(b)[0] - dc.khoang(a)[0]);
    const tuy_chon = sx.map((l) => `<option value="${esc(l.ma)}">${esc(l.ten)}</option>`).join("");
    $("ct-a").innerHTML = tuy_chon;
    $("ct-b").innerHTML = tuy_chon;
    $("ct-a").value = "t-rex";
    $("ct-b").value = "ca-sau-xiem";
    const so_sanh = () => {
      const a = ds.find((l) => l.ma === $("ct-a").value), b = ds.find((l) => l.ma === $("ct-b").value);
      const k = dc.cung_thoi(a, b);
      const tg = (x) => (x === 0 ? "nay" : dc.dinh_dang(x) + " triệu năm trước");
      $("ct-kq").innerHTML = a === b
        ? "Chọn hai loài khác nhau."
        : ten_kieu(k) !== "CungThoi" && k.trieu_nam < 3 && [a, b].some((l) => ten_kieu(l.nien_dai) === "HienDai")
          ? `❓ <b>Chưa đủ dữ liệu.</b> Theo dữ liệu hai loài chỉ cách nhau khoảng ${dc.dinh_dang(k.trieu_nam)} triệu năm, nhưng loài hiện đại không được ghi niên đại hoá thạch (nhiều loài, như hổ, đã có từ vài triệu năm trước), nên có thể chúng từng gặp nhau.`
        : ten_kieu(k) === "CungThoi"
          ? `✅ <b>Có.</b> ${esc(a.ten)} và ${esc(b.ten)} (hoặc dòng dõi của chúng) cùng có mặt từ ${tg(k.tu)} tới ${tg(k.den)}.`
          : `❌ <b>Không.</b> ${esc(a.ten)} và ${esc(b.ten)} cách nhau khoảng <b>${dc.dinh_dang(k.trieu_nam)} triệu năm</b>, không bao giờ gặp nhau.`;
    };
    $("ct-a").addEventListener("change", so_sanh);
    $("ct-b").addEventListener("change", so_sanh);
    so_sanh();
    for (const b of $("tg").querySelectorAll(".tg-nhan")) b.addEventListener("click", () => mo(b.dataset.ma));
  };

  // Loài hôm nay: chọn theo ngày (giờ địa phương) trong số loài có ảnh,
  // nên cả ngày ai mở trang cũng thấy cùng một loài; "Loài khác" xem ngẫu nhiên.
  const co_anh = ds.filter((l) => dd(l.ma));
  const ve_hom_nay = (l) => {
    const a = dd(l.ma), b = theo_bai[l.ma];
    const muc = b ? b.muc.toArray() : [];
    const thu_vi = (muc.find((m) => m[0] === "Có thể bạn chưa biết") ?? muc[muc.length - 1])?.[1];
    const [ma_muc, ten_muc] = MUC[tt(l)];
    $("hom-nay").innerHTML = `
      <img src="${GOC}${esc(a.tep)}" alt="${esc(l.ten)}">
      <div class="nd">
        <div class="nhan">🌱 Loài hôm nay</div>
        <h2>${esc(l.ten)}</h2>
        <p class="kh">${esc(lo.ten_khoa_hoc(l))} · <span class="muc muc-${ma_muc === "?" ? "DD" : ma_muc}">${ma_muc}</span> ${esc(ten_muc)}</p>
        ${b ? `<p>${esc(b.tom_tat)}</p>` : ""}
        ${thu_vi ? `<blockquote>💡 ${esc(thu_vi)}</blockquote>` : ""}
        <div class="hang"><button type="button" id="hn-doc">Đọc bài đầy đủ</button><button type="button" id="hn-khac">↻ Loài khác</button></div>
        <p class="ghi-nho">Ảnh: ${esc(a.tac_gia)} · ${esc(a.giay_phep)}</p>
      </div>`;
    $("hn-doc").addEventListener("click", () => mo(l.ma));
    $("hn-khac").addEventListener("click", () => ve_hom_nay(co_anh[Math.floor(Math.random() * co_anh.length)]));
  };
  const hom_nay = () => {
    const d = new Date();
    const so = d.getFullYear() * 1000 + Math.floor((d - new Date(d.getFullYear(), 0, 1)) / 864e5);
    // Trộn số ngày để hai ngày liền nhau không ra hai loài liền nhau trong danh sách.
    return co_anh[(so * 2654435761) % 4294967296 % co_anh.length];
  };

  let da_mo = false;
  window.addEventListener("tab", (e) => {
    if (e.detail !== 4 || da_mo) return;
    da_mo = true;
    ve();
    ve_dong_tg();
    ve_hom_nay(hom_nay());
    mo_theo_hash();
  });
}
