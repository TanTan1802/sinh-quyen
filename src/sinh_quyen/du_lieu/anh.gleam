//// Ảnh thật và nguồn tham khảo của từng loài. TỆP SINH TỰ ĐỘNG bởi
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
    Anh(
      ma: "bao-hoa-mai",
      tep: "bao-hoa-mai.jpg",
      tac_gia: "Atul.rewild",
      giay_phep: "CC BY-SA 4.0",
      link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0",
      trang_anh: "https://commons.wikimedia.org/wiki/File:Melanistic_leopard_at_Tadoba.jpg",
      wiki: "https://en.wikipedia.org/wiki/Panthera_pardus",
      wiki_vi: "",
      natgeo: "",
    ),
    Anh(
      ma: "gau-ngua",
      tep: "gau-ngua.jpg",
      tac_gia: "Dev Jadiya",
      giay_phep: "CC0",
      link_giay_phep: "http://creativecommons.org/publicdomain/zero/1.0/deed.en",
      trang_anh: "https://commons.wikimedia.org/wiki/File:Demo_of_white_lioness_and_black_beer.jpg",
      wiki: "https://en.wikipedia.org/wiki/Ursus_thibetanus",
      wiki_vi: "",
      natgeo: "",
    ),
    Anh(
      ma: "ho",
      tep: "ho.jpg",
      tac_gia: "Himel140",
      giay_phep: "CC BY-SA 4.0",
      link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0",
      trang_anh: "https://commons.wikimedia.org/wiki/File:HML_8946_(final).jpg",
      wiki: "https://en.wikipedia.org/wiki/Panthera_tigris",
      wiki_vi: "",
      natgeo: "",
    ),
  ]
}

pub fn cua(ma: String) -> Result(Anh, Nil) {
  list.find(tat_ca(), fn(a) { a.ma == ma })
}
