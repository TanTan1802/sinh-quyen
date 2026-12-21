//// Giới Nấm (Fungi). Nấm không quang hợp và cũng không "ăn" như động vật:
//// chúng tiết enzyme ra ngoài để phân giải chất hữu cơ rồi hấp thụ.
////
//// Ba cách sống chính:
//// - Hoại sinh: phân giải xác thực vật, gỗ mục (linh chi, nấm hương).
//// - Cộng sinh: sống cùng rễ cây (nấm rễ) hoặc côn trùng (nấm mối).
//// - Ký sinh: sống nhờ trên vật chủ sống (đông trùng hạ thảo).
////
//// Phần lớn các loài nấm chưa được IUCN đánh giá, nên để `ChuaXacMinh`.

import gleam/option.{Some}
import sinh_quyen/du_lieu/tao.{nam}
import sinh_quyen/loai.{type Loai, ChuaXacMinh}

pub fn tat_ca() -> List(Loai) {
  [
    nam(
      "linh-chi",
      "Nấm linh chi",
      "Basidiomycota",
      "Agaricomycetes",
      "Polyporales",
      "Ganodermataceae",
      "Ganoderma",
      "lucidum",
      ChuaXacMinh,
      False,
      Some(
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
      ChuaXacMinh,
      False,
      Some(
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
      ChuaXacMinh,
      False,
      Some(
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
      ChuaXacMinh,
      False,
      Some(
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
      ChuaXacMinh,
      False,
      Some(
        "Nấm rễ: cộng sinh với rễ cây rừng, trao khoáng chất lấy đường. Chứa amatoxin, chất độc gây phần lớn các ca tử vong do ăn nhầm nấm. Trông rất giống nấm ăn được.",
      ),
    ),
  ]
}
