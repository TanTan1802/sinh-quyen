// Thẻ "Đố vui": đoán loài qua ảnh thật. Mười câu một lượt; ba lựa chọn sai
// lấy ưu tiên từ cùng lớp (rồi cùng giới) để câu hỏi không quá dễ.
// Kỷ lục lưu trong localStorage.
import { ten_kieu } from "./kieu.js";
import * as dl from "./js/sinh_quyen/sinh_quyen/du_lieu.mjs";
import * as lo from "./js/sinh_quyen/sinh_quyen/loai.mjs";
import * as anh from "./js/sinh_quyen/sinh_quyen/du_lieu/anh.mjs";
import * as bv from "./js/sinh_quyen/sinh_quyen/du_lieu/bai_viet.mjs";
import { esc } from "./ve.js";

{
  const $ = (id) => document.getElementById(id);
  const GOC = "../anh/";
  const SO_CAU = 10;
  const ds = dl.tat_ca().toArray();
  const theo_anh = Object.fromEntries(anh.tat_ca().toArray().map((a) => [a.ma, a.anh.toArray()]));
  const theo_bai = Object.fromEntries(bv.tat_ca().toArray().map((b) => [b.ma, b]));
  const gioi = (l) => ten_kieu(l.phan_loai.gioi);
  const lop = (l) => l.phan_loai.lop;
  const de_doa = (l) => ["CucKyNguyCap", "NguyCap", "SapNguyCap"].includes(ten_kieu(l.tinh_trang));
  const co_anh = ds.filter((l) => theo_anh[l.ma]?.length);
  const NHOM = {
    "tat-ca": (l) => lo.dang_song(l),
    DongVat: (l) => lo.dang_song(l) && gioi(l) === "DongVat",
    ThucVat: (l) => lo.dang_song(l) && gioi(l) !== "DongVat",
    vn: (l) => lo.dang_song(l) && (l.dac_huu_vn || de_doa(l)),
    "tien-su": (l) => !lo.dang_song(l),
  };
  const tron = (a) => {
    a = [...a];
    for (let i = a.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [a[i], a[j]] = [a[j], a[i]];
    }
    return a;
  };
  const doc_nhat = () => Number(localStorage.getItem("sq-do-vui") || 0);

  let luot = null;

  const nhieu_sai = (l, kho) => {
    const cung_lop = tron(kho.filter((x) => x !== l && lop(x) === lop(l)));
    const cung_gioi = tron(kho.filter((x) => x !== l && lop(x) !== lop(l) && gioi(x) === gioi(l)));
    const con_lai = tron(co_anh.filter((x) => x !== l && !cung_lop.includes(x) && !cung_gioi.includes(x)));
    return [...cung_lop, ...cung_gioi, ...con_lai].slice(0, 3);
  };

  const bat_dau = () => {
    const kho = co_anh.filter(NHOM[$("dv-nhom").value]);
    const cau = tron(kho).slice(0, SO_CAU).map((l) => {
      const tam = tron(theo_anh[l.ma])[0];
      return { l, tam, chon: tron([l, ...nhieu_sai(l, kho)]) };
    });
    luot = { cau, i: 0, diem: 0, chuoi: 0, xong: false };
    ve();
  };

  const so = () => {
    $("dv-diem").textContent = luot.diem;
    $("dv-diem-ghi").textContent = `trên ${luot.cau.length} câu`;
    $("dv-cau").textContent = `${Math.min(luot.i + 1, luot.cau.length)}/${luot.cau.length}`;
    $("dv-chuoi").textContent = luot.chuoi;
    $("dv-chuoi-ghi").innerHTML = luot.chuoi >= 3 ? "🔥 đang rất tốt" : "&nbsp;";
    $("dv-nhat").textContent = doc_nhat();
  };

  const ve = () => {
    so();
    const c = luot.cau[luot.i];
    $("dv-img").src = GOC + c.tam.tep;
    // Tải trước ảnh câu sau để chuyển câu không phải chờ.
    const sau = luot.cau[luot.i + 1];
    if (sau) new Image().src = GOC + sau.tam.tep;
    $("dv-ghi").innerHTML = "&nbsp;";
    $("dv-giai").innerHTML = "";
    $("dv-chon").innerHTML = c.chon
      .map((x, k) => `<button type="button" data-k="${k}">${esc(x.ten)}<i>${esc(lo.ten_khoa_hoc(x))}</i></button>`)
      .join("");
    for (const b of $("dv-chon").querySelectorAll("button")) b.addEventListener("click", () => tra_loi(Number(b.dataset.k)));
  };

  const tra_loi = (k) => {
    const c = luot.cau[luot.i];
    const dung = c.chon[k] === c.l;
    luot.diem += dung ? 1 : 0;
    luot.chuoi = dung ? luot.chuoi + 1 : 0;
    const nut = [...$("dv-chon").querySelectorAll("button")];
    nut.forEach((b, j) => {
      b.disabled = true;
      if (c.chon[j] === c.l) b.classList.add("dung");
      else if (j === k) b.classList.add("sai");
    });
    const t = c.tam;
    $("dv-ghi").innerHTML = `Ảnh: ${esc(t.tac_gia)} · ${esc(t.giay_phep)} · <a href="${esc(t.trang)}" target="_blank" rel="noopener">${esc(t.nguon)}</a>`;
    const cuoi = luot.i === luot.cau.length - 1;
    if (cuoi && luot.diem > doc_nhat()) localStorage.setItem("sq-do-vui", String(luot.diem));
    so();
    const bai = theo_bai[c.l.ma];
    $("dv-giai").innerHTML = `
      <p><b>${dung ? "✅ Đúng rồi!" : "❌ Chưa đúng."}</b> Đây là <b>${esc(c.l.ten)}</b> (<i>${esc(lo.ten_khoa_hoc(c.l))}</i>).</p>
      ${bai ? `<p>${esc(bai.tom_tat)}</p>` : ""}
      <p><a href="#loai/${esc(c.l.ma)}" class="dv-xem">Đọc bài về ${esc(c.l.ten)} →</a></p>
      ${cuoi
        ? `<p><b>Xong lượt: ${luot.diem}/${luot.cau.length}.</b> ${luot.diem >= 8 ? "Bạn là nhà tự nhiên học thực thụ!" : luot.diem >= 5 ? "Khá lắm, thử thêm lượt nữa nhé." : "Ghé thẻ 📷 Các loài để làm quen rồi quay lại."}</p>
           <button type="button" id="dv-lai">↻ Chơi lượt mới</button>`
        : `<button type="button" id="dv-tiep">Câu tiếp →</button>`}`;
    const tiep = $("dv-tiep") ?? $("dv-lai");
    tiep.addEventListener("click", () => (cuoi ? bat_dau() : (luot.i++, ve())));
    tiep.focus();
  };

  $("dv-nhom").addEventListener("change", bat_dau);
  // Chế độ khó: tên khoa học chỉ hiện sau khi trả lời. Nhớ lựa chọn trên máy.
  const kho = () => document.querySelector(".dv").classList.toggle("kho", $("dv-kho").checked);
  $("dv-kho").checked = localStorage.getItem("sq-do-vui-kho") === "1";
  kho();
  $("dv-kho").addEventListener("change", () => {
    localStorage.setItem("sq-do-vui-kho", $("dv-kho").checked ? "1" : "0");
    kho();
  });
  $("dv-moi").addEventListener("click", bat_dau);
  window.addEventListener("tab", (e) => {
    if (e.detail === 5 && !luot) bat_dau();
  });
}
