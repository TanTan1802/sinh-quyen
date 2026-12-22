import * as $option from "../../../gleam_stdlib/gleam/option.mjs";
import { Some } from "../../../gleam_stdlib/gleam/option.mjs";
import { toList } from "../../gleam.mjs";
import * as $tao from "../../sinh_quyen/du_lieu/tao.mjs";
import { de_doa, dv, nam, tv } from "../../sinh_quyen/du_lieu/tao.mjs";
import * as $loai from "../../sinh_quyen/loai.mjs";
import {
  AnThucVat,
  BuonBan,
  ChuaXacMinh,
  ItQuanTam,
  MatSinhCanh,
  SanBat,
  SapNguyCap,
} from "../../sinh_quyen/loai.mjs";

export function tat_ca() {
  return toList([
    tv(
      "sau-rieng",
      "Sầu riêng",
      "Tracheophyta",
      "Magnoliopsida",
      "Malvales",
      "Malvaceae",
      "Durio",
      "zibethinus",
      new ChuaXacMinh(),
      false,
      new Some(
        "Hoa nở về đêm, tỏa mùi hăng để gọi dơi. Ngoài tự nhiên chủ yếu do dơi ăn mật thụ phấn. Vườn thiếu dơi thì nhà vườn phải thụ phấn bằng tay.",
      ),
    ),
    tv(
      "chuoi-rung",
      "Chuối rừng",
      "Tracheophyta",
      "Liliopsida",
      "Zingiberales",
      "Musaceae",
      "Musa",
      "acuminata",
      new ItQuanTam(),
      false,
      new Some(
        "Tổ tiên hoang dã của phần lớn giống chuối trồng. Chuối trồng không hạt và nhân giống bằng chồi, nhưng chuối rừng có hạt và cần dơi, chim, ong thụ phấn.",
      ),
    ),
    tv(
      "buoi",
      "Bưởi",
      "Tracheophyta",
      "Magnoliopsida",
      "Sapindales",
      "Rutaceae",
      "Citrus",
      "maxima",
      new ChuaXacMinh(),
      false,
      new Some(
        "Cây ăn quả bản địa Đông Nam Á, tổ tiên của bưởi chùm và một phần cam.",
      ),
    ),
    dv(
      "ong-sung",
      "Ong sung",
      "Arthropoda",
      "Insecta",
      "Hymenoptera",
      "Agaonidae",
      "Ceratosolen",
      "fusciceps",
      new ChuaXacMinh(),
      new AnThucVat(),
      toList([]),
      false,
      new Some(
        "Dài chưa tới 2 mm. Con cái chui vào quả sung non (thực chất là cụm hoa lộn trong), thụ phấn và đẻ trứng trong đó. Mỗi loài sung thường có một loài ong riêng: hai bên tiến hóa cùng nhau khoảng 75 triệu năm.",
      ),
    ),
    (() => {
      let _pipe = dv(
        "doi-mat-hang",
        "Dơi ăn mật hang",
        "Chordata",
        "Mammalia",
        "Chiroptera",
        "Pteropodidae",
        "Eonycteris",
        "spelaea",
        new ItQuanTam(),
        new AnThucVat(),
        toList([]),
        false,
        new Some(
          "Ngủ trong hang đá vôi, đêm bay hàng chục km đi ăn mật hoa. Thụ phấn chính cho sầu riêng: mất hang dơi thì vườn sầu riêng mất mùa.",
        ),
      );
      return de_doa(_pipe, toList([new MatSinhCanh(), new SanBat()]));
    })(),
    dv(
      "doi-cho-canh-ngan",
      "Dơi chó cánh ngắn",
      "Chordata",
      "Mammalia",
      "Chiroptera",
      "Pteropodidae",
      "Cynopterus",
      "sphinx",
      new ItQuanTam(),
      new AnThucVat(),
      toList([]),
      false,
      new Some(
        "Ăn quả chín rồi thải hạt khi bay, giúp cây sung, cây đa lan sang những khoảng rừng trống.",
      ),
    ),
    dv(
      "chim-hut-mat",
      "Hút mật đỏ",
      "Chordata",
      "Aves",
      "Passeriformes",
      "Nectariniidae",
      "Aethopyga",
      "siparaja",
      new ItQuanTam(),
      new AnThucVat(),
      toList([]),
      false,
      new Some(
        "Mỏ dài, cong và lưỡi hình ống để hút mật. Châu Á không có chim ruồi; họ Hút mật đóng vai trò ấy.",
      ),
    ),
    (() => {
      let _pipe = dv(
        "chim-hong-hoang",
        "Hồng hoàng",
        "Chordata",
        "Aves",
        "Bucerotiformes",
        "Bucerotidae",
        "Buceros",
        "bicornis",
        new SapNguyCap(),
        new AnThucVat(),
        toList([]),
        false,
        new Some(
          "Chim ăn quả lớn, nuốt quả sung cả chùm rồi bay đi rất xa mới thải hạt. Con cái tự trát kín mình trong hốc cây suốt mùa ấp, con đực mớm mồi qua một khe hẹp.",
        ),
      );
      return de_doa(
        _pipe,
        toList([new SanBat(), new MatSinhCanh(), new BuonBan()]),
      );
    })(),
    dv(
      "ruoi-gia-ong",
      "Ruồi giả ong",
      "Arthropoda",
      "Insecta",
      "Diptera",
      "Syrphidae",
      "Episyrphus",
      "balteatus",
      new ItQuanTam(),
      new AnThucVat(),
      toList([]),
      false,
      new Some(
        "Sọc vàng đen giống ong nhưng không có ngòi. Ấu trùng ăn rệp, con trưởng thành ăn mật và phấn hoa.",
      ),
    ),
    nam(
      "nam-re-lan",
      "Nấm rễ lan",
      "Basidiomycota",
      "Agaricomycetes",
      "Cantharellales",
      "Tulasnellaceae",
      "Tulasnella",
      "calospora",
      new ChuaXacMinh(),
      false,
      new Some(
        "Hạt lan nhỏ như bụi và không có chất dự trữ. Hạt chỉ nảy mầm khi được sợi nấm này xâm nhập và nuôi bằng đường lấy từ đất.",
      ),
    ),
  ]);
}
