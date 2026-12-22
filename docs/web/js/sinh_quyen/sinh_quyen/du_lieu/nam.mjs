import * as $option from "../../../gleam_stdlib/gleam/option.mjs";
import { Some } from "../../../gleam_stdlib/gleam/option.mjs";
import { toList } from "../../gleam.mjs";
import * as $tao from "../../sinh_quyen/du_lieu/tao.mjs";
import { nam } from "../../sinh_quyen/du_lieu/tao.mjs";
import * as $loai from "../../sinh_quyen/loai.mjs";
import { ChuaXacMinh } from "../../sinh_quyen/loai.mjs";

export function tat_ca() {
  return toList([
    nam(
      "linh-chi",
      "Nấm linh chi",
      "Basidiomycota",
      "Agaricomycetes",
      "Polyporales",
      "Ganodermataceae",
      "Ganoderma",
      "lucidum",
      new ChuaXacMinh(),
      false,
      new Some(
        "Hoại sinh trên gỗ mục. Phân giải được lignin, chất làm gỗ cứng mà rất ít sinh vật tiêu hóa nổi. Không có nấm, rừng sẽ ngập trong cây đổ.",
      ),
    ),
    nam(
      "nam-huong",
      "Nấm hương",
      "Basidiomycota",
      "Agaricomycetes",
      "Agaricales",
      "Omphalotaceae",
      "Lentinula",
      "edodes",
      new ChuaXacMinh(),
      false,
      new Some(
        "Hoại sinh trên gỗ, một trong những loài nấm được con người trồng sớm nhất.",
      ),
    ),
    nam(
      "nam-moi",
      "Nấm mối",
      "Basidiomycota",
      "Agaricomycetes",
      "Agaricales",
      "Lyophyllaceae",
      "Termitomyces",
      "eurrhizus",
      new ChuaXacMinh(),
      false,
      new Some(
        "Cộng sinh bắt buộc với mối: chỉ mọc từ tổ mối. Mối mang cỏ khô về 'vườn nấm', nấm phân giải thành thức ăn cho mối. Mùa mưa, quả thể nấm trồi lên mặt đất.",
      ),
    ),
    nam(
      "dong-trung-ha-thao",
      "Đông trùng hạ thảo",
      "Ascomycota",
      "Sordariomycetes",
      "Hypocreales",
      "Cordycipitaceae",
      "Cordyceps",
      "militaris",
      new ChuaXacMinh(),
      false,
      new Some(
        "Ký sinh trên nhộng sâu bướm: sợi nấm ăn dần vật chủ rồi mọc thành quả thể. Loại trồng ở Việt Nam là loài này, khác với Ophiocordyceps sinensis ở cao nguyên Tây Tạng.",
      ),
    ),
    nam(
      "nam-doc-tan-trang",
      "Nấm độc tán trắng",
      "Basidiomycota",
      "Agaricomycetes",
      "Agaricales",
      "Amanitaceae",
      "Amanita",
      "verna",
      new ChuaXacMinh(),
      false,
      new Some(
        "Nấm rễ: cộng sinh với rễ cây rừng, trao khoáng chất lấy đường. Chứa amatoxin, chất độc gây phần lớn các ca tử vong do ăn nhầm nấm. Trông rất giống nấm ăn được.",
      ),
    ),
  ]);
}
