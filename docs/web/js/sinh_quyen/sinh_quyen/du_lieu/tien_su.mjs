import * as $option from "../../../gleam_stdlib/gleam/option.mjs";
import { Some } from "../../../gleam_stdlib/gleam/option.mjs";
import { toList } from "../../gleam.mjs";
import * as $tao from "../../sinh_quyen/du_lieu/tao.mjs";
import { dv, nien_dai, tv } from "../../sinh_quyen/du_lieu/tao.mjs";
import * as $loai from "../../sinh_quyen/loai.mjs";
import { AnTap, AnThit, AnThucVat, DaTuyetChung, TuyetChung } from "../../sinh_quyen/loai.mjs";

export function tat_ca() {
  return toList([
    (() => {
      let _pipe = dv(
        "bo-ba-thuy",
        "Bọ ba thùy",
        "Arthropoda",
        "Trilobita",
        "Redlichiida",
        "Paradoxididae",
        "Paradoxides",
        "paradoxissimus",
        new TuyetChung(),
        new AnTap(),
        toList([]),
        false,
        new Some(
          "Bọ ba thùy là một trong những động vật đầu tiên có mắt phức. Nhóm này sống gần 300 triệu năm rồi biến mất trong đại tuyệt chủng cuối kỷ Permi.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(506.0, 497.0));
    })(),
    (() => {
      let _pipe = tv(
        "cooksonia",
        "Cooksonia",
        "Tracheophyta",
        "Rhyniopsida",
        "(chưa xếp)",
        "(chưa xếp)",
        "Cooksonia",
        "pertoni",
        new TuyetChung(),
        false,
        new Some(
          "Một trong những thực vật có mạch đầu tiên trên cạn. Cao chỉ vài cm, chưa có lá và rễ thật.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(433.0, 393.0));
    })(),
    (() => {
      let _pipe = dv(
        "dunkleosteus",
        "Cá giáp Dunkleosteus",
        "Chordata",
        "Placodermi",
        "Arthrodira",
        "Dunkleosteidae",
        "Dunkleosteus",
        "terrelli",
        new TuyetChung(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "Kẻ săn mồi khổng lồ của biển kỷ Devon. Không có răng mà dùng các tấm xương sắc như lưỡi kéo.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(382.0, 359.0));
    })(),
    (() => {
      let _pipe = tv(
        "archaeopteris",
        "Archaeopteris",
        "Tracheophyta",
        "Progymnospermopsida",
        "Archaeopteridales",
        "Archaeopteridaceae",
        "Archaeopteris",
        "hibernica",
        new TuyetChung(),
        false,
        new Some(
          "Một trong những 'cây gỗ thật' đầu tiên. Có thân gỗ như cây hạt trần nhưng vẫn sinh sản bằng bào tử như dương xỉ.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(385.0, 359.0));
    })(),
    (() => {
      let _pipe = tv(
        "lepidodendron",
        "Cây vảy (Lepidodendron)",
        "Tracheophyta",
        "Lycopodiopsida",
        "Lepidodendrales",
        "Lepidodendraceae",
        "Lepidodendron",
        "aculeatum",
        new TuyetChung(),
        false,
        new Some(
          "Cao tới 30 m, họ hàng của thông đất ngày nay. Phần lớn than đá trên thế giới hình thành từ những khu rừng loại cây này.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(323.0, 299.0));
    })(),
    (() => {
      let _pipe = dv(
        "meganeura",
        "Chuồn chuồn khổng lồ Meganeura",
        "Arthropoda",
        "Insecta",
        "Meganisoptera",
        "Meganeuridae",
        "Meganeura",
        "monyi",
        new TuyetChung(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "Sải cánh khoảng 65-70 cm. Không khí kỷ Than Đá giàu oxy (khoảng 30%), nên côn trùng lớn được như vậy.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(305.0, 299.0));
    })(),
    (() => {
      let _pipe = dv(
        "dimetrodon",
        "Dimetrodon",
        "Chordata",
        "Synapsida",
        "Pelycosauria",
        "Sphenacodontidae",
        "Dimetrodon",
        "limbatus",
        new TuyetChung(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "Không phải khủng long! Dimetrodon thuộc nhóm Synapsida, nhóm sau này tiến hóa thành thú, nên nó gần với con người hơn là với khủng long.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(295.0, 272.0));
    })(),
    (() => {
      let _pipe = dv(
        "plateosaurus",
        "Plateosaurus",
        "Chordata",
        "Reptilia",
        "Saurischia",
        "Plateosauridae",
        "Plateosaurus",
        "engelhardti",
        new TuyetChung(),
        new AnThucVat(),
        toList([]),
        false,
        new Some(
          "Một trong những khủng long ăn cỏ lớn đầu tiên, tổ tiên xa của các loài khủng long cổ dài.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(214.0, 204.0));
    })(),
    (() => {
      let _pipe = dv(
        "archaeopteryx",
        "Chim thủy tổ (Archaeopteryx)",
        "Chordata",
        "Aves",
        "Archaeopterygiformes",
        "Archaeopterygidae",
        "Archaeopteryx",
        "lithographica",
        new TuyetChung(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "Vừa có lông vũ như chim, vừa có răng và đuôi xương như khủng long. Là bằng chứng kinh điển cho thấy chim tiến hóa từ khủng long.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(151.0, 149.0));
    })(),
    (() => {
      let _pipe = dv(
        "t-rex",
        "Khủng long bạo chúa (T. rex)",
        "Chordata",
        "Reptilia",
        "Saurischia",
        "Tyrannosauridae",
        "Tyrannosaurus",
        "rex",
        new TuyetChung(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "T. rex sống gần thời con người hơn là gần thời Stegosaurus. Nó chết trong vụ va chạm thiên thạch 66 triệu năm trước.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(68.0, 66.0));
    })(),
    (() => {
      let _pipe = dv(
        "paraceratherium",
        "Tê giác khổng lồ Paraceratherium",
        "Chordata",
        "Mammalia",
        "Perissodactyla",
        "Paraceratheriidae",
        "Paraceratherium",
        "transouralicum",
        new TuyetChung(),
        new AnThucVat(),
        toList([]),
        false,
        new Some(
          "Một trong những thú trên cạn lớn nhất từng tồn tại (khoảng 15-20 tấn). Là họ hàng không sừng của tê giác.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(34.0, 23.0));
    })(),
    (() => {
      let _pipe = dv(
        "gigantopithecus",
        "Vượn khổng lồ Gigantopithecus",
        "Chordata",
        "Mammalia",
        "Primates",
        "Hominidae",
        "Gigantopithecus",
        "blacki",
        new TuyetChung(),
        new AnThucVat(),
        toList([]),
        false,
        new Some(
          "Vượn lớn nhất từng có, cao khoảng 3 m. Răng hóa thạch đã được tìm thấy trong hang Thẩm Khuyên (Lạng Sơn). Tuyệt chủng có lẽ vì rừng thưa dần khi khí hậu thay đổi.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(2.0, 0.25));
    })(),
    (() => {
      let _pipe = dv(
        "stegodon",
        "Voi cổ Stegodon",
        "Chordata",
        "Mammalia",
        "Proboscidea",
        "Stegodontidae",
        "Stegodon",
        "orientalis",
        new TuyetChung(),
        new AnThucVat(),
        toList([]),
        false,
        new Some(
          "Thường được tìm thấy cùng gấu trúc trong các hang động thời Pleistocene ở miền Bắc Việt Nam. Các nhà cổ sinh gọi đó là quần động vật 'Ailuropoda – Stegodon'.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(1.0, 0.01));
    })(),
    (() => {
      let _pipe = dv(
        "voi-ma-mut",
        "Voi ma mút lông xoăn",
        "Chordata",
        "Mammalia",
        "Proboscidea",
        "Elephantidae",
        "Mammuthus",
        "primigenius",
        new TuyetChung(),
        new AnThucVat(),
        toList([]),
        false,
        new Some(
          "Cùng họ với voi châu Á ngày nay. Quần thể cuối cùng trên đảo Wrangel còn sống khi người Ai Cập đã xây kim tự tháp.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(0.4, 0.004));
    })(),
    (() => {
      let _pipe = dv(
        "anomalocaris",
        "Anomalocaris",
        "Arthropoda",
        "Dinocaridida",
        "Radiodonta",
        "Anomalocarididae",
        "Anomalocaris",
        "canadensis",
        new TuyetChung(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "Kẻ săn mồi lớn nhất kỷ Cambri, dài khoảng nửa mét. Hai càng trước gập lại đưa mồi vào miệng tròn như lát dứa.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(515.0, 499.0));
    })(),
    (() => {
      let _pipe = dv(
        "ichthyostega",
        "Ichthyostega",
        "Chordata",
        "Sarcopterygii",
        "Ichthyostegalia",
        "Ichthyostegidae",
        "Ichthyostega",
        "stensioei",
        new TuyetChung(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "Một trong những động vật bốn chân đầu tiên. Chân có 7 ngón, vẫn sống chủ yếu dưới nước.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(365.0, 360.0));
    })(),
    (() => {
      let _pipe = dv(
        "mosasaurus",
        "Thương long",
        "Chordata",
        "Reptilia",
        "Squamata",
        "Mosasauridae",
        "Mosasaurus",
        "hoffmannii",
        new TuyetChung(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "Không phải khủng long mà là thằn lằn biển, họ hàng của kỳ đà và rắn. Dài tới 15 m.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(82.0, 66.0));
    })(),
    (() => {
      let _pipe = dv(
        "quetzalcoatlus",
        "Quetzalcoatlus",
        "Chordata",
        "Reptilia",
        "Pterosauria",
        "Azhdarchidae",
        "Quetzalcoatlus",
        "northropi",
        new TuyetChung(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "Thằn lằn bay lớn nhất từng biết, sải cánh khoảng 10–11 m. Đứng trên mặt đất cao ngang hươu cao cổ.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(68.0, 66.0));
    })(),
    (() => {
      let _pipe = dv(
        "titanoboa",
        "Titanoboa",
        "Chordata",
        "Reptilia",
        "Squamata",
        "Boidae",
        "Titanoboa",
        "cerrejonensis",
        new TuyetChung(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "Rắn lớn nhất từng biết, dài khoảng 13 m, sống ngay sau khi khủng long tuyệt chủng. Kích thước lớn cho thấy khí hậu nhiệt đới khi đó nóng hơn ngày nay.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(60.0, 58.0));
    })(),
    (() => {
      let _pipe = dv(
        "megalodon",
        "Cá mập Megalodon",
        "Chordata",
        "Chondrichthyes",
        "Lamniformes",
        "Otodontidae",
        "Otodus",
        "megalodon",
        new TuyetChung(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "Cá mập lớn nhất từng biết. Hóa thạch chủ yếu là răng, dài tới 18 cm. Săn cả cá voi.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(23.0, 3.6));
    })(),
    (() => {
      let _pipe = tv(
        "glossopteris",
        "Glossopteris",
        "Tracheophyta",
        "Gymnospermopsida",
        "Glossopteridales",
        "Glossopteridaceae",
        "Glossopteris",
        "browniana",
        new TuyetChung(),
        false,
        new Some(
          "Hóa thạch lá của nó có ở Nam Mỹ, châu Phi, Ấn Độ, Úc và Nam Cực: một bằng chứng sớm cho thuyết trôi dạt lục địa và siêu lục địa Gondwana.",
        ),
      );
      return nien_dai(_pipe, new DaTuyetChung(298.0, 250.0));
    })(),
  ]);
}
