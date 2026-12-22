// Thẻ "Các loài": ảnh thật của từng loài (Wikimedia Commons, giấy phép tự
// do), lọc theo giới, mức đe dọa, tìm theo tên; bấm để xem hồ sơ và nguồn.
// Dữ liệu là du_lieu.gleam và du_lieu/anh.gleam đã biên dịch.
import * as dl from "./js/sinh_quyen/sinh_quyen/du_lieu.mjs";
import * as lo from "./js/sinh_quyen/sinh_quyen/loai.mjs";
import * as anh from "./js/sinh_quyen/sinh_quyen/du_lieu/anh.mjs";
import { esc } from "./ve.js";

{
  const $ = (id) => document.getElementById(id);
  const ds = dl.tat_ca().toArray();
  const theo_anh = Object.fromEntries(anh.tat_ca().toArray().map((a) => [a.ma, a]));
  const ten = (ma) => ds.find((l) => l.ma === ma)?.ten ?? ma;
  const gioi = (l) => l.phan_loai.gioi.constructor.name; // DongVat | ThucVat | Nam
  const tt = (l) => l.tinh_trang.constructor.name;
  const song = (l) => lo.dang_song(l);
  const MUC = {
    TuyetChung: ["EX", "Tuyệt chủng"], CucKyNguyCap: ["CR", "Cực kỳ nguy cấp"], NguyCap: ["EN", "Nguy cấp"],
    SapNguyCap: ["VU", "Sắp nguy cấp"], GanBiDeDoa: ["NT", "Gần bị đe dọa"], ItQuanTam: ["LC", "Ít quan tâm"],
    ThieuDuLieu: ["DD", "Thiếu dữ liệu"], ChuaXacMinh: ["?", "Chưa xác minh"],
  };
  // Ảnh nằm ở docs/anh (README dùng chung). Bản gộp một tệp đổi thành "anh/".
  const GOC = "../anh/";
  const BIEU = { DongVat: "🐾", ThucVat: "🌿", Nam: "🍄" };
  const nho = (v) => (v && v.constructor.name === "Some" ? v[0] : null);

  let loc = { gioi: "tat-ca", muc: "", tu: "" };
  const hop = (l) => {
    if (loc.gioi === "tien-su" ? song(l) : loc.gioi !== "tat-ca" && gioi(l) !== loc.gioi) return false;
    if (loc.gioi !== "tien-su" && loc.gioi !== "tat-ca" && !song(l)) return false;
    if (loc.muc === "de-doa" && !["CucKyNguyCap", "NguyCap", "SapNguyCap"].includes(tt(l))) return false;
    if (loc.muc === "dac-huu" && !l.dac_huu_vn) return false;
    if (loc.muc === "co-anh" && !theo_anh[l.ma]?.tep) return false;
    const q = loc.tu.trim().toLowerCase();
    if (q && !(`${l.ten} ${lo.ten_khoa_hoc(l)} ${l.ma} ${l.phan_loai.ho}`.toLowerCase().includes(q))) return false;
    return true;
  };

  function the(l) {
    const a = theo_anh[l.ma];
    const [m] = MUC[tt(l)];
    const hinh = a?.tep
      ? `<img src="${GOC}${esc(a.tep)}" alt="${esc(l.ten)}" loading="lazy" decoding="async">`
      : `<span class="khong-anh" aria-hidden="true">${BIEU[gioi(l)]}</span>`;
    return `<button type="button" class="the-loai" data-ma="${esc(l.ma)}">
      <span class="khung-anh">${hinh}<span class="muc muc-${m === "?" ? "x" : m}" title="${esc(MUC[tt(l)][1])}">${m}</span></span>
      <span class="ten-loai">${esc(l.ten)}${l.dac_huu_vn ? ' <span class="dh" title="Đặc hữu Việt Nam">★</span>' : ""}</span>
      <i>${esc(lo.ten_khoa_hoc(l))}</i></button>`;
  }

  function ve() {
    const hien = ds.filter(hop);
    $("lo-luoi").innerHTML = hien.map(the).join("") || `<p class="ghi-nho">Không có loài nào khớp bộ lọc.</p>`;
    $("lo-dem").textContent = `${hien.length} / ${ds.length} loài · ${hien.filter((l) => theo_anh[l.ma]?.tep).length} có ảnh`;
  }

  const dlg = $("lo-hop");
  function mo(ma) {
    const l = ds.find((x) => x.ma === ma);
    if (!l) return;
    const a = theo_anh[ma] ?? {};
    const p = l.phan_loai;
    const [m, muc] = MUC[tt(l)];
    const an = l.thuc_an.toArray();
    const ghi = nho(l.ghi_chu);
    const lien = [
      a.wiki && `<a href="${esc(a.wiki)}" target="_blank" rel="noopener">Wikipedia</a>`,
      a.wiki_vi && `<a href="${esc(a.wiki_vi)}" target="_blank" rel="noopener">Wikipedia tiếng Việt</a>`,
      a.natgeo && `<a href="${esc(a.natgeo)}" target="_blank" rel="noopener">National Geographic</a>`,
    ].filter(Boolean).join(" · ");
    $("lo-noi-dung").innerHTML = `
      ${a.tep ? `<img class="anh-lon" src="${GOC}${esc(a.tep)}" alt="${esc(l.ten)}">` : `<div class="anh-lon khong-anh">${BIEU[gioi(l)]}</div>`}
      <div class="hs">
        <h2 id="lo-tieu-de">${esc(l.ten)}</h2>
        <p class="kh"><i>${esc(lo.ten_khoa_hoc(l))}</i> · ${esc(p.lop)} · họ ${esc(p.ho)}</p>
        <p><span class="muc muc-${m === "?" ? "x" : m}">${m}</span> ${esc(muc)}${l.dac_huu_vn ? " · ★ đặc hữu Việt Nam" : ""}</p>
        ${an.length ? `<p><b>Ăn:</b> ${an.map((x) => esc(ten(x))).join(", ")}</p>` : ""}
        ${ghi ? `<p>${esc(ghi)}</p>` : ""}
        ${lien ? `<p><b>Đọc thêm:</b> ${lien}</p>` : ""}
        <p class="ghi-anh">${a.tep
          ? `Ảnh: ${esc(a.tac_gia)} · ${a.link_giay_phep ? `<a href="${esc(a.link_giay_phep)}" target="_blank" rel="noopener">${esc(a.giay_phep)}</a>` : esc(a.giay_phep)} · <a href="${esc(a.trang_anh)}" target="_blank" rel="noopener">Wikimedia Commons</a>`
          : "Chưa tìm được ảnh có giấy phép tự do cho loài này."}</p>
        <p class="ghi-anh">Dòng lệnh: <code>gleam run -- xem ${esc(l.ma)}</code></p>
      </div>`;
    dlg.showModal();
  }
  $("lo-luoi").addEventListener("click", (e) => {
    const b = e.target.closest(".the-loai");
    if (b) mo(b.dataset.ma);
  });
  $("lo-dong").addEventListener("click", () => dlg.close());
  dlg.addEventListener("click", (e) => { if (e.target === dlg) dlg.close(); });

  for (const b of document.querySelectorAll("#lo-gioi button")) {
    b.addEventListener("click", () => {
      loc.gioi = b.dataset.gioi;
      for (const c of document.querySelectorAll("#lo-gioi button")) c.setAttribute("aria-pressed", String(c === b));
      ve();
    });
  }
  $("lo-muc").addEventListener("change", (e) => { loc.muc = e.target.value; ve(); });
  $("lo-tim").addEventListener("input", (e) => { loc.tu = e.target.value; ve(); });

  // Số ở đầu trang.
  const sng = ds.filter(song);
  $("lo-so-anh").textContent = ds.filter((l) => theo_anh[l.ma]?.tep).length;
  $("lo-so-anh-ghi").textContent = `trên ${ds.length} loài, giấy phép tự do`;
  $("lo-so-cr").textContent = sng.filter((l) => tt(l) === "CucKyNguyCap").length;
  $("lo-so-dh").textContent = sng.filter((l) => l.dac_huu_vn).length;
  $("lo-so-ts").textContent = ds.filter((l) => !song(l)).length;

  let da_mo = false;
  window.addEventListener("tab", (e) => {
    if (e.detail !== 4 || da_mo) return;
    da_mo = true;
    ve();
  });
}
