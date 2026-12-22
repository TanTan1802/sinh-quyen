import * as $list from "../../../gleam_stdlib/gleam/list.mjs";
import * as $option from "../../../gleam_stdlib/gleam/option.mjs";
import { Some } from "../../../gleam_stdlib/gleam/option.mjs";
import { toList } from "../../gleam.mjs";
import * as $tao from "../../sinh_quyen/du_lieu/tao.mjs";
import { bao_ton_tai, de_doa, dv, tv } from "../../sinh_quyen/du_lieu/tao.mjs";
import * as $loai from "../../sinh_quyen/loai.mjs";
import {
  AnTap,
  AnThit,
  AnThucVat,
  BayThu,
  BienDoiKhiHau,
  BuonBan,
  ChuaXacMinh,
  CucKyNguyCap,
  GanBiDeDoa,
  ItQuanTam,
  KhaiThac,
  MatSinhCanh,
  NguyCap,
  ONhiem,
  SanBat,
  SapNguyCap,
  XungDotNguoi,
} from "../../sinh_quyen/loai.mjs";

function nui_da_voi() {
  return toList([
    (() => {
      let _pipe = tv(
        "nghien",
        "Nghiến",
        "Tracheophyta",
        "Magnoliopsida",
        "Malvales",
        "Malvaceae",
        "Excentrodendron",
        "tonkinense",
        new ChuaXacMinh(),
        false,
        new Some(
          "Chỉ mọc trên núi đá vôi, rễ len vào khe đá. Gỗ rất cứng, nổi tiếng làm thớt nghiến, nên bị khai thác mạnh.",
        ),
      );
      return de_doa(_pipe, toList([new KhaiThac()]));
    })(),
    (() => {
      let _pipe = tv(
        "trai-ly",
        "Trai lý",
        "Tracheophyta",
        "Magnoliopsida",
        "Malpighiales",
        "Clusiaceae",
        "Garcinia",
        "fagraeoides",
        new ChuaXacMinh(),
        false,
        new Some("Cây gỗ cứng của núi đá vôi, cùng chi với cây măng cụt."),
      );
      return de_doa(_pipe, toList([new KhaiThac()]));
    })(),
    (() => {
      let _pipe = dv(
        "vooc-mong-trang",
        "Voọc mông trắng",
        "Chordata",
        "Mammalia",
        "Primates",
        "Cercopithecidae",
        "Trachypithecus",
        "delacouri",
        new CucKyNguyCap(),
        new AnThucVat(),
        toList(["nghien", "trai-ly"]),
        true,
        new Some(
          "Đặc hữu Việt Nam, chỉ còn vài trăm cá thể trên các dãy núi đá vôi phía Bắc. Lông đen tuyền với một mảng trắng ở mông và đùi.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new SanBat(), new MatSinhCanh()]));
      return bao_ton_tai(
        _pipe$1,
        toList(["Khu BTTN đất ngập nước Vân Long (Ninh Bình)"]),
      );
    })(),
    (() => {
      let _pipe = dv(
        "vooc-ha-tinh",
        "Voọc Hà Tĩnh",
        "Chordata",
        "Mammalia",
        "Primates",
        "Cercopithecidae",
        "Trachypithecus",
        "hatinhensis",
        new NguyCap(),
        new AnThucVat(),
        toList(["nghien", "trai-ly"]),
        false,
        new Some(
          "Sống ở núi đá vôi miền Trung Việt Nam và một phần Lào. Ban ngày kiếm ăn, đêm ngủ trong hang và vách đá.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new SanBat(), new MatSinhCanh()]));
      return bao_ton_tai(
        _pipe$1,
        toList(["VQG Phong Nha – Kẻ Bàng (Quảng Bình)"]),
      );
    })(),
    (() => {
      let _pipe = dv(
        "vooc-den-ma-trang",
        "Voọc đen má trắng",
        "Chordata",
        "Mammalia",
        "Primates",
        "Cercopithecidae",
        "Trachypithecus",
        "francoisi",
        new NguyCap(),
        new AnThucVat(),
        toList(["nghien"]),
        false,
        new Some(
          "Núi đá vôi Đông Bắc Việt Nam và Nam Trung Quốc. Ba loài voọc trên cùng chi Trachypithecus, tách nhau bởi các vùng núi đá vôi như những 'hòn đảo' trên đất liền.",
        ),
      );
      return de_doa(_pipe, toList([new SanBat(), new MatSinhCanh()]));
    })(),
    (() => {
      let _pipe = dv(
        "cu-li-nho",
        "Cu li nhỏ",
        "Chordata",
        "Mammalia",
        "Primates",
        "Lorisidae",
        "Nycticebus",
        "pygmaeus",
        new NguyCap(),
        new AnTap(),
        toList([]),
        false,
        new Some(
          "Một trong rất ít linh trưởng có nọc độc: tuyến ở khuỷu tay tiết chất độc, trộn với nước bọt. Ăn nhựa cây, mật hoa và côn trùng (chưa có trong bộ dữ liệu).",
        ),
      );
      return de_doa(
        _pipe,
        toList([new BuonBan(), new SanBat(), new MatSinhCanh()]),
      );
    })(),
    (() => {
      let _pipe = dv(
        "bao-gam",
        "Báo gấm",
        "Chordata",
        "Mammalia",
        "Carnivora",
        "Felidae",
        "Neofelis",
        "nebulosa",
        new SapNguyCap(),
        new AnThit(),
        toList(["vooc-ha-tinh", "vooc-den-ma-trang", "vooc-mong-trang"]),
        false,
        new Some(
          "Có răng nanh dài nhất so với cơ thể trong họ Mèo. Leo trèo rất giỏi, có thể săn cả linh trưởng trên cây.",
        ),
      );
      return de_doa(
        _pipe,
        toList([new SanBat(), new BuonBan(), new MatSinhCanh(), new BayThu()]),
      );
    })(),
  ]);
}

function rung_khop() {
  return toList([
    tv(
      "co-lau",
      "Cỏ lau",
      "Tracheophyta",
      "Liliopsida",
      "Poales",
      "Poaceae",
      "Saccharum",
      "spontaneum",
      new ItQuanTam(),
      false,
      new Some(
        "Họ hàng hoang dã của cây mía. Mọc dày ở trảng cỏ và ven suối, là nguồn thức ăn của nhiều loài thú móng guốc.",
      ),
    ),
    tv(
      "dau-tra-beng",
      "Dầu trà beng",
      "Tracheophyta",
      "Magnoliopsida",
      "Malvales",
      "Dipterocarpaceae",
      "Dipterocarpus",
      "obtusifolius",
      new ChuaXacMinh(),
      false,
      new Some(
        "Cây đặc trưng của rừng khộp: rụng lá vào mùa khô để giữ nước, vỏ dày chịu được lửa rừng. Lá non là thức ăn của nai, gỗ chết nuôi mối.",
      ),
    ),
    (() => {
      let _pipe = dv(
        "nai",
        "Nai",
        "Chordata",
        "Mammalia",
        "Artiodactyla",
        "Cervidae",
        "Rusa",
        "unicolor",
        new SapNguyCap(),
        new AnThucVat(),
        toList(["co-lau", "dau-tra-beng"]),
        false,
        new Some(
          "Loài hươu nai lớn nhất Việt Nam, con đực nặng tới hơn 200 kg.",
        ),
      );
      return de_doa(
        _pipe,
        toList([new SanBat(), new BayThu(), new MatSinhCanh()]),
      );
    })(),
    dv(
      "heo-rung",
      "Lợn rừng",
      "Chordata",
      "Mammalia",
      "Artiodactyla",
      "Suidae",
      "Sus",
      "scrofa",
      new ItQuanTam(),
      new AnTap(),
      toList(["co-lau"]),
      false,
      new Some("Tổ tiên hoang dã của lợn nhà. Dùng mõm xới đất tìm rễ, củ."),
    ),
    (() => {
      let _pipe = dv(
        "cong",
        "Công",
        "Chordata",
        "Aves",
        "Galliformes",
        "Phasianidae",
        "Pavo",
        "muticus",
        new NguyCap(),
        new AnTap(),
        toList(["co-lau"]),
        false,
        new Some(
          "Công xanh từng phổ biến khắp Đông Nam Á, nay chỉ còn các quần thể nhỏ, ở Việt Nam chủ yếu tại Tây Nguyên. Cùng họ Trĩ với gà lôi lam mào trắng.",
        ),
      );
      let _pipe$1 = de_doa(
        _pipe,
        toList([new SanBat(), new MatSinhCanh(), new BuonBan()]),
      );
      return bao_ton_tai(
        _pipe$1,
        toList(["VQG Yok Đôn (Đắk Lắk)", "VQG Cát Tiên"]),
      );
    })(),
    dv(
      "moi",
      "Mối đất",
      "Arthropoda",
      "Insecta",
      "Blattodea",
      "Termitidae",
      "Odontotermes",
      "formosanus",
      new ChuaXacMinh(),
      new AnThucVat(),
      toList(["dau-tra-beng", "co-lau"]),
      false,
      new Some(
        "Mối thuộc bộ Gián (Blattodea). Chúng 'trồng' nấm mối trong tổ: nấm phân giải gỗ và cỏ khô thành thức ăn mà mối tiêu hóa được.",
      ),
    ),
    (() => {
      let _pipe = dv(
        "gau-cho",
        "Gấu chó",
        "Chordata",
        "Mammalia",
        "Carnivora",
        "Ursidae",
        "Helarctos",
        "malayanus",
        new SapNguyCap(),
        new AnTap(),
        toList(["moi"]),
        false,
        new Some(
          "Loài gấu nhỏ nhất thế giới. Lưỡi dài tới 25 cm để moi mối, kiến và mật ong.",
        ),
      );
      return de_doa(
        _pipe,
        toList([new BuonBan(), new BayThu(), new MatSinhCanh()]),
      );
    })(),
    (() => {
      let _pipe = dv(
        "cho-soi-lua",
        "Chó sói lửa",
        "Chordata",
        "Mammalia",
        "Carnivora",
        "Canidae",
        "Cuon",
        "alpinus",
        new NguyCap(),
        new AnThit(),
        toList(["nai", "heo-rung"]),
        false,
        new Some(
          "Săn theo bầy, có thể hạ con mồi nặng gấp nhiều lần mình. Ở Việt Nam gần như không còn quan sát được.",
        ),
      );
      return de_doa(
        _pipe,
        toList([new BayThu(), new SanBat(), new MatSinhCanh()]),
      );
    })(),
    (() => {
      let _pipe = dv(
        "tran-dat",
        "Trăn đất",
        "Chordata",
        "Reptilia",
        "Squamata",
        "Pythonidae",
        "Python",
        "bivittatus",
        new SapNguyCap(),
        new AnThit(),
        toList(["heo-rung", "nai"]),
        false,
        new Some(
          "Một trong những loài rắn lớn nhất thế giới. Siết chết con mồi rồi nuốt chửng, có thể nhịn ăn hàng tháng sau một bữa lớn.",
        ),
      );
      return de_doa(
        _pipe,
        toList([new BuonBan(), new SanBat(), new MatSinhCanh()]),
      );
    })(),
  ]);
}

function rung_ngap_man() {
  return toList([
    tv(
      "mam-trang",
      "Mắm trắng",
      "Tracheophyta",
      "Magnoliopsida",
      "Lamiales",
      "Acanthaceae",
      "Avicennia",
      "marina",
      new ItQuanTam(),
      false,
      new Some(
        "Cây tiên phong của rừng ngập mặn: mọc trước trên bãi bồi mới, giữ bùn cho đước theo sau. Rễ thở mọc thẳng lên khỏi bùn như những chiếc bút chì.",
      ),
    ),
    dv(
      "cua-la-duoc",
      "Cua ăn lá đước",
      "Arthropoda",
      "Malacostraca",
      "Decapoda",
      "Sesarmidae",
      "Episesarma",
      "versicolor",
      new ChuaXacMinh(),
      new AnThucVat(),
      toList(["duoc", "mam-trang"]),
      false,
      new Some(
        "Họ cua Sesarmidae ăn và chôn tới một nửa lượng lá rụng của rừng ngập mặn. Không có chúng, năng lượng của rừng bị nước triều cuốn trôi ra biển.",
      ),
    ),
    (() => {
      let _pipe = dv(
        "khi-duoi-dai",
        "Khỉ đuôi dài",
        "Chordata",
        "Mammalia",
        "Primates",
        "Cercopithecidae",
        "Macaca",
        "fascicularis",
        new NguyCap(),
        new AnTap(),
        toList(["cua-la-duoc", "duoc"]),
        false,
        new Some(
          "Còn gọi là khỉ ăn cua. Từng rất phổ biến, nhưng bị bắt hàng loạt để buôn bán và làm thí nghiệm, nên IUCN nâng lên mức Nguy cấp năm 2022.",
        ),
      );
      let _pipe$1 = de_doa(
        _pipe,
        toList([new BuonBan(), new SanBat(), new XungDotNguoi()]),
      );
      return bao_ton_tai(
        _pipe$1,
        toList(["Khu dự trữ sinh quyển rừng ngập mặn Cần Giờ"]),
      );
    })(),
    (() => {
      let _pipe = dv(
        "rai-ca-long-mui",
        "Rái cá lông mũi",
        "Chordata",
        "Mammalia",
        "Carnivora",
        "Mustelidae",
        "Lutra",
        "sumatrana",
        new NguyCap(),
        new AnThit(),
        toList(["cua-la-duoc"]),
        false,
        new Some(
          "Từng được coi là đã mất ở Việt Nam, rồi được ghi nhận lại ở rừng tràm U Minh. Một trong những loài rái cá hiếm nhất thế giới.",
        ),
      );
      let _pipe$1 = de_doa(
        _pipe,
        toList([new BayThu(), new BuonBan(), new MatSinhCanh()]),
      );
      return bao_ton_tai(_pipe$1, toList(["VQG U Minh Hạ (Cà Mau)"]));
    })(),
    (() => {
      let _pipe = dv(
        "co-thia",
        "Cò thìa",
        "Chordata",
        "Aves",
        "Pelecaniformes",
        "Threskiornithidae",
        "Platalea",
        "minor",
        new NguyCap(),
        new AnThit(),
        toList(["cua-la-duoc"]),
        false,
        new Some(
          "Mỏ dẹt hình thìa, quét qua lại trong nước nông để bắt mồi. Trú đông ở các bãi bồi cửa sông Hồng.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new MatSinhCanh(), new ONhiem()]));
      return bao_ton_tai(_pipe$1, toList(["VQG Xuân Thủy (Nam Định)"]));
    })(),
    dv(
      "ca-thoi-loi",
      "Cá thòi lòi",
      "Chordata",
      "Actinopterygii",
      "Gobiiformes",
      "Oxudercidae",
      "Periophthalmodon",
      "schlosseri",
      new ItQuanTam(),
      new AnThit(),
      toList(["cua-la-duoc"]),
      false,
      new Some(
        "Cá 'đi bộ' trên bùn bằng vây ngực và thở qua da khi ra khỏi nước. Đào hang trong bùn để giữ ẩm.",
      ),
    ),
    dv(
      "ca-sau-nuoc-man",
      "Cá sấu nước mặn",
      "Chordata",
      "Reptilia",
      "Crocodylia",
      "Crocodylidae",
      "Crocodylus",
      "porosus",
      new ItQuanTam(),
      new AnThit(),
      toList(["khi-duoi-dai", "rai-ca-long-mui", "ca-thoi-loi"]),
      false,
      new Some(
        "Loài bò sát lớn nhất còn sống. Toàn cầu chưa bị đe dọa (LC), nhưng ở Việt Nam gần như đã biến mất ngoài tự nhiên.",
      ),
    ),
  ]);
}

function bien() {
  return toList([
    (() => {
      let _pipe = tv(
        "co-bien",
        "Cỏ biển",
        "Tracheophyta",
        "Liliopsida",
        "Alismatales",
        "Hydrocharitaceae",
        "Enhalus",
        "acoroides",
        new ItQuanTam(),
        false,
        new Some(
          "Không phải tảo: cỏ biển là thực vật có hoa, ra hoa và thụ phấn dưới nước. Thảm cỏ biển là bãi ăn của bò biển và rùa xanh.",
        ),
      );
      return de_doa(_pipe, toList([new ONhiem(), new MatSinhCanh()]));
    })(),
    (() => {
      let _pipe = dv(
        "bo-bien",
        "Bò biển",
        "Chordata",
        "Mammalia",
        "Sirenia",
        "Dugongidae",
        "Dugong",
        "dugon",
        new SapNguyCap(),
        new AnThucVat(),
        toList(["co-bien"]),
        false,
        new Some(
          "Thú biển duy nhất chỉ ăn thực vật. Họ hàng gần với voi hơn là với cá voi. Ở Việt Nam chỉ còn vài chục cá thể quanh Côn Đảo và Phú Quốc.",
        ),
      );
      let _pipe$1 = de_doa(
        _pipe,
        toList([new KhaiThac(), new MatSinhCanh(), new ONhiem()]),
      );
      return bao_ton_tai(
        _pipe$1,
        toList(["VQG Côn Đảo", "Khu bảo tồn biển Phú Quốc"]),
      );
    })(),
    (() => {
      let _pipe = dv(
        "rua-xanh",
        "Rùa xanh",
        "Chordata",
        "Reptilia",
        "Testudines",
        "Cheloniidae",
        "Chelonia",
        "mydas",
        new NguyCap(),
        new AnThucVat(),
        toList(["co-bien"]),
        false,
        new Some(
          "Rùa biển duy nhất ăn cỏ biển khi trưởng thành. Côn Đảo là bãi đẻ quan trọng nhất của rùa xanh ở Việt Nam. Cùng họ với đồi mồi.",
        ),
      );
      let _pipe$1 = de_doa(
        _pipe,
        toList([
          new KhaiThac(),
          new ONhiem(),
          new BienDoiKhiHau(),
          new BuonBan(),
        ]),
      );
      return bao_ton_tai(_pipe$1, toList(["VQG Côn Đảo"]));
    })(),
    (() => {
      let _pipe = dv(
        "ca-map-ho",
        "Cá mập hổ",
        "Chordata",
        "Chondrichthyes",
        "Carcharhiniformes",
        "Carcharhinidae",
        "Galeocerdo",
        "cuvier",
        new GanBiDeDoa(),
        new AnThit(),
        toList(["rua-xanh", "bo-bien"]),
        false,
        new Some(
          "Răng hình răng cưa cắt được cả mai rùa biển. Là kẻ săn đầu bảng của các thảm cỏ biển.",
        ),
      );
      return de_doa(_pipe, toList([new KhaiThac()]));
    })(),
    (() => {
      let _pipe = dv(
        "ca-map-voi",
        "Cá mập voi",
        "Chordata",
        "Chondrichthyes",
        "Orectolobiformes",
        "Rhincodontidae",
        "Rhincodon",
        "typus",
        new NguyCap(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "Loài cá lớn nhất thế giới, dài tới hơn 12 m. Lọc nước để ăn sinh vật phù du và cá nhỏ (chưa có trong bộ dữ liệu).",
        ),
      );
      return de_doa(_pipe, toList([new KhaiThac(), new BuonBan()]));
    })(),
    (() => {
      let _pipe = dv(
        "san-ho",
        "San hô sừng hươu",
        "Cnidaria",
        "Anthozoa",
        "Scleractinia",
        "Acroporidae",
        "Acropora",
        "muricata",
        new GanBiDeDoa(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "Là động vật, nhưng phần lớn năng lượng đến từ tảo quang hợp sống trong mô (zooxanthellae). Nước biển nóng lên làm tảo rời đi, san hô bị tẩy trắng và có thể chết.",
        ),
      );
      let _pipe$1 = de_doa(
        _pipe,
        toList([new BienDoiKhiHau(), new ONhiem(), new KhaiThac()]),
      );
      return bao_ton_tai(
        _pipe$1,
        toList(["Khu bảo tồn biển Hòn Mun (Nha Trang)"]),
      );
    })(),
  ]);
}

export function tat_ca() {
  let _pipe = toList([nui_da_voi(), rung_khop(), rung_ngap_man(), bien()]);
  return $list.flatten(_pipe);
}
