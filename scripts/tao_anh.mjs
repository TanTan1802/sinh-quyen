// Sinh src/sinh_quyen/du_lieu/anh.gleam từ docs/anh/nguon.json, để lệnh
// `xem` và trang web biết ảnh, tác giả, giấy phép, liên kết của từng loài.
//
//   node scripts/tao_anh.mjs        (không cần mạng; chạy sau lay_anh / lay_natgeo)
import fs from "node:fs";
import * as dl from "../build/dev/javascript/sinh_quyen/sinh_quyen/du_lieu.mjs";
import * as lo from "../build/dev/javascript/sinh_quyen/sinh_quyen/loai.mjs";

const nguon = JSON.parse(fs.readFileSync("docs/anh/nguon.json"));
const chu = (s) => JSON.stringify(s ?? "");
const dong = Object.entries(nguon)
  .sort(([a], [b]) => a.localeCompare(b))
  .map(([ma, n]) =>
    `    Anh(ma: ${chu(ma)}, tep: ${chu(n.anh)}, tac_gia: ${chu(n.tac_gia)}, giay_phep: ${chu(n.giay_phep)}, ` +
    `link_giay_phep: ${chu(n.link_giay_phep)}, trang_anh: ${chu(n.trang)}, wiki: ${chu(n.wiki)}, ` +
    `wiki_vi: ${chu(n.wiki_vi)}, natgeo: ${chu(n.natgeo)}),`,
  );
fs.writeFileSync(
  "src/sinh_quyen/du_lieu/anh.gleam",
  `//// Ảnh thật và nguồn tham khảo của từng loài. TỆP SINH TỰ ĐỘNG bởi
//// scripts/tao_anh.mjs từ docs/anh/nguon.json: đừng sửa tay.
////
//// Ảnh lấy từ Wikimedia Commons, chỉ những ảnh có giấy phép tự do (CC0,
//// phạm vi công cộng, CC BY, CC BY-SA); khi dùng lại phải ghi tác giả và
//// giấy phép như dưới đây. National Geographic chỉ có đường dẫn bài viết.
//// Chuỗi rỗng nghĩa là không có.

import gleam/list

pub type Anh {
  Anh(
    ma: String,
    /// Tên tệp trong docs/anh.
    tep: String,
    tac_gia: String,
    giay_phep: String,
    link_giay_phep: String,
    /// Trang mô tả tệp trên Commons.
    trang_anh: String,
    wiki: String,
    wiki_vi: String,
    natgeo: String,
  )
}

pub fn tat_ca() -> List(Anh) {
  [
${dong.join("\n")}
  ]
}

pub fn cua(ma: String) -> Result(Anh, Nil) {
  list.find(tat_ca(), fn(a) { a.ma == ma })
}
`,
);
console.log(`Đã ghi ${dong.length} loài vào src/sinh_quyen/du_lieu/anh.gleam`);

// Bảng ảnh trong README, giữa hai dấu mốc: 6 ảnh một hàng, kèm ghi công.
const BAT = "<!-- anh:bat-dau -->", HET = "<!-- anh:het -->";
const readme = fs.readFileSync("README.md", "utf8");
if (readme.includes(BAT)) {
  const co = dl.tat_ca().toArray().filter((l) => nguon[l.ma]?.anh);
  const o = (l) => `<td align="center" width="16%"><img src="docs/anh/${l.ma}.jpg" width="120" alt="${l.ten}"><br><b>${l.ten}</b><br><i>${lo.ten_khoa_hoc(l)}</i></td>`;
  const hang = [];
  for (let i = 0; i < co.length; i += 6) hang.push("<tr>" + co.slice(i, i + 6).map(o).join("") + "</tr>");
  const ghi = co.map((l) => `${l.ten}: ${nguon[l.ma].tac_gia}, [${nguon[l.ma].giay_phep}](${nguon[l.ma].trang})`).join(" · ");
  const khoi = `${BAT}\n<table>\n${hang.join("\n")}\n</table>\n\n<details><summary>Tác giả và giấy phép của ${co.length} ảnh</summary>\n\n${ghi}\n\n</details>\n${HET}`;
  fs.writeFileSync("README.md", readme.replace(new RegExp(`${BAT}[\\s\\S]*?${HET}`), khoi));
  console.log(`README: bảng ${co.length} ảnh`);
}
