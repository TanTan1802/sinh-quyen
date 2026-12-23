import { toList, CustomType as $CustomType } from "../../gleam.mjs";

export class MucBaoVe extends $CustomType {
  constructor(nhom, phan, tt, ten_viet, ten_khoa_hoc, uu_tien, rung, dieu_kien, trang) {
    super();
    this.nhom = nhom;
    this.phan = phan;
    this.tt = tt;
    this.ten_viet = ten_viet;
    this.ten_khoa_hoc = ten_khoa_hoc;
    this.uu_tien = uu_tien;
    this.rung = rung;
    this.dieu_kien = dieu_kien;
    this.trang = trang;
  }
}
export const MucBaoVe$MucBaoVe = (nhom, phan, tt, ten_viet, ten_khoa_hoc, uu_tien, rung, dieu_kien, trang) =>
  new MucBaoVe(nhom,
  phan,
  tt,
  ten_viet,
  ten_khoa_hoc,
  uu_tien,
  rung,
  dieu_kien,
  trang);
export const MucBaoVe$isMucBaoVe = (value) => value instanceof MucBaoVe;
export const MucBaoVe$MucBaoVe$nhom = (value) => value.nhom;
export const MucBaoVe$MucBaoVe$0 = (value) => value.nhom;
export const MucBaoVe$MucBaoVe$phan = (value) => value.phan;
export const MucBaoVe$MucBaoVe$1 = (value) => value.phan;
export const MucBaoVe$MucBaoVe$tt = (value) => value.tt;
export const MucBaoVe$MucBaoVe$2 = (value) => value.tt;
export const MucBaoVe$MucBaoVe$ten_viet = (value) => value.ten_viet;
export const MucBaoVe$MucBaoVe$3 = (value) => value.ten_viet;
export const MucBaoVe$MucBaoVe$ten_khoa_hoc = (value) => value.ten_khoa_hoc;
export const MucBaoVe$MucBaoVe$4 = (value) => value.ten_khoa_hoc;
export const MucBaoVe$MucBaoVe$uu_tien = (value) => value.uu_tien;
export const MucBaoVe$MucBaoVe$5 = (value) => value.uu_tien;
export const MucBaoVe$MucBaoVe$rung = (value) => value.rung;
export const MucBaoVe$MucBaoVe$6 = (value) => value.rung;
export const MucBaoVe$MucBaoVe$dieu_kien = (value) => value.dieu_kien;
export const MucBaoVe$MucBaoVe$7 = (value) => value.dieu_kien;
export const MucBaoVe$MucBaoVe$trang = (value) => value.trang;
export const MucBaoVe$MucBaoVe$8 = (value) => value.trang;

export class BaoVe extends $CustomType {
  constructor(ma_loai, ghi_chu, muc) {
    super();
    this.ma_loai = ma_loai;
    this.ghi_chu = ghi_chu;
    this.muc = muc;
  }
}
export const BaoVe$BaoVe = (ma_loai, ghi_chu, muc) =>
  new BaoVe(ma_loai, ghi_chu, muc);
export const BaoVe$isBaoVe = (value) => value instanceof BaoVe;
export const BaoVe$BaoVe$ma_loai = (value) => value.ma_loai;
export const BaoVe$BaoVe$0 = (value) => value.ma_loai;
export const BaoVe$BaoVe$ghi_chu = (value) => value.ghi_chu;
export const BaoVe$BaoVe$1 = (value) => value.ghi_chu;
export const BaoVe$BaoVe$muc = (value) => value.muc;
export const BaoVe$BaoVe$2 = (value) => value.muc;

export class VanBan extends $CustomType {
  constructor(so, trich_yeu, ngay_ky, hieu_luc, trang_van_ban, tep_phu_luc) {
    super();
    this.so = so;
    this.trich_yeu = trich_yeu;
    this.ngay_ky = ngay_ky;
    this.hieu_luc = hieu_luc;
    this.trang_van_ban = trang_van_ban;
    this.tep_phu_luc = tep_phu_luc;
  }
}
export const VanBan$VanBan = (so, trich_yeu, ngay_ky, hieu_luc, trang_van_ban, tep_phu_luc) =>
  new VanBan(so, trich_yeu, ngay_ky, hieu_luc, trang_van_ban, tep_phu_luc);
export const VanBan$isVanBan = (value) => value instanceof VanBan;
export const VanBan$VanBan$so = (value) => value.so;
export const VanBan$VanBan$0 = (value) => value.so;
export const VanBan$VanBan$trich_yeu = (value) => value.trich_yeu;
export const VanBan$VanBan$1 = (value) => value.trich_yeu;
export const VanBan$VanBan$ngay_ky = (value) => value.ngay_ky;
export const VanBan$VanBan$2 = (value) => value.ngay_ky;
export const VanBan$VanBan$hieu_luc = (value) => value.hieu_luc;
export const VanBan$VanBan$3 = (value) => value.hieu_luc;
export const VanBan$VanBan$trang_van_ban = (value) => value.trang_van_ban;
export const VanBan$VanBan$4 = (value) => value.trang_van_ban;
export const VanBan$VanBan$tep_phu_luc = (value) => value.tep_phu_luc;
export const VanBan$VanBan$5 = (value) => value.tep_phu_luc;

export function nguon() {
  return new VanBan(
    "85/2025/TT-BNNMT",
    "Thông tư quy định về quản lý loài nguy cấp, quý, hiếm, loài động vật rừng thông thường và thực thi Công ước về buôn bán quốc tế các loài động vật, thực vật hoang dã nguy cấp",
    "31/12/2025",
    "01/01/2026",
    "https://vanban.chinhphu.vn/?pageid=27160&docid=216525",
    "https://datafiles.chinhphu.vn/cpp/files/vbpq/2026/01/85-bnnmt-pl1.pdf",
  );
}

export function tat_ca() {
  return toList([
    new BaoVe(
      "ho",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          96,
          "Hổ",
          "Panthera tigris",
          true,
          "IB",
          "",
          9,
        ),
      ]),
    ),
    new BaoVe(
      "bao-hoa-mai",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          95,
          "Báo hoa mai",
          "Panthera pardus",
          true,
          "IB",
          "",
          9,
        ),
      ]),
    ),
    new BaoVe(
      "gau-ngua",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          84,
          "Gấu ngựa",
          "Ursus thibetanus",
          true,
          "IB",
          "",
          9,
        ),
      ]),
    ),
    new BaoVe(
      "voi",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          99,
          "Voi châu á",
          "Elephas maximus",
          true,
          "IB",
          "",
          9,
        ),
      ]),
    ),
    new BaoVe(
      "te-giac-java",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          100,
          "Tê giác một sừng",
          "Rhinoceros sondaicus",
          true,
          "IB",
          "",
          9,
        ),
      ]),
    ),
    new BaoVe(
      "sao-la",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          111,
          "Sao la",
          "Pseudoryx nghetinhensis",
          true,
          "IB",
          "",
          10,
        ),
      ]),
    ),
    new BaoVe(
      "bo-tot",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          108,
          "Bò tót",
          "Bos gaurus",
          true,
          "IB",
          "",
          10,
        ),
      ]),
    ),
    new BaoVe(
      "mang-truong-son",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          105,
          "Mang trường sơn",
          "Muntiacus truongsonensis",
          true,
          "IB",
          "",
          10,
        ),
      ]),
    ),
    new BaoVe(
      "vooc-cat-ba",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          73,
          "Voọc cát bà",
          "Trachypithecus poliocephalus",
          true,
          "IB",
          "",
          8,
        ),
      ]),
    ),
    new BaoVe(
      "vooc-mui-hech",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          66,
          "Voọc mũi hếch",
          "Rhinopithecus avunculus",
          true,
          "IB",
          "",
          8,
        ),
      ]),
    ),
    new BaoVe(
      "cha-va-chan-nau",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          64,
          "Chà vá chân nâu",
          "Pygathrix nemaeus",
          true,
          "IB",
          "",
          8,
        ),
      ]),
    ),
    new BaoVe(
      "vuon-cao-vit",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          78,
          "Vượn cao vít",
          "Nomascus nasutus",
          true,
          "IB",
          "",
          8,
        ),
      ]),
    ),
    new BaoVe(
      "te-te",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          112,
          "Tê tê java",
          "Manis javanica",
          true,
          "IB",
          "",
          10,
        ),
      ]),
    ),
    new BaoVe(
      "ga-loi-lam",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          22,
          "Gà lôi lam mào trắng",
          "Lophura edwardsi",
          true,
          "IB",
          "",
          5,
        ),
      ]),
    ),
    new BaoVe(
      "seu-dau-do",
      "văn bản dùng tên cũ Grus antigone (nay là Antigone antigone)",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          32,
          "Sếu đầu đỏ",
          "Grus antigone",
          true,
          "IB",
          "",
          6,
        ),
      ]),
    ),
    new BaoVe(
      "dieu-hau",
      "",
      toList([
        new MucBaoVe(
          2,
          "Động vật",
          88,
          "Diều hâu",
          "Milvus migrans",
          false,
          "IIB",
          "",
          21,
        ),
      ]),
    ),
    new BaoVe(
      "rua-hoan-kiem",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          15,
          "Giải sin-hoe",
          "Rafetus swinhoei",
          true,
          "IB",
          "",
          5,
        ),
      ]),
    ),
    new BaoVe(
      "doi-moi",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          18,
          "Đồi mồi",
          "Eretmochelys imbricata",
          true,
          "",
          "",
          5,
        ),
      ]),
    ),
    new BaoVe(
      "ca-sau-xiem",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          2,
          "Cá sấu nước ngọt (Cá sấu xiêm)",
          "Crocodylus siamensis",
          false,
          "IB",
          "",
          4,
        ),
      ]),
    ),
    new BaoVe(
      "ran-ho-mang-chua",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          6,
          "Rắn hổ chúa",
          "Ophiophagus hannah",
          true,
          "IB",
          "",
          4,
        ),
      ]),
    ),
    new BaoVe(
      "nghien",
      "văn bản ghi Burretiodendron tonkinense (Excentrodendron tonkinense)",
      toList([
        new MucBaoVe(
          2,
          "Thực vật",
          39,
          "Nghiến",
          "Burretiodendron tonkinense",
          false,
          "IIA",
          "",
          15,
        ),
      ]),
    ),
    new BaoVe(
      "trai-ly",
      "",
      toList([
        new MucBaoVe(
          2,
          "Thực vật",
          24,
          "Trai",
          "Garcinia fagraeoides",
          false,
          "IIA",
          "",
          14,
        ),
      ]),
    ),
    new BaoVe(
      "vooc-mong-trang",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          68,
          "Voọc mông trắng",
          "Trachypithecus delacouri",
          true,
          "IB",
          "",
          8,
        ),
      ]),
    ),
    new BaoVe(
      "vooc-ha-tinh",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          71,
          "Voọc đen hà tĩnh",
          "Trachypithecus hatinhensis",
          true,
          "IB",
          "",
          8,
        ),
      ]),
    ),
    new BaoVe(
      "vooc-den-ma-trang",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          69,
          "Voọc đen má trắng",
          "Trachypithecus francoisi",
          true,
          "IB",
          "",
          8,
        ),
      ]),
    ),
    new BaoVe(
      "cu-li-nho",
      "văn bản dùng tên mới Xanthonycticebus pygmaeus (trước là Nycticebus pygmaeus)",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          62,
          "Cu li nhỏ",
          "Xanthonycticebus pygmaeus",
          true,
          "IB",
          "",
          8,
        ),
      ]),
    ),
    new BaoVe(
      "bao-gam",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          94,
          "Báo gấm",
          "Neofelis nebulosa",
          true,
          "IB",
          "",
          9,
        ),
      ]),
    ),
    new BaoVe(
      "nai",
      "",
      toList([
        new MucBaoVe(
          2,
          "Động vật",
          177,
          "Nai",
          "Rusa unicolor",
          false,
          "IIB",
          "",
          25,
        ),
      ]),
    ),
    new BaoVe(
      "cong",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          23,
          "Công",
          "Pavo muticus",
          true,
          "IB",
          "",
          5,
        ),
      ]),
    ),
    new BaoVe(
      "gau-cho",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          83,
          "Gấu chó",
          "Helarctos malayanus",
          true,
          "IB",
          "",
          9,
        ),
      ]),
    ),
    new BaoVe(
      "cho-soi-lua",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          81,
          "Sói đỏ",
          "Cuon alpinus",
          true,
          "IB",
          "",
          9,
        ),
      ]),
    ),
    new BaoVe(
      "tran-dat",
      "",
      toList([
        new MucBaoVe(
          2,
          "Động vật",
          16,
          "Trăn đất",
          "Python bivittatus",
          false,
          "IIB",
          "",
          17,
        ),
      ]),
    ),
    new BaoVe(
      "khi-duoi-dai",
      "",
      toList([
        new MucBaoVe(
          2,
          "Động vật",
          172,
          "Khỉ đuôi dài",
          "Macaca fascicularis",
          false,
          "IIB",
          "",
          24,
        ),
      ]),
    ),
    new BaoVe(
      "rai-ca-long-mui",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          87,
          "Rái cá lông mũi",
          "Lutra sumatrana",
          true,
          "IB",
          "",
          9,
        ),
      ]),
    ),
    new BaoVe(
      "co-thia",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          40,
          "Cò thìa",
          "Platalea minor",
          true,
          "IB",
          "",
          6,
        ),
      ]),
    ),
    new BaoVe(
      "ca-sau-nuoc-man",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          1,
          "Cá sấu nước lợ (Cá sấu hoa cà)",
          "Crocodylus porosus",
          false,
          "IB",
          "",
          4,
        ),
      ]),
    ),
    new BaoVe(
      "bo-bien",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          116,
          "Bò biển",
          "Dugong dugon",
          true,
          "",
          "",
          11,
        ),
      ]),
    ),
    new BaoVe(
      "rua-xanh",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          17,
          "Vích",
          "Chelonia mydas",
          true,
          "",
          "",
          5,
        ),
      ]),
    ),
    new BaoVe(
      "lan-hai-hong",
      "văn bản gọi P. delenatii là 'Lan hài đỏ'; 'Lan hài hồng' trong văn bản là loài khác, P. micranthum",
      toList([
        new MucBaoVe(
          1,
          "Thực vật",
          29,
          "Lan hài đỏ",
          "Paphiopedilum delenatii",
          true,
          "IA",
          "từ rừng tự nhiên",
          3,
        ),
      ]),
    ),
    new BaoVe(
      "lim-xanh",
      "",
      toList([
        new MucBaoVe(
          2,
          "Thực vật",
          32,
          "Lim xanh",
          "Erythrophleum fordii",
          false,
          "IIA",
          "",
          14,
        ),
      ]),
    ),
    new BaoVe(
      "sam-ngoc-linh",
      "",
      toList([
        new MucBaoVe(
          1,
          "Thực vật",
          21,
          "Sâm việt nam",
          "Panax vietnamensis",
          true,
          "IA",
          "từ rừng tự nhiên",
          2,
        ),
        new MucBaoVe(
          2,
          "Thực vật",
          18,
          "Sâm việt nam",
          "Panax vietnamensis",
          false,
          "IIA",
          "từ trồng cấy nhân tạo",
          14,
        ),
      ]),
    ),
    new BaoVe(
      "po-mu",
      "",
      toList([
        new MucBaoVe(
          2,
          "Thực vật",
          9,
          "Pơ mu",
          "Fokienia hodginsii",
          false,
          "IIA",
          "",
          13,
        ),
      ]),
    ),
    new BaoVe(
      "bach-vang",
      "",
      toList([
        new MucBaoVe(
          1,
          "Thực vật",
          5,
          "Bách vàng",
          "Xanthocyparis vietnamensis",
          true,
          "IA",
          "",
          1,
        ),
      ]),
    ),
    new BaoVe(
      "thong-nuoc",
      "",
      toList([
        new MucBaoVe(
          1,
          "Thực vật",
          3,
          "Thông nước",
          "Glyptostrobus pensilis",
          true,
          "IA",
          "",
          1,
        ),
      ]),
    ),
    new BaoVe(
      "hoang-dan",
      "",
      toList([
        new MucBaoVe(
          1,
          "Thực vật",
          2,
          "Hoàng đàn hữu liên",
          "Cupressus tonkinensis",
          true,
          "IA",
          "",
          1,
        ),
      ]),
    ),
    new BaoVe(
      "thong-hai-la-det",
      "",
      toList([
        new MucBaoVe(
          2,
          "Thực vật",
          12,
          "Thông lá dẹt",
          "Pinus krempfii",
          false,
          "IIA",
          "",
          13,
        ),
      ]),
    ),
    new BaoVe(
      "go-do",
      "",
      toList([
        new MucBaoVe(
          2,
          "Thực vật",
          27,
          "Gõ đỏ (Cà te)",
          "Afzelia xylocarpa",
          false,
          "IIA",
          "",
          14,
        ),
      ]),
    ),
    new BaoVe(
      "cam-lai",
      "",
      toList([
        new MucBaoVe(
          2,
          "Thực vật",
          29,
          "Cẩm lai",
          "Dalbergia oliveri",
          false,
          "IIA",
          "",
          14,
        ),
      ]),
    ),
    new BaoVe(
      "thien-tue",
      "thuộc mục chung cả chi Cycas ('Cycas spp.')",
      toList([
        new MucBaoVe(
          2,
          "Thực vật",
          16,
          "Các loài tuế thuộc chi Cycas",
          "Cycas pectinata",
          false,
          "IIA",
          "",
          13,
        ),
      ]),
    ),
    new BaoVe(
      "thach-tung",
      "",
      toList([
        new MucBaoVe(
          2,
          "Thực vật",
          1,
          "Thạch tùng răng cưa",
          "Huperzia serrata",
          false,
          "IIA",
          "",
          12,
        ),
      ]),
    ),
    new BaoVe(
      "chim-hong-hoang",
      "",
      toList([
        new MucBaoVe(
          1,
          "Động vật",
          53,
          "Hồng hoàng",
          "Buceros bicornis",
          true,
          "IB",
          "",
          7,
        ),
      ]),
    ),
  ]);
}

/**
 * Loài đang sống của dự án không có tên (kể cả mục chung cả chi) trong Phụ lục I.
 */
export function khong_co() {
  return toList([
    "bo-xam",
    "trau",
    "huou-sao",
    "chuot-dong",
    "co-trang",
    "ran-rao",
    "ech-dong",
    "ca-chep",
    "sam",
    "chau-chau",
    "kien-vang",
    "ong-mat",
    "co-lau",
    "dau-tra-beng",
    "heo-rung",
    "moi",
    "mam-trang",
    "cua-la-duoc",
    "ca-thoi-loi",
    "co-bien",
    "ca-map-ho",
    "ca-map-voi",
    "san-ho",
    "lua",
    "tre-gai",
    "co-tranh",
    "co-nang",
    "sung",
    "sen",
    "rau-muong",
    "tram-huong",
    "duoc",
    "thong-ba-la",
    "bach-qua",
    "duong-xi",
    "reu-nuoc",
    "dau-rai",
    "nap-am",
    "linh-chi",
    "nam-huong",
    "nam-moi",
    "dong-trung-ha-thao",
    "nam-doc-tan-trang",
    "sau-rieng",
    "chuoi-rung",
    "buoi",
    "ong-sung",
    "doi-mat-hang",
    "doi-cho-canh-ngan",
    "chim-hut-mat",
    "ruoi-gia-ong",
    "nam-re-lan",
  ]);
}
