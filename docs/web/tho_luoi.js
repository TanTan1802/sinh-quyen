// Web Worker riêng của thẻ Lưới 2 chiều: mỗi tin nhắn là một lệnh cho máy.
import { tao_may } from "./luoi_may.js";
const may = tao_may();
onmessage = ({ data }) => {
  try {
    const kq = may(data);
    postMessage({ phien: data.phien, kq }, [kq.mat, kq.tho].filter(Boolean).map((a) => a.buffer));
  } catch (e) {
    postMessage({ phien: data.phien, loi: String(e?.stack || e) });
  }
};
