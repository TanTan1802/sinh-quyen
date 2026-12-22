//// Ảnh thật và nguồn tham khảo của từng loài. TỆP SINH TỰ ĐỘNG bởi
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
    Anh(
      ma: "anomalocaris",
      anh: [
        Tam(tep: "anomalocaris.jpg", tac_gia: "Smithsonian NMNH (Anomalocaris canadensis Whiteaves, 1892)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/32cd5569a-762a-45a5-931b-717784d20bc9", nguon: "Smithsonian"),
        Tam(tep: "anomalocaris-2.jpg", tac_gia: "Smithsonian NMNH (Anomalocaris canadensis Whiteaves, 1892)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/32cd5569a-762a-45a5-931b-717784d20bc9", nguon: "Smithsonian"),
        Tam(tep: "anomalocaris-3.jpg", tac_gia: "Smithsonian NMNH (Anomalocaris canadensis Whiteaves, 1892)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/300a82b7b-7a7c-4ced-bb7e-05af392b7031", nguon: "Smithsonian"),
        Tam(tep: "anomalocaris-4.jpg", tac_gia: "Tom Lloyd Evans (@tomlloydevans)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/115674319", nguon: "iNaturalist"),
        Tam(tep: "anomalocaris-5.jpg", tac_gia: "James Telford (@jtelford)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/97189088", nguon: "iNaturalist"),
        Tam(tep: "anomalocaris-6.jpg", tac_gia: "wilderbombyx", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/463203927", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Anomalocaris_canadensis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Anomalocaris+canadensis",
      natgeo: "",
    ),
    Anh(
      ma: "archaeopteris",
      anh: [
        Tam(tep: "archaeopteris.jpg", tac_gia: "Smithsonian NMNH (Archaeopteris macilenta Lesquereux)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3f4eefdcc-106d-484b-a3b2-773aed265f1e", nguon: "Smithsonian"),
        Tam(tep: "archaeopteris-2.jpg", tac_gia: "Smithsonian NMNH (Archaeopteris macilenta Lesquereux)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/370a30ee1-8420-4bef-a3ab-8d08e74cc19b", nguon: "Smithsonian"),
        Tam(tep: "archaeopteris-3.jpg", tac_gia: "Smithsonian NMNH (Archaeopteris macilenta Lesquereux)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3e0af2abb-8247-4260-bea8-38bc89c9d21d", nguon: "Smithsonian"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Archaeopteris_hibernica",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Archaeopteris+hibernica",
      natgeo: "",
    ),
    Anh(
      ma: "archaeopteryx",
      anh: [
        Tam(tep: "archaeopteryx.jpg", tac_gia: "clt74", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/380614773", nguon: "iNaturalist"),
        Tam(tep: "archaeopteryx-2.jpg", tac_gia: "Dewald du Plessis (@dewald2)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/58857902", nguon: "iNaturalist"),
        Tam(tep: "archaeopteryx-3.jpg", tac_gia: "wilderbombyx", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/463209320", nguon: "iNaturalist"),
        Tam(tep: "archaeopteryx-4.jpg", tac_gia: "Emilio Rio (@erior)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/547810594", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Archaeopteryx_lithographica",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Archaeopteryx+lithographica",
      natgeo: "",
    ),
    Anh(
      ma: "bach-qua",
      anh: [
        Tam(tep: "bach-qua.jpg", tac_gia: "桃子 (@tausher)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/205995542", nguon: "iNaturalist"),
        Tam(tep: "bach-qua-2.jpg", tac_gia: "鐦鍆錒/锎钔锕（Man Hoimoon） (@pandahead_hoimoon)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/397250525", nguon: "iNaturalist"),
        Tam(tep: "bach-qua-3.jpg", tac_gia: "leithallb", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/46151598", nguon: "iNaturalist"),
        Tam(tep: "bach-qua-4.jpg", tac_gia: "Douglas Goldman (@douggoldman)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/343545534", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Ginkgo_biloba",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Ginkgo+biloba",
      natgeo: "",
    ),
    Anh(
      ma: "bach-vang",
      anh: [
        Tam(tep: "bach-vang.jpg", tac_gia: "Grzegorz Grzejszczak (@grzegorz_grzejszczak)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/455740924", nguon: "iNaturalist"),
        Tam(tep: "bach-vang-2.jpg", tac_gia: "Grzegorz Grzejszczak (@grzegorz_grzejszczak)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/455754418", nguon: "iNaturalist"),
        Tam(tep: "bach-vang-3.jpg", tac_gia: "photosynthesis_slaps", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/62135604", nguon: "iNaturalist"),
        Tam(tep: "bach-vang-4.jpg", tac_gia: "cicihuang", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/423525148", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Xanthocyparis_vietnamensis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Xanthocyparis+vietnamensis",
      natgeo: "",
    ),
    Anh(
      ma: "bao-gam",
      anh: [
        Tam(tep: "bao-gam.jpg", tac_gia: "Aparajita Datta (@aparajita_datta)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/604099194", nguon: "iNaturalist"),
        Tam(tep: "bao-gam-2.jpg", tac_gia: "Woraphot Bunkhwamdi (@woraphot)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/157727495", nguon: "iNaturalist"),
        Tam(tep: "bao-gam-3.jpg", tac_gia: "Ethan Gilham (@ethangilham)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/340876090", nguon: "iNaturalist"),
        Tam(tep: "bao-gam-4.jpg", tac_gia: "Diogo Sebastião (@diogo_sebas)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/183336702", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Neofelis_nebulosa",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Neofelis+nebulosa",
      natgeo: "https://www.nationalgeographic.com/animals/mammals/facts/clouded-leopard",
    ),
    Anh(
      ma: "bao-hoa-mai",
      anh: [
        Tam(tep: "bao-hoa-mai.jpg", tac_gia: "Ivan Khh (@ivankhh)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/30850975", nguon: "iNaturalist"),
        Tam(tep: "bao-hoa-mai-2.jpg", tac_gia: "Chris Sanders (@cdsanders)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/381046177", nguon: "iNaturalist"),
        Tam(tep: "bao-hoa-mai-3.jpg", tac_gia: "Chris Rehberg | Sydney Birding (@sydneybirding)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/467075183", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Panthera_pardus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Panthera+pardus",
      natgeo: "https://www.nationalgeographic.com/animals/mammals/facts/leopard",
    ),
    Anh(
      ma: "bo-ba-thuy",
      anh: [
        Tam(tep: "bo-ba-thuy.jpg", tac_gia: "Smithsonian NMNH (Paradoxides carens (Barrande, 1846))", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/30bb1cfa6-24e6-4584-9594-95e817eee198", nguon: "Smithsonian"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Paradoxides_paradoxissimus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Paradoxides+paradoxissimus",
      natgeo: "",
    ),
    Anh(
      ma: "bo-bien",
      anh: [
        Tam(tep: "bo-bien.jpg", tac_gia: "Tom Heijnen (@tomheijnen)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/340447312", nguon: "iNaturalist"),
        Tam(tep: "bo-bien-2.jpg", tac_gia: "Philip Precey (@philip_precey)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/449434788", nguon: "iNaturalist"),
        Tam(tep: "bo-bien-3.jpg", tac_gia: "melianie_max_and_asker", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/9229323", nguon: "iNaturalist"),
        Tam(tep: "bo-bien-4.jpg", tac_gia: "guillaumecalcagni", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/432997840", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Dugong_dugon",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Dugong+dugon",
      natgeo: "https://www.nationalgeographic.com/animals/mammals/facts/dugong",
    ),
    Anh(
      ma: "bo-tot",
      anh: [
        Tam(tep: "bo-tot.jpg", tac_gia: "Sushant More (@sushantmore)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/47634273", nguon: "iNaturalist"),
        Tam(tep: "bo-tot-2.jpg", tac_gia: "Ashwin Srinivasan (@ash2016)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/23828198", nguon: "iNaturalist"),
        Tam(tep: "bo-tot-3.jpg", tac_gia: "Ansil B.R. (@ansilbr)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/98267502", nguon: "iNaturalist"),
        Tam(tep: "bo-tot-4.jpg", tac_gia: "Harshad Sharma (@hiway)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/32811662", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Bos_gaurus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Bos+gaurus",
      natgeo: "",
    ),
    Anh(
      ma: "bo-xam",
      anh: [

      ],
      wiki: "https://en.wikipedia.org/wiki/Bos_sauveli",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Bos+sauveli",
      natgeo: "",
    ),
    Anh(
      ma: "buoi",
      anh: [
        Tam(tep: "buoi.jpg", tac_gia: "一颗行走的白菜 (@zoeaa)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/444751041", nguon: "iNaturalist"),
        Tam(tep: "buoi-2.jpg", tac_gia: "Haneesh K M (@haneesh)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/327943596", nguon: "iNaturalist"),
        Tam(tep: "buoi-3.jpg", tac_gia: "Dinesh Valke (@dineshvalke)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/643341077", nguon: "iNaturalist"),
        Tam(tep: "buoi-4.jpg", tac_gia: "Andrew Lai (@andrewlai530)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/450140612", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Citrus_maxima",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Citrus+maxima",
      natgeo: "",
    ),
    Anh(
      ma: "ca-chep",
      anh: [
        Tam(tep: "ca-chep.jpg", tac_gia: "hummer56", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/3133121", nguon: "iNaturalist"),
        Tam(tep: "ca-chep-2.jpg", tac_gia: "Joelle Belmonte (@joelle)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/4248285", nguon: "iNaturalist"),
        Tam(tep: "ca-chep-3.jpg", tac_gia: "Alfonso Gutiérrez Aldana (@poncho)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/1658468", nguon: "iNaturalist"),
        Tam(tep: "ca-chep-4.jpg", tac_gia: "Tim Hite (@hitefamily)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/155163", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Cyprinus_carpio",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Cyprinus+carpio",
      natgeo: "",
    ),
    Anh(
      ma: "ca-map-ho",
      anh: [
        Tam(tep: "ca-map-ho.jpg", tac_gia: "Vsevolod Rudyi (@ruseva)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/293163766", nguon: "iNaturalist"),
        Tam(tep: "ca-map-ho-2.jpg", tac_gia: "Mark Rosenstein (@maractwin)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/8006805", nguon: "iNaturalist"),
        Tam(tep: "ca-map-ho-3.jpg", tac_gia: "Adam Cohen (@cohen)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/92190638", nguon: "iNaturalist"),
        Tam(tep: "ca-map-ho-4.jpg", tac_gia: "Mark Rosenstein (@maractwin)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/8036545", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Galeocerdo_cuvier",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Galeocerdo+cuvier",
      natgeo: "https://www.nationalgeographic.com/animals/fish/facts/tiger-shark",
    ),
    Anh(
      ma: "ca-map-voi",
      anh: [
        Tam(tep: "ca-map-voi.jpg", tac_gia: "B. Phalan (@deboas)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/11105394", nguon: "iNaturalist"),
        Tam(tep: "ca-map-voi-2.jpg", tac_gia: "B. Phalan (@deboas)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/11105204", nguon: "iNaturalist"),
        Tam(tep: "ca-map-voi-3.jpg", tac_gia: "Carlos Domínguez-Rodríguez (@blakesito)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/18967277", nguon: "iNaturalist"),
        Tam(tep: "ca-map-voi-4.jpg", tac_gia: "B. Phalan (@deboas)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/11105320", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Rhincodon_typus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Rhincodon+typus",
      natgeo: "https://www.nationalgeographic.com/animals/fish/facts/whale-shark",
    ),
    Anh(
      ma: "ca-sau-nuoc-man",
      anh: [
        Tam(tep: "ca-sau-nuoc-man.jpg", tac_gia: "coenobita", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/23222940", nguon: "iNaturalist"),
        Tam(tep: "ca-sau-nuoc-man-2.jpg", tac_gia: "Rolf Lawrenz (@rlawrenz)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/33534651", nguon: "iNaturalist"),
        Tam(tep: "ca-sau-nuoc-man-3.jpg", tac_gia: "Thibaud Aronson (@thibaudaronson)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/44276779", nguon: "iNaturalist"),
        Tam(tep: "ca-sau-nuoc-man-4.jpg", tac_gia: "Andrew Thornhill (@andrew_thornhill)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/47781698", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Crocodylus_porosus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Crocodylus+porosus",
      natgeo: "https://www.nationalgeographic.com/animals/reptiles/facts/saltwater-crocodile",
    ),
    Anh(
      ma: "ca-sau-xiem",
      anh: [
        Tam(tep: "ca-sau-xiem.jpg", tac_gia: "James Hunt (@james1203)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/597417898", nguon: "iNaturalist"),
        Tam(tep: "ca-sau-xiem-2.jpg", tac_gia: "Sergey Birds-n-roll (@birds_n_roll)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/250228515", nguon: "iNaturalist"),
        Tam(tep: "ca-sau-xiem-3.jpg", tac_gia: "Next Continent: Wildlife, Photography and Natural History Tours (@nextcontinenttours)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/596535678", nguon: "iNaturalist"),
        Tam(tep: "ca-sau-xiem-4.jpg", tac_gia: "Yuzefovich Alexander (@alexanderyuz)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/42296591", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Crocodylus_siamensis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Crocodylus+siamensis",
      natgeo: "",
    ),
    Anh(
      ma: "ca-thoi-loi",
      anh: [
        Tam(tep: "ca-thoi-loi.jpg", tac_gia: "Jiro Iguchi (@jiroiguchi)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/93763067", nguon: "iNaturalist"),
        Tam(tep: "ca-thoi-loi-2.jpg", tac_gia: "Muhd Nasry (@birdnasfern)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/102603617", nguon: "iNaturalist"),
        Tam(tep: "ca-thoi-loi-3.jpg", tac_gia: "mike_hoit", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/24004177", nguon: "iNaturalist"),
        Tam(tep: "ca-thoi-loi-4.jpg", tac_gia: "Franz Anthony (@franzanth)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/60120216", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Periophthalmodon_schlosseri",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Periophthalmodon+schlosseri",
      natgeo: "",
    ),
    Anh(
      ma: "cam-lai",
      anh: [
        Tam(tep: "cam-lai.jpg", tac_gia: "Sam Hambly (@hamsambly)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/365958800", nguon: "iNaturalist"),
        Tam(tep: "cam-lai-2.jpg", tac_gia: "sugumaran", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/37330738", nguon: "iNaturalist"),
        Tam(tep: "cam-lai-3.jpg", tac_gia: "Steven Chong (@plaintiger)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/340289939", nguon: "iNaturalist"),
        Tam(tep: "cam-lai-4.jpg", tac_gia: "junnkaiii", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/359222296", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Dalbergia_oliveri",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Dalbergia+oliveri",
      natgeo: "",
    ),
    Anh(
      ma: "cha-va-chan-nau",
      anh: [
        Tam(tep: "cha-va-chan-nau.jpg", tac_gia: "Chris Oldnall (@chris_joldnall)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/530059728", nguon: "iNaturalist"),
        Tam(tep: "cha-va-chan-nau-2.jpg", tac_gia: "Long Vu (@longvu_cbes)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/99593716", nguon: "iNaturalist"),
        Tam(tep: "cha-va-chan-nau-3.jpg", tac_gia: "Chris Oldnall (@chris_joldnall)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/365027497", nguon: "iNaturalist"),
        Tam(tep: "cha-va-chan-nau-4.jpg", tac_gia: "the_taxanaut", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/563589333", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Pygathrix_nemaeus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Pygathrix+nemaeus",
      natgeo: "",
    ),
    Anh(
      ma: "chau-chau",
      anh: [
        Tam(tep: "chau-chau.jpg", tac_gia: "Benoit NABHOLZ (@benoitnabholz)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/26297475", nguon: "iNaturalist"),
        Tam(tep: "chau-chau-2.jpg", tac_gia: "Uwe Schneehagen (@schneehagen)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/32260704", nguon: "iNaturalist"),
        Tam(tep: "chau-chau-3.jpg", tac_gia: "Benoit NABHOLZ (@benoitnabholz)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/11785659", nguon: "iNaturalist"),
        Tam(tep: "chau-chau-4.jpg", tac_gia: "Crebassa Jason (@crebassa)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/39319630", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Locusta_migratoria",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Locusta+migratoria",
      natgeo: "",
    ),
    Anh(
      ma: "chim-hong-hoang",
      anh: [
        Tam(tep: "chim-hong-hoang.jpg", tac_gia: "Jay Pruett (@greenjay6)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/175533332", nguon: "iNaturalist"),
        Tam(tep: "chim-hong-hoang-2.jpg", tac_gia: "Jay Pruett (@greenjay6)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/175550314", nguon: "iNaturalist"),
        Tam(tep: "chim-hong-hoang-3.jpg", tac_gia: "Rinzy Wangchuk (@rinzywangchuk)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/20772433", nguon: "iNaturalist"),
        Tam(tep: "chim-hong-hoang-4.jpg", tac_gia: "Adam Kamal (@amkamal12)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/173365322", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Buceros_bicornis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Buceros+bicornis",
      natgeo: "",
    ),
    Anh(
      ma: "chim-hut-mat",
      anh: [
        Tam(tep: "chim-hut-mat.jpg", tac_gia: "scaup", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/67396734", nguon: "iNaturalist"),
        Tam(tep: "chim-hut-mat-2.jpg", tac_gia: "saydelah", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/53104400", nguon: "iNaturalist"),
        Tam(tep: "chim-hut-mat-3.jpg", tac_gia: "Ellen Rykers (@ellerykr)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/26075535", nguon: "iNaturalist"),
        Tam(tep: "chim-hut-mat-4.jpg", tac_gia: "Shawn O'Donnell (@shawnodonnell)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/57222769", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Aethopyga_siparaja",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Aethopyga+siparaja",
      natgeo: "",
    ),
    Anh(
      ma: "cho-soi-lua",
      anh: [
        Tam(tep: "cho-soi-lua.jpg", tac_gia: "Luciano Massa (@lucianomassa)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/487071728", nguon: "iNaturalist"),
        Tam(tep: "cho-soi-lua-2.jpg", tac_gia: "Luciano Massa (@lucianomassa)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/487071731", nguon: "iNaturalist"),
        Tam(tep: "cho-soi-lua-3.jpg", tac_gia: "Morten Ross (@morten)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/224468651", nguon: "iNaturalist"),
        Tam(tep: "cho-soi-lua-4.jpg", tac_gia: "Morten Ross (@morten)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/224468270", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Cuon_alpinus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Cuon+alpinus",
      natgeo: "",
    ),
    Anh(
      ma: "chuoi-rung",
      anh: [
        Tam(tep: "chuoi-rung.jpg", tac_gia: "Marco (@biochinantla)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/54733744", nguon: "iNaturalist"),
        Tam(tep: "chuoi-rung-2.jpg", tac_gia: "andreaarangok", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/55404865", nguon: "iNaturalist"),
        Tam(tep: "chuoi-rung-3.jpg", tac_gia: "Eric Koberle (@ekoberle)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/34452536", nguon: "iNaturalist"),
        Tam(tep: "chuoi-rung-4.jpg", tac_gia: "belyykit", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/42973117", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Musa_acuminata",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Musa+acuminata",
      natgeo: "",
    ),
    Anh(
      ma: "chuot-dong",
      anh: [
        Tam(tep: "chuot-dong.jpg", tac_gia: "Jan Ebr &amp; Ivana Ebrová (@opisska)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/251736773", nguon: "iNaturalist"),
        Tam(tep: "chuot-dong-2.jpg", tac_gia: "Sam Hambly (@hamsambly)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/356964584", nguon: "iNaturalist"),
        Tam(tep: "chuot-dong-3.jpg", tac_gia: "Sam Hambly (@hamsambly)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/356964575", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Rattus_argentiventer",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Rattus+argentiventer",
      natgeo: "",
    ),
    Anh(
      ma: "co-bien",
      anh: [
        Tam(tep: "co-bien.jpg", tac_gia: "budak (@budak)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/307362206", nguon: "iNaturalist"),
        Tam(tep: "co-bien-2.jpg", tac_gia: "budak (@budak)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/21869549", nguon: "iNaturalist"),
        Tam(tep: "co-bien-3.jpg", tac_gia: "Binturong27 (@binturong27)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/154934640", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Enhalus_acoroides",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Enhalus+acoroides",
      natgeo: "",
    ),
    Anh(
      ma: "co-lau",
      anh: [
        Tam(tep: "co-lau.jpg", tac_gia: "Kevin Faccenda (@kevinfaccenda)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/176101911", nguon: "iNaturalist"),
        Tam(tep: "co-lau-2.jpg", tac_gia: "liushengyu (@liushengyu)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/222182630", nguon: "iNaturalist"),
        Tam(tep: "co-lau-3.jpg", tac_gia: "陳界良 (@chiehliangchen)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/163335417", nguon: "iNaturalist"),
        Tam(tep: "co-lau-4.jpg", tac_gia: "Hong (@doggy0406)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/207096987", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Saccharum_spontaneum",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Saccharum+spontaneum",
      natgeo: "",
    ),
    Anh(
      ma: "co-nang",
      anh: [
        Tam(tep: "co-nang.jpg", tac_gia: "scallions", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/559351076", nguon: "iNaturalist"),
        Tam(tep: "co-nang-2.jpg", tac_gia: "pbsg (@plantbrosg)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/350607245", nguon: "iNaturalist"),
        Tam(tep: "co-nang-3.jpg", tac_gia: "長鬃山羊 (@capricornis)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/67761185", nguon: "iNaturalist"),
        Tam(tep: "co-nang-4.jpg", tac_gia: "Kenneth R. Wood (NTBG) (@kenneth_r_wood)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/414000041", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Eleocharis_ochrostachys",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Eleocharis+ochrostachys",
      natgeo: "",
    ),
    Anh(
      ma: "co-thia",
      anh: [
        Tam(tep: "co-thia.jpg", tac_gia: "Tatsutomo Chin (@tatsutomo)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/39032350", nguon: "iNaturalist"),
        Tam(tep: "co-thia-2.jpg", tac_gia: "Tatsutomo Chin (@tatsutomo)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/39507653", nguon: "iNaturalist"),
        Tam(tep: "co-thia-3.jpg", tac_gia: "Tatsutomo Chin (@tatsutomo)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/39111609", nguon: "iNaturalist"),
        Tam(tep: "co-thia-4.jpg", tac_gia: "Salomine Falck (@salominefalck)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/57688333", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Platalea_minor",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Platalea+minor",
      natgeo: "",
    ),
    Anh(
      ma: "co-trang",
      anh: [
        Tam(tep: "co-trang.jpg", tac_gia: "Duarte Frade (@duarte)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/2781173", nguon: "iNaturalist"),
        Tam(tep: "co-trang-2.jpg", tac_gia: "Julien Renoult (@jujurenoult)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/3895030", nguon: "iNaturalist"),
        Tam(tep: "co-trang-3.jpg", tac_gia: "Sterling Sheehy (@sterling)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/554681", nguon: "iNaturalist"),
        Tam(tep: "co-trang-4.jpg", tac_gia: "Duarte Frade (@duarte)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/2854284", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Egretta_garzetta",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Egretta+garzetta",
      natgeo: "",
    ),
    Anh(
      ma: "co-tranh",
      anh: [
        Tam(tep: "co-tranh.jpg", tac_gia: "Cheng-Tao Lin (@mutolisp)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/20938115", nguon: "iNaturalist"),
        Tam(tep: "co-tranh-2.jpg", tac_gia: "Tony Rebelo (@tonyrebelo)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/17363848", nguon: "iNaturalist"),
        Tam(tep: "co-tranh-3.jpg", tac_gia: "harum.koh (@harumkoh)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/7284201", nguon: "iNaturalist"),
        Tam(tep: "co-tranh-4.jpg", tac_gia: "Cheng-Tao Lin (@mutolisp)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/35887902", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Imperata_cylindrica",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Imperata+cylindrica",
      natgeo: "",
    ),
    Anh(
      ma: "cong",
      anh: [
        Tam(tep: "cong.jpg", tac_gia: "Tristan Jobin (@ziggypop74)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/344725333", nguon: "iNaturalist"),
        Tam(tep: "cong-2.jpg", tac_gia: "Andreas Christian Yudhistira (@andreaschristian)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/459437689", nguon: "iNaturalist"),
        Tam(tep: "cong-3.jpg", tac_gia: "Guy Babineau (@guy23)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/468356935", nguon: "iNaturalist"),
        Tam(tep: "cong-4.jpg", tac_gia: "egorbirder", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/588049468", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Pavo_muticus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Pavo+muticus",
      natgeo: "https://www.nationalgeographic.com/animals/birds/facts/peacocks",
    ),
    Anh(
      ma: "cooksonia",
      anh: [
        Tam(tep: "cooksonia.jpg", tac_gia: "Smithsonian NMNH (Cooksonia pertoni)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3a62a31bd-5589-439e-bfbb-48842fb7a3a3", nguon: "Smithsonian"),
        Tam(tep: "cooksonia-2.jpg", tac_gia: "Smithsonian NMNH (Cooksonia pertoni)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3a62a31bd-5589-439e-bfbb-48842fb7a3a3", nguon: "Smithsonian"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Cooksonia_pertoni",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Cooksonia+pertoni",
      natgeo: "",
    ),
    Anh(
      ma: "cu-li-nho",
      anh: [
        Tam(tep: "cu-li-nho.jpg", tac_gia: "Next Continent: Wildlife, Photography and Natural History Tours (@nextcontinenttours)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/568797599", nguon: "iNaturalist"),
        Tam(tep: "cu-li-nho-2.jpg", tac_gia: "Long Vu (@longvu_cbes)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/99592661", nguon: "iNaturalist"),
        Tam(tep: "cu-li-nho-3.jpg", tac_gia: "Yuzefovich Alexander (@alexanderyuz)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/231423238", nguon: "iNaturalist"),
        Tam(tep: "cu-li-nho-4.jpg", tac_gia: "Thành Phan (@thanhphan47)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/652111434", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Nycticebus_pygmaeus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Nycticebus+pygmaeus",
      natgeo: "",
    ),
    Anh(
      ma: "cua-la-duoc",
      anh: [
        Tam(tep: "cua-la-duoc.jpg", tac_gia: "Axl P. (@axl_)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/249957542", nguon: "iNaturalist"),
        Tam(tep: "cua-la-duoc-2.jpg", tac_gia: "mai_tati", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/306439585", nguon: "iNaturalist"),
        Tam(tep: "cua-la-duoc-3.jpg", tac_gia: "Soh Kam Yung (@sohkamyung)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/256736103", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Episesarma_versicolor",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Episesarma+versicolor",
      natgeo: "",
    ),
    Anh(
      ma: "dau-rai",
      anh: [
        Tam(tep: "dau-rai.jpg", tac_gia: "eec (@eec2022)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/175909828", nguon: "iNaturalist"),
        Tam(tep: "dau-rai-2.jpg", tac_gia: "bowterfly", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/259109117", nguon: "iNaturalist"),
        Tam(tep: "dau-rai-3.jpg", tac_gia: "Wangworn Sankamethawee (@wangworn)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/212741669", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Dipterocarpus_alatus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Dipterocarpus+alatus",
      natgeo: "",
    ),
    Anh(
      ma: "dau-tra-beng",
      anh: [
        Tam(tep: "dau-tra-beng.jpg", tac_gia: "Libertad_Jiangtao (@libertad_jiangtao)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/606542990", nguon: "iNaturalist"),
        Tam(tep: "dau-tra-beng-2.jpg", tac_gia: "Thanyarat Sukruan (@thanyarat_bo)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/135675967", nguon: "iNaturalist"),
        Tam(tep: "dau-tra-beng-3.jpg", tac_gia: "Kuo-Hsiang Chien (@kuohsiang)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/627973190", nguon: "iNaturalist"),
        Tam(tep: "dau-tra-beng-4.jpg", tac_gia: "Libertad_Jiangtao (@libertad_jiangtao)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/606543799", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Dipterocarpus_obtusifolius",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Dipterocarpus+obtusifolius",
      natgeo: "",
    ),
    Anh(
      ma: "dieu-hau",
      anh: [
        Tam(tep: "dieu-hau.jpg", tac_gia: "Martin Grimm (@martingrimm)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/4058089", nguon: "iNaturalist"),
        Tam(tep: "dieu-hau-2.jpg", tac_gia: "Sterling Sheehy (@sterling)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/462362", nguon: "iNaturalist"),
        Tam(tep: "dieu-hau-3.jpg", tac_gia: "Sterling Sheehy (@sterling)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/322412", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Milvus_migrans",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Milvus+migrans",
      natgeo: "",
    ),
    Anh(
      ma: "dimetrodon",
      anh: [
        Tam(tep: "dimetrodon.jpg", tac_gia: "Smithsonian NMNH (Dimetrodon grandis Romer & Price, 1940)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3cd79f7de-95dc-4bc6-a624-f577839d13ee", nguon: "Smithsonian"),
        Tam(tep: "dimetrodon-2.jpg", tac_gia: "Smithsonian NMNH (Dimetrodon grandis Romer & Price, 1940)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3cd79f7de-95dc-4bc6-a624-f577839d13ee", nguon: "Smithsonian"),
        Tam(tep: "dimetrodon-3.jpg", tac_gia: "Smithsonian NMNH (Dimetrodon grandis Romer & Price, 1940)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3cd79f7de-95dc-4bc6-a624-f577839d13ee", nguon: "Smithsonian"),
        Tam(tep: "dimetrodon-4.jpg", tac_gia: "Smithsonian NMNH (Dimetrodon limbatus Romer & Price, 1940)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/30e59e96b-eab7-4be6-bd92-6617e1f3e834", nguon: "Smithsonian"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Dimetrodon_limbatus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Dimetrodon+limbatus",
      natgeo: "",
    ),
    Anh(
      ma: "doi-cho-canh-ngan",
      anh: [
        Tam(tep: "doi-cho-canh-ngan.jpg", tac_gia: "Ansil B.R. (@ansilbr)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/96817316", nguon: "iNaturalist"),
        Tam(tep: "doi-cho-canh-ngan-2.jpg", tac_gia: "Ashwin Srinivasan (@ash2016)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/34934990", nguon: "iNaturalist"),
        Tam(tep: "doi-cho-canh-ngan-3.jpg", tac_gia: "jinze", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/238481758", nguon: "iNaturalist"),
        Tam(tep: "doi-cho-canh-ngan-4.jpg", tac_gia: "lingyuetyin", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/128129954", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Cynopterus_sphinx",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Cynopterus+sphinx",
      natgeo: "",
    ),
    Anh(
      ma: "doi-mat-hang",
      anh: [
        Tam(tep: "doi-mat-hang.jpg", tac_gia: "Desita Dyah D A Kusumaningrum (@aozurea)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/63894278", nguon: "iNaturalist"),
        Tam(tep: "doi-mat-hang-2.jpg", tac_gia: "José G. Martínez-Fonseca (@svaldvard)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/473209930", nguon: "iNaturalist"),
        Tam(tep: "doi-mat-hang-3.jpg", tac_gia: "Miranda Octaviana (@mirandaoctaviana)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/229040435", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Eonycteris_spelaea",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Eonycteris+spelaea",
      natgeo: "",
    ),
    Anh(
      ma: "doi-moi",
      anh: [
        Tam(tep: "doi-moi.jpg", tac_gia: "BJ Smit (@bjsmit)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/2683461", nguon: "iNaturalist"),
        Tam(tep: "doi-moi-2.jpg", tac_gia: "BJ Smit (@bjsmit)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/90006", nguon: "iNaturalist"),
        Tam(tep: "doi-moi-3.jpg", tac_gia: "Richard Poort (@rpoort)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/12616763", nguon: "iNaturalist"),
        Tam(tep: "doi-moi-4.jpg", tac_gia: "João Pedro Silva (@jpsilva)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/3427566", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Eretmochelys_imbricata",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Eretmochelys+imbricata",
      natgeo: "https://www.nationalgeographic.com/animals/reptiles/facts/hawksbill-sea-turtle",
    ),
    Anh(
      ma: "dong-trung-ha-thao",
      anh: [
        Tam(tep: "dong-trung-ha-thao.jpg", tac_gia: "Garrett Taylor (@fungee)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/10244280", nguon: "iNaturalist"),
        Tam(tep: "dong-trung-ha-thao-2.jpg", tac_gia: "Eugene Popov (@epopov)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/92928148", nguon: "iNaturalist"),
        Tam(tep: "dong-trung-ha-thao-3.jpg", tac_gia: "Garrett Taylor (@fungee)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/48022809", nguon: "iNaturalist"),
        Tam(tep: "dong-trung-ha-thao-4.jpg", tac_gia: "Björn Sothmann (@bjoerns)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/59552912", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Cordyceps_militaris",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Cordyceps+militaris",
      natgeo: "",
    ),
    Anh(
      ma: "dunkleosteus",
      anh: [
        Tam(tep: "dunkleosteus.jpg", tac_gia: "Smithsonian NMNH (Dunkleosteus terrelli (Newberry))", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3ec33152b-62d5-4288-86fc-7f445189e3ab", nguon: "Smithsonian"),
        Tam(tep: "dunkleosteus-2.jpg", tac_gia: "Smithsonian NMNH (Dunkleosteus terrelli (Newberry))", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3ec33152b-62d5-4288-86fc-7f445189e3ab", nguon: "Smithsonian"),
        Tam(tep: "dunkleosteus-3.jpg", tac_gia: "Collier Sparks (@sardinemachine)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/534768057", nguon: "iNaturalist"),
        Tam(tep: "dunkleosteus-4.jpg", tac_gia: "Adam (@r4ndompers0n)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/554409958", nguon: "iNaturalist"),
        Tam(tep: "dunkleosteus-5.jpg", tac_gia: "sparrowsinn (@sparrowsinn)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/591370333", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Dunkleosteus_terrelli",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Dunkleosteus+terrelli",
      natgeo: "",
    ),
    Anh(
      ma: "duoc",
      anh: [
        Tam(tep: "duoc.jpg", tac_gia: "Thomas Mesaglio (@thebeachcomber)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/284743728", nguon: "iNaturalist"),
        Tam(tep: "duoc-2.jpg", tac_gia: "Philipp (@phiro)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/144169520", nguon: "iNaturalist"),
        Tam(tep: "duoc-3.jpg", tac_gia: "Dinesh Valke (@dineshvalke)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/220625689", nguon: "iNaturalist"),
        Tam(tep: "duoc-4.jpg", tac_gia: "Pete Woodall (@nyoni-pete)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/337028176", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Rhizophora_apiculata",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Rhizophora+apiculata",
      natgeo: "",
    ),
    Anh(
      ma: "duong-xi",
      anh: [
        Tam(tep: "duong-xi.jpg", tac_gia: "Laura Gaudette (@gaudettelaura)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/427984", nguon: "iNaturalist"),
        Tam(tep: "duong-xi-2.jpg", tac_gia: "Laura Gaudette (@gaudettelaura)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/354289", nguon: "iNaturalist"),
        Tam(tep: "duong-xi-3.jpg", tac_gia: "Gena Bentall (@gbentall)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/786135", nguon: "iNaturalist"),
        Tam(tep: "duong-xi-4.jpg", tac_gia: "Todd Plummer (@toddplummer)", giay_phep: "CC BY-NC-SA", link_giay_phep: "https://creativecommons.org/licenses/by-nc-sa/4.0/", trang: "https://www.inaturalist.org/photos/761441", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Pteridium_aquilinum",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Pteridium+aquilinum",
      natgeo: "",
    ),
    Anh(
      ma: "ech-dong",
      anh: [
        Tam(tep: "ech-dong.jpg", tac_gia: "kogia", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/43261", nguon: "iNaturalist"),
        Tam(tep: "ech-dong-2.jpg", tac_gia: "wangleeping", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/34700602", nguon: "iNaturalist"),
        Tam(tep: "ech-dong-3.jpg", tac_gia: "Andrew Pierce (@andrewpierce)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/49863035", nguon: "iNaturalist"),
        Tam(tep: "ech-dong-4.jpg", tac_gia: "Liu JimFood (@liujimfood)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/161276439", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Hoplobatrachus_rugulosus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Hoplobatrachus+rugulosus",
      natgeo: "",
    ),
    Anh(
      ma: "ga-loi-lam",
      anh: [
        Tam(tep: "ga-loi-lam.jpg", tac_gia: "Nico Hernandez (@nickmaz)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/470533260", nguon: "iNaturalist"),
        Tam(tep: "ga-loi-lam-2.jpg", tac_gia: "Se Lena (@se1)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/232136189", nguon: "iNaturalist"),
        Tam(tep: "ga-loi-lam-3.jpg", tac_gia: "Chalon Boesel (@chalon9)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/421835941", nguon: "iNaturalist"),
        Tam(tep: "ga-loi-lam-4.jpg", tac_gia: "rubenbc", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/321554315", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Lophura_edwardsi",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Lophura+edwardsi",
      natgeo: "",
    ),
    Anh(
      ma: "gau-cho",
      anh: [
        Tam(tep: "gau-cho.jpg", tac_gia: "Luca Napelo (@nappe89)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/84760320", nguon: "iNaturalist"),
        Tam(tep: "gau-cho-2.jpg", tac_gia: "dpadley", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/2895462", nguon: "iNaturalist"),
        Tam(tep: "gau-cho-3.jpg", tac_gia: "portioid (@portioid)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/8254442", nguon: "iNaturalist"),
        Tam(tep: "gau-cho-4.jpg", tac_gia: "jpbuenorodrigues", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/196484674", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Helarctos_malayanus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Helarctos+malayanus",
      natgeo: "https://www.nationalgeographic.com/animals/mammals/facts/sun-bear",
    ),
    Anh(
      ma: "gau-ngua",
      anh: [
        Tam(tep: "gau-ngua.jpg", tac_gia: "Luca Napelo (@nappe89)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/84760288", nguon: "iNaturalist"),
        Tam(tep: "gau-ngua-2.jpg", tac_gia: "Juggree Chobchai (@juggree_chobchai)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/535305810", nguon: "iNaturalist"),
        Tam(tep: "gau-ngua-3.jpg", tac_gia: "Sandipan Das (@sandipan2001)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/92934895", nguon: "iNaturalist"),
        Tam(tep: "gau-ngua-4.jpg", tac_gia: "Maryse (@rollier)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/260388897", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Ursus_thibetanus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Ursus+thibetanus",
      natgeo: "",
    ),
    Anh(
      ma: "gigantopithecus",
      anh: [

      ],
      wiki: "https://en.wikipedia.org/wiki/Gigantopithecus_blacki",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Gigantopithecus+blacki",
      natgeo: "",
    ),
    Anh(
      ma: "glossopteris",
      anh: [
        Tam(tep: "glossopteris.jpg", tac_gia: "Smithsonian NMNH (Glossopteris occidentalis White)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/33bc67379-63df-4bc9-b57f-88112d95cf58", nguon: "Smithsonian"),
        Tam(tep: "glossopteris-2.jpg", tac_gia: "Smithsonian NMNH (Glossopteris sp)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3b1eb06d6-a2f6-4ced-bdb7-b76b21b22ac1", nguon: "Smithsonian"),
        Tam(tep: "glossopteris-3.jpg", tac_gia: "Smithsonian NMNH (Glossopteris elongata Dana)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/37e18e376-bda1-422f-adf2-05971e465013", nguon: "Smithsonian"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Glossopteris_browniana",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Glossopteris+browniana",
      natgeo: "",
    ),
    Anh(
      ma: "go-do",
      anh: [
        Tam(tep: "go-do.jpg", tac_gia: "Tony Rodd (@tonyrodd)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/480359693", nguon: "iNaturalist"),
        Tam(tep: "go-do-2.jpg", tac_gia: "Eugene Popov (@epopov)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/61584778", nguon: "iNaturalist"),
        Tam(tep: "go-do-3.jpg", tac_gia: "kenhe", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/596429274", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Afzelia_xylocarpa",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Afzelia+xylocarpa",
      natgeo: "",
    ),
    Anh(
      ma: "heo-rung",
      anh: [
        Tam(tep: "heo-rung.jpg", tac_gia: "Mark (@markkir)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/1674894", nguon: "iNaturalist"),
        Tam(tep: "heo-rung-2.jpg", tac_gia: "Hamid Ghanavi (@hamidhrg)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/1961157", nguon: "iNaturalist"),
        Tam(tep: "heo-rung-3.jpg", tac_gia: "Grace Shen (@graceshen)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/6096395", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Sus_scrofa",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Sus+scrofa",
      natgeo: "https://www.nationalgeographic.com/animals/mammals/facts/wild-boar",
    ),
    Anh(
      ma: "ho",
      anh: [
        Tam(tep: "ho.jpg", tac_gia: "Himel140", giay_phep: "CC BY-SA 4.0", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0", trang: "https://commons.wikimedia.org/wiki/File:HML_8946_(final).jpg", nguon: "Wikimedia Commons"),
        Tam(tep: "ho-2.jpg", tac_gia: "Kiloueka (@kiloueka)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/1826212", nguon: "iNaturalist"),
        Tam(tep: "ho-3.jpg", tac_gia: "Kiloueka (@kiloueka)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/1826208", nguon: "iNaturalist"),
        Tam(tep: "ho-4.jpg", tac_gia: "Vivek Patel (@vivek_patel)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/304833803", nguon: "iNaturalist"),
        Tam(tep: "ho-5.jpg", tac_gia: "Kiloueka (@kiloueka)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/1826218", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Panthera_tigris",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Panthera+tigris",
      natgeo: "https://www.nationalgeographic.com/animals/mammals/facts/bengal-tiger",
    ),
    Anh(
      ma: "hoang-dan",
      anh: [
        Tam(tep: "hoang-dan.jpg", tac_gia: "drphuongthaoduoc", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/594569786", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Cupressus_tonkinensis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Cupressus+tonkinensis",
      natgeo: "",
    ),
    Anh(
      ma: "huou-sao",
      anh: [
        Tam(tep: "huou-sao.jpg", tac_gia: "harum.koh (@harumkoh)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/1150351", nguon: "iNaturalist"),
        Tam(tep: "huou-sao-2.jpg", tac_gia: "James Preston Tetlow (@jamestetlow)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/58256932", nguon: "iNaturalist"),
        Tam(tep: "huou-sao-3.jpg", tac_gia: "Dennis White (@yawwhite)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/31156145", nguon: "iNaturalist"),
        Tam(tep: "huou-sao-4.jpg", tac_gia: "onkelgino", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/77043355", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Cervus_nippon",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Cervus+nippon",
      natgeo: "",
    ),
    Anh(
      ma: "ichthyostega",
      anh: [

      ],
      wiki: "https://en.wikipedia.org/wiki/Ichthyostega_stensioei",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Ichthyostega+stensioei",
      natgeo: "",
    ),
    Anh(
      ma: "khi-duoi-dai",
      anh: [
        Tam(tep: "khi-duoi-dai.jpg", tac_gia: "Julien Renoult (@jujurenoult)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/3349252", nguon: "iNaturalist"),
        Tam(tep: "khi-duoi-dai-2.jpg", tac_gia: "budak (@budak)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/7933122", nguon: "iNaturalist"),
        Tam(tep: "khi-duoi-dai-3.jpg", tac_gia: "Carissa G (@carissaaa)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/3542125", nguon: "iNaturalist"),
        Tam(tep: "khi-duoi-dai-4.jpg", tac_gia: "John Dumbacher (@johndumbacher)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/11596199", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Macaca_fascicularis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Macaca+fascicularis",
      natgeo: "",
    ),
    Anh(
      ma: "kien-vang",
      anh: [
        Tam(tep: "kien-vang.jpg", tac_gia: "Kristof Zyskowski (@kristofz)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/13505316", nguon: "iNaturalist"),
        Tam(tep: "kien-vang-2.jpg", tac_gia: "Ryan McMinds (@rmcminds)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/5945742", nguon: "iNaturalist"),
        Tam(tep: "kien-vang-3.jpg", tac_gia: "Lek Khauv (@lek)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/2491210", nguon: "iNaturalist"),
        Tam(tep: "kien-vang-4.jpg", tac_gia: "Vijay Barve (@vijaybarve)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/710468", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Oecophylla_smaragdina",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Oecophylla+smaragdina",
      natgeo: "",
    ),
    Anh(
      ma: "lan-hai-hong",
      anh: [
        Tam(tep: "lan-hai-hong.jpg", tac_gia: "Steven Kurniawidjaja (@neontetraploid)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/5962545", nguon: "iNaturalist"),
        Tam(tep: "lan-hai-hong-2.jpg", tac_gia: "丁洪波 (@bolin-1988)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/488180301", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Paphiopedilum_delenatii",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Paphiopedilum+delenatii",
      natgeo: "",
    ),
    Anh(
      ma: "lepidodendron",
      anh: [
        Tam(tep: "lepidodendron.jpg", tac_gia: "Smithsonian NMNH (Lepidodendron rimosum Sternberg)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3a7d4aaa7-25f0-4a7a-8483-9e3c433e0864", nguon: "Smithsonian"),
        Tam(tep: "lepidodendron-2.jpg", tac_gia: "Smithsonian NMNH (Lepidodendron brittsii Lesquereux)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3560e0c79-73c5-4576-9618-d6f5c4d6c09e", nguon: "Smithsonian"),
        Tam(tep: "lepidodendron-3.jpg", tac_gia: "Smithsonian NMNH (Lepidodendron lanceolatum Lesquereux)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/31570a320-647e-49d8-ae4f-73917b8ab02e", nguon: "Smithsonian"),
        Tam(tep: "lepidodendron-4.jpg", tac_gia: "Matt Schultz (@matthias55)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/47974443", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Lepidodendron_aculeatum",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Lepidodendron+aculeatum",
      natgeo: "",
    ),
    Anh(
      ma: "lim-xanh",
      anh: [
        Tam(tep: "lim-xanh.jpg", tac_gia: "江国彬 (@gbno)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/394710626", nguon: "iNaturalist"),
        Tam(tep: "lim-xanh-2.jpg", tac_gia: "鐦鍆錒/锎钔锕（Man Hoimoon） (@pandahead_hoimoon)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/602967705", nguon: "iNaturalist"),
        Tam(tep: "lim-xanh-3.jpg", tac_gia: "Agnes Trekker (@agnestrekker)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/430676500", nguon: "iNaturalist"),
        Tam(tep: "lim-xanh-4.jpg", tac_gia: "ecolanbo", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/595200925", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Erythrophleum_fordii",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Erythrophleum+fordii",
      natgeo: "",
    ),
    Anh(
      ma: "linh-chi",
      anh: [
        Tam(tep: "linh-chi.jpg", tac_gia: "Tatiana Strus (@tls-60)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/148504009", nguon: "iNaturalist"),
        Tam(tep: "linh-chi-2.jpg", tac_gia: "Björn Sothmann (@bjoerns)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/48805909", nguon: "iNaturalist"),
        Tam(tep: "linh-chi-3.jpg", tac_gia: "Nico Hernandez (@nickmaz)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/89235250", nguon: "iNaturalist"),
        Tam(tep: "linh-chi-4.jpg", tac_gia: "Nina Filippova (@ninacourlee)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/77028546", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Ganoderma_lucidum",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Ganoderma+lucidum",
      natgeo: "",
    ),
    Anh(
      ma: "lua",
      anh: [
        Tam(tep: "lua.jpg", tac_gia: "Aditya Rao (@adityarrao)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/492154473", nguon: "iNaturalist"),
        Tam(tep: "lua-2.jpg", tac_gia: "Aitor (@agonzalo)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/102782140", nguon: "iNaturalist"),
        Tam(tep: "lua-3.jpg", tac_gia: "labuchejr", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/623527995", nguon: "iNaturalist"),
        Tam(tep: "lua-4.jpg", tac_gia: "Вячеслав Юсупов (@tomegatherion)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/334175706", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Oryza_sativa",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Oryza+sativa",
      natgeo: "",
    ),
    Anh(
      ma: "mam-trang",
      anh: [
        Tam(tep: "mam-trang.jpg", tac_gia: "Tony Rebelo (@tonyrebelo)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/34781889", nguon: "iNaturalist"),
        Tam(tep: "mam-trang-2.jpg", tac_gia: "Lek Khauv (@lek)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/1769408", nguon: "iNaturalist"),
        Tam(tep: "mam-trang-3.jpg", tac_gia: "Thibaud Aronson (@thibaudaronson)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/42378908", nguon: "iNaturalist"),
        Tam(tep: "mam-trang-4.jpg", tac_gia: "Tony Rebelo (@tonyrebelo)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/19265177", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Avicennia_marina",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Avicennia+marina",
      natgeo: "",
    ),
    Anh(
      ma: "mang-truong-son",
      anh: [
        Tam(tep: "mang-truong-son.jpg", tac_gia: "pfaucher", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/630927122", nguon: "iNaturalist"),
        Tam(tep: "mang-truong-son-2.jpg", tac_gia: "the_taxanaut", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/630854717", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Muntiacus_truongsonensis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Muntiacus+truongsonensis",
      natgeo: "",
    ),
    Anh(
      ma: "megalodon",
      anh: [
        Tam(tep: "megalodon.jpg", tac_gia: "The Vertebrate Pokédex (@thevertebratepokedex)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/555362779", nguon: "iNaturalist"),
        Tam(tep: "megalodon-2.jpg", tac_gia: "jpbuenorodrigues", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/263345825", nguon: "iNaturalist"),
        Tam(tep: "megalodon-3.jpg", tac_gia: "Lloyd Esler (@lloyd_esler)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/251907987", nguon: "iNaturalist"),
        Tam(tep: "megalodon-4.jpg", tac_gia: "Bill Levine (@blevine)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/17635248", nguon: "iNaturalist"),
        Tam(tep: "megalodon-5.jpg", tac_gia: "Smithsonian NMNH (Carcharocles megalodon)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3c58d5a83-ed23-49e1-ba43-a0cc8c0a02d4", nguon: "Smithsonian"),
        Tam(tep: "megalodon-6.jpg", tac_gia: "Smithsonian NMNH (Carcharocles megalodon)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3e76f2f6c-26ad-499f-8f12-aa81733edfa8", nguon: "Smithsonian"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Otodus_megalodon",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Otodus+megalodon",
      natgeo: "",
    ),
    Anh(
      ma: "meganeura",
      anh: [

      ],
      wiki: "https://en.wikipedia.org/wiki/Meganeura_monyi",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Meganeura+monyi",
      natgeo: "",
    ),
    Anh(
      ma: "moi",
      anh: [
        Tam(tep: "moi.jpg", tac_gia: "Licheng Shih (@papilioshih)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/355969053", nguon: "iNaturalist"),
        Tam(tep: "moi-2.jpg", tac_gia: "Licheng Shih (@papilioshih)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/173059863", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Odontotermes_formosanus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Odontotermes+formosanus",
      natgeo: "",
    ),
    Anh(
      ma: "mosasaurus",
      anh: [
        Tam(tep: "mosasaurus.jpg", tac_gia: "Smithsonian NMNH (Mosasaurus conodon (Cope, 1881))", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3c5a7de68-f1ca-47c2-8177-b23818b88b69", nguon: "Smithsonian"),
        Tam(tep: "mosasaurus-2.jpg", tac_gia: "Smithsonian NMNH (Mosasaurus conodon (Cope, 1881))", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3c5a7de68-f1ca-47c2-8177-b23818b88b69", nguon: "Smithsonian"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Mosasaurus_hoffmannii",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Mosasaurus+hoffmannii",
      natgeo: "",
    ),
    Anh(
      ma: "nai",
      anh: [
        Tam(tep: "nai.jpg", tac_gia: "scaup", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/70380188", nguon: "iNaturalist"),
        Tam(tep: "nai-2.jpg", tac_gia: "Ken-ichi Ueda (@kueda)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/52318", nguon: "iNaturalist"),
        Tam(tep: "nai-3.jpg", tac_gia: "Richard Fuller (@rich_fuller)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/15894403", nguon: "iNaturalist"),
        Tam(tep: "nai-4.jpg", tac_gia: "John Brew (@brewbooks)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/62835999", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Rusa_unicolor",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Rusa+unicolor",
      natgeo: "",
    ),
    Anh(
      ma: "nam-doc-tan-trang",
      anh: [
        Tam(tep: "nam-doc-tan-trang.jpg", tac_gia: "Davide Puddu (@davidepuddu)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/12823593", nguon: "iNaturalist"),
        Tam(tep: "nam-doc-tan-trang-2.jpg", tac_gia: "Davide Puddu (@davidepuddu)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/29238677", nguon: "iNaturalist"),
        Tam(tep: "nam-doc-tan-trang-3.jpg", tac_gia: "amots", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/233573170", nguon: "iNaturalist"),
        Tam(tep: "nam-doc-tan-trang-4.jpg", tac_gia: "Nicolas Schwab (@nschwab)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/397269365", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Amanita_verna",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Amanita+verna",
      natgeo: "",
    ),
    Anh(
      ma: "nam-huong",
      anh: [
        Tam(tep: "nam-huong.jpg", tac_gia: "Nina Filippova (@ninacourlee)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/152920444", nguon: "iNaturalist"),
        Tam(tep: "nam-huong-2.jpg", tac_gia: "Nina Filippova (@ninacourlee)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/152912573", nguon: "iNaturalist"),
        Tam(tep: "nam-huong-3.jpg", tac_gia: "Masaki Hamaguchi (@masaki_hamaguchi)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/557574776", nguon: "iNaturalist"),
        Tam(tep: "nam-huong-4.jpg", tac_gia: "kenhe", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/596961703", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Lentinula_edodes",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Lentinula+edodes",
      natgeo: "",
    ),
    Anh(
      ma: "nam-moi",
      anh: [
        Tam(tep: "nam-moi.jpg", tac_gia: "Huang,Yu-Shiang (@yuluhuang)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/208420977", nguon: "iNaturalist"),
        Tam(tep: "nam-moi-2.jpg", tac_gia: "anneanitakuo (@anneanitakuo)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/243616567", nguon: "iNaturalist"),
        Tam(tep: "nam-moi-3.jpg", tac_gia: "Cho Fungi (@chofungi)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/316143134", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Termitomyces_eurrhizus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Termitomyces+eurrhizus",
      natgeo: "",
    ),
    Anh(
      ma: "nam-re-lan",
      anh: [
        Tam(tep: "nam-re-lan.jpg", tac_gia: "rodrimarquez", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/398970633", nguon: "iNaturalist"),
        Tam(tep: "nam-re-lan-2.jpg", tac_gia: "rodrimarquez", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/340454339", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Tulasnella_calospora",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Tulasnella+calospora",
      natgeo: "",
    ),
    Anh(
      ma: "nap-am",
      anh: [
        Tam(tep: "nap-am.jpg", tac_gia: "Oleg Kosterin (@oleg_kosterin)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/59374064", nguon: "iNaturalist"),
        Tam(tep: "nap-am-2.jpg", tac_gia: "Ryan McMinds (@rmcminds)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/28483519", nguon: "iNaturalist"),
        Tam(tep: "nap-am-3.jpg", tac_gia: "leithallb", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/110260904", nguon: "iNaturalist"),
        Tam(tep: "nap-am-4.jpg", tac_gia: "emanon", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/109449350", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Nepenthes_mirabilis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Nepenthes+mirabilis",
      natgeo: "",
    ),
    Anh(
      ma: "nghien",
      anh: [
        Tam(tep: "nghien.jpg", tac_gia: "王以悉 (@yixiwang)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/620816709", nguon: "iNaturalist (chưa xác minh loài)"),
        Tam(tep: "nghien-2.jpg", tac_gia: "niveum", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/509979963", nguon: "iNaturalist (chưa xác minh loài)"),
        Tam(tep: "nghien-3.jpg", tac_gia: "niveum", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/509979939", nguon: "iNaturalist (chưa xác minh loài)"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Excentrodendron_tonkinense",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Excentrodendron+tonkinense",
      natgeo: "",
    ),
    Anh(
      ma: "ong-mat",
      anh: [
        Tam(tep: "ong-mat.jpg", tac_gia: "budak (@budak)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/18544041", nguon: "iNaturalist"),
        Tam(tep: "ong-mat-2.jpg", tac_gia: "patrickc", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/12600517", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Apis_cerana",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Apis+cerana",
      natgeo: "https://www.nationalgeographic.com/animals/invertebrates/facts/honeybee",
    ),
    Anh(
      ma: "ong-sung",
      anh: [
        Tam(tep: "ong-sung.jpg", tac_gia: "Dinesh Sharma (@dineshs)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/480620324", nguon: "iNaturalist"),
        Tam(tep: "ong-sung-2.jpg", tac_gia: "Dinesh Sharma (@dineshs)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/379690228", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Ceratosolen_fusciceps",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Ceratosolen+fusciceps",
      natgeo: "",
    ),
    Anh(
      ma: "paraceratherium",
      anh: [

      ],
      wiki: "https://en.wikipedia.org/wiki/Paraceratherium_transouralicum",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Paraceratherium+transouralicum",
      natgeo: "",
    ),
    Anh(
      ma: "plateosaurus",
      anh: [

      ],
      wiki: "https://en.wikipedia.org/wiki/Plateosaurus_engelhardti",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Plateosaurus+engelhardti",
      natgeo: "",
    ),
    Anh(
      ma: "po-mu",
      anh: [
        Tam(tep: "po-mu.jpg", tac_gia: "Temnurus (@bowenwu-twsq)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/416126130", nguon: "iNaturalist"),
        Tam(tep: "po-mu-2.jpg", tac_gia: "江国彬 (@gbno)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/249297780", nguon: "iNaturalist"),
        Tam(tep: "po-mu-3.jpg", tac_gia: "桃子 (@tausher)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/228144242", nguon: "iNaturalist"),
        Tam(tep: "po-mu-4.jpg", tac_gia: "江国彬 (@gbno)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/462512311", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Fokienia_hodginsii",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Fokienia+hodginsii",
      natgeo: "",
    ),
    Anh(
      ma: "quetzalcoatlus",
      anh: [
        Tam(tep: "quetzalcoatlus.jpg", tac_gia: "amphibians_are_cool", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/217998883", nguon: "iNaturalist"),
        Tam(tep: "quetzalcoatlus-2.jpg", tac_gia: "Kaden Slone (@kaden_slone04)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/463354740", nguon: "iNaturalist"),
        Tam(tep: "quetzalcoatlus-3.jpg", tac_gia: "Austin R. Kelly (@austinrkelly)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/130559244", nguon: "iNaturalist"),
        Tam(tep: "quetzalcoatlus-4.jpg", tac_gia: "Shane S (@shane567)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/348323759", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Quetzalcoatlus_northropi",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Quetzalcoatlus+northropi",
      natgeo: "",
    ),
    Anh(
      ma: "rai-ca-long-mui",
      anh: [
        Tam(tep: "rai-ca-long-mui.jpg", tac_gia: "Dixon Lau (@dixonlau)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/571702164", nguon: "iNaturalist"),
        Tam(tep: "rai-ca-long-mui-2.jpg", tac_gia: "Stefanie De Win (@stefanie_de_win)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/422644607", nguon: "iNaturalist"),
        Tam(tep: "rai-ca-long-mui-3.jpg", tac_gia: "Dixon Lau (@dixonlau)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/607916603", nguon: "iNaturalist"),
        Tam(tep: "rai-ca-long-mui-4.jpg", tac_gia: "Dixon Lau (@dixonlau)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/624808569", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Lutra_sumatrana",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Lutra+sumatrana",
      natgeo: "",
    ),
    Anh(
      ma: "ran-ho-mang-chua",
      anh: [
        Tam(tep: "ran-ho-mang-chua.jpg", tac_gia: "Daniel Liepack (@daniel_liepack)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/307874053", nguon: "iNaturalist"),
        Tam(tep: "ran-ho-mang-chua-2.jpg", tac_gia: "Vivek.N.Rathod (@vivek32)", giay_phep: "CC BY-NC-SA", link_giay_phep: "https://creativecommons.org/licenses/by-nc-sa/4.0/", trang: "https://www.inaturalist.org/photos/364031794", nguon: "iNaturalist"),
        Tam(tep: "ran-ho-mang-chua-3.jpg", tac_gia: "thebladedbird", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/278152097", nguon: "iNaturalist"),
        Tam(tep: "ran-ho-mang-chua-4.jpg", tac_gia: "Robinp24 (@robinpring)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/615997897", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Ophiophagus_hannah",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Ophiophagus+hannah",
      natgeo: "https://www.nationalgeographic.com/animals/reptiles/facts/king-cobra",
    ),
    Anh(
      ma: "ran-rao",
      anh: [
        Tam(tep: "ran-rao.jpg", tac_gia: "Rohit (@rohitmg)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/49568346", nguon: "iNaturalist"),
        Tam(tep: "ran-rao-2.jpg", tac_gia: "Gerard Chartier (@geechartier)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/102022908", nguon: "iNaturalist"),
        Tam(tep: "ran-rao-3.jpg", tac_gia: "Chris Oldnall (@chris_joldnall)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/166753843", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Ptyas_korros",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Ptyas+korros",
      natgeo: "",
    ),
    Anh(
      ma: "rau-muong",
      anh: [
        Tam(tep: "rau-muong.jpg", tac_gia: "Luc Strydom (@lucstrydom)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/69118329", nguon: "iNaturalist"),
        Tam(tep: "rau-muong-2.jpg", tac_gia: "coenobita", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/31460249", nguon: "iNaturalist"),
        Tam(tep: "rau-muong-3.jpg", tac_gia: "Franz Anthony (@franzanth)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/83555545", nguon: "iNaturalist"),
        Tam(tep: "rau-muong-4.jpg", tac_gia: "Sushant More (@sushantmore)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/60144905", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Ipomoea_aquatica",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Ipomoea+aquatica",
      natgeo: "",
    ),
    Anh(
      ma: "reu-nuoc",
      anh: [
        Tam(tep: "reu-nuoc.jpg", tac_gia: "Violet T. (@nflicker101)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/180395283", nguon: "iNaturalist"),
        Tam(tep: "reu-nuoc-2.jpg", tac_gia: "Andrew Melton (@andrewmelton)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/100156941", nguon: "iNaturalist"),
        Tam(tep: "reu-nuoc-3.jpg", tac_gia: "Данилова Валерия (@valeriya_xoma)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/179106965", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Sphagnum_palustre",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Sphagnum+palustre",
      natgeo: "",
    ),
    Anh(
      ma: "rua-hoan-kiem",
      anh: [
        Tam(tep: "rua-hoan-kiem.jpg", tac_gia: "李俊衡 (@adenia_jun)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/520742454", nguon: "iNaturalist"),
        Tam(tep: "rua-hoan-kiem-2.jpg", tac_gia: "shiguangshi", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/371625589", nguon: "iNaturalist"),
        Tam(tep: "rua-hoan-kiem-3.jpg", tac_gia: "chrisrobert", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/428031999", nguon: "iNaturalist"),
        Tam(tep: "rua-hoan-kiem-4.jpg", tac_gia: "李俊衡 (@adenia_jun)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/520742496", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Rafetus_swinhoei",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Rafetus+swinhoei",
      natgeo: "",
    ),
    Anh(
      ma: "rua-xanh",
      anh: [
        Tam(tep: "rua-xanh.jpg", tac_gia: "Brian Gratwicke (@briangratwicke)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/259824", nguon: "iNaturalist"),
        Tam(tep: "rua-xanh-2.jpg", tac_gia: "Rusty (@crusty)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/239593", nguon: "iNaturalist"),
        Tam(tep: "rua-xanh-3.jpg", tac_gia: "Juan Cruzado Cortés (@juancruzado)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/437200", nguon: "iNaturalist"),
        Tam(tep: "rua-xanh-4.jpg", tac_gia: "BJ Smit (@bjsmit)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/90649", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Chelonia_mydas",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Chelonia+mydas",
      natgeo: "https://www.nationalgeographic.com/animals/reptiles/facts/green-sea-turtle",
    ),
    Anh(
      ma: "ruoi-gia-ong",
      anh: [
        Tam(tep: "ruoi-gia-ong.jpg", tac_gia: "Eric Verna (@eric_v)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/3837816", nguon: "iNaturalist"),
        Tam(tep: "ruoi-gia-ong-2.jpg", tac_gia: "portioid (@portioid)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/8498225", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Episyrphus_balteatus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Episyrphus+balteatus",
      natgeo: "",
    ),
    Anh(
      ma: "sam",
      anh: [
        Tam(tep: "sam.jpg", tac_gia: "曾昱承 Yu-Cheng Zeng (@forestmimi)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/413853666", nguon: "iNaturalist"),
        Tam(tep: "sam-2.jpg", tac_gia: "shau mag (@shuimag)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/38484780", nguon: "iNaturalist"),
        Tam(tep: "sam-3.jpg", tac_gia: "Andrew Lai (@andrewlai530)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/224498149", nguon: "iNaturalist"),
        Tam(tep: "sam-4.jpg", tac_gia: "zixuan", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/578931027", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Tachypleus_tridentatus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Tachypleus+tridentatus",
      natgeo: "",
    ),
    Anh(
      ma: "sam-ngoc-linh",
      anh: [
        Tam(tep: "sam-ngoc-linh.jpg", tac_gia: "Smithsonian NMNH (Panax vietnamensis Ha & Grushv.)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/32365827b-821f-48a0-b153-e7f081fba940", nguon: "Smithsonian"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Panax_vietnamensis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Panax+vietnamensis",
      natgeo: "",
    ),
    Anh(
      ma: "san-ho",
      anh: [
        Tam(tep: "san-ho.jpg", tac_gia: "Andrew Allen (@andrew_allen)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/231835653", nguon: "iNaturalist"),
        Tam(tep: "san-ho-2.jpg", tac_gia: "Paul Asman (@paulasman)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/160510502", nguon: "iNaturalist"),
        Tam(tep: "san-ho-3.jpg", tac_gia: "brieaspasia (@brieaspasia)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/226571193", nguon: "iNaturalist"),
        Tam(tep: "san-ho-4.jpg", tac_gia: "Adam Smith (@adam_smith3)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/234538334", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Acropora_muricata",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Acropora+muricata",
      natgeo: "https://www.nationalgeographic.com/animals/invertebrates/facts/staghorn-coral",
    ),
    Anh(
      ma: "sao-la",
      anh: [
        Tam(tep: "sao-la.jpg", tac_gia: "James Hardcastle (@surfbirder)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/318196", nguon: "iNaturalist"),
        Tam(tep: "sao-la-2.jpg", tac_gia: "James Hardcastle (@surfbirder)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/318197", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Pseudoryx_nghetinhensis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Pseudoryx+nghetinhensis",
      natgeo: "",
    ),
    Anh(
      ma: "sau-rieng",
      anh: [
        Tam(tep: "sau-rieng.jpg", tac_gia: "Samuel Lee (@samuel_lee)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/209815229", nguon: "iNaturalist"),
        Tam(tep: "sau-rieng-2.jpg", tac_gia: "Bronze Cheung Kwok Yee (@bronzecky)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/20821047", nguon: "iNaturalist"),
        Tam(tep: "sau-rieng-3.jpg", tac_gia: "zicky (@zicky)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/293610539", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Durio_zibethinus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Durio+zibethinus",
      natgeo: "",
    ),
    Anh(
      ma: "sen",
      anh: [
        Tam(tep: "sen.jpg", tac_gia: "Zoltán Stekkelpak (@stekkelpak)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/42739408", nguon: "iNaturalist"),
        Tam(tep: "sen-2.jpg", tac_gia: "Paulius Rupšas (@solokultas)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/55692709", nguon: "iNaturalist"),
        Tam(tep: "sen-3.jpg", tac_gia: "coenobita", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/26138280", nguon: "iNaturalist"),
        Tam(tep: "sen-4.jpg", tac_gia: "Karen (with occasional help from Mike) (@mpkw)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/49037159", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Nelumbo_nucifera",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Nelumbo+nucifera",
      natgeo: "",
    ),
    Anh(
      ma: "seu-dau-do",
      anh: [
        Tam(tep: "seu-dau-do.jpg", tac_gia: "Julien Renoult (@jujurenoult)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/29045326", nguon: "iNaturalist"),
        Tam(tep: "seu-dau-do-2.jpg", tac_gia: "Greg Tasney (@gregtasney)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/235932975", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Antigone_antigone",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Antigone+antigone",
      natgeo: "",
    ),
    Anh(
      ma: "stegodon",
      anh: [

      ],
      wiki: "https://en.wikipedia.org/wiki/Stegodon_orientalis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Stegodon+orientalis",
      natgeo: "",
    ),
    Anh(
      ma: "sung",
      anh: [
        Tam(tep: "sung.jpg", tac_gia: "Greg Tasney (@gregtasney)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/235715064", nguon: "iNaturalist"),
        Tam(tep: "sung-2.jpg", tac_gia: "Dinesh Valke (@dineshvalke)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/172765456", nguon: "iNaturalist"),
        Tam(tep: "sung-3.jpg", tac_gia: "Andrew Allen (@andrew_allen)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/232290996", nguon: "iNaturalist"),
        Tam(tep: "sung-4.jpg", tac_gia: "Kristof Zyskowski (@kristofz)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/189132204", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Ficus_racemosa",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Ficus+racemosa",
      natgeo: "",
    ),
    Anh(
      ma: "t-rex",
      anh: [
        Tam(tep: "t-rex.jpg", tac_gia: "The Vertebrate Pokédex (@thevertebratepokedex)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/555421345", nguon: "iNaturalist"),
        Tam(tep: "t-rex-2.jpg", tac_gia: "Ethan A. Teague (@ethanteaguester)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/577888834", nguon: "iNaturalist"),
        Tam(tep: "t-rex-3.jpg", tac_gia: "Neil Gilham (@brownsbay)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/10350115", nguon: "iNaturalist"),
        Tam(tep: "t-rex-4.jpg", tac_gia: "jpbuenorodrigues", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/263249196", nguon: "iNaturalist"),
        Tam(tep: "t-rex-5.jpg", tac_gia: "Smithsonian NMNH (Tyrannosaurus rex Osborn, 1905)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/31aab5e2e-7f43-4cd8-8912-cc1e4907e56b", nguon: "Smithsonian"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Tyrannosaurus_rex",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Tyrannosaurus+rex",
      natgeo: "",
    ),
    Anh(
      ma: "te-giac-java",
      anh: [
        Tam(tep: "te-giac-java.jpg", tac_gia: "Niran Anurakpongsathorn (@niran_anurakpongsathorn)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/631796122", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Rhinoceros_sondaicus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Rhinoceros+sondaicus",
      natgeo: "",
    ),
    Anh(
      ma: "te-te",
      anh: [
        Tam(tep: "te-te.jpg", tac_gia: "Binturong27 (@binturong27)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/155302540", nguon: "iNaturalist"),
        Tam(tep: "te-te-2.jpg", tac_gia: "Firman (@myfier)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/101596", nguon: "iNaturalist"),
        Tam(tep: "te-te-3.jpg", tac_gia: "Nadège Lanau (@rimba)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/54208886", nguon: "iNaturalist"),
        Tam(tep: "te-te-4.jpg", tac_gia: "Kwok Wai Chan (@kwok_wai1)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/599491363", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Manis_javanica",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Manis+javanica",
      natgeo: "https://www.nationalgeographic.com/animals/mammals/facts/pangolins",
    ),
    Anh(
      ma: "thach-tung",
      anh: [
        Tam(tep: "thach-tung.jpg", tac_gia: "りなべる (@re_nebel)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/251312966", nguon: "iNaturalist"),
        Tam(tep: "thach-tung-2.jpg", tac_gia: "Nina Filippova (@ninacourlee)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/155645863", nguon: "iNaturalist"),
        Tam(tep: "thach-tung-3.jpg", tac_gia: "harum.koh (@harumkoh)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/3389690", nguon: "iNaturalist"),
        Tam(tep: "thach-tung-4.jpg", tac_gia: "Nina Filippova (@ninacourlee)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/157695929", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Huperzia_serrata",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Huperzia+serrata",
      natgeo: "",
    ),
    Anh(
      ma: "thien-tue",
      anh: [
        Tam(tep: "thien-tue.jpg", tac_gia: "SSNVBSusBioCon (@biodiversityssnvb)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/636493926", nguon: "iNaturalist"),
        Tam(tep: "thien-tue-2.jpg", tac_gia: "Phuentsho (@phuentsho)", giay_phep: "CC BY-NC-SA", link_giay_phep: "https://creativecommons.org/licenses/by-nc-sa/4.0/", trang: "https://www.inaturalist.org/photos/28988623", nguon: "iNaturalist"),
        Tam(tep: "thien-tue-3.jpg", tac_gia: "SSNVBSusBioCon (@biodiversityssnvb)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/626034374", nguon: "iNaturalist"),
        Tam(tep: "thien-tue-4.jpg", tac_gia: "Wangworn Sankamethawee (@wangworn)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/213034240", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Cycas_pectinata",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Cycas+pectinata",
      natgeo: "",
    ),
    Anh(
      ma: "thong-ba-la",
      anh: [
        Tam(tep: "thong-ba-la.jpg", tac_gia: "avocat", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/241910701", nguon: "iNaturalist"),
        Tam(tep: "thong-ba-la-2.jpg", tac_gia: "Zac Peterson (@zacpeterson)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/627900928", nguon: "iNaturalist"),
        Tam(tep: "thong-ba-la-3.jpg", tac_gia: "Samuel Brillo (@sambrilliance)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/462299587", nguon: "iNaturalist"),
        Tam(tep: "thong-ba-la-4.jpg", tac_gia: "Franklin Charles Graham IV (@franklincgrahamiv)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/586769336", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Pinus_kesiya",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Pinus+kesiya",
      natgeo: "",
    ),
    Anh(
      ma: "thong-hai-la-det",
      anh: [
        Tam(tep: "thong-hai-la-det.jpg", tac_gia: "Eugene Popov (@epopov)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/247605179", nguon: "iNaturalist"),
        Tam(tep: "thong-hai-la-det-2.jpg", tac_gia: "Eugene Popov (@epopov)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/248434780", nguon: "iNaturalist"),
        Tam(tep: "thong-hai-la-det-3.jpg", tac_gia: "Dmitry Ivanov (@ivanovdg19)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/62163453", nguon: "iNaturalist"),
        Tam(tep: "thong-hai-la-det-4.jpg", tac_gia: "batworker", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/393111959", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Pinus_krempfii",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Pinus+krempfii",
      natgeo: "",
    ),
    Anh(
      ma: "thong-nuoc",
      anh: [
        Tam(tep: "thong-nuoc.jpg", tac_gia: "Agnes Trekker (@agnestrekker)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/370123443", nguon: "iNaturalist"),
        Tam(tep: "thong-nuoc-2.jpg", tac_gia: "leung-", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/251289674", nguon: "iNaturalist"),
        Tam(tep: "thong-nuoc-3.jpg", tac_gia: "Alan Rockefeller (@alan_rockefeller)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/6441045", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Glyptostrobus_pensilis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Glyptostrobus+pensilis",
      natgeo: "",
    ),
    Anh(
      ma: "titanoboa",
      anh: [

      ],
      wiki: "https://en.wikipedia.org/wiki/Titanoboa_cerrejonensis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Titanoboa+cerrejonensis",
      natgeo: "",
    ),
    Anh(
      ma: "trai-ly",
      anh: [

      ],
      wiki: "https://en.wikipedia.org/wiki/Garcinia_fagraeoides",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Garcinia+fagraeoides",
      natgeo: "",
    ),
    Anh(
      ma: "tram-huong",
      anh: [
        Tam(tep: "tram-huong.jpg", tac_gia: "Woraphot Bunkhwamdi (@woraphot)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/288455328", nguon: "iNaturalist"),
        Tam(tep: "tram-huong-2.jpg", tac_gia: "naturalistchu (@naturalistchu)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/603177679", nguon: "iNaturalist"),
        Tam(tep: "tram-huong-3.jpg", tac_gia: "anurak_", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/250669192", nguon: "iNaturalist"),
        Tam(tep: "tram-huong-4.jpg", tac_gia: "Nareerat Boonchai (@nareeratboonchai)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/343075189", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Aquilaria_crassna",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Aquilaria+crassna",
      natgeo: "",
    ),
    Anh(
      ma: "tran-dat",
      anh: [
        Tam(tep: "tran-dat.jpg", tac_gia: "Wayne Fidler (@wayne_fidler)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/56087430", nguon: "iNaturalist"),
        Tam(tep: "tran-dat-2.jpg", tac_gia: "Parinya Pawangkhanant (@parinyaherp)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/145171119", nguon: "iNaturalist"),
        Tam(tep: "tran-dat-3.jpg", tac_gia: "Rajib Rudra Tariang (@rajibrudratariang)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/105043571", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Python_bivittatus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Python+bivittatus",
      natgeo: "https://www.nationalgeographic.com/animals/reptiles/facts/burmese-python",
    ),
    Anh(
      ma: "trau",
      anh: [
        Tam(tep: "trau.jpg", tac_gia: "B. P. White (@brentwhite1213)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/71976630", nguon: "iNaturalist"),
        Tam(tep: "trau-2.jpg", tac_gia: "Thomas Galewski (@galewski)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/87831702", nguon: "iNaturalist"),
        Tam(tep: "trau-3.jpg", tac_gia: "Austin 0201 (@austin0201)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/12954513", nguon: "iNaturalist"),
        Tam(tep: "trau-4.jpg", tac_gia: "Christoph Moning (@christoph_moning)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/60068630", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Bubalus_bubalis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Bubalus+bubalis",
      natgeo: "https://www.nationalgeographic.com/animals/mammals/facts/water-buffalo",
    ),
    Anh(
      ma: "tre-gai",
      anh: [
        Tam(tep: "tre-gai.jpg", tac_gia: "Vikas D Prasad (@vikasdprasad)", giay_phep: "CC BY-SA", link_giay_phep: "https://creativecommons.org/licenses/by-sa/4.0/", trang: "https://www.inaturalist.org/photos/551334997", nguon: "iNaturalist"),
        Tam(tep: "tre-gai-2.jpg", tac_gia: "Oliver Komar (@oliverkomar)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/264747750", nguon: "iNaturalist"),
        Tam(tep: "tre-gai-3.jpg", tac_gia: "Jonathan M (@isidoreajar)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/349769380", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Bambusa_bambos",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Bambusa+bambos",
      natgeo: "",
    ),
    Anh(
      ma: "voi",
      anh: [
        Tam(tep: "voi.jpg", tac_gia: "Giverny (@givernykate)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/5782059", nguon: "iNaturalist"),
        Tam(tep: "voi-2.jpg", tac_gia: "Tiara Putri Kusuma (@tiaraputrik)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/32079659", nguon: "iNaturalist"),
        Tam(tep: "voi-3.jpg", tac_gia: "Floyd A. Reed (@floydreed)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/4101120", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Elephas_maximus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Elephas+maximus",
      natgeo: "https://www.nationalgeographic.com/animals/mammals/facts/asian-elephant",
    ),
    Anh(
      ma: "voi-ma-mut",
      anh: [
        Tam(tep: "voi-ma-mut.jpg", tac_gia: "Smithsonian NMNH (Mammuthus primigenius (Blumbach))", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3a0f8f423-9320-45fc-93c0-6f5cabd957bf", nguon: "Smithsonian"),
        Tam(tep: "voi-ma-mut-2.jpg", tac_gia: "Smithsonian NMNH (Mammuthus primigenius (Blumbach))", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/3394848c4-2d21-4f55-a2c3-d6ea219ab57d", nguon: "Smithsonian"),
        Tam(tep: "voi-ma-mut-3.jpg", tac_gia: "Smithsonian NMNH (Mammuthus primigenius (Blumbach))", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://n2t.net/ark:/65665/368dc21da-cb91-4933-a271-157c88a0aad9", nguon: "Smithsonian"),
        Tam(tep: "voi-ma-mut-4.jpg", tac_gia: "jpbuenorodrigues", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/263346181", nguon: "iNaturalist"),
        Tam(tep: "voi-ma-mut-5.jpg", tac_gia: "The Vertebrate Pokédex (@thevertebratepokedex)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/616614985", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Mammuthus_primigenius",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Mammuthus+primigenius",
      natgeo: "",
    ),
    Anh(
      ma: "vooc-cat-ba",
      anh: [
        Tam(tep: "vooc-cat-ba.jpg", tac_gia: "uzifix", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/334509474", nguon: "iNaturalist"),
        Tam(tep: "vooc-cat-ba-2.jpg", tac_gia: "Gregoire Dubois (@gregoiredubois)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/503144785", nguon: "iNaturalist"),
        Tam(tep: "vooc-cat-ba-3.jpg", tac_gia: "Royle Safaris (@roylesafaris)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/588382255", nguon: "iNaturalist"),
        Tam(tep: "vooc-cat-ba-4.jpg", tac_gia: "hainanbrian", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/105144835", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Trachypithecus_poliocephalus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Trachypithecus+poliocephalus",
      natgeo: "",
    ),
    Anh(
      ma: "vooc-den-ma-trang",
      anh: [
        Tam(tep: "vooc-den-ma-trang.jpg", tac_gia: "Nat Panda (@redpandacat)", giay_phep: "CC BY-NC-SA", link_giay_phep: "https://creativecommons.org/licenses/by-nc-sa/4.0/", trang: "https://www.inaturalist.org/photos/148866174", nguon: "iNaturalist"),
        Tam(tep: "vooc-den-ma-trang-2.jpg", tac_gia: "Royle Safaris (@roylesafaris)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/554210800", nguon: "iNaturalist"),
        Tam(tep: "vooc-den-ma-trang-3.jpg", tac_gia: "Matthew Inabinett (@matthewinabinett)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/625527723", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Trachypithecus_francoisi",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Trachypithecus+francoisi",
      natgeo: "",
    ),
    Anh(
      ma: "vooc-ha-tinh",
      anh: [
        Tam(tep: "vooc-ha-tinh.jpg", tac_gia: "the_taxanaut", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/637138522", nguon: "iNaturalist"),
        Tam(tep: "vooc-ha-tinh-2.jpg", tac_gia: "Jacques Turner-Moss (@jactm)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/529684202", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Trachypithecus_hatinhensis",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Trachypithecus+hatinhensis",
      natgeo: "",
    ),
    Anh(
      ma: "vooc-mong-trang",
      anh: [
        Tam(tep: "vooc-mong-trang.jpg", tac_gia: "Huey (@hueyl)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/451551989", nguon: "iNaturalist"),
        Tam(tep: "vooc-mong-trang-2.jpg", tac_gia: "Nathan Ruser (@nrg800)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/581604706", nguon: "iNaturalist"),
        Tam(tep: "vooc-mong-trang-3.jpg", tac_gia: "Russ Namitz (@russnamitz)", giay_phep: "CC0", link_giay_phep: "https://creativecommons.org/publicdomain/zero/1.0/", trang: "https://www.inaturalist.org/photos/613913855", nguon: "iNaturalist"),
        Tam(tep: "vooc-mong-trang-4.jpg", tac_gia: "Long Vu (@longvu_cbes)", giay_phep: "CC BY", link_giay_phep: "https://creativecommons.org/licenses/by/4.0/", trang: "https://www.inaturalist.org/photos/99592476", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Trachypithecus_delacouri",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Trachypithecus+delacouri",
      natgeo: "",
    ),
    Anh(
      ma: "vooc-mui-hech",
      anh: [
        Tam(tep: "vooc-mui-hech.jpg", tac_gia: "Royle Safaris (@roylesafaris)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/345368518", nguon: "iNaturalist"),
        Tam(tep: "vooc-mui-hech-2.jpg", tac_gia: "mark_spence", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/70494550", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Rhinopithecus_avunculus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Rhinopithecus+avunculus",
      natgeo: "",
    ),
    Anh(
      ma: "vuon-cao-vit",
      anh: [
        Tam(tep: "vuon-cao-vit.jpg", tac_gia: "huangmingpan (@huangmp)", giay_phep: "CC BY-NC", link_giay_phep: "https://creativecommons.org/licenses/by-nc/4.0/", trang: "https://www.inaturalist.org/photos/265907245", nguon: "iNaturalist"),
      ],
      wiki: "https://en.wikipedia.org/wiki/Nomascus_nasutus",
      wiki_vi: "https://vi.wikipedia.org/w/index.php?search=Nomascus+nasutus",
      natgeo: "",
    ),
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
