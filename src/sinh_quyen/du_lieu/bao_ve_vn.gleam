//// Loài của dự án có trong Phụ lục I "Loài nguy cấp, quý, hiếm" của Thông tư
//// 85/2025/TT-BNNMT (Bộ Nông nghiệp và Môi trường, hiệu lực 01/01/2026).
////
//// Sinh tự động bằng scripts/bao_ve/tao_bao_ve.py từ chữ của bản PDF chính
//// thức (docs/du_lieu/tt-85-2025-phu-luc-1.txt), đừng sửa tay. Văn bản quy
//// phạm pháp luật không thuộc đối tượng bảo hộ quyền tác giả.

pub type MucBaoVe {
  MucBaoVe(
    /// 1 = Nhóm I (nghiêm cấm khai thác vì mục đích thương mại), 2 = Nhóm II (hạn chế).
    nhom: Int,
    /// "Thực vật" hoặc "Động vật".
    phan: String,
    /// Số thứ tự trong phần của văn bản.
    tt: Int,
    ten_viet: String,
    ten_khoa_hoc: String,
    /// Thuộc Danh mục loài nguy cấp, quý, hiếm được ưu tiên bảo vệ (cột "X").
    uu_tien: Bool,
    /// Nhóm trong Danh mục thực vật rừng, động vật rừng: "IA", "IB", "IIA", "IIB" hoặc "".
    rung: String,
    /// Ví dụ "từ rừng tự nhiên"; rỗng nếu áp dụng cho mọi nguồn.
    dieu_kien: String,
    /// Trang của Phụ lục I (bản PDF).
    trang: Int,
  )
}

pub type BaoVe {
  BaoVe(ma_loai: String, ghi_chu: String, muc: List(MucBaoVe))
}

pub type VanBan {
  VanBan(
    so: String,
    trich_yeu: String,
    ngay_ky: String,
    hieu_luc: String,
    trang_van_ban: String,
    tep_phu_luc: String,
  )
}

pub fn nguon() -> VanBan {
  VanBan(
    so: "85/2025/TT-BNNMT",
    trich_yeu: "Thông tư quy định về quản lý loài nguy cấp, quý, hiếm, loài động vật rừng thông thường và thực thi Công ước về buôn bán quốc tế các loài động vật, thực vật hoang dã nguy cấp",
    ngay_ky: "31/12/2025",
    hieu_luc: "01/01/2026",
    trang_van_ban: "https://vanban.chinhphu.vn/?pageid=27160&docid=216525",
    tep_phu_luc: "https://datafiles.chinhphu.vn/cpp/files/vbpq/2026/01/85-bnnmt-pl1.pdf",
  )
}

pub fn tat_ca() -> List(BaoVe) {
  [
    BaoVe("ho", "", [
      MucBaoVe(1, "Động vật", 96, "Hổ", "Panthera tigris", True, "IB", "", 9),
    ]),
    BaoVe("bao-hoa-mai", "", [
      MucBaoVe(
        1,
        "Động vật",
        95,
        "Báo hoa mai",
        "Panthera pardus",
        True,
        "IB",
        "",
        9,
      ),
    ]),
    BaoVe("gau-ngua", "", [
      MucBaoVe(
        1,
        "Động vật",
        84,
        "Gấu ngựa",
        "Ursus thibetanus",
        True,
        "IB",
        "",
        9,
      ),
    ]),
    BaoVe("voi", "", [
      MucBaoVe(
        1,
        "Động vật",
        99,
        "Voi châu á",
        "Elephas maximus",
        True,
        "IB",
        "",
        9,
      ),
    ]),
    BaoVe("te-giac-java", "", [
      MucBaoVe(
        1,
        "Động vật",
        100,
        "Tê giác một sừng",
        "Rhinoceros sondaicus",
        True,
        "IB",
        "",
        9,
      ),
    ]),
    BaoVe("sao-la", "", [
      MucBaoVe(
        1,
        "Động vật",
        111,
        "Sao la",
        "Pseudoryx nghetinhensis",
        True,
        "IB",
        "",
        10,
      ),
    ]),
    BaoVe("bo-tot", "", [
      MucBaoVe(1, "Động vật", 108, "Bò tót", "Bos gaurus", True, "IB", "", 10),
    ]),
    BaoVe("mang-truong-son", "", [
      MucBaoVe(
        1,
        "Động vật",
        105,
        "Mang trường sơn",
        "Muntiacus truongsonensis",
        True,
        "IB",
        "",
        10,
      ),
    ]),
    BaoVe("vooc-cat-ba", "", [
      MucBaoVe(
        1,
        "Động vật",
        73,
        "Voọc cát bà",
        "Trachypithecus poliocephalus",
        True,
        "IB",
        "",
        8,
      ),
    ]),
    BaoVe("vooc-mui-hech", "", [
      MucBaoVe(
        1,
        "Động vật",
        66,
        "Voọc mũi hếch",
        "Rhinopithecus avunculus",
        True,
        "IB",
        "",
        8,
      ),
    ]),
    BaoVe("cha-va-chan-nau", "", [
      MucBaoVe(
        1,
        "Động vật",
        64,
        "Chà vá chân nâu",
        "Pygathrix nemaeus",
        True,
        "IB",
        "",
        8,
      ),
    ]),
    BaoVe("vuon-cao-vit", "", [
      MucBaoVe(
        1,
        "Động vật",
        78,
        "Vượn cao vít",
        "Nomascus nasutus",
        True,
        "IB",
        "",
        8,
      ),
    ]),
    BaoVe("te-te", "", [
      MucBaoVe(
        1,
        "Động vật",
        112,
        "Tê tê java",
        "Manis javanica",
        True,
        "IB",
        "",
        10,
      ),
    ]),
    BaoVe("ga-loi-lam", "", [
      MucBaoVe(
        1,
        "Động vật",
        22,
        "Gà lôi lam mào trắng",
        "Lophura edwardsi",
        True,
        "IB",
        "",
        5,
      ),
    ]),
    BaoVe(
      "seu-dau-do",
      "văn bản dùng tên cũ Grus antigone (nay là Antigone antigone)",
      [
        MucBaoVe(
          1,
          "Động vật",
          32,
          "Sếu đầu đỏ",
          "Grus antigone",
          True,
          "IB",
          "",
          6,
        ),
      ],
    ),
    BaoVe("dieu-hau", "", [
      MucBaoVe(
        2,
        "Động vật",
        88,
        "Diều hâu",
        "Milvus migrans",
        False,
        "IIB",
        "",
        21,
      ),
    ]),
    BaoVe("rua-hoan-kiem", "", [
      MucBaoVe(
        1,
        "Động vật",
        15,
        "Giải sin-hoe",
        "Rafetus swinhoei",
        True,
        "IB",
        "",
        5,
      ),
    ]),
    BaoVe("doi-moi", "", [
      MucBaoVe(
        1,
        "Động vật",
        18,
        "Đồi mồi",
        "Eretmochelys imbricata",
        True,
        "",
        "",
        5,
      ),
    ]),
    BaoVe("ca-sau-xiem", "", [
      MucBaoVe(
        1,
        "Động vật",
        2,
        "Cá sấu nước ngọt (Cá sấu xiêm)",
        "Crocodylus siamensis",
        False,
        "IB",
        "",
        4,
      ),
    ]),
    BaoVe("ran-ho-mang-chua", "", [
      MucBaoVe(
        1,
        "Động vật",
        6,
        "Rắn hổ chúa",
        "Ophiophagus hannah",
        True,
        "IB",
        "",
        4,
      ),
    ]),
    BaoVe(
      "nghien",
      "văn bản ghi Burretiodendron tonkinense (Excentrodendron tonkinense)",
      [
        MucBaoVe(
          2,
          "Thực vật",
          39,
          "Nghiến",
          "Burretiodendron tonkinense",
          False,
          "IIA",
          "",
          15,
        ),
      ],
    ),
    BaoVe("trai-ly", "", [
      MucBaoVe(
        2,
        "Thực vật",
        24,
        "Trai",
        "Garcinia fagraeoides",
        False,
        "IIA",
        "",
        14,
      ),
    ]),
    BaoVe("vooc-mong-trang", "", [
      MucBaoVe(
        1,
        "Động vật",
        68,
        "Voọc mông trắng",
        "Trachypithecus delacouri",
        True,
        "IB",
        "",
        8,
      ),
    ]),
    BaoVe("vooc-ha-tinh", "", [
      MucBaoVe(
        1,
        "Động vật",
        71,
        "Voọc đen hà tĩnh",
        "Trachypithecus hatinhensis",
        True,
        "IB",
        "",
        8,
      ),
    ]),
    BaoVe("vooc-den-ma-trang", "", [
      MucBaoVe(
        1,
        "Động vật",
        69,
        "Voọc đen má trắng",
        "Trachypithecus francoisi",
        True,
        "IB",
        "",
        8,
      ),
    ]),
    BaoVe(
      "cu-li-nho",
      "văn bản dùng tên mới Xanthonycticebus pygmaeus (trước là Nycticebus pygmaeus)",
      [
        MucBaoVe(
          1,
          "Động vật",
          62,
          "Cu li nhỏ",
          "Xanthonycticebus pygmaeus",
          True,
          "IB",
          "",
          8,
        ),
      ],
    ),
    BaoVe("bao-gam", "", [
      MucBaoVe(
        1,
        "Động vật",
        94,
        "Báo gấm",
        "Neofelis nebulosa",
        True,
        "IB",
        "",
        9,
      ),
    ]),
    BaoVe("nai", "", [
      MucBaoVe(2, "Động vật", 177, "Nai", "Rusa unicolor", False, "IIB", "", 25),
    ]),
    BaoVe("cong", "", [
      MucBaoVe(1, "Động vật", 23, "Công", "Pavo muticus", True, "IB", "", 5),
    ]),
    BaoVe("gau-cho", "", [
      MucBaoVe(
        1,
        "Động vật",
        83,
        "Gấu chó",
        "Helarctos malayanus",
        True,
        "IB",
        "",
        9,
      ),
    ]),
    BaoVe("cho-soi-lua", "", [
      MucBaoVe(1, "Động vật", 81, "Sói đỏ", "Cuon alpinus", True, "IB", "", 9),
    ]),
    BaoVe("tran-dat", "", [
      MucBaoVe(
        2,
        "Động vật",
        16,
        "Trăn đất",
        "Python bivittatus",
        False,
        "IIB",
        "",
        17,
      ),
    ]),
    BaoVe("khi-duoi-dai", "", [
      MucBaoVe(
        2,
        "Động vật",
        172,
        "Khỉ đuôi dài",
        "Macaca fascicularis",
        False,
        "IIB",
        "",
        24,
      ),
    ]),
    BaoVe("rai-ca-long-mui", "", [
      MucBaoVe(
        1,
        "Động vật",
        87,
        "Rái cá lông mũi",
        "Lutra sumatrana",
        True,
        "IB",
        "",
        9,
      ),
    ]),
    BaoVe("co-thia", "", [
      MucBaoVe(
        1,
        "Động vật",
        40,
        "Cò thìa",
        "Platalea minor",
        True,
        "IB",
        "",
        6,
      ),
    ]),
    BaoVe("ca-sau-nuoc-man", "", [
      MucBaoVe(
        1,
        "Động vật",
        1,
        "Cá sấu nước lợ (Cá sấu hoa cà)",
        "Crocodylus porosus",
        False,
        "IB",
        "",
        4,
      ),
    ]),
    BaoVe("bo-bien", "", [
      MucBaoVe(1, "Động vật", 116, "Bò biển", "Dugong dugon", True, "", "", 11),
    ]),
    BaoVe("rua-xanh", "", [
      MucBaoVe(1, "Động vật", 17, "Vích", "Chelonia mydas", True, "", "", 5),
    ]),
    BaoVe(
      "lan-hai-hong",
      "văn bản gọi P. delenatii là 'Lan hài đỏ'; 'Lan hài hồng' trong văn bản là loài khác, P. micranthum",
      [
        MucBaoVe(
          1,
          "Thực vật",
          29,
          "Lan hài đỏ",
          "Paphiopedilum delenatii",
          True,
          "IA",
          "từ rừng tự nhiên",
          3,
        ),
      ],
    ),
    BaoVe("lim-xanh", "", [
      MucBaoVe(
        2,
        "Thực vật",
        32,
        "Lim xanh",
        "Erythrophleum fordii",
        False,
        "IIA",
        "",
        14,
      ),
    ]),
    BaoVe("sam-ngoc-linh", "", [
      MucBaoVe(
        1,
        "Thực vật",
        21,
        "Sâm việt nam",
        "Panax vietnamensis",
        True,
        "IA",
        "từ rừng tự nhiên",
        2,
      ),
      MucBaoVe(
        2,
        "Thực vật",
        18,
        "Sâm việt nam",
        "Panax vietnamensis",
        False,
        "IIA",
        "từ trồng cấy nhân tạo",
        14,
      ),
    ]),
    BaoVe("po-mu", "", [
      MucBaoVe(
        2,
        "Thực vật",
        9,
        "Pơ mu",
        "Fokienia hodginsii",
        False,
        "IIA",
        "",
        13,
      ),
    ]),
    BaoVe("bach-vang", "", [
      MucBaoVe(
        1,
        "Thực vật",
        5,
        "Bách vàng",
        "Xanthocyparis vietnamensis",
        True,
        "IA",
        "",
        1,
      ),
    ]),
    BaoVe("thong-nuoc", "", [
      MucBaoVe(
        1,
        "Thực vật",
        3,
        "Thông nước",
        "Glyptostrobus pensilis",
        True,
        "IA",
        "",
        1,
      ),
    ]),
    BaoVe("hoang-dan", "", [
      MucBaoVe(
        1,
        "Thực vật",
        2,
        "Hoàng đàn hữu liên",
        "Cupressus tonkinensis",
        True,
        "IA",
        "",
        1,
      ),
    ]),
    BaoVe("thong-hai-la-det", "", [
      MucBaoVe(
        2,
        "Thực vật",
        12,
        "Thông lá dẹt",
        "Pinus krempfii",
        False,
        "IIA",
        "",
        13,
      ),
    ]),
    BaoVe("go-do", "", [
      MucBaoVe(
        2,
        "Thực vật",
        27,
        "Gõ đỏ (Cà te)",
        "Afzelia xylocarpa",
        False,
        "IIA",
        "",
        14,
      ),
    ]),
    BaoVe("cam-lai", "", [
      MucBaoVe(
        2,
        "Thực vật",
        29,
        "Cẩm lai",
        "Dalbergia oliveri",
        False,
        "IIA",
        "",
        14,
      ),
    ]),
    BaoVe("thien-tue", "thuộc mục chung cả chi Cycas ('Cycas spp.')", [
      MucBaoVe(
        2,
        "Thực vật",
        16,
        "Các loài tuế thuộc chi Cycas",
        "Cycas pectinata",
        False,
        "IIA",
        "",
        13,
      ),
    ]),
    BaoVe("thach-tung", "", [
      MucBaoVe(
        2,
        "Thực vật",
        1,
        "Thạch tùng răng cưa",
        "Huperzia serrata",
        False,
        "IIA",
        "",
        12,
      ),
    ]),
    BaoVe("chim-hong-hoang", "", [
      MucBaoVe(
        1,
        "Động vật",
        53,
        "Hồng hoàng",
        "Buceros bicornis",
        True,
        "IB",
        "",
        7,
      ),
    ]),
  ]
}

/// Loài đang sống của dự án không có tên (kể cả mục chung cả chi) trong Phụ lục I.
pub fn khong_co() -> List(String) {
  [
    "bo-xam", "trau", "huou-sao", "chuot-dong", "co-trang", "ran-rao",
    "ech-dong", "ca-chep", "sam", "chau-chau", "kien-vang", "ong-mat", "co-lau",
    "dau-tra-beng", "heo-rung", "moi", "mam-trang", "cua-la-duoc", "ca-thoi-loi",
    "co-bien", "ca-map-ho", "ca-map-voi", "san-ho", "lua", "tre-gai", "co-tranh",
    "co-nang", "sung", "sen", "rau-muong", "tram-huong", "duoc", "thong-ba-la",
    "bach-qua", "duong-xi", "reu-nuoc", "dau-rai", "nap-am", "linh-chi",
    "nam-huong", "nam-moi", "dong-trung-ha-thao", "nam-doc-tan-trang",
    "sau-rieng", "chuoi-rung", "buoi", "ong-sung", "doi-mat-hang",
    "doi-cho-canh-ngan", "chim-hut-mat", "ruoi-gia-ong", "nam-re-lan",
  ]
}
