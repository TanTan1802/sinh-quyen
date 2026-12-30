// Tên kiểu của một giá trị Gleam ("DongVat", "NguyCap", …), tra qua lớp mà các
// module xuất ra. Không dùng constructor.name: khi gộp và nén
// (scripts/gop_web.mjs) tên lớp bị đổi, còn tên xuất thì không.
import * as loai from "./js/sinh_quyen/sinh_quyen/loai.mjs";
import * as dia_chat from "./js/sinh_quyen/sinh_quyen/dia_chat.mjs";

const TEN = new Map([loai, dia_chat].flatMap((m) => Object.entries(m).map(([ten, lop]) => [lop, ten])));

export function ten_kieu(v) {
  const t = TEN.get(v.constructor);
  if (!t) throw new Error("Không biết kiểu này: thêm module của nó vào kieu.js");
  return t;
}
