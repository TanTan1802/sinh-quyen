// Sinh src/sinh_quyen/du_lieu/anh.gleam từ docs/anh/nguon.json, để lệnh
// `xem` và trang web biết ảnh, tác giả, giấy phép, liên kết của từng loài.
//
//   node scripts/tao_anh.mjs        (không cần mạng; chạy sau lay_anh / lay_natgeo)
import fs from "node:fs";
import { execFileSync } from "node:child_process";
import * as dl from "../build/dev/javascript/sinh_quyen/sinh_quyen/du_lieu.mjs";
import * as lo from "../build/dev/javascript/sinh_quyen/sinh_quyen/loai.mjs";

const nguon = JSON.parse(fs.readFileSync("docs/anh/nguon.json"));
const chu = (s) => JSON.stringify(s ?? "");
const tam = (t) =>
  `      Tam(tep: ${chu(t.tep)}, tac_gia: ${chu(t.tac_gia)}, giay_phep: ${chu(t.giay_phep)}, ` +
  `link_giay_phep: ${chu(t.link_giay_phep)}, trang: ${chu(t.trang)}, nguon: ${chu(t.nguon)}),`;
const dong = Object.entries(nguon)
  .sort(([a], [b]) => a.localeCompare(b))
  .map(([ma, n]) =>
    `    Anh(\n      ma: ${chu(ma)},\n      anh: [\n${n.anh.map((t) => "  " + tam(t)).join("\n")}\n      ],\n` +
    `      wiki: ${chu(n.wiki)},\n      wiki_vi: ${chu(n.wiki_vi)},\n      natgeo: ${chu(n.natgeo)},\n    ),`,
  );
fs.writeFileSync(
  "src/sinh_quyen/du_lieu/anh.gleam",
  `//// Ảnh thật và nguồn tham khảo của từng loài. TỆP SINH TỰ ĐỘNG bởi
//// scripts/tao_anh.mjs từ docs/anh/nguon.json: đừng sửa tay.
////
//// Ảnh lấy từ dữ liệu mở của iNaturalist (ảnh người quan sát chia sẻ với
//// giấy phép Creative Commons) và Wikimedia Commons. Khi dùng lại phải ghi
//// tác giả và giấy phép như dưới đây; ảnh có "NC" chỉ dùng phi thương mại.
//// National Geographic chỉ có đường dẫn bài viết. Chuỗi rỗng là không có.

import gleam/list

/// Một tấm ảnh.
pub type Tam {
  Tam(
    /// Tên tệp trong docs/anh.
    tep: String,
    tac_gia: String,
    giay_phep: String,
    link_giay_phep: String,
    /// Trang gốc của ảnh (iNaturalist hoặc Commons).
    trang: String,
    /// "iNaturalist" hoặc "Wikimedia Commons".
    nguon: String,
  )
}

pub type Anh {
  Anh(
    ma: String,
    /// Ảnh đầu tiên là ảnh đại diện; có thể rỗng.
    anh: List(Tam),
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

/// Ảnh đại diện của một loài.
pub fn dai_dien(ma: String) -> Result(Tam, Nil) {
  case cua(ma) {
    Ok(Anh(anh: [t, ..], ..)) -> Ok(t)
    _ -> Error(Nil)
  }
}
`,
);
console.log(`Đã ghi ${dong.length} loài vào src/sinh_quyen/du_lieu/anh.gleam`);

// Bảng ảnh trong README, giữa hai dấu mốc: 6 ảnh một hàng, kèm ghi công.
const BAT = "<!-- anh:bat-dau -->", HET = "<!-- anh:het -->";
const readme = fs.readFileSync("README.md", "utf8");
if (readme.includes(BAT)) {
  const co = dl.tat_ca().toArray().filter((l) => nguon[l.ma]?.anh?.length);
  const dd = (l) => nguon[l.ma].anh[0];
  // Mỗi ô dẫn tới trang của loài (docs/loai/<mã>.md, sinh bởi tao_trang_loai.mjs).
  const o = (l) => `<td align="center" width="16%"><a href="docs/loai/${l.ma}.md"><img src="docs/anh/${dd(l).tep}" width="120" alt="${l.ten}"><br><b>${l.ten}</b></a><br><i>${lo.ten_khoa_hoc(l)}</i></td>`;
  const hang = [];
  for (let i = 0; i < co.length; i += 6) hang.push("<tr>" + co.slice(i, i + 6).map(o).join("") + "</tr>");
  const tong = co.reduce((s, l) => s + nguon[l.ma].anh.length, 0);
  const ghi = co.map((l) => `**${l.ten}**: ` + nguon[l.ma].anh.map((t, i) => `[${i + 1}](${t.trang}) ${t.tac_gia}, ${t.giay_phep}`).join("; ")).join(" · ");
  const khoi = `${BAT}\n<table>\n${hang.join("\n")}\n</table>\n\n<details><summary>Tác giả và giấy phép của ${tong} ảnh (${co.length} loài)</summary>\n\n${ghi}\n\n</details>\n${HET}`;
  fs.writeFileSync("README.md", readme.replace(new RegExp(`${BAT}[\\s\\S]*?${HET}`), khoi));
  console.log(`README: bảng ${co.length} ảnh`);
}

// Định dạng tệp vừa sinh để `gleam format --check` của CI không báo lỗi.
try {
  execFileSync("gleam", ["format", "src/sinh_quyen/du_lieu/anh.gleam"], { stdio: "ignore" });
} catch {
  console.warn("Không chạy được gleam format: nhớ định dạng src/sinh_quyen/du_lieu/anh.gleam trước khi commit.");
}
