import * as $option from "../../../gleam_stdlib/gleam/option.mjs";
import { None, Some } from "../../../gleam_stdlib/gleam/option.mjs";
import { toList } from "../../gleam.mjs";
import * as $tao from "../../sinh_quyen/du_lieu/tao.mjs";
import { bao_ton_tai, de_doa, nien_dai, tv } from "../../sinh_quyen/du_lieu/tao.mjs";
import * as $loai from "../../sinh_quyen/loai.mjs";
import {
  BienDoiKhiHau,
  BuonBan,
  ChuaXacMinh,
  CucKyNguyCap,
  HoaThachSong,
  ItQuanTam,
  KhaiThac,
  MatSinhCanh,
  NguyCap,
  SapNguyCap,
} from "../../sinh_quyen/loai.mjs";

export function tat_ca() {
  return toList([
    tv(
      "lua",
      "Lúa",
      "Tracheophyta",
      "Liliopsida",
      "Poales",
      "Poaceae",
      "Oryza",
      "sativa",
      new ChuaXacMinh(),
      false,
      new Some("Cây trồng nuôi sống hơn nửa dân số thế giới."),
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
      new ChuaXacMinh(),
      false,
      new Some("Tre thuộc họ Lúa (Poaceae), tức là một loài 'cỏ' khổng lồ."),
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
      new ItQuanTam(),
      false,
      new None(),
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
      new ChuaXacMinh(),
      false,
      new Some("Củ năng là món ăn chính của sếu đầu đỏ ở Đồng Tháp Mười."),
    ),
    (() => {
      let _pipe = tv(
        "lan-hai-hong",
        "Lan hài hồng",
        "Tracheophyta",
        "Liliopsida",
        "Asparagales",
        "Orchidaceae",
        "Paphiopedilum",
        "delenatii",
        new CucKyNguyCap(),
        true,
        new Some(
          "Đặc hữu Việt Nam, từng gần như tuyệt chủng ngoài tự nhiên vì bị khai thác.",
        ),
      );
      return de_doa(_pipe, toList([new KhaiThac(), new BuonBan()]));
    })(),
    tv(
      "sung",
      "Sung",
      "Tracheophyta",
      "Magnoliopsida",
      "Rosales",
      "Moraceae",
      "Ficus",
      "racemosa",
      new ItQuanTam(),
      false,
      new Some(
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
      new ChuaXacMinh(),
      false,
      new Some(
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
      new ItQuanTam(),
      false,
      new Some("Cùng chi Ipomoea với khoai lang."),
    ),
    (() => {
      let _pipe = tv(
        "lim-xanh",
        "Lim xanh",
        "Tracheophyta",
        "Magnoliopsida",
        "Fabales",
        "Fabaceae",
        "Erythrophleum",
        "fordii",
        new ChuaXacMinh(),
        false,
        new Some("Một trong 'tứ thiết' (bốn loại gỗ quý: đinh, lim, sến, táu)."),
      );
      return de_doa(_pipe, toList([new KhaiThac()]));
    })(),
    (() => {
      let _pipe = tv(
        "tram-huong",
        "Trầm hương (Dó bầu)",
        "Tracheophyta",
        "Magnoliopsida",
        "Malvales",
        "Thymelaeaceae",
        "Aquilaria",
        "crassna",
        new CucKyNguyCap(),
        false,
        new Some(
          "Trầm chỉ hình thành khi cây bị tổn thương và nhiễm nấm. Vì giá rất cao, cây hoang dã bị chặt gần hết.",
        ),
      );
      return de_doa(_pipe, toList([new KhaiThac(), new BuonBan()]));
    })(),
    (() => {
      let _pipe = tv(
        "sam-ngoc-linh",
        "Sâm Ngọc Linh",
        "Tracheophyta",
        "Magnoliopsida",
        "Apiales",
        "Araliaceae",
        "Panax",
        "vietnamensis",
        new NguyCap(),
        true,
        new Some("Phát hiện năm 1973 trên núi Ngọc Linh (Kon Tum, Quảng Nam)."),
      );
      let _pipe$1 = de_doa(_pipe, toList([new KhaiThac(), new BuonBan()]));
      return bao_ton_tai(
        _pipe$1,
        toList(["Núi Ngọc Linh (Kon Tum, Quảng Nam)"]),
      );
    })(),
    (() => {
      let _pipe = tv(
        "duoc",
        "Đước",
        "Tracheophyta",
        "Magnoliopsida",
        "Malpighiales",
        "Rhizophoraceae",
        "Rhizophora",
        "apiculata",
        new ItQuanTam(),
        false,
        new Some(
          "Cây ngập mặn chủ lực ở Cà Mau. Có rễ chống và hạt nảy mầm ngay trên cây mẹ.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new BienDoiKhiHau()]));
      return bao_ton_tai(_pipe$1, toList(["VQG Mũi Cà Mau"]));
    })(),
    (() => {
      let _pipe = tv(
        "po-mu",
        "Pơ mu",
        "Tracheophyta",
        "Pinopsida",
        "Pinales",
        "Cupressaceae",
        "Fokienia",
        "hodginsii",
        new SapNguyCap(),
        false,
        new Some("Cây hạt trần, gỗ có tinh dầu thơm và chống mối mọt."),
      );
      return de_doa(_pipe, toList([new KhaiThac()]));
    })(),
    (() => {
      let _pipe = tv(
        "bach-vang",
        "Bách vàng",
        "Tracheophyta",
        "Pinopsida",
        "Pinales",
        "Cupressaceae",
        "Xanthocyparis",
        "vietnamensis",
        new CucKyNguyCap(),
        true,
        new Some(
          "Phát hiện năm 1999 trên núi đá vôi Hà Giang. Là một chi mới đối với khoa học.",
        ),
      );
      return de_doa(_pipe, toList([new KhaiThac(), new MatSinhCanh()]));
    })(),
    (() => {
      let _pipe = tv(
        "thong-nuoc",
        "Thông nước (Thủy tùng)",
        "Tracheophyta",
        "Pinopsida",
        "Pinales",
        "Cupressaceae",
        "Glyptostrobus",
        "pensilis",
        new CucKyNguyCap(),
        false,
        new Some(
          "Loài duy nhất còn sống của chi Glyptostrobus. Chi này từng phủ khắp Bắc bán cầu thời khủng long. Quần thể hoang dã còn lại rất nhỏ, có một phần ở Tây Nguyên.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new MatSinhCanh(), new KhaiThac()]));
      return nien_dai(
        _pipe$1,
        new HoaThachSong(70.0, "Chi Thủy tùng (Glyptostrobus)"),
      );
    })(),
    tv(
      "thong-ba-la",
      "Thông ba lá",
      "Tracheophyta",
      "Pinopsida",
      "Pinales",
      "Pinaceae",
      "Pinus",
      "kesiya",
      new ItQuanTam(),
      false,
      new Some("Tạo nên những rừng thông nổi tiếng của Đà Lạt."),
    ),
    (() => {
      let _pipe = tv(
        "bach-qua",
        "Bạch quả (Ginkgo)",
        "Tracheophyta",
        "Ginkgoopsida",
        "Ginkgoales",
        "Ginkgoaceae",
        "Ginkgo",
        "biloba",
        new NguyCap(),
        false,
        new Some(
          "Không phải cây bản địa Việt Nam, được đưa vào để so sánh. Là 'hóa thạch sống' nổi tiếng nhất. Lá hình quạt gần như không đổi so với hóa thạch kỷ Jura.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new MatSinhCanh()]));
      return nien_dai(_pipe$1, new HoaThachSong(170.0, "Chi Bạch quả (Ginkgo)"));
    })(),
    (() => {
      let _pipe = tv(
        "duong-xi",
        "Dương xỉ diều hâu",
        "Tracheophyta",
        "Polypodiopsida",
        "Polypodiales",
        "Dennstaedtiaceae",
        "Pteridium",
        "aquilinum",
        new ItQuanTam(),
        false,
        new Some("Sinh sản bằng bào tử, không có hoa và không có hạt."),
      );
      return nien_dai(
        _pipe,
        new HoaThachSong(360.0, "Lớp Dương xỉ (Polypodiopsida)"),
      );
    })(),
    (() => {
      let _pipe = tv(
        "reu-nuoc",
        "Rêu nước",
        "Bryophyta",
        "Sphagnopsida",
        "Sphagnales",
        "Sphagnaceae",
        "Sphagnum",
        "palustre",
        new ChuaXacMinh(),
        false,
        new Some(
          "Không có mạch dẫn. Giữ được nước gấp nhiều lần khối lượng khô của nó.",
        ),
      );
      return nien_dai(
        _pipe,
        new HoaThachSong(470.0, "Thực vật trên cạn không mạch (rêu)"),
      );
    })(),
    (() => {
      let _pipe = tv(
        "hoang-dan",
        "Hoàng đàn Hữu Liên",
        "Tracheophyta",
        "Pinopsida",
        "Pinales",
        "Cupressaceae",
        "Cupressus",
        "tonkinensis",
        new CucKyNguyCap(),
        true,
        new Some(
          "Đặc hữu Việt Nam, chỉ mọc trên đỉnh núi đá vôi. Gỗ và rễ có tinh dầu thơm nên bị khai thác gần hết.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new KhaiThac(), new BuonBan()]));
      return bao_ton_tai(_pipe$1, toList(["Khu BTTN Hữu Liên (Lạng Sơn)"]));
    })(),
    (() => {
      let _pipe = tv(
        "thong-hai-la-det",
        "Thông hai lá dẹt",
        "Tracheophyta",
        "Pinopsida",
        "Pinales",
        "Pinaceae",
        "Pinus",
        "krempfii",
        new SapNguyCap(),
        true,
        new Some(
          "Loài thông duy nhất trên thế giới có lá dẹt như lá tre. Đặc hữu cao nguyên Lâm Viên và Bidoup.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new MatSinhCanh(), new KhaiThac()]));
      return bao_ton_tai(_pipe$1, toList(["VQG Bidoup – Núi Bà (Lâm Đồng)"]));
    })(),
    (() => {
      let _pipe = tv(
        "go-do",
        "Gõ đỏ",
        "Tracheophyta",
        "Magnoliopsida",
        "Fabales",
        "Fabaceae",
        "Afzelia",
        "xylocarpa",
        new NguyCap(),
        false,
        new Some(
          "Cây họ Đậu của rừng khô Đông Nam Bộ và Tây Nguyên. Gỗ và nu gõ có giá rất cao.",
        ),
      );
      return de_doa(_pipe, toList([new KhaiThac(), new BuonBan()]));
    })(),
    (() => {
      let _pipe = tv(
        "cam-lai",
        "Cẩm lai",
        "Tracheophyta",
        "Magnoliopsida",
        "Fabales",
        "Fabaceae",
        "Dalbergia",
        "oliveri",
        new NguyCap(),
        false,
        new Some(
          "Cùng chi với trắc. Gỗ vân đẹp, bị khai thác trái phép để xuất khẩu.",
        ),
      );
      return de_doa(_pipe, toList([new KhaiThac(), new BuonBan()]));
    })(),
    (() => {
      let _pipe = tv(
        "dau-rai",
        "Dầu rái",
        "Tracheophyta",
        "Magnoliopsida",
        "Malvales",
        "Dipterocarpaceae",
        "Dipterocarpus",
        "alatus",
        new SapNguyCap(),
        false,
        new Some(
          "Họ Dầu thống trị rừng nhiệt đới Đông Nam Á. Nhựa dầu rái từng dùng để trét thuyền.",
        ),
      );
      return de_doa(_pipe, toList([new KhaiThac(), new MatSinhCanh()]));
    })(),
    tv(
      "nap-am",
      "Nắp ấm",
      "Tracheophyta",
      "Magnoliopsida",
      "Caryophyllales",
      "Nepenthaceae",
      "Nepenthes",
      "mirabilis",
      new ItQuanTam(),
      false,
      new Some(
        "Thực vật ăn thịt: lá biến thành chiếc bình chứa dịch tiêu hóa để bẫy côn trùng. Bù đạm cho đất nghèo dinh dưỡng, nhưng vẫn quang hợp nên vẫn là sinh vật tự dưỡng.",
      ),
    ),
    (() => {
      let _pipe = tv(
        "thien-tue",
        "Thiên tuế",
        "Tracheophyta",
        "Cycadopsida",
        "Cycadales",
        "Cycadaceae",
        "Cycas",
        "pectinata",
        new SapNguyCap(),
        false,
        new Some(
          "Trông như cây cọ nhưng là cây hạt trần, họ hàng xa của thông. Bộ Tuế đã có từ trước thời khủng long.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new BuonBan(), new MatSinhCanh()]));
      return nien_dai(_pipe$1, new HoaThachSong(280.0, "Bộ Tuế (Cycadales)"));
    })(),
    (() => {
      let _pipe = tv(
        "thach-tung",
        "Thạch tùng răng cưa",
        "Tracheophyta",
        "Lycopodiopsida",
        "Lycopodiales",
        "Lycopodiaceae",
        "Huperzia",
        "serrata",
        new ChuaXacMinh(),
        false,
        new Some(
          "Họ hàng còn sống của những cây thạch tùng khổng lồ kỷ Than đá. Chứa huperzine A, được nghiên cứu cho bệnh Alzheimer.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new KhaiThac()]));
      return nien_dai(
        _pipe$1,
        new HoaThachSong(410.0, "Lớp Thạch tùng (Lycopodiopsida)"),
      );
    })(),
  ]);
}
