//// Các hệ sinh thái đặc trưng của Việt Nam, mỗi hệ là một lưới thức ăn
//// con: núi đá vôi, rừng khộp Tây Nguyên, rừng ngập mặn và biển.
////
//// Mỗi hệ có sinh vật sản xuất, sinh vật ăn thực vật và kẻ săn riêng. Các
//// hệ không nối với nhau và không nối với lưới chính (rừng mưa, đồng ruộng)
//// vì chúng ở những sinh cảnh khác nhau: bò biển không gặp hổ. Một số loài
//// có thể ăn chéo giữa các hệ ngoài tự nhiên, nhưng ở đây đã giản lược.
////
//// Tình trạng IUCN nào chưa chắc thì để `ChuaXacMinh`.

import gleam/list
import gleam/option.{Some}
import sinh_quyen/du_lieu/tao.{bao_ton_tai, de_doa, dv, tv}
import sinh_quyen/loai.{
  type Loai, AnTap, AnThit, AnThucVat, BayThu, BienDoiKhiHau, BuonBan,
  ChuaXacMinh, CucKyNguyCap, GanBiDeDoa, ItQuanTam, KhaiThac, MatSinhCanh,
  NguyCap, ONhiem, SanBat, SapNguyCap, XungDotNguoi,
}

pub fn tat_ca() -> List(Loai) {
  [nui_da_voi(), rung_khop(), rung_ngap_man(), bien()]
  |> list.flatten
}

// ── Núi đá vôi (Ninh Bình, Phong Nha–Kẻ Bàng, Cao Bằng) ───────────────
fn nui_da_voi() -> List(Loai) {
  [
    tv(
      "nghien",
      "Nghiến",
      "Tracheophyta",
      "Magnoliopsida",
      "Malvales",
      "Malvaceae",
      "Excentrodendron",
      "tonkinense",
      ChuaXacMinh,
      False,
      Some(
        "Chỉ mọc trên núi đá vôi, rễ len vào khe đá. Gỗ rất cứng, nổi tiếng làm thớt nghiến, nên bị khai thác mạnh.",
      ),
    )
      |> de_doa([KhaiThac]),
    tv(
      "trai-ly",
      "Trai lý",
      "Tracheophyta",
      "Magnoliopsida",
      "Malpighiales",
      "Clusiaceae",
      "Garcinia",
      "fagraeoides",
      ChuaXacMinh,
      False,
      Some("Cây gỗ cứng của núi đá vôi, cùng chi với cây măng cụt."),
    )
      |> de_doa([KhaiThac]),
    dv(
      "vooc-mong-trang",
      "Voọc mông trắng",
      "Chordata",
      "Mammalia",
      "Primates",
      "Cercopithecidae",
      "Trachypithecus",
      "delacouri",
      CucKyNguyCap,
      AnThucVat,
      ["nghien", "trai-ly"],
      True,
      Some(
        "Đặc hữu Việt Nam, chỉ còn vài trăm cá thể trên các dãy núi đá vôi phía Bắc. Lông đen tuyền với một mảng trắng ở mông và đùi.",
      ),
    )
      |> de_doa([SanBat, MatSinhCanh])
      |> bao_ton_tai(["Khu BTTN đất ngập nước Vân Long (Ninh Bình)"]),
    dv(
      "vooc-ha-tinh",
      "Voọc Hà Tĩnh",
      "Chordata",
      "Mammalia",
      "Primates",
      "Cercopithecidae",
      "Trachypithecus",
      "hatinhensis",
      NguyCap,
      AnThucVat,
      ["nghien", "trai-ly"],
      False,
      Some(
        "Sống ở núi đá vôi miền Trung Việt Nam và một phần Lào. Ban ngày kiếm ăn, đêm ngủ trong hang và vách đá.",
      ),
    )
      |> de_doa([SanBat, MatSinhCanh])
      |> bao_ton_tai(["VQG Phong Nha – Kẻ Bàng (Quảng Bình)"]),
    dv(
      "vooc-den-ma-trang",
      "Voọc đen má trắng",
      "Chordata",
      "Mammalia",
      "Primates",
      "Cercopithecidae",
      "Trachypithecus",
      "francoisi",
      NguyCap,
      AnThucVat,
      ["nghien"],
      False,
      Some(
        "Núi đá vôi Đông Bắc Việt Nam và Nam Trung Quốc. Ba loài voọc trên cùng chi Trachypithecus, tách nhau bởi các vùng núi đá vôi như những 'hòn đảo' trên đất liền.",
      ),
    )
      |> de_doa([SanBat, MatSinhCanh]),
    dv(
      "cu-li-nho",
      "Cu li nhỏ",
      "Chordata",
      "Mammalia",
      "Primates",
      "Lorisidae",
      "Nycticebus",
      "pygmaeus",
      NguyCap,
      AnTap,
      [],
      False,
      Some(
        "Một trong rất ít linh trưởng có nọc độc: tuyến ở khuỷu tay tiết chất độc, trộn với nước bọt. Ăn nhựa cây, mật hoa và côn trùng (chưa có trong bộ dữ liệu).",
      ),
    )
      |> de_doa([BuonBan, SanBat, MatSinhCanh]),
    dv(
      "bao-gam",
      "Báo gấm",
      "Chordata",
      "Mammalia",
      "Carnivora",
      "Felidae",
      "Neofelis",
      "nebulosa",
      SapNguyCap,
      AnThit,
      ["vooc-ha-tinh", "vooc-den-ma-trang", "vooc-mong-trang"],
      False,
      Some(
        "Có răng nanh dài nhất so với cơ thể trong họ Mèo. Leo trèo rất giỏi, có thể săn cả linh trưởng trên cây.",
      ),
    )
      |> de_doa([SanBat, BuonBan, MatSinhCanh, BayThu]),
  ]
}

// ── Rừng khộp Tây Nguyên (Yok Đôn, Cát Tiên) ──────────────────────────
fn rung_khop() -> List(Loai) {
  [
    tv(
      "co-lau",
      "Cỏ lau",
      "Tracheophyta",
      "Liliopsida",
      "Poales",
      "Poaceae",
      "Saccharum",
      "spontaneum",
      ItQuanTam,
      False,
      Some(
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
      ChuaXacMinh,
      False,
      Some(
        "Cây đặc trưng của rừng khộp: rụng lá vào mùa khô để giữ nước, vỏ dày chịu được lửa rừng. Lá non là thức ăn của nai, gỗ chết nuôi mối.",
      ),
    ),
    dv(
      "nai",
      "Nai",
      "Chordata",
      "Mammalia",
      "Artiodactyla",
      "Cervidae",
      "Rusa",
      "unicolor",
      SapNguyCap,
      AnThucVat,
      ["co-lau", "dau-tra-beng"],
      False,
      Some("Loài hươu nai lớn nhất Việt Nam, con đực nặng tới hơn 200 kg."),
    )
      |> de_doa([SanBat, BayThu, MatSinhCanh]),
    dv(
      "heo-rung",
      "Lợn rừng",
      "Chordata",
      "Mammalia",
      "Artiodactyla",
      "Suidae",
      "Sus",
      "scrofa",
      ItQuanTam,
      AnTap,
      ["co-lau"],
      False,
      Some("Tổ tiên hoang dã của lợn nhà. Dùng mõm xới đất tìm rễ, củ."),
    ),
    dv(
      "cong",
      "Công",
      "Chordata",
      "Aves",
      "Galliformes",
      "Phasianidae",
      "Pavo",
      "muticus",
      NguyCap,
      AnTap,
      ["co-lau"],
      False,
      Some(
        "Công xanh từng phổ biến khắp Đông Nam Á, nay chỉ còn các quần thể nhỏ, ở Việt Nam chủ yếu tại Tây Nguyên. Cùng họ Trĩ với gà lôi lam mào trắng.",
      ),
    )
      |> de_doa([SanBat, MatSinhCanh, BuonBan])
      |> bao_ton_tai(["VQG Yok Đôn (Đắk Lắk)", "VQG Cát Tiên"]),
    dv(
      "moi",
      "Mối đất",
      "Arthropoda",
      "Insecta",
      "Blattodea",
      "Termitidae",
      "Odontotermes",
      "formosanus",
      ChuaXacMinh,
      AnThucVat,
      ["dau-tra-beng", "co-lau"],
      False,
      Some(
        "Mối thuộc bộ Gián (Blattodea). Chúng 'trồng' nấm mối trong tổ: nấm phân giải gỗ và cỏ khô thành thức ăn mà mối tiêu hóa được.",
      ),
    ),
    dv(
      "gau-cho",
      "Gấu chó",
      "Chordata",
      "Mammalia",
      "Carnivora",
      "Ursidae",
      "Helarctos",
      "malayanus",
      SapNguyCap,
      AnTap,
      ["moi"],
      False,
      Some(
        "Loài gấu nhỏ nhất thế giới. Lưỡi dài tới 25 cm để moi mối, kiến và mật ong.",
      ),
    )
      |> de_doa([BuonBan, BayThu, MatSinhCanh]),
    dv(
      "cho-soi-lua",
      "Chó sói lửa",
      "Chordata",
      "Mammalia",
      "Carnivora",
      "Canidae",
      "Cuon",
      "alpinus",
      NguyCap,
      AnThit,
      ["nai", "heo-rung"],
      False,
      Some(
        "Săn theo bầy, có thể hạ con mồi nặng gấp nhiều lần mình. Ở Việt Nam gần như không còn quan sát được.",
      ),
    )
      |> de_doa([BayThu, SanBat, MatSinhCanh]),
    dv(
      "tran-dat",
      "Trăn đất",
      "Chordata",
      "Reptilia",
      "Squamata",
      "Pythonidae",
      "Python",
      "bivittatus",
      SapNguyCap,
      AnThit,
      ["heo-rung", "nai"],
      False,
      Some(
        "Một trong những loài rắn lớn nhất thế giới. Siết chết con mồi rồi nuốt chửng, có thể nhịn ăn hàng tháng sau một bữa lớn.",
      ),
    )
      |> de_doa([BuonBan, SanBat, MatSinhCanh]),
  ]
}

// ── Rừng ngập mặn (Cà Mau, Cần Giờ, Xuân Thủy) ───────────────────────
// Lá đước rụng là nguồn năng lượng chính. Cua ăn lá kéo lá xuống hang, mở
// đường cho năng lượng đi vào lưới thức ăn. "Đước" đã có trong thực vật,
// mắm trắng là cây tiên phong mọc trước nó trên bãi bồi.
fn rung_ngap_man() -> List(Loai) {
  [
    tv(
      "mam-trang",
      "Mắm trắng",
      "Tracheophyta",
      "Magnoliopsida",
      "Lamiales",
      "Acanthaceae",
      "Avicennia",
      "marina",
      ItQuanTam,
      False,
      Some(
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
      ChuaXacMinh,
      AnThucVat,
      ["duoc", "mam-trang"],
      False,
      Some(
        "Họ cua Sesarmidae ăn và chôn tới một nửa lượng lá rụng của rừng ngập mặn. Không có chúng, năng lượng của rừng bị nước triều cuốn trôi ra biển.",
      ),
    ),
    dv(
      "khi-duoi-dai",
      "Khỉ đuôi dài",
      "Chordata",
      "Mammalia",
      "Primates",
      "Cercopithecidae",
      "Macaca",
      "fascicularis",
      NguyCap,
      AnTap,
      ["cua-la-duoc", "duoc"],
      False,
      Some(
        "Còn gọi là khỉ ăn cua. Từng rất phổ biến, nhưng bị bắt hàng loạt để buôn bán và làm thí nghiệm, nên IUCN nâng lên mức Nguy cấp năm 2022.",
      ),
    )
      |> de_doa([BuonBan, SanBat, XungDotNguoi])
      |> bao_ton_tai(["Khu dự trữ sinh quyển rừng ngập mặn Cần Giờ"]),
    dv(
      "rai-ca-long-mui",
      "Rái cá lông mũi",
      "Chordata",
      "Mammalia",
      "Carnivora",
      "Mustelidae",
      "Lutra",
      "sumatrana",
      NguyCap,
      AnThit,
      ["cua-la-duoc"],
      False,
      Some(
        "Từng được coi là đã mất ở Việt Nam, rồi được ghi nhận lại ở rừng tràm U Minh. Một trong những loài rái cá hiếm nhất thế giới.",
      ),
    )
      |> de_doa([BayThu, BuonBan, MatSinhCanh])
      |> bao_ton_tai(["VQG U Minh Hạ (Cà Mau)"]),
    dv(
      "co-thia",
      "Cò thìa",
      "Chordata",
      "Aves",
      "Pelecaniformes",
      "Threskiornithidae",
      "Platalea",
      "minor",
      NguyCap,
      AnThit,
      ["cua-la-duoc"],
      False,
      Some(
        "Mỏ dẹt hình thìa, quét qua lại trong nước nông để bắt mồi. Trú đông ở các bãi bồi cửa sông Hồng.",
      ),
    )
      |> de_doa([MatSinhCanh, ONhiem])
      |> bao_ton_tai(["VQG Xuân Thủy (Nam Định)"]),
    dv(
      "ca-thoi-loi",
      "Cá thòi lòi",
      "Chordata",
      "Actinopterygii",
      "Gobiiformes",
      "Oxudercidae",
      "Periophthalmodon",
      "schlosseri",
      ItQuanTam,
      AnThit,
      ["cua-la-duoc"],
      False,
      Some(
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
      ItQuanTam,
      AnThit,
      ["khi-duoi-dai", "rai-ca-long-mui", "ca-thoi-loi"],
      False,
      Some(
        "Loài bò sát lớn nhất còn sống. Toàn cầu chưa bị đe dọa (LC), nhưng ở Việt Nam gần như đã biến mất ngoài tự nhiên.",
      ),
    ),
  ]
}

// ── Biển (Côn Đảo, Phú Quốc, Nha Trang) ──────────────────────────────
fn bien() -> List(Loai) {
  [
    tv(
      "co-bien",
      "Cỏ biển",
      "Tracheophyta",
      "Liliopsida",
      "Alismatales",
      "Hydrocharitaceae",
      "Enhalus",
      "acoroides",
      ItQuanTam,
      False,
      Some(
        "Không phải tảo: cỏ biển là thực vật có hoa, ra hoa và thụ phấn dưới nước. Thảm cỏ biển là bãi ăn của bò biển và rùa xanh.",
      ),
    )
      |> de_doa([ONhiem, MatSinhCanh]),
    dv(
      "bo-bien",
      "Bò biển",
      "Chordata",
      "Mammalia",
      "Sirenia",
      "Dugongidae",
      "Dugong",
      "dugon",
      SapNguyCap,
      AnThucVat,
      ["co-bien"],
      False,
      Some(
        "Thú biển duy nhất chỉ ăn thực vật. Họ hàng gần với voi hơn là với cá voi. Ở Việt Nam chỉ còn vài chục cá thể quanh Côn Đảo và Phú Quốc.",
      ),
    )
      |> de_doa([KhaiThac, MatSinhCanh, ONhiem])
      |> bao_ton_tai(["VQG Côn Đảo", "Khu bảo tồn biển Phú Quốc"]),
    dv(
      "rua-xanh",
      "Rùa xanh",
      "Chordata",
      "Reptilia",
      "Testudines",
      "Cheloniidae",
      "Chelonia",
      "mydas",
      NguyCap,
      AnThucVat,
      ["co-bien"],
      False,
      Some(
        "Rùa biển duy nhất ăn cỏ biển khi trưởng thành. Côn Đảo là bãi đẻ quan trọng nhất của rùa xanh ở Việt Nam. Cùng họ với đồi mồi.",
      ),
    )
      |> de_doa([KhaiThac, ONhiem, BienDoiKhiHau, BuonBan])
      |> bao_ton_tai(["VQG Côn Đảo"]),
    dv(
      "ca-map-ho",
      "Cá mập hổ",
      "Chordata",
      "Chondrichthyes",
      "Carcharhiniformes",
      "Carcharhinidae",
      "Galeocerdo",
      "cuvier",
      GanBiDeDoa,
      AnThit,
      ["rua-xanh", "bo-bien"],
      False,
      Some(
        "Răng hình răng cưa cắt được cả mai rùa biển. Là kẻ săn đầu bảng của các thảm cỏ biển.",
      ),
    )
      |> de_doa([KhaiThac]),
    dv(
      "ca-map-voi",
      "Cá mập voi",
      "Chordata",
      "Chondrichthyes",
      "Orectolobiformes",
      "Rhincodontidae",
      "Rhincodon",
      "typus",
      NguyCap,
      AnThit,
      [],
      False,
      Some(
        "Loài cá lớn nhất thế giới, dài tới hơn 12 m. Lọc nước để ăn sinh vật phù du và cá nhỏ (chưa có trong bộ dữ liệu).",
      ),
    )
      |> de_doa([KhaiThac, BuonBan]),
    dv(
      "san-ho",
      "San hô sừng hươu",
      "Cnidaria",
      "Anthozoa",
      "Scleractinia",
      "Acroporidae",
      "Acropora",
      "muricata",
      GanBiDeDoa,
      AnThit,
      [],
      False,
      Some(
        "Là động vật, nhưng phần lớn năng lượng đến từ tảo quang hợp sống trong mô (zooxanthellae). Nước biển nóng lên làm tảo rời đi, san hô bị tẩy trắng và có thể chết.",
      ),
    )
      |> de_doa([BienDoiKhiHau, ONhiem, KhaiThac])
      |> bao_ton_tai(["Khu bảo tồn biển Hòn Mun (Nha Trang)"]),
  ]
}
