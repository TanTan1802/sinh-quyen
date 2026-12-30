// Web Worker: nhận [tên hàm, …đối số], trả { kq } hoặc { loi }.
import { HAM } from "./tinh.js";
onmessage = ({ data: [ten, ...ds] }) => {
  try {
    postMessage({ kq: HAM[ten](...ds) });
  } catch (e) {
    postMessage({ loi: String(e?.stack || e) });
  }
};
