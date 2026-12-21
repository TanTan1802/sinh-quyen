//// Sinh vật tiền sử: mỗi kỷ địa chất có ít nhất một đại diện.
////
//// Niên đại (triệu năm trước) là khoảng gần đúng của các mẫu hóa thạch
//// đã biết. Số liệu có thể thay đổi khi có phát hiện mới.

import gleam/option.{Some}
import sinh_quyen/du_lieu/tao.{dv, nien_dai, tv}
import sinh_quyen/loai.{
  type Loai, AnTap, AnThit, AnThucVat, DaTuyetChung, TuyetChung,
}

pub fn tat_ca() -> List(Loai) {
  [
    dv(
      "bo-ba-thuy",
      "Bọ ba thùy",
      "Arthropoda",
      "Trilobita",
      "Redlichiida",
      "Paradoxididae",
      "Paradoxides",
      "paradoxissimus",
      TuyetChung,
      AnTap,
      [],
      False,
      Some(
        "Bọ ba thùy là một trong những động vật đầu tiên có mắt phức. Nhóm này sống gần 300 triệu năm rồi biến mất trong đại tuyệt chủng cuối kỷ Permi.",
      ),
    )
      |> nien_dai(DaTuyetChung(506.0, 497.0)),
    tv(
      "cooksonia",
      "Cooksonia",
      "Tracheophyta",
      "Rhyniopsida",
      "(chưa xếp)",
      "(chưa xếp)",
      "Cooksonia",
      "pertoni",
      TuyetChung,
      False,
      Some(
        "Một trong những thực vật có mạch đầu tiên trên cạn. Cao chỉ vài cm, chưa có lá và rễ thật.",
      ),
    )
      |> nien_dai(DaTuyetChung(433.0, 393.0)),
    dv(
      "dunkleosteus",
      "Cá giáp Dunkleosteus",
      "Chordata",
      "Placodermi",
      "Arthrodira",
      "Dunkleosteidae",
      "Dunkleosteus",
      "terrelli",
      TuyetChung,
      AnThit,
      [],
      False,
      Some(
        "Kẻ săn mồi khổng lồ của biển kỷ Devon. Không có răng mà dùng các tấm xương sắc như lưỡi kéo.",
      ),
    )
      |> nien_dai(DaTuyetChung(382.0, 359.0)),
    tv(
      "archaeopteris",
      "Archaeopteris",
      "Tracheophyta",
      "Progymnospermopsida",
      "Archaeopteridales",
      "Archaeopteridaceae",
      "Archaeopteris",
      "hibernica",
      TuyetChung,
      False,
      Some(
        "Một trong những 'cây gỗ thật' đầu tiên. Có thân gỗ như cây hạt trần nhưng vẫn sinh sản bằng bào tử như dương xỉ.",
      ),
    )
      |> nien_dai(DaTuyetChung(385.0, 359.0)),
    tv(
      "lepidodendron",
      "Cây vảy (Lepidodendron)",
      "Tracheophyta",
      "Lycopodiopsida",
      "Lepidodendrales",
      "Lepidodendraceae",
      "Lepidodendron",
      "aculeatum",
      TuyetChung,
      False,
      Some(
        "Cao tới 30 m, họ hàng của thông đất ngày nay. Phần lớn than đá trên thế giới hình thành từ những khu rừng loại cây này.",
      ),
    )
      |> nien_dai(DaTuyetChung(323.0, 299.0)),
    dv(
      "meganeura",
      "Chuồn chuồn khổng lồ Meganeura",
      "Arthropoda",
      "Insecta",
      "Meganisoptera",
      "Meganeuridae",
      "Meganeura",
      "monyi",
      TuyetChung,
      AnThit,
      [],
      False,
      Some(
        "Sải cánh khoảng 65-70 cm. Không khí kỷ Than Đá giàu oxy (khoảng 30%), nên côn trùng lớn được như vậy.",
      ),
    )
      |> nien_dai(DaTuyetChung(305.0, 299.0)),
    dv(
      "dimetrodon",
      "Dimetrodon",
      "Chordata",
      "Synapsida",
      "Pelycosauria",
      "Sphenacodontidae",
      "Dimetrodon",
      "limbatus",
      TuyetChung,
      AnThit,
      [],
      False,
      Some(
        "Không phải khủng long! Dimetrodon thuộc nhóm Synapsida, nhóm sau này tiến hóa thành thú, nên nó gần với con người hơn là với khủng long.",
      ),
    )
      |> nien_dai(DaTuyetChung(295.0, 272.0)),
    dv(
      "plateosaurus",
      "Plateosaurus",
      "Chordata",
      "Reptilia",
      "Saurischia",
      "Plateosauridae",
      "Plateosaurus",
      "engelhardti",
      TuyetChung,
      AnThucVat,
      [],
      False,
      Some(
        "Một trong những khủng long ăn cỏ lớn đầu tiên, tổ tiên xa của các loài khủng long cổ dài.",
      ),
    )
      |> nien_dai(DaTuyetChung(214.0, 204.0)),
    dv(
      "archaeopteryx",
      "Chim thủy tổ (Archaeopteryx)",
      "Chordata",
      "Aves",
      "Archaeopterygiformes",
      "Archaeopterygidae",
      "Archaeopteryx",
      "lithographica",
      TuyetChung,
      AnThit,
      [],
      False,
      Some(
        "Vừa có lông vũ như chim, vừa có răng và đuôi xương như khủng long. Là bằng chứng kinh điển cho thấy chim tiến hóa từ khủng long.",
      ),
    )
      |> nien_dai(DaTuyetChung(151.0, 149.0)),
    dv(
      "t-rex",
      "Khủng long bạo chúa (T. rex)",
      "Chordata",
      "Reptilia",
      "Saurischia",
      "Tyrannosauridae",
      "Tyrannosaurus",
      "rex",
      TuyetChung,
      AnThit,
      [],
      False,
      Some(
        "T. rex sống gần thời con người hơn là gần thời Stegosaurus. Nó chết trong vụ va chạm thiên thạch 66 triệu năm trước.",
      ),
    )
      |> nien_dai(DaTuyetChung(68.0, 66.0)),
    dv(
      "paraceratherium",
      "Tê giác khổng lồ Paraceratherium",
      "Chordata",
      "Mammalia",
      "Perissodactyla",
      "Paraceratheriidae",
      "Paraceratherium",
      "transouralicum",
      TuyetChung,
      AnThucVat,
      [],
      False,
      Some(
        "Một trong những thú trên cạn lớn nhất từng tồn tại (khoảng 15-20 tấn). Là họ hàng không sừng của tê giác.",
      ),
    )
      |> nien_dai(DaTuyetChung(34.0, 23.0)),
    dv(
      "gigantopithecus",
      "Vượn khổng lồ Gigantopithecus",
      "Chordata",
      "Mammalia",
      "Primates",
      "Hominidae",
      "Gigantopithecus",
      "blacki",
      TuyetChung,
      AnThucVat,
      [],
      False,
      Some(
        "Vượn lớn nhất từng có, cao khoảng 3 m. Răng hóa thạch đã được tìm thấy trong hang Thẩm Khuyên (Lạng Sơn). Tuyệt chủng có lẽ vì rừng thưa dần khi khí hậu thay đổi.",
      ),
    )
      |> nien_dai(DaTuyetChung(2.0, 0.25)),
    dv(
      "stegodon",
      "Voi cổ Stegodon",
      "Chordata",
      "Mammalia",
      "Proboscidea",
      "Stegodontidae",
      "Stegodon",
      "orientalis",
      TuyetChung,
      AnThucVat,
      [],
      False,
      Some(
        "Thường được tìm thấy cùng gấu trúc trong các hang động thời Pleistocene ở miền Bắc Việt Nam. Các nhà cổ sinh gọi đó là quần động vật 'Ailuropoda – Stegodon'.",
      ),
    )
      |> nien_dai(DaTuyetChung(1.0, 0.01)),
    dv(
      "voi-ma-mut",
      "Voi ma mút lông xoăn",
      "Chordata",
      "Mammalia",
      "Proboscidea",
      "Elephantidae",
      "Mammuthus",
      "primigenius",
      TuyetChung,
      AnThucVat,
      [],
      False,
      Some(
        "Cùng họ với voi châu Á ngày nay. Quần thể cuối cùng trên đảo Wrangel còn sống khi người Ai Cập đã xây kim tự tháp.",
      ),
    )
      |> nien_dai(DaTuyetChung(0.4, 0.004)),
    dv(
      "anomalocaris",
      "Anomalocaris",
      "Arthropoda",
      "Dinocaridida",
      "Radiodonta",
      "Anomalocarididae",
      "Anomalocaris",
      "canadensis",
      TuyetChung,
      AnThit,
      [],
      False,
      Some(
        "Kẻ săn mồi lớn nhất kỷ Cambri, dài khoảng nửa mét. Hai càng trước gập lại đưa mồi vào miệng tròn như lát dứa.",
      ),
    )
      |> nien_dai(DaTuyetChung(515.0, 499.0)),
    dv(
      "ichthyostega",
      "Ichthyostega",
      "Chordata",
      "Sarcopterygii",
      "Ichthyostegalia",
      "Ichthyostegidae",
      "Ichthyostega",
      "stensioei",
      TuyetChung,
      AnThit,
      [],
      False,
      Some(
        "Một trong những động vật bốn chân đầu tiên. Chân có 7 ngón, vẫn sống chủ yếu dưới nước.",
      ),
    )
      |> nien_dai(DaTuyetChung(365.0, 360.0)),
    dv(
      "mosasaurus",
      "Thương long",
      "Chordata",
      "Reptilia",
      "Squamata",
      "Mosasauridae",
      "Mosasaurus",
      "hoffmannii",
      TuyetChung,
      AnThit,
      [],
      False,
      Some(
        "Không phải khủng long mà là thằn lằn biển, họ hàng của kỳ đà và rắn. Dài tới 15 m.",
      ),
    )
      |> nien_dai(DaTuyetChung(82.0, 66.0)),
    dv(
      "quetzalcoatlus",
      "Quetzalcoatlus",
      "Chordata",
      "Reptilia",
      "Pterosauria",
      "Azhdarchidae",
      "Quetzalcoatlus",
      "northropi",
      TuyetChung,
      AnThit,
      [],
      False,
      Some(
        "Thằn lằn bay lớn nhất từng biết, sải cánh khoảng 10–11 m. Đứng trên mặt đất cao ngang hươu cao cổ.",
      ),
    )
      |> nien_dai(DaTuyetChung(68.0, 66.0)),
    dv(
      "titanoboa",
      "Titanoboa",
      "Chordata",
      "Reptilia",
      "Squamata",
      "Boidae",
      "Titanoboa",
      "cerrejonensis",
      TuyetChung,
      AnThit,
      [],
      False,
      Some(
        "Rắn lớn nhất từng biết, dài khoảng 13 m, sống ngay sau khi khủng long tuyệt chủng. Kích thước lớn cho thấy khí hậu nhiệt đới khi đó nóng hơn ngày nay.",
      ),
    )
      |> nien_dai(DaTuyetChung(60.0, 58.0)),
    dv(
      "megalodon",
      "Cá mập Megalodon",
      "Chordata",
      "Chondrichthyes",
      "Lamniformes",
      "Otodontidae",
      "Otodus",
      "megalodon",
      TuyetChung,
      AnThit,
      [],
      False,
      Some(
        "Cá mập lớn nhất từng biết. Hóa thạch chủ yếu là răng, dài tới 18 cm. Săn cả cá voi.",
      ),
    )
      |> nien_dai(DaTuyetChung(23.0, 3.6)),
    tv(
      "glossopteris",
      "Glossopteris",
      "Tracheophyta",
      "Gymnospermopsida",
      "Glossopteridales",
      "Glossopteridaceae",
      "Glossopteris",
      "browniana",
      TuyetChung,
      False,
      Some(
        "Hóa thạch lá của nó có ở Nam Mỹ, châu Phi, Ấn Độ, Úc và Nam Cực: một bằng chứng sớm cho thuyết trôi dạt lục địa và siêu lục địa Gondwana.",
      ),
    )
      |> nien_dai(DaTuyetChung(298.0, 250.0)),
  ]
}
