// Sinh src/sinh_quyen/du_lieu/bai_viet.gleam từ docs/bai/*.json: bài viết
// chi tiết cho từng loài, dùng chung cho lệnh `xem` và trang web.
//
//   node scripts/tao_bai.mjs        (không cần mạng, không cần build)
//
// Mỗi tệp JSON: { "<mã loài>": { "tom_tat": "...", "muc": [["Tiêu đề", "Nội dung"], ...] } }
import fs from "node:fs";
import { execFileSync } from "node:child_process";

const tat = {};
for (const f of fs.readdirSync("docs/bai").filter((f) => f.endsWith(".json")).sort()) {
  for (const [ma, b] of Object.entries(JSON.parse(fs.readFileSync(`docs/bai/${f}`, "utf8")))) {
    if (tat[ma]) throw new Error(`${ma} có hai bài (${f})`);
    if (!b.tom_tat || !Array.isArray(b.muc) || b.muc.length === 0) throw new Error(`${ma}: thiếu tom_tat hoặc muc`);
    tat[ma] = b;
  }
}
const chu = (s) => JSON.stringify(s);
const dong = Object.keys(tat)
  .sort()
  .map((ma) => {
    const b = tat[ma];
    const muc = b.muc.map(([t, n]) => `      #(${chu(t)}, ${chu(n)}),`).join("\n");
    return `    BaiViet(\n      ma: ${chu(ma)},\n      tom_tat: ${chu(b.tom_tat)},\n      muc: [\n${muc}\n      ],\n    ),`;
  });
fs.writeFileSync(
  "src/sinh_quyen/du_lieu/bai_viet.gleam",
  `//// Bài viết chi tiết cho từng loài. TỆP SINH TỰ ĐỘNG bởi scripts/tao_bai.mjs
//// từ docs/bai/*.json: muốn sửa bài thì sửa JSON rồi chạy lại script.
////
//// Nội dung tổng hợp từ kiến thức phổ thông (Wikipedia, IUCN, Sách Đỏ Việt
//// Nam...) và viết lại bằng tiếng Việt; số liệu là ước lượng làm tròn.

import gleam/list

pub type BaiViet {
  BaiViet(
    ma: String,
    /// Một câu giới thiệu.
    tom_tat: String,
    /// Các mục theo thứ tự: #(tiêu đề, nội dung).
    muc: List(#(String, String)),
  )
}

pub fn tat_ca() -> List(BaiViet) {
  [
${dong.join("\n")}
  ]
}

pub fn cua(ma: String) -> Result(BaiViet, Nil) {
  list.find(tat_ca(), fn(b) { b.ma == ma })
}
`,
);
console.log(`Đã ghi ${dong.length} bài vào src/sinh_quyen/du_lieu/bai_viet.gleam`);

// Định dạng tệp vừa sinh để `gleam format --check` của CI không báo lỗi.
try {
  execFileSync("gleam", ["format", "src/sinh_quyen/du_lieu/bai_viet.gleam"], { stdio: "ignore" });
} catch {
  console.warn("Không chạy được gleam format: nhớ định dạng src/sinh_quyen/du_lieu/bai_viet.gleam trước khi commit.");
}
