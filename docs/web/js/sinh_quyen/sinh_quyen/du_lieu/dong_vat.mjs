import * as $list from "../../../gleam_stdlib/gleam/list.mjs";
import * as $option from "../../../gleam_stdlib/gleam/option.mjs";
import { None, Some } from "../../../gleam_stdlib/gleam/option.mjs";
import { toList } from "../../gleam.mjs";
import * as $tao from "../../sinh_quyen/du_lieu/tao.mjs";
import { bao_ton_tai, de_doa, dv, mat_tai_vn, nien_dai } from "../../sinh_quyen/du_lieu/tao.mjs";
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
  HoaThachSong,
  ItQuanTam,
  KhaiThac,
  MatSinhCanh,
  NguyCap,
  ONhiem,
  SanBat,
  SapNguyCap,
  ThieuDuLieu,
  XungDotNguoi,
} from "../../sinh_quyen/loai.mjs";

function thu() {
  return toList([
    (() => {
      let _pipe = dv(
        "ho",
        "Hổ",
        "Chordata",
        "Mammalia",
        "Carnivora",
        "Felidae",
        "Panthera",
        "tigris",
        new NguyCap(),
        new AnThit(),
        toList(["huou-sao", "bo-tot"]),
        false,
        new Some(
          "Phân loài ở Đông Dương được coi là gần như đã biến mất khỏi tự nhiên ở Việt Nam.",
        ),
      );
      return de_doa(
        _pipe,
        toList([new SanBat(), new BuonBan(), new MatSinhCanh(), new BayThu()]),
      );
    })(),
    (() => {
      let _pipe = dv(
        "bao-hoa-mai",
        "Báo hoa mai",
        "Chordata",
        "Mammalia",
        "Carnivora",
        "Felidae",
        "Panthera",
        "pardus",
        new SapNguyCap(),
        new AnThit(),
        toList(["huou-sao", "cha-va-chan-nau"]),
        false,
        new Some("Cùng chi Panthera với hổ, nên là họ hàng rất gần."),
      );
      return de_doa(
        _pipe,
        toList([new SanBat(), new BuonBan(), new MatSinhCanh(), new BayThu()]),
      );
    })(),
    (() => {
      let _pipe = dv(
        "gau-ngua",
        "Gấu ngựa",
        "Chordata",
        "Mammalia",
        "Carnivora",
        "Ursidae",
        "Ursus",
        "thibetanus",
        new SapNguyCap(),
        new AnTap(),
        toList(["ong-mat", "sung"]),
        false,
        new Some(
          "Từng bị nuôi nhốt hàng loạt để lấy mật. Nhiều cá thể đã được giải cứu.",
        ),
      );
      let _pipe$1 = de_doa(
        _pipe,
        toList([new BuonBan(), new BayThu(), new MatSinhCanh()]),
      );
      return bao_ton_tai(
        _pipe$1,
        toList(["Trung tâm cứu hộ gấu Tam Đảo (Vĩnh Phúc)"]),
      );
    })(),
    (() => {
      let _pipe = dv(
        "voi",
        "Voi châu Á",
        "Chordata",
        "Mammalia",
        "Proboscidea",
        "Elephantidae",
        "Elephas",
        "maximus",
        new NguyCap(),
        new AnThucVat(),
        toList(["tre-gai", "co-tranh"]),
        false,
        new Some(
          "Một con voi trưởng thành có thể ăn hơn 100 kg thực vật mỗi ngày.",
        ),
      );
      let _pipe$1 = de_doa(
        _pipe,
        toList([new MatSinhCanh(), new XungDotNguoi(), new SanBat()]),
      );
      return bao_ton_tai(_pipe$1, toList(["VQG Yok Đôn (Đắk Lắk)"]));
    })(),
    (() => {
      let _pipe = dv(
        "te-giac-java",
        "Tê giác Java",
        "Chordata",
        "Mammalia",
        "Perissodactyla",
        "Rhinocerotidae",
        "Rhinoceros",
        "sondaicus",
        new CucKyNguyCap(),
        new AnThucVat(),
        toList([]),
        false,
        new Some(
          "Cá thể cuối cùng ở Việt Nam bị bắn chết và cắt sừng tại VQG Cát Tiên. Loài chỉ còn ở VQG Ujung Kulon (Indonesia).",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new SanBat(), new BuonBan()]));
      return mat_tai_vn(_pipe$1, 2010);
    })(),
    (() => {
      let _pipe = dv(
        "sao-la",
        "Sao la",
        "Chordata",
        "Mammalia",
        "Artiodactyla",
        "Bovidae",
        "Pseudoryx",
        "nghetinhensis",
        new CucKyNguyCap(),
        new AnThucVat(),
        toList(["sung"]),
        true,
        new Some(
          "Phát hiện năm 1992 ở Vũ Quang, Hà Tĩnh. Chỉ sống ở dãy Trường Sơn. Thức ăn: lá cây ven suối, theo các ghi nhận ít ỏi khi nuôi nhốt ngắn ngày. Gần như chưa có quan sát nào ngoài tự nhiên.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new BayThu(), new MatSinhCanh()]));
      return bao_ton_tai(
        _pipe$1,
        toList([
          "VQG Vũ Quang (Hà Tĩnh)",
          "Khu BTTN Sao la Thừa Thiên Huế",
          "Khu BTTN Sao la Quảng Nam",
        ]),
      );
    })(),
    (() => {
      let _pipe = dv(
        "bo-tot",
        "Bò tót",
        "Chordata",
        "Mammalia",
        "Artiodactyla",
        "Bovidae",
        "Bos",
        "gaurus",
        new SapNguyCap(),
        new AnThucVat(),
        toList(["co-tranh", "tre-gai"]),
        false,
        new Some(
          "Loài bò hoang lớn nhất thế giới. Con đực có thể nặng hơn 1 tấn.",
        ),
      );
      let _pipe$1 = de_doa(
        _pipe,
        toList([new SanBat(), new MatSinhCanh(), new BayThu()]),
      );
      return bao_ton_tai(_pipe$1, toList(["VQG Cát Tiên"]));
    })(),
    (() => {
      let _pipe = dv(
        "bo-xam",
        "Bò xám (Kouprey)",
        "Chordata",
        "Mammalia",
        "Artiodactyla",
        "Bovidae",
        "Bos",
        "sauveli",
        new CucKyNguyCap(),
        new AnThucVat(),
        toList(["co-tranh"]),
        false,
        new Some(
          "Được khoa học mô tả năm 1937. Đã hàng chục năm không có ghi nhận chắc chắn. IUCN đánh dấu là 'có thể đã tuyệt chủng'.",
        ),
      );
      return de_doa(_pipe, toList([new SanBat(), new MatSinhCanh()]));
    })(),
    dv(
      "trau",
      "Trâu nhà",
      "Chordata",
      "Mammalia",
      "Artiodactyla",
      "Bovidae",
      "Bubalus",
      "bubalis",
      new ChuaXacMinh(),
      new AnThucVat(),
      toList(["co-tranh", "lua"]),
      false,
      new Some("Vật nuôi. Tổ tiên hoang dã là trâu rừng Bubalus arnee."),
    ),
    dv(
      "huou-sao",
      "Hươu sao",
      "Chordata",
      "Mammalia",
      "Artiodactyla",
      "Cervidae",
      "Cervus",
      "nippon",
      new ItQuanTam(),
      new AnThucVat(),
      toList(["co-tranh", "tre-gai"]),
      false,
      new None(),
    ),
    (() => {
      let _pipe = dv(
        "mang-truong-son",
        "Mang Trường Sơn",
        "Chordata",
        "Mammalia",
        "Artiodactyla",
        "Cervidae",
        "Muntiacus",
        "truongsonensis",
        new ThieuDuLieu(),
        new AnThucVat(),
        toList([]),
        false,
        new Some(
          "Một trong nhiều loài thú lớn mới được phát hiện ở Trường Sơn vào thập niên 1990.",
        ),
      );
      return de_doa(_pipe, toList([new BayThu()]));
    })(),
    (() => {
      let _pipe = dv(
        "vooc-cat-ba",
        "Voọc Cát Bà",
        "Chordata",
        "Mammalia",
        "Primates",
        "Cercopithecidae",
        "Trachypithecus",
        "poliocephalus",
        new CucKyNguyCap(),
        new AnThucVat(),
        toList(["sung"]),
        true,
        new Some(
          "Chỉ còn ở quần đảo Cát Bà, Hải Phòng. Là một trong những loài linh trưởng hiếm nhất thế giới. Thức ăn: chủ yếu lá non, chồi, hoa, quả của nhiều loài cây trên núi đá vôi; dữ liệu này chỉ ghi Sung.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new SanBat(), new MatSinhCanh()]));
      return bao_ton_tai(_pipe$1, toList(["VQG Cát Bà (Hải Phòng)"]));
    })(),
    (() => {
      let _pipe = dv(
        "vooc-mui-hech",
        "Voọc mũi hếch",
        "Chordata",
        "Mammalia",
        "Primates",
        "Cercopithecidae",
        "Rhinopithecus",
        "avunculus",
        new CucKyNguyCap(),
        new AnThucVat(),
        toList(["sung"]),
        true,
        new Some("Đặc hữu Đông Bắc Việt Nam. Có chiếc mũi hếch đặc trưng."),
      );
      let _pipe$1 = de_doa(_pipe, toList([new SanBat(), new MatSinhCanh()]));
      return bao_ton_tai(_pipe$1, toList(["Khu BTTN Khau Ca (Hà Giang)"]));
    })(),
    (() => {
      let _pipe = dv(
        "cha-va-chan-nau",
        "Chà vá chân nâu",
        "Chordata",
        "Mammalia",
        "Primates",
        "Cercopithecidae",
        "Pygathrix",
        "nemaeus",
        new CucKyNguyCap(),
        new AnThucVat(),
        toList(["sung"]),
        false,
        new Some(
          "Được gọi là 'nữ hoàng linh trưởng'. Có đàn lớn ở bán đảo Sơn Trà, Đà Nẵng. Thức ăn: chủ yếu là lá. Dạ dày nhiều ngăn có vi khuẩn giúp tiêu hóa xơ.",
        ),
      );
      let _pipe$1 = de_doa(
        _pipe,
        toList([new SanBat(), new MatSinhCanh(), new BuonBan()]),
      );
      return bao_ton_tai(_pipe$1, toList(["Bán đảo Sơn Trà (Đà Nẵng)"]));
    })(),
    (() => {
      let _pipe = dv(
        "vuon-cao-vit",
        "Vượn Cao vít",
        "Chordata",
        "Mammalia",
        "Primates",
        "Hylobatidae",
        "Nomascus",
        "nasutus",
        new CucKyNguyCap(),
        new AnThucVat(),
        toList(["sung"]),
        false,
        new Some(
          "Từng bị coi là đã tuyệt chủng, rồi được tái phát hiện năm 2002 ở Cao Bằng. Chỉ còn vài chục cá thể.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new MatSinhCanh(), new SanBat()]));
      return bao_ton_tai(
        _pipe$1,
        toList([
          "Khu bảo tồn loài và sinh cảnh Vượn Cao vít (Trùng Khánh, Cao Bằng)",
        ]),
      );
    })(),
    dv(
      "chuot-dong",
      "Chuột đồng",
      "Chordata",
      "Mammalia",
      "Rodentia",
      "Muridae",
      "Rattus",
      "argentiventer",
      new ItQuanTam(),
      new AnTap(),
      toList(["lua"]),
      false,
      new Some(
        "Là loài gây hại lúa, nhưng cũng là con mồi chính của rắn và chim săn mồi.",
      ),
    ),
    (() => {
      let _pipe = dv(
        "te-te",
        "Tê tê Java",
        "Chordata",
        "Mammalia",
        "Pholidota",
        "Manidae",
        "Manis",
        "javanica",
        new CucKyNguyCap(),
        new AnThit(),
        toList(["kien-vang"]),
        false,
        new Some(
          "Thú có vảy duy nhất. Bị buôn lậu nhiều nhất thế giới vì vảy và thịt.",
        ),
      );
      let _pipe$1 = de_doa(
        _pipe,
        toList([new BuonBan(), new SanBat(), new BayThu()]),
      );
      return bao_ton_tai(
        _pipe$1,
        toList(["Trung tâm cứu hộ tại VQG Cúc Phương (Ninh Bình)"]),
      );
    })(),
  ]);
}

function chim_bo_sat() {
  return toList([
    (() => {
      let _pipe = dv(
        "ga-loi-lam",
        "Gà lôi lam mào trắng",
        "Chordata",
        "Aves",
        "Galliformes",
        "Phasianidae",
        "Lophura",
        "edwardsi",
        new CucKyNguyCap(),
        new AnTap(),
        toList(["chau-chau"]),
        true,
        new Some(
          "Đặc hữu miền Trung. Nhiều năm không ghi nhận được trong tự nhiên.",
        ),
      );
      return de_doa(_pipe, toList([new BayThu(), new MatSinhCanh()]));
    })(),
    (() => {
      let _pipe = dv(
        "seu-dau-do",
        "Sếu đầu đỏ",
        "Chordata",
        "Aves",
        "Gruiformes",
        "Gruidae",
        "Antigone",
        "antigone",
        new SapNguyCap(),
        new AnTap(),
        toList(["co-nang"]),
        false,
        new Some(
          "Loài chim bay được cao nhất thế giới (con trưởng thành cao tới 1,8 m). Về Tràm Chim mỗi mùa khô để ăn củ năng.",
        ),
      );
      let _pipe$1 = de_doa(
        _pipe,
        toList([new MatSinhCanh(), new BienDoiKhiHau()]),
      );
      return bao_ton_tai(_pipe$1, toList(["VQG Tràm Chim (Đồng Tháp)"]));
    })(),
    dv(
      "co-trang",
      "Cò trắng",
      "Chordata",
      "Aves",
      "Pelecaniformes",
      "Ardeidae",
      "Egretta",
      "garzetta",
      new ItQuanTam(),
      new AnThit(),
      toList(["ech-dong", "ca-chep", "chau-chau"]),
      false,
      new None(),
    ),
    dv(
      "dieu-hau",
      "Diều hâu",
      "Chordata",
      "Aves",
      "Accipitriformes",
      "Accipitridae",
      "Milvus",
      "migrans",
      new ItQuanTam(),
      new AnThit(),
      toList(["chuot-dong", "ech-dong", "ran-rao"]),
      false,
      new None(),
    ),
    (() => {
      let _pipe = dv(
        "rua-hoan-kiem",
        "Giải Sin-hoe (Rùa Hồ Gươm)",
        "Chordata",
        "Reptilia",
        "Testudines",
        "Trionychidae",
        "Rafetus",
        "swinhoei",
        new CucKyNguyCap(),
        new AnThit(),
        toList(["ca-chep"]),
        false,
        new Some(
          "Cá thể ở Hồ Gươm chết năm 2016. Rất ít cá thể còn được biết đến trên thế giới.",
        ),
      );
      return de_doa(
        _pipe,
        toList([new ONhiem(), new MatSinhCanh(), new SanBat()]),
      );
    })(),
    (() => {
      let _pipe = dv(
        "doi-moi",
        "Đồi mồi",
        "Chordata",
        "Reptilia",
        "Testudines",
        "Cheloniidae",
        "Eretmochelys",
        "imbricata",
        new CucKyNguyCap(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "Rùa biển ăn chủ yếu là bọt biển (không có trong dữ liệu). Mai bị khai thác làm đồ mỹ nghệ.",
        ),
      );
      let _pipe$1 = de_doa(
        _pipe,
        toList([new BuonBan(), new ONhiem(), new MatSinhCanh()]),
      );
      return bao_ton_tai(_pipe$1, toList(["VQG Côn Đảo"]));
    })(),
    (() => {
      let _pipe = dv(
        "ca-sau-xiem",
        "Cá sấu Xiêm",
        "Chordata",
        "Reptilia",
        "Crocodylia",
        "Crocodylidae",
        "Crocodylus",
        "siamensis",
        new CucKyNguyCap(),
        new AnThit(),
        toList(["ca-chep", "ech-dong"]),
        false,
        new Some(
          "Từng gần như biến mất ngoài tự nhiên ở Việt Nam. Đã được thả lại vào Bàu Sấu.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new MatSinhCanh(), new SanBat()]));
      let _pipe$2 = bao_ton_tai(_pipe$1, toList(["VQG Cát Tiên (Bàu Sấu)"]));
      return nien_dai(_pipe$2, new HoaThachSong(95.0, "Bộ Cá sấu (Crocodylia)"));
    })(),
    (() => {
      let _pipe = dv(
        "ran-ho-mang-chua",
        "Rắn hổ mang chúa",
        "Chordata",
        "Reptilia",
        "Squamata",
        "Elapidae",
        "Ophiophagus",
        "hannah",
        new SapNguyCap(),
        new AnThit(),
        toList(["ran-rao"]),
        false,
        new Some("Tên chi Ophiophagus nghĩa là 'kẻ ăn rắn'."),
      );
      return de_doa(_pipe, toList([new BuonBan(), new MatSinhCanh()]));
    })(),
    dv(
      "ran-rao",
      "Rắn ráo",
      "Chordata",
      "Reptilia",
      "Squamata",
      "Colubridae",
      "Ptyas",
      "korros",
      new ChuaXacMinh(),
      new AnThit(),
      toList(["chuot-dong", "ech-dong"]),
      false,
      new Some("Không có nọc độc. Giúp nhà nông diệt chuột."),
    ),
  ]);
}

function luong_cu_ca_con_trung() {
  return toList([
    dv(
      "ech-dong",
      "Ếch đồng",
      "Chordata",
      "Amphibia",
      "Anura",
      "Dicroglossidae",
      "Hoplobatrachus",
      "rugulosus",
      new ItQuanTam(),
      new AnThit(),
      toList(["chau-chau", "kien-vang"]),
      false,
      new None(),
    ),
    (() => {
      let _pipe = dv(
        "ca-chep",
        "Cá chép",
        "Chordata",
        "Actinopterygii",
        "Cypriniformes",
        "Cyprinidae",
        "Cyprinus",
        "carpio",
        new SapNguyCap(),
        new AnTap(),
        toList(["rau-muong"]),
        false,
        new Some(
          "Quần thể hoang dã bị đe dọa, dù cá chép được nuôi khắp thế giới.",
        ),
      );
      return de_doa(_pipe, toList([new MatSinhCanh(), new ONhiem()]));
    })(),
    (() => {
      let _pipe = dv(
        "sam",
        "Sam ba gai",
        "Arthropoda",
        "Merostomata",
        "Xiphosura",
        "Limulidae",
        "Tachypleus",
        "tridentatus",
        new NguyCap(),
        new AnThit(),
        toList([]),
        false,
        new Some(
          "Họ hàng gần với nhện hơn là với cua. Máu màu xanh lam, được dùng để kiểm tra độ vô trùng của vắc-xin.",
        ),
      );
      let _pipe$1 = de_doa(_pipe, toList([new KhaiThac(), new MatSinhCanh()]));
      return nien_dai(_pipe$1, new HoaThachSong(445.0, "Bộ Sam (Xiphosura)"));
    })(),
    dv(
      "chau-chau",
      "Châu chấu",
      "Arthropoda",
      "Insecta",
      "Orthoptera",
      "Acrididae",
      "Locusta",
      "migratoria",
      new ChuaXacMinh(),
      new AnThucVat(),
      toList(["lua", "co-tranh"]),
      false,
      new None(),
    ),
    dv(
      "kien-vang",
      "Kiến vàng",
      "Arthropoda",
      "Insecta",
      "Hymenoptera",
      "Formicidae",
      "Oecophylla",
      "smaragdina",
      new ChuaXacMinh(),
      new AnThit(),
      toList(["chau-chau"]),
      false,
      new Some(
        "Được nông dân dùng để diệt sâu hại cam quýt, một cách phòng trừ sinh học có từ rất lâu.",
      ),
    ),
    dv(
      "ong-mat",
      "Ong nội",
      "Arthropoda",
      "Insecta",
      "Hymenoptera",
      "Apidae",
      "Apis",
      "cerana",
      new ChuaXacMinh(),
      new AnThucVat(),
      toList(["sen", "rau-muong"]),
      false,
      new Some(
        "Thụ phấn cho nhiều loài cây. Ong 'ăn' mật hoa và cây được thụ phấn: đó là quan hệ cộng sinh.",
      ),
    ),
  ]);
}

export function tat_ca() {
  let _pipe = toList([thu(), chim_bo_sat(), luong_cu_ca_con_trung()]);
  return $list.flatten(_pipe);
}
