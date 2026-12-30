// Nhóm Web Worker dùng chung cho cả trang: chia các mẻ tính cho nhiều nhân CPU,
// luồng chính chỉ còn vẽ. Không tạo được Worker thì tính ngay trên luồng chính,
// nhường trình duyệt sau mỗi 40 ms.
//
// Mỗi mẻ mang hạt ngẫu nhiên riêng nên số luồng không làm đổi kết quả.
// Thử với ?luong=N trong địa chỉ (0 = chỉ dùng luồng chính).
import { HAM } from "./tinh.js";

const yeu_cau = Number.parseInt(new URLSearchParams(location.search).get("luong"), 10);
// Chừa một nhân cho luồng chính.
export const so_luong = yeu_cau >= 0 ? Math.min(yeu_cau, 16) : Math.max(1, Math.min(8, (navigator.hardwareConcurrency || 2) - 1));

const nhom = []; // các nhóm việc chưa giao hết
let quay = 0;
let tho = null;
let dang_tai_cho = false;

// Lấy một mẻ, xoay vòng giữa các nhóm để phần nào của trang cũng tiến lên.
function lay() {
  while (nhom.length) {
    quay %= nhom.length;
    const n = nhom[quay];
    const i = n.dung ? undefined : (n.lai.pop() ?? (n.ke < n.viec.length ? n.ke++ : undefined));
    if (i !== undefined) { quay++; return { n, i }; }
    nhom.splice(quay, 1);
  }
  return null;
}

function xong(v, d) {
  const { n, i } = v;
  if (n.dung) return;
  if (d.loi !== undefined) { n.dung = true; n.hong(new Error(d.loi)); return; }
  n.nhan(d.kq, i);
  if (!n.dung && ++n.da === n.viec.length) { n.dung = true; n.hoan(true); }
}

function giao(t) {
  if (t.viec) return;
  t.viec = lay();
  if (t.viec) t.w.postMessage(t.viec.n.viec[t.viec.i]);
}

function tao() {
  tho = [];
  for (let j = 0; j < so_luong; j++) {
    let w;
    try { w = new Worker(new URL("./tho.js", import.meta.url), { type: "module" }); } catch { break; }
    const t = { w, viec: null };
    w.onmessage = ({ data }) => {
      const v = t.viec;
      t.viec = null;
      try { xong(v, data); } finally { giao(t); }
    };
    // Lỗi trong mẻ tính đã được bắt ở tho.js, nên tới đây là không nạp được
    // Worker: bỏ nó và trả mẻ đang giữ về nhóm.
    w.onerror = (e) => {
      e.preventDefault?.();
      w.terminate();
      tho = tho.filter((x) => x !== t);
      if (t.viec) {
        const { n, i } = t.viec;
        t.viec = null;
        if (!n.dung) { n.lai.push(i); if (!nhom.includes(n)) nhom.push(n); }
      }
      phat();
    };
    tho.push(t);
  }
}

function phat() {
  if (!tho) tao();
  if (tho.length) tho.forEach(giao);
  else tai_cho();
}

async function tai_cho() {
  if (dang_tai_cho) return;
  dang_tai_cho = true;
  let moc = performance.now(), v;
  try {
    await new Promise((r) => setTimeout(r, 0));
    while ((v = lay())) {
      const [ten, ...ds] = v.n.viec[v.i];
      let d;
      try { d = { kq: HAM[ten](...ds) }; } catch (e) { d = { loi: String(e?.stack || e) }; }
      xong(v, d);
      if (performance.now() - moc > 40) {
        await new Promise((r) => setTimeout(r, 0));
        moc = performance.now();
      }
    }
  } finally {
    dang_tai_cho = false;
  }
}

/// Chạy các mẻ `viec` = [[tên, …đối số], …]. `nhan(kết quả, chỉ số)` được gọi
/// khi từng mẻ xong, KHÔNG theo thứ tự. Trả về { xong, huy }: `xong` thành true
/// khi mọi mẻ xong, false nếu bị hủy.
export function chay_nhom(viec, nhan) {
  let hoan, hong;
  const p = new Promise((a, b) => { hoan = a; hong = b; });
  const n = { viec, nhan, hoan, hong, ke: 0, da: 0, lai: [], dung: false };
  if (viec.length) { nhom.push(n); phat(); }
  else hoan(true);
  return { xong: p, huy: () => { if (!n.dung) { n.dung = true; hoan(false); } } };
}

/// Chia `tong` lần lặp thành các mẻ [tu, den).
export const chia_me = (tong, co) =>
  Array.from({ length: Math.ceil(tong / co) }, (_, i) => [i * co, Math.min(tong, (i + 1) * co)]);

/// Gộp nhiều lần vẽ liên tiếp thành một, không quá một lần mỗi 40 ms.
export function ve_thua(ve) {
  let hen = null;
  const f = () => { hen ??= setTimeout(() => { hen = null; ve(); }, 40); };
  f.ngay = () => { clearTimeout(hen); hen = null; ve(); };
  f.huy = () => { clearTimeout(hen); hen = null; };
  return f;
}
