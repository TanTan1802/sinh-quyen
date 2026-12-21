//// Thực vật đang sống ở Việt Nam, cùng vài "hóa thạch sống" tiêu biểu.

import gleam/option.{None, Some}
import sinh_quyen/du_lieu/tao.{bao_ton_tai, de_doa, nien_dai, tv}
import sinh_quyen/loai.{
  type Loai, BienDoiKhiHau, BuonBan, ChuaXacMinh, CucKyNguyCap, HoaThachSong,
  ItQuanTam, KhaiThac, MatSinhCanh, NguyCap, SapNguyCap,
}

pub fn tat_ca() -> List(Loai) {
  [
    // ── Một lá mầm (Liliopsida) ──────────────────────────────────────
    tv(
      "lua",
      "Lúa",
      "Tracheophyta",
      "Liliopsida",
      "Poales",
      "Poaceae",
      "Oryza",
      "sativa",
      ChuaXacMinh,
      False,
      Some("Cây trồng nuôi sống hơn nửa dân số thế giới."),
    ),
    tv(
      "tre-gai",
      "Tre gai",
      "Tracheophyta",
      "Liliopsida",
      "Poales",
      "Poaceae",
      "Bambusa",
      "bambos",
      ChuaXacMinh,
      False,
      Some("Tre thuộc họ Lúa (Poaceae), tức là một loài 'cỏ' khổng lồ."),
    ),
    tv(
      "co-tranh",
      "Cỏ tranh",
      "Tracheophyta",
      "Liliopsida",
      "Poales",
      "Poaceae",
      "Imperata",
      "cylindrica",
      ItQuanTam,
      False,
      None,
    ),
    tv(
      "co-nang",
      "Năng kim",
      "Tracheophyta",
      "Liliopsida",
      "Poales",
      "Cyperaceae",
      "Eleocharis",
      "ochrostachys",
      ChuaXacMinh,
      False,
      Some("Củ năng là món ăn chính của sếu đầu đỏ ở Đồng Tháp Mười."),
    ),
    tv(
      "lan-hai-hong",
      "Lan hài hồng",
      "Tracheophyta",
      "Liliopsida",
      "Asparagales",
      "Orchidaceae",
      "Paphiopedilum",
      "delenatii",
      CucKyNguyCap,
      True,
      Some(
        "Đặc hữu Việt Nam, từng gần như tuyệt chủng ngoài tự nhiên vì bị khai thác.",
      ),
    )
      |> de_doa([KhaiThac, BuonBan]),
    // ── Hai lá mầm (Magnoliopsida) ───────────────────────────────────
    tv(
      "sung",
      "Sung",
      "Tracheophyta",
      "Magnoliopsida",
      "Rosales",
      "Moraceae",
      "Ficus",
      "racemosa",
      ItQuanTam,
      False,
      Some(
        "Các loài Ficus ra quả quanh năm, nuôi linh trưởng, chim và dơi qua mùa khan hiếm. Vì vậy chúng được coi là 'tài nguyên then chốt' của rừng nhiệt đới.",
      ),
    ),
    tv(
      "sen",
      "Sen",
      "Tracheophyta",
      "Magnoliopsida",
      "Proteales",
      "Nelumbonaceae",
      "Nelumbo",
      "nucifera",
      ChuaXacMinh,
      False,
      Some(
        "Lá sen chống thấm nhờ cấu trúc nano. Hiện tượng này gọi là 'hiệu ứng lá sen'.",
      ),
    ),
    tv(
      "rau-muong",
      "Rau muống",
      "Tracheophyta",
      "Magnoliopsida",
      "Solanales",
      "Convolvulaceae",
      "Ipomoea",
      "aquatica",
      ItQuanTam,
      False,
      Some("Cùng chi Ipomoea với khoai lang."),
    ),
    tv(
      "lim-xanh",
      "Lim xanh",
      "Tracheophyta",
      "Magnoliopsida",
      "Fabales",
      "Fabaceae",
      "Erythrophleum",
      "fordii",
      ChuaXacMinh,
      False,
      Some("Một trong 'tứ thiết' (bốn loại gỗ quý: đinh, lim, sến, táu)."),
    )
      |> de_doa([KhaiThac]),
    tv(
      "tram-huong",
      "Trầm hương (Dó bầu)",
      "Tracheophyta",
      "Magnoliopsida",
      "Malvales",
      "Thymelaeaceae",
      "Aquilaria",
      "crassna",
      CucKyNguyCap,
      False,
      Some(
        "Trầm chỉ hình thành khi cây bị tổn thương và nhiễm nấm. Vì giá rất cao, cây hoang dã bị chặt gần hết.",
      ),
    )
      |> de_doa([KhaiThac, BuonBan]),
    tv(
      "sam-ngoc-linh",
      "Sâm Ngọc Linh",
      "Tracheophyta",
      "Magnoliopsida",
      "Apiales",
      "Araliaceae",
      "Panax",
      "vietnamensis",
      NguyCap,
      True,
      Some("Phát hiện năm 1973 trên núi Ngọc Linh (Kon Tum, Quảng Nam)."),
    )
      |> de_doa([KhaiThac, BuonBan])
      |> bao_ton_tai(["Núi Ngọc Linh (Kon Tum, Quảng Nam)"]),
    tv(
      "duoc",
      "Đước",
      "Tracheophyta",
      "Magnoliopsida",
      "Malpighiales",
      "Rhizophoraceae",
      "Rhizophora",
      "apiculata",
      ItQuanTam,
      False,
      Some(
        "Cây ngập mặn chủ lực ở Cà Mau. Có rễ chống và hạt nảy mầm ngay trên cây mẹ.",
      ),
    )
      |> de_doa([BienDoiKhiHau])
      |> bao_ton_tai(["VQG Mũi Cà Mau"]),
    // ── Hạt trần (Pinopsida, Ginkgoopsida) ───────────────────────────
    tv(
      "po-mu",
      "Pơ mu",
      "Tracheophyta",
      "Pinopsida",
      "Pinales",
      "Cupressaceae",
      "Fokienia",
      "hodginsii",
      SapNguyCap,
      False,
      Some("Cây hạt trần, gỗ có tinh dầu thơm và chống mối mọt."),
    )
      |> de_doa([KhaiThac]),
    tv(
      "bach-vang",
      "Bách vàng",
      "Tracheophyta",
      "Pinopsida",
      "Pinales",
      "Cupressaceae",
      "Xanthocyparis",
      "vietnamensis",
      CucKyNguyCap,
      True,
      Some(
        "Phát hiện năm 1999 trên núi đá vôi Hà Giang. Là một chi mới đối với khoa học.",
      ),
    )
      |> de_doa([KhaiThac, MatSinhCanh]),
    tv(
      "thong-nuoc",
      "Thông nước (Thủy tùng)",
      "Tracheophyta",
      "Pinopsida",
      "Pinales",
      "Cupressaceae",
      "Glyptostrobus",
      "pensilis",
      CucKyNguyCap,
      False,
      Some(
        "Loài duy nhất còn sống của chi Glyptostrobus. Chi này từng phủ khắp Bắc bán cầu thời khủng long. Quần thể hoang dã còn lại rất nhỏ, có một phần ở Tây Nguyên.",
      ),
    )
      |> de_doa([MatSinhCanh, KhaiThac])
      |> nien_dai(HoaThachSong(70.0, "Chi Thủy tùng (Glyptostrobus)")),
    tv(
      "thong-ba-la",
      "Thông ba lá",
      "Tracheophyta",
      "Pinopsida",
      "Pinales",
      "Pinaceae",
      "Pinus",
      "kesiya",
      ItQuanTam,
      False,
      Some("Tạo nên những rừng thông nổi tiếng của Đà Lạt."),
    ),
    tv(
      "bach-qua",
      "Bạch quả (Ginkgo)",
      "Tracheophyta",
      "Ginkgoopsida",
      "Ginkgoales",
      "Ginkgoaceae",
      "Ginkgo",
      "biloba",
      NguyCap,
      False,
      Some(
        "Không phải cây bản địa Việt Nam, được đưa vào để so sánh. Là 'hóa thạch sống' nổi tiếng nhất. Lá hình quạt gần như không đổi so với hóa thạch kỷ Jura.",
      ),
    )
      // Được trồng khắp thế giới, nhưng quần thể hoang dã chỉ còn rất ít ở
      // Trung Quốc. Đó là lý do IUCN xếp loài này vào mức Nguy cấp.
      |> de_doa([MatSinhCanh])
      |> nien_dai(HoaThachSong(170.0, "Chi Bạch quả (Ginkgo)")),
    // ── Không hạt: dương xỉ & rêu ───────────────────────────────────
    tv(
      "duong-xi",
      "Dương xỉ diều hâu",
      "Tracheophyta",
      "Polypodiopsida",
      "Polypodiales",
      "Dennstaedtiaceae",
      "Pteridium",
      "aquilinum",
      ItQuanTam,
      False,
      Some("Sinh sản bằng bào tử, không có hoa và không có hạt."),
    )
      |> nien_dai(HoaThachSong(360.0, "Lớp Dương xỉ (Polypodiopsida)")),
    tv(
      "reu-nuoc",
      "Rêu nước",
      "Bryophyta",
      "Sphagnopsida",
      "Sphagnales",
      "Sphagnaceae",
      "Sphagnum",
      "palustre",
      ChuaXacMinh,
      False,
      Some(
        "Không có mạch dẫn. Giữ được nước gấp nhiều lần khối lượng khô của nó.",
      ),
    )
      |> nien_dai(HoaThachSong(470.0, "Thực vật trên cạn không mạch (rêu)")),
    // ── Cây quý hiếm và đặc biệt ───────────────────────────────────
    tv(
      "hoang-dan",
      "Hoàng đàn Hữu Liên",
      "Tracheophyta",
      "Pinopsida",
      "Pinales",
      "Cupressaceae",
      "Cupressus",
      "tonkinensis",
      CucKyNguyCap,
      True,
      Some(
        "Đặc hữu Việt Nam, chỉ mọc trên đỉnh núi đá vôi. Gỗ và rễ có tinh dầu thơm nên bị khai thác gần hết.",
      ),
    )
      |> de_doa([KhaiThac, BuonBan])
      |> bao_ton_tai(["Khu BTTN Hữu Liên (Lạng Sơn)"]),
    tv(
      "thong-hai-la-det",
      "Thông hai lá dẹt",
      "Tracheophyta",
      "Pinopsida",
      "Pinales",
      "Pinaceae",
      "Pinus",
      "krempfii",
      SapNguyCap,
      True,
      Some(
        "Loài thông duy nhất trên thế giới có lá dẹt như lá tre. Đặc hữu cao nguyên Lâm Viên và Bidoup.",
      ),
    )
      |> de_doa([MatSinhCanh, KhaiThac])
      |> bao_ton_tai(["VQG Bidoup – Núi Bà (Lâm Đồng)"]),
    tv(
      "go-do",
      "Gõ đỏ",
      "Tracheophyta",
      "Magnoliopsida",
      "Fabales",
      "Fabaceae",
      "Afzelia",
      "xylocarpa",
      NguyCap,
      False,
      Some(
        "Cây họ Đậu của rừng khô Đông Nam Bộ và Tây Nguyên. Gỗ và nu gõ có giá rất cao.",
      ),
    )
      |> de_doa([KhaiThac, BuonBan]),
    tv(
      "cam-lai",
      "Cẩm lai",
      "Tracheophyta",
      "Magnoliopsida",
      "Fabales",
      "Fabaceae",
      "Dalbergia",
      "oliveri",
      NguyCap,
      False,
      Some(
        "Cùng chi với trắc. Gỗ vân đẹp, bị khai thác trái phép để xuất khẩu.",
      ),
    )
      |> de_doa([KhaiThac, BuonBan]),
    tv(
      "dau-rai",
      "Dầu rái",
      "Tracheophyta",
      "Magnoliopsida",
      "Malvales",
      "Dipterocarpaceae",
      "Dipterocarpus",
      "alatus",
      SapNguyCap,
      False,
      Some(
        "Họ Dầu thống trị rừng nhiệt đới Đông Nam Á. Nhựa dầu rái từng dùng để trét thuyền.",
      ),
    )
      |> de_doa([KhaiThac, MatSinhCanh]),
    tv(
      "nap-am",
      "Nắp ấm",
      "Tracheophyta",
      "Magnoliopsida",
      "Caryophyllales",
      "Nepenthaceae",
      "Nepenthes",
      "mirabilis",
      ItQuanTam,
      False,
      Some(
        "Thực vật ăn thịt: lá biến thành chiếc bình chứa dịch tiêu hóa để bẫy côn trùng. Bù đạm cho đất nghèo dinh dưỡng, nhưng vẫn quang hợp nên vẫn là sinh vật tự dưỡng.",
      ),
    ),
    tv(
      "thien-tue",
      "Thiên tuế",
      "Tracheophyta",
      "Cycadopsida",
      "Cycadales",
      "Cycadaceae",
      "Cycas",
      "pectinata",
      SapNguyCap,
      False,
      Some(
        "Trông như cây cọ nhưng là cây hạt trần, họ hàng xa của thông. Bộ Tuế đã có từ trước thời khủng long.",
      ),
    )
      |> de_doa([BuonBan, MatSinhCanh])
      |> nien_dai(HoaThachSong(280.0, "Bộ Tuế (Cycadales)")),
    tv(
      "thach-tung",
      "Thạch tùng răng cưa",
      "Tracheophyta",
      "Lycopodiopsida",
      "Lycopodiales",
      "Lycopodiaceae",
      "Huperzia",
      "serrata",
      ChuaXacMinh,
      False,
      Some(
        "Họ hàng còn sống của những cây thạch tùng khổng lồ kỷ Than đá. Chứa huperzine A, được nghiên cứu cho bệnh Alzheimer.",
      ),
    )
      |> de_doa([KhaiThac])
      |> nien_dai(HoaThachSong(410.0, "Lớp Thạch tùng (Lycopodiopsida)")),
  ]
}
