//// Động vật đang sống ở Việt Nam (hoặc từng sống, với loài đã tuyệt chủng
//// tại Việt Nam).
////
//// Lưới thức ăn ở đây đã được giản lược: mỗi loài chỉ ghi vài nguồn thức ăn
//// có trong bộ dữ liệu, trong khi ngoài tự nhiên chúng ăn hàng chục loài.

import gleam/list
import gleam/option.{None, Some}
import sinh_quyen/du_lieu/tao.{bao_ton_tai, de_doa, dv, mat_tai_vn, nien_dai}
import sinh_quyen/loai.{
  type Loai, AnTap, AnThit, AnThucVat, BayThu, BienDoiKhiHau, BuonBan,
  ChuaXacMinh, CucKyNguyCap, HoaThachSong, ItQuanTam, KhaiThac, MatSinhCanh,
  NguyCap, ONhiem, SanBat, SapNguyCap, ThieuDuLieu, XungDotNguoi,
}

pub fn tat_ca() -> List(Loai) {
  [thu(), chim_bo_sat(), luong_cu_ca_con_trung()]
  |> list.flatten
}

// ── Thú (Mammalia) ────────────────────────────────────────────────────
fn thu() -> List(Loai) {
  [
    dv(
      "ho",
      "Hổ",
      "Chordata",
      "Mammalia",
      "Carnivora",
      "Felidae",
      "Panthera",
      "tigris",
      NguyCap,
      AnThit,
      ["huou-sao", "bo-tot"],
      False,
      Some(
        "Phân loài ở Đông Dương được coi là gần như đã biến mất khỏi tự nhiên ở Việt Nam.",
      ),
    )
      |> de_doa([SanBat, BuonBan, MatSinhCanh, BayThu]),
    dv(
      "bao-hoa-mai",
      "Báo hoa mai",
      "Chordata",
      "Mammalia",
      "Carnivora",
      "Felidae",
      "Panthera",
      "pardus",
      SapNguyCap,
      AnThit,
      ["huou-sao", "cha-va-chan-nau"],
      False,
      Some("Cùng chi Panthera với hổ, nên là họ hàng rất gần."),
    )
      |> de_doa([SanBat, BuonBan, MatSinhCanh, BayThu]),
    dv(
      "gau-ngua",
      "Gấu ngựa",
      "Chordata",
      "Mammalia",
      "Carnivora",
      "Ursidae",
      "Ursus",
      "thibetanus",
      SapNguyCap,
      AnTap,
      ["ong-mat", "sung"],
      False,
      Some(
        "Từng bị nuôi nhốt hàng loạt để lấy mật. Nhiều cá thể đã được giải cứu.",
      ),
    )
      |> de_doa([BuonBan, BayThu, MatSinhCanh])
      |> bao_ton_tai(["Trung tâm cứu hộ gấu Tam Đảo (Vĩnh Phúc)"]),
    dv(
      "voi",
      "Voi châu Á",
      "Chordata",
      "Mammalia",
      "Proboscidea",
      "Elephantidae",
      "Elephas",
      "maximus",
      NguyCap,
      AnThucVat,
      ["tre-gai", "co-tranh"],
      False,
      Some("Một con voi trưởng thành có thể ăn hơn 100 kg thực vật mỗi ngày."),
    )
      |> de_doa([MatSinhCanh, XungDotNguoi, SanBat])
      |> bao_ton_tai(["VQG Yok Đôn (Đắk Lắk)"]),
    dv(
      "te-giac-java",
      "Tê giác Java",
      "Chordata",
      "Mammalia",
      "Perissodactyla",
      "Rhinocerotidae",
      "Rhinoceros",
      "sondaicus",
      CucKyNguyCap,
      AnThucVat,
      [],
      False,
      Some(
        "Cá thể cuối cùng ở Việt Nam bị bắn chết và cắt sừng tại VQG Cát Tiên. Loài chỉ còn ở VQG Ujung Kulon (Indonesia).",
      ),
    )
      |> de_doa([SanBat, BuonBan])
      |> mat_tai_vn(2010),
    dv(
      "sao-la",
      "Sao la",
      "Chordata",
      "Mammalia",
      "Artiodactyla",
      "Bovidae",
      "Pseudoryx",
      "nghetinhensis",
      CucKyNguyCap,
      AnThucVat,
      ["sung"],
      True,
      Some(
        "Phát hiện năm 1992 ở Vũ Quang, Hà Tĩnh. Chỉ sống ở dãy Trường Sơn. Thức ăn: lá cây ven suối, theo các ghi nhận ít ỏi khi nuôi nhốt ngắn ngày. Gần như chưa có quan sát nào ngoài tự nhiên.",
      ),
    )
      |> de_doa([BayThu, MatSinhCanh])
      |> bao_ton_tai([
        "VQG Vũ Quang (Hà Tĩnh)", "Khu BTTN Sao la Thừa Thiên Huế",
        "Khu BTTN Sao la Quảng Nam",
      ]),
    dv(
      "bo-tot",
      "Bò tót",
      "Chordata",
      "Mammalia",
      "Artiodactyla",
      "Bovidae",
      "Bos",
      "gaurus",
      SapNguyCap,
      AnThucVat,
      ["co-tranh", "tre-gai"],
      False,
      Some("Loài bò hoang lớn nhất thế giới. Con đực có thể nặng hơn 1 tấn."),
    )
      |> de_doa([SanBat, MatSinhCanh, BayThu])
      |> bao_ton_tai(["VQG Cát Tiên"]),
    dv(
      "bo-xam",
      "Bò xám (Kouprey)",
      "Chordata",
      "Mammalia",
      "Artiodactyla",
      "Bovidae",
      "Bos",
      "sauveli",
      CucKyNguyCap,
      AnThucVat,
      ["co-tranh"],
      False,
      Some(
        "Được khoa học mô tả năm 1937. Đã hàng chục năm không có ghi nhận chắc chắn. IUCN đánh dấu là 'có thể đã tuyệt chủng'.",
      ),
    )
      |> de_doa([SanBat, MatSinhCanh]),
    dv(
      "trau",
      "Trâu nhà",
      "Chordata",
      "Mammalia",
      "Artiodactyla",
      "Bovidae",
      "Bubalus",
      "bubalis",
      ChuaXacMinh,
      AnThucVat,
      ["co-tranh", "lua"],
      False,
      Some("Vật nuôi. Tổ tiên hoang dã là trâu rừng Bubalus arnee."),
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
      ItQuanTam,
      AnThucVat,
      ["co-tranh", "tre-gai"],
      False,
      None,
    ),
    dv(
      "mang-truong-son",
      "Mang Trường Sơn",
      "Chordata",
      "Mammalia",
      "Artiodactyla",
      "Cervidae",
      "Muntiacus",
      "truongsonensis",
      ThieuDuLieu,
      AnThucVat,
      [],
      False,
      Some(
        "Một trong nhiều loài thú lớn mới được phát hiện ở Trường Sơn vào thập niên 1990.",
      ),
    )
      |> de_doa([BayThu]),
    dv(
      "vooc-cat-ba",
      "Voọc Cát Bà",
      "Chordata",
      "Mammalia",
      "Primates",
      "Cercopithecidae",
      "Trachypithecus",
      "poliocephalus",
      CucKyNguyCap,
      AnThucVat,
      ["sung"],
      True,
      Some(
        "Chỉ còn ở quần đảo Cát Bà, Hải Phòng. Là một trong những loài linh trưởng hiếm nhất thế giới. Thức ăn: chủ yếu lá non, chồi, hoa, quả của nhiều loài cây trên núi đá vôi; dữ liệu này chỉ ghi Sung.",
      ),
    )
      |> de_doa([SanBat, MatSinhCanh])
      |> bao_ton_tai(["VQG Cát Bà (Hải Phòng)"]),
    dv(
      "vooc-mui-hech",
      "Voọc mũi hếch",
      "Chordata",
      "Mammalia",
      "Primates",
      "Cercopithecidae",
      "Rhinopithecus",
      "avunculus",
      CucKyNguyCap,
      AnThucVat,
      ["sung"],
      True,
      Some("Đặc hữu Đông Bắc Việt Nam. Có chiếc mũi hếch đặc trưng."),
    )
      |> de_doa([SanBat, MatSinhCanh])
      |> bao_ton_tai(["Khu BTTN Khau Ca (Hà Giang)"]),
    dv(
      "cha-va-chan-nau",
      "Chà vá chân nâu",
      "Chordata",
      "Mammalia",
      "Primates",
      "Cercopithecidae",
      "Pygathrix",
      "nemaeus",
      CucKyNguyCap,
      AnThucVat,
      ["sung"],
      False,
      Some(
        "Được gọi là 'nữ hoàng linh trưởng'. Có đàn lớn ở bán đảo Sơn Trà, Đà Nẵng. Thức ăn: chủ yếu là lá. Dạ dày nhiều ngăn có vi khuẩn giúp tiêu hóa xơ.",
      ),
    )
      |> de_doa([SanBat, MatSinhCanh, BuonBan])
      |> bao_ton_tai(["Bán đảo Sơn Trà (Đà Nẵng)"]),
    dv(
      "vuon-cao-vit",
      "Vượn Cao vít",
      "Chordata",
      "Mammalia",
      "Primates",
      "Hylobatidae",
      "Nomascus",
      "nasutus",
      CucKyNguyCap,
      AnThucVat,
      ["sung"],
      False,
      Some(
        "Từng bị coi là đã tuyệt chủng, rồi được tái phát hiện năm 2002 ở Cao Bằng. Chỉ còn vài chục cá thể.",
      ),
    )
      |> de_doa([MatSinhCanh, SanBat])
      |> bao_ton_tai([
        "Khu bảo tồn loài và sinh cảnh Vượn Cao vít (Trùng Khánh, Cao Bằng)",
      ]),
    dv(
      "chuot-dong",
      "Chuột đồng",
      "Chordata",
      "Mammalia",
      "Rodentia",
      "Muridae",
      "Rattus",
      "argentiventer",
      ItQuanTam,
      AnTap,
      ["lua"],
      False,
      Some(
        "Là loài gây hại lúa, nhưng cũng là con mồi chính của rắn và chim săn mồi.",
      ),
    ),
    dv(
      "te-te",
      "Tê tê Java",
      "Chordata",
      "Mammalia",
      "Pholidota",
      "Manidae",
      "Manis",
      "javanica",
      CucKyNguyCap,
      AnThit,
      ["kien-vang"],
      False,
      Some(
        "Thú có vảy duy nhất. Bị buôn lậu nhiều nhất thế giới vì vảy và thịt.",
      ),
    )
      |> de_doa([BuonBan, SanBat, BayThu])
      |> bao_ton_tai(["Trung tâm cứu hộ tại VQG Cúc Phương (Ninh Bình)"]),
  ]
}

// ── Chim (Aves) & Bò sát (Reptilia) ───────────────────────────────────
fn chim_bo_sat() -> List(Loai) {
  [
    dv(
      "ga-loi-lam",
      "Gà lôi lam mào trắng",
      "Chordata",
      "Aves",
      "Galliformes",
      "Phasianidae",
      "Lophura",
      "edwardsi",
      CucKyNguyCap,
      AnTap,
      ["chau-chau"],
      True,
      Some("Đặc hữu miền Trung. Nhiều năm không ghi nhận được trong tự nhiên."),
    )
      |> de_doa([BayThu, MatSinhCanh]),
    dv(
      "seu-dau-do",
      "Sếu đầu đỏ",
      "Chordata",
      "Aves",
      "Gruiformes",
      "Gruidae",
      "Antigone",
      "antigone",
      SapNguyCap,
      AnTap,
      ["co-nang"],
      False,
      Some(
        "Loài chim bay được cao nhất thế giới (con trưởng thành cao tới 1,8 m). Về Tràm Chim mỗi mùa khô để ăn củ năng.",
      ),
    )
      |> de_doa([MatSinhCanh, BienDoiKhiHau])
      |> bao_ton_tai(["VQG Tràm Chim (Đồng Tháp)"]),
    dv(
      "co-trang",
      "Cò trắng",
      "Chordata",
      "Aves",
      "Pelecaniformes",
      "Ardeidae",
      "Egretta",
      "garzetta",
      ItQuanTam,
      AnThit,
      ["ech-dong", "ca-chep", "chau-chau"],
      False,
      None,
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
      ItQuanTam,
      AnThit,
      ["chuot-dong", "ech-dong", "ran-rao"],
      False,
      None,
    ),
    dv(
      "rua-hoan-kiem",
      "Giải Sin-hoe (Rùa Hồ Gươm)",
      "Chordata",
      "Reptilia",
      "Testudines",
      "Trionychidae",
      "Rafetus",
      "swinhoei",
      CucKyNguyCap,
      AnThit,
      ["ca-chep"],
      False,
      Some(
        "Cá thể ở Hồ Gươm chết năm 2016. Rất ít cá thể còn được biết đến trên thế giới.",
      ),
    )
      |> de_doa([ONhiem, MatSinhCanh, SanBat]),
    dv(
      "doi-moi",
      "Đồi mồi",
      "Chordata",
      "Reptilia",
      "Testudines",
      "Cheloniidae",
      "Eretmochelys",
      "imbricata",
      CucKyNguyCap,
      AnThit,
      [],
      False,
      Some(
        "Rùa biển ăn chủ yếu là bọt biển (không có trong dữ liệu). Mai bị khai thác làm đồ mỹ nghệ.",
      ),
    )
      |> de_doa([BuonBan, ONhiem, MatSinhCanh])
      |> bao_ton_tai(["VQG Côn Đảo"]),
    dv(
      "ca-sau-xiem",
      "Cá sấu Xiêm",
      "Chordata",
      "Reptilia",
      "Crocodylia",
      "Crocodylidae",
      "Crocodylus",
      "siamensis",
      CucKyNguyCap,
      AnThit,
      ["ca-chep", "ech-dong"],
      False,
      Some(
        "Từng gần như biến mất ngoài tự nhiên ở Việt Nam. Đã được thả lại vào Bàu Sấu.",
      ),
    )
      |> de_doa([MatSinhCanh, SanBat])
      |> bao_ton_tai(["VQG Cát Tiên (Bàu Sấu)"])
      |> nien_dai(HoaThachSong(95.0, "Bộ Cá sấu (Crocodylia)")),
    dv(
      "ran-ho-mang-chua",
      "Rắn hổ mang chúa",
      "Chordata",
      "Reptilia",
      "Squamata",
      "Elapidae",
      "Ophiophagus",
      "hannah",
      SapNguyCap,
      AnThit,
      ["ran-rao"],
      False,
      Some("Tên chi Ophiophagus nghĩa là 'kẻ ăn rắn'."),
    )
      |> de_doa([BuonBan, MatSinhCanh]),
    dv(
      "ran-rao",
      "Rắn ráo",
      "Chordata",
      "Reptilia",
      "Squamata",
      "Colubridae",
      "Ptyas",
      "korros",
      ChuaXacMinh,
      AnThit,
      ["chuot-dong", "ech-dong"],
      False,
      Some("Không có nọc độc. Giúp nhà nông diệt chuột."),
    ),
  ]
}

// ── Lưỡng cư, cá, chân khớp ──────────────────────────────────────────
fn luong_cu_ca_con_trung() -> List(Loai) {
  [
    dv(
      "ech-dong",
      "Ếch đồng",
      "Chordata",
      "Amphibia",
      "Anura",
      "Dicroglossidae",
      "Hoplobatrachus",
      "rugulosus",
      ItQuanTam,
      AnThit,
      ["chau-chau", "kien-vang"],
      False,
      None,
    ),
    dv(
      "ca-chep",
      "Cá chép",
      "Chordata",
      "Actinopterygii",
      "Cypriniformes",
      "Cyprinidae",
      "Cyprinus",
      "carpio",
      SapNguyCap,
      AnTap,
      ["rau-muong"],
      False,
      Some("Quần thể hoang dã bị đe dọa, dù cá chép được nuôi khắp thế giới."),
    )
      |> de_doa([MatSinhCanh, ONhiem]),
    dv(
      "sam",
      "Sam ba gai",
      "Arthropoda",
      "Merostomata",
      "Xiphosura",
      "Limulidae",
      "Tachypleus",
      "tridentatus",
      NguyCap,
      AnThit,
      [],
      False,
      Some(
        "Họ hàng gần với nhện hơn là với cua. Máu màu xanh lam, được dùng để kiểm tra độ vô trùng của vắc-xin.",
      ),
    )
      |> de_doa([KhaiThac, MatSinhCanh])
      |> nien_dai(HoaThachSong(445.0, "Bộ Sam (Xiphosura)")),
    dv(
      "chau-chau",
      "Châu chấu",
      "Arthropoda",
      "Insecta",
      "Orthoptera",
      "Acrididae",
      "Locusta",
      "migratoria",
      ChuaXacMinh,
      AnThucVat,
      ["lua", "co-tranh"],
      False,
      None,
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
      ChuaXacMinh,
      AnThit,
      ["chau-chau"],
      False,
      Some(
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
      ChuaXacMinh,
      AnThucVat,
      ["sen", "rau-muong"],
      False,
      Some(
        "Thụ phấn cho nhiều loài cây. Ong 'ăn' mật hoa và cây được thụ phấn: đó là quan hệ cộng sinh.",
      ),
    ),
  ]
}
