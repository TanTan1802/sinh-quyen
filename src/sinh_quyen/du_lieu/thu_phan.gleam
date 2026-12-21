//// Các loài thụ phấn, phát tán hạt và đối tác cộng sinh, cùng vài cây
//// cần đến chúng.
////
//// Động vật ở đây ăn mật hoa, phấn hoa hoặc quả. Phần "ăn" đó không
//// đưa vào lưới thức ăn (thuc_an = []) mà ghi trong `du_lieu/quan_he`,
//// vì trong quan hệ này cả hai bên cùng có lợi: cây trả mật để được thụ
//// phấn, trả thịt quả để hạt được mang đi xa.

import gleam/option.{Some}
import sinh_quyen/du_lieu/tao.{de_doa, dv, nam, tv}
import sinh_quyen/loai.{
  type Loai, AnThucVat, BuonBan, ChuaXacMinh, ItQuanTam, MatSinhCanh, SanBat,
  SapNguyCap,
}

pub fn tat_ca() -> List(Loai) {
  [
    // ── Cây ─────────────────────────────────────────────────────────
    tv(
      "sau-rieng",
      "Sầu riêng",
      "Tracheophyta",
      "Magnoliopsida",
      "Malvales",
      "Malvaceae",
      "Durio",
      "zibethinus",
      ChuaXacMinh,
      False,
      Some(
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
      ItQuanTam,
      False,
      Some(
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
      ChuaXacMinh,
      False,
      Some(
        "Cây ăn quả bản địa Đông Nam Á, tổ tiên của bưởi chùm và một phần cam.",
      ),
    ),
    // ── Động vật ────────────────────────────────────────────────────
    dv(
      "ong-sung",
      "Ong sung",
      "Arthropoda",
      "Insecta",
      "Hymenoptera",
      "Agaonidae",
      "Ceratosolen",
      "fusciceps",
      ChuaXacMinh,
      AnThucVat,
      [],
      False,
      Some(
        "Dài chưa tới 2 mm. Con cái chui vào quả sung non (thực chất là cụm hoa lộn trong), thụ phấn và đẻ trứng trong đó. Mỗi loài sung thường có một loài ong riêng: hai bên tiến hóa cùng nhau khoảng 75 triệu năm.",
      ),
    ),
    dv(
      "doi-mat-hang",
      "Dơi ăn mật hang",
      "Chordata",
      "Mammalia",
      "Chiroptera",
      "Pteropodidae",
      "Eonycteris",
      "spelaea",
      ItQuanTam,
      AnThucVat,
      [],
      False,
      Some(
        "Ngủ trong hang đá vôi, đêm bay hàng chục km đi ăn mật hoa. Thụ phấn chính cho sầu riêng: mất hang dơi thì vườn sầu riêng mất mùa.",
      ),
    )
      |> de_doa([MatSinhCanh, SanBat]),
    dv(
      "doi-cho-canh-ngan",
      "Dơi chó cánh ngắn",
      "Chordata",
      "Mammalia",
      "Chiroptera",
      "Pteropodidae",
      "Cynopterus",
      "sphinx",
      ItQuanTam,
      AnThucVat,
      [],
      False,
      Some(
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
      ItQuanTam,
      AnThucVat,
      [],
      False,
      Some(
        "Mỏ dài, cong và lưỡi hình ống để hút mật. Châu Á không có chim ruồi; họ Hút mật đóng vai trò ấy.",
      ),
    ),
    dv(
      "chim-hong-hoang",
      "Hồng hoàng",
      "Chordata",
      "Aves",
      "Bucerotiformes",
      "Bucerotidae",
      "Buceros",
      "bicornis",
      SapNguyCap,
      AnThucVat,
      [],
      False,
      Some(
        "Chim ăn quả lớn, nuốt quả sung cả chùm rồi bay đi rất xa mới thải hạt. Con cái tự trát kín mình trong hốc cây suốt mùa ấp, con đực mớm mồi qua một khe hẹp.",
      ),
    )
      |> de_doa([SanBat, MatSinhCanh, BuonBan]),
    dv(
      "ruoi-gia-ong",
      "Ruồi giả ong",
      "Arthropoda",
      "Insecta",
      "Diptera",
      "Syrphidae",
      "Episyrphus",
      "balteatus",
      ItQuanTam,
      AnThucVat,
      [],
      False,
      Some(
        "Sọc vàng đen giống ong nhưng không có ngòi. Ấu trùng ăn rệp, con trưởng thành ăn mật và phấn hoa.",
      ),
    ),
    // ── Nấm ─────────────────────────────────────────────────────────
    nam(
      "nam-re-lan",
      "Nấm rễ lan",
      "Basidiomycota",
      "Agaricomycetes",
      "Cantharellales",
      "Tulasnellaceae",
      "Tulasnella",
      "calospora",
      ChuaXacMinh,
      False,
      Some(
        "Hạt lan nhỏ như bụi và không có chất dự trữ. Hạt chỉ nảy mầm khi được sợi nấm này xâm nhập và nuôi bằng đường lấy từ đất.",
      ),
    ),
  ]
}
