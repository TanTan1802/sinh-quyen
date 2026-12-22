//// Bài viết chi tiết cho từng loài. TỆP SINH TỰ ĐỘNG bởi scripts/tao_bai.mjs
//// từ docs/bai/*.json: muốn sửa bài thì sửa JSON rồi chạy lại script.
////
//// Nội dung tổng hợp từ kiến thức phổ thông (Wikipedia, IUCN, Sách Đỏ Việt
//// Nam...) và viết lại bằng tiếng Việt; số liệu là ước lượng làm tròn.

import gleam/list

pub type BaiViet {
  BaiViet(
    ma: String,
    /// Một câu giới thiệu.
    tom_tat: String,
    /// Các mục theo thứ tự: #(tiêu đề, nội dung).
    muc: List(#(String, String)),
  )
}

pub fn tat_ca() -> List(BaiViet) {
  [
    BaiViet(
      ma: "anomalocaris",
      tom_tat: "‘Tôm kỳ lạ’, kẻ săn mồi lớn nhất của biển Cambri.",
      muc: [
        #("Thời đại", "Kỷ Cambri, khoảng 508 triệu năm trước."),
        #(
          "Hình dáng",
          "Dài tới khoảng 40 cm hoặc hơn; hai chi trước có gai dùng để bắt mồi, miệng tròn như lát dứa, hai bên thân có các thuỳ để bơi.",
        ),
        #(
          "Lối sống",
          "Bơi lượn và săn những động vật nhỏ, có lẽ cả động vật thân mềm.",
        ),
        #(
          "Hoá thạch",
          "Nổi tiếng nhất là ở đá phiến Burgess (Canada) và Trừng Giang (Vân Nam, Trung Quốc).",
        ),
        #(
          "Ý nghĩa",
          "Là họ hàng xa của động vật chân khớp; giúp hiểu ‘vụ nổ kỷ Cambri’ khi các nhóm động vật lớn lần đầu xuất hiện.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Ban đầu các mảnh của nó bị nhầm là ba con vật khác nhau: chi trước tưởng là tôm, miệng tưởng là sứa, thân tưởng là hải miên.",
        ),
      ],
    ),
    BaiViet(
      ma: "archaeopteris",
      tom_tat: "Cây gỗ thật sự đầu tiên, tạo nên những khu rừng đầu tiên trên Trái Đất.",
      muc: [
        #("Thời đại", "Kỷ Devon muộn, khoảng 385–360 triệu năm trước."),
        #(
          "Hình dáng",
          "Cây cao tới 20–30 m, thân gỗ giống cây lá kim nhưng có lá như dương xỉ và sinh sản bằng bào tử.",
        ),
        #("Lối sống", "Mọc thành rừng ven sông, đồng bằng ngập nước."),
        #(
          "Hoá thạch",
          "Phân bố gần như toàn cầu thời đó; hoá thạch ở Bắc Mỹ, châu Âu, Morocco, Úc.",
        ),
        #(
          "Ý nghĩa",
          "Rễ sâu của rừng Archaeopteris làm thay đổi đất, thời tiết và lượng CO₂ trong khí quyển.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Có giả thuyết cho rằng sự bùng nổ rừng thời Devon làm trôi nhiều dinh dưỡng ra biển, góp phần gây ra đại tuyệt chủng cuối kỷ Devon.",
        ),
      ],
    ),
    BaiViet(
      ma: "archaeopteryx",
      tom_tat: "‘Chim thuỷ tổ’: mắt xích nổi tiếng giữa khủng long và chim.",
      muc: [
        #("Thời đại", "Kỷ Jura muộn, khoảng 150 triệu năm trước."),
        #(
          "Hình dáng",
          "Cỡ con quạ; có lông vũ và cánh như chim, nhưng vẫn có răng, ngón tay có vuốt và đuôi xương dài như khủng long.",
        ),
        #(
          "Lối sống",
          "Sống trên các đảo nhỏ của vùng biển nông nhiệt đới châu Âu; có lẽ bay được quãng ngắn hoặc lượn.",
        ),
        #(
          "Hoá thạch",
          "Chỉ khoảng một tá mẫu vật, đều từ đá vôi mịn Solnhofen (Bavaria, Đức).",
        ),
        #(
          "Ý nghĩa",
          "Được phát hiện năm 1861, chỉ hai năm sau khi Darwin xuất bản ‘Nguồn gốc các loài’, và trở thành bằng chứng mạnh cho thuyết tiến hoá.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Tới nay mới tìm được khoảng một tá mẫu hoá thạch Archaeopteryx, tất cả đều từ đá vôi Solnhofen ở miền nam nước Đức, nơi lớp bùn đáy phá mịn giữ lại cả dấu lông vũ.",
        ),
      ],
    ),
    BaiViet(
      ma: "bach-qua",
      tom_tat: "‘Hoá thạch sống’: loài duy nhất còn lại của một nhóm thực vật hơn 200 triệu năm tuổi.",
      muc: [
        #(
          "Nhận dạng",
          "Lá hình quạt có gân chia đôi, chuyển vàng rực vào mùa thu; cây đực và cây cái riêng biệt.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Ngoài tự nhiên chỉ còn rất ít ở Trung Quốc; được trồng khắp thế giới làm cây đường phố.",
        ),
        #(
          "Đặc điểm sinh học",
          "Cây cái cho hạt có lớp vỏ thịt mùi khó chịu; tinh trùng của bạch quả bơi được, giống tổ tiên dương xỉ.",
        ),
        #(
          "Vai trò sinh thái",
          "Là cầu nối tiến hoá giữa dương xỉ và cây lá kim.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Hoang dã rất hiếm, IUCN xếp ở mức Nguy cấp, dù cây trồng có hàng triệu.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Vài cây bạch quả ở Hiroshima sống sót sau vụ nổ bom nguyên tử năm 1945 và vẫn còn sống.",
        ),
      ],
    ),
    BaiViet(
      ma: "bach-vang",
      tom_tat: "Loài cây lá kim được phát hiện năm 2002 ở Hà Giang, đặt ra cả một chi mới.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ nhỏ trên đỉnh núi đá vôi; cây non có lá kim nhọn, cây trưởng thành có lá vảy.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Chỉ có ở một số đỉnh núi đá vôi ở Hà Giang, Cao Bằng, Tuyên Quang.",
        ),
        #(
          "Đặc điểm sinh học",
          "Mọc rất chậm trên đá vôi khô, thường mọc rải rác giữa các cây khác.",
        ),
        #(
          "Vai trò sinh thái",
          "Là loài đặc hữu của hệ sinh thái karst, nơi thực vật phải chịu hạn và đất mỏng.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Rất ít cá thể, bị khai thác gỗ và cháy rừng. IUCN xếp ở mức Cực kỳ nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Khi phát hiện bách vàng, các nhà khoa học lập ra chi Xanthocyparis; sau đó bách vàng Nootka ở Bắc Mỹ cũng được chuyển vào chi này.",
        ),
      ],
    ),
    BaiViet(
      ma: "bao-gam",
      tom_tat: "Loài mèo cỡ vừa có những mảng hoa văn như đám mây và cặp răng nanh dài nhất so với thân hình.",
      muc: [
        #(
          "Nhận dạng",
          "Lông xám vàng với những đốm lớn viền đen hình đám mây; đuôi dài, chân ngắn, bàn chân rộng. Răng nanh rất dài so với kích thước hộp sọ.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Chân dãy Himalaya, Nam Trung Quốc và lục địa Đông Nam Á, trong rừng thường xanh. Ở Việt Nam được ghi nhận ở một số khu bảo tồn phía Bắc và Tây Nguyên.",
        ),
        #(
          "Tập tính và thức ăn",
          "Leo trèo cực giỏi: có thể đi đầu xuống thân cây và treo mình bằng chân sau. Săn khỉ, cầy, sóc, chim và các loài móng guốc nhỏ.",
        ),
        #("Sinh sản", "Mỗi lứa 1–5 con, mang thai khoảng 3 tháng."),
        #(
          "Vai trò sinh thái",
          "Là kẻ săn mồi cỡ vừa cả trên cây lẫn dưới đất, kiểm soát nhiều loài con mồi nhỏ.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Phá rừng, săn lấy da và xương, bẫy thòng lọng. IUCN xếp ở mức Sắp nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Báo gấm ở Borneo và Sumatra được tách thành một loài riêng (Neofelis diardi) từ năm 2006.",
        ),
      ],
    ),
    BaiViet(
      ma: "bao-hoa-mai",
      tom_tat: "Loài mèo lớn thích nghi giỏi nhất: sống được từ rừng mưa tới sa mạc và vùng ven đô.",
      muc: [
        #(
          "Nhận dạng",
          "Lông vàng với những đốm hoa thị đen (rosette) không có chấm ở giữa, khác với báo đốm châu Mỹ. Có những cá thể mang biến dị sắc tố đen (báo đen), nhìn kỹ dưới nắng vẫn thấy hoa văn.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Phân bố rộng nhất trong các loài mèo lớn: châu Phi cận Sahara, Trung Đông, Nam Á, Đông Nam Á đến Viễn Đông Nga. Ở Đông Dương, quần thể đã suy giảm rất mạnh; tại Việt Nam gần như không còn ghi nhận chắc chắn.",
        ),
        #(
          "Tập tính và thức ăn",
          "Sống đơn độc, săn ban đêm, ăn đủ loại từ côn trùng, chim, khỉ tới hoẵng và lợn rừng. Báo hoa mai khoẻ đến mức tha được con mồi nặng hơn mình lên cây để tránh kẻ cướp mồi.",
        ),
        #(
          "Sinh sản",
          "Mang thai khoảng 3 tháng, mỗi lứa 2–3 con; con non ở với mẹ khoảng 1,5–2 năm.",
        ),
        #(
          "Vai trò sinh thái",
          "Là kẻ săn mồi cỡ lớn với thực đơn rộng, báo giúp điều hoà nhiều quần thể con mồi khác nhau, đặc biệt ở nơi hổ đã biến mất.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Bẫy thòng lọng tràn lan, buôn bán da và xương, mất con mồi và xung đột với người chăn nuôi. IUCN xếp loài ở mức Sắp nguy cấp; một số phân loài ở mức Cực kỳ nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Báo đen không phải loài riêng: đó là báo hoa mai mang gen làm lông sẫm màu, xuất hiện nhiều hơn ở rừng rậm ẩm như bán đảo Mã Lai.",
        ),
      ],
    ),
    BaiViet(
      ma: "bo-ba-thuy",
      tom_tat: "Bọ ba thuỳ khổng lồ của kỷ Cambri, có thể dài tới gần nửa mét.",
      muc: [
        #("Thời đại", "Kỷ Cambri giữa, khoảng 500 triệu năm trước."),
        #(
          "Hình dáng",
          "Thân dẹt chia ba thuỳ dọc (một thuỳ giữa, hai thuỳ bên) và nhiều đốt; đầu hình bán nguyệt có gai má dài. Paradoxides là một trong những bọ ba thuỳ lớn nhất.",
        ),
        #(
          "Lối sống",
          "Bò trên đáy biển nông, ăn mùn bã hoặc săn những động vật nhỏ.",
        ),
        #(
          "Hoá thạch",
          "Tìm thấy nhiều ở Cộng hoà Séc, Scandinavia, Anh, Morocco và Newfoundland.",
        ),
        #(
          "Ý nghĩa",
          "Bọ ba thuỳ có mắt kép bằng tinh thể canxit, là một trong những đôi mắt phức tạp sớm nhất. Hoá thạch của chúng giúp xác định tuổi đất đá.",
        ),
        #(
          "Kết thúc",
          "Cả lớp bọ ba thuỳ biến mất trong đại tuyệt chủng cuối kỷ Permi, khoảng 252 triệu năm trước, sau gần 270 triệu năm tồn tại.",
        ),
      ],
    ),
    BaiViet(
      ma: "bo-bien",
      tom_tat: "‘Nàng tiên cá’ ăn cỏ biển, họ hàng gần của voi; ở Việt Nam chỉ còn vài cá thể quanh Phú Quốc, Côn Đảo.",
      muc: [
        #(
          "Nhận dạng",
          "Thân hình thoi màu xám, dài khoảng 3 m; chi trước biến thành vây, đuôi xẻ như đuôi cá voi. Mõm cụp xuống để gặm cỏ ở đáy.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Vùng biển nông ấm ở Ấn Độ – Thái Bình Dương, từ Đông Phi tới Úc. Quần thể lớn nhất ở bắc Úc. Ở Việt Nam có ở Phú Quốc và Côn Đảo.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn gần như chỉ cỏ biển, để lại những ‘đường mòn’ trụi trên thảm cỏ. Nổi lên thở vài phút một lần.",
        ),
        #(
          "Sinh sản",
          "Sinh sản rất chậm: mang thai khoảng 13 tháng, mỗi lần một con, cách nhau nhiều năm. Bò biển có thể sống tới khoảng 70 năm.",
        ),
        #(
          "Vai trò sinh thái",
          "Khi gặm, bò biển làm thảm cỏ biển trẻ lại và giải phóng dinh dưỡng; chúng cũng là chỉ dấu cho sức khoẻ của thảm cỏ.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Mắc lưới, bị săn, va chạm tàu thuyền, mất thảm cỏ biển do ô nhiễm và nạo vét. Ở Việt Nam, bò biển được xếp vào nhóm nguy cấp, quý, hiếm.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Bò biển là loài duy nhất còn lại của họ Dugongidae; một họ hàng là bò biển Steller ở Bắc Thái Bình Dương bị săn tới tuyệt chủng năm 1768.",
        ),
      ],
    ),
    BaiViet(
      ma: "bo-tot",
      tom_tat: "Loài bò hoang lớn nhất thế giới, đặc trưng bởi ‘đôi tất trắng’ ở bốn chân.",
      muc: [
        #(
          "Nhận dạng",
          "Thân hình đồ sộ, lông nâu đen bóng, có gù cơ trên vai và bốn cẳng chân màu trắng. Con đực trưởng thành có thể nặng trên một tấn, cao vai gần 2 m.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Ấn Độ, Nepal, Myanmar, Thái Lan, Đông Dương, Malaysia. Ở Việt Nam còn ở Cát Tiên, Yok Đôn, Phước Bình, Kon Ka Kinh... Thích rừng thưa xen trảng cỏ, có nguồn nước.",
        ),
        #(
          "Tập tính và thức ăn",
          "Sống thành đàn nhỏ do con cái dẫn đầu. Gặm cỏ, ăn lá non và măng tre; đi ăn vào sáng sớm, chiều tối, trốn nắng trong rừng rậm buổi trưa.",
        ),
        #("Sinh sản", "Mang thai khoảng 9 tháng, mỗi lứa một con."),
        #(
          "Vai trò sinh thái",
          "Là con mồi quan trọng của hổ; việc gặm cỏ của bò tót giúp duy trì các trảng cỏ trong rừng.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Săn lấy thịt và sừng, bẫy, mất sinh cảnh và lây bệnh từ gia súc. Quần thể ở Cát Tiên là một trong những quần thể lớn còn lại ở Việt Nam.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Bò tót nhà (gayal, Bos frontalis) được thuần hoá từ bò tót hoang ở vùng biên giới Ấn Độ – Myanmar.",
        ),
      ],
    ),
    BaiViet(
      ma: "bo-xam",
      tom_tat: "Bò rừng Đông Dương bí ẩn, có lẽ đã tuyệt chủng; chưa ai thấy một con còn sống kể từ thập niên 1980.",
      muc: [
        #(
          "Nhận dạng",
          "Theo mô tả và vài ảnh cũ: thân cao, lông xám đen, con đực có yếm cổ thõng rất dài và sừng cong rộng, đầu sừng tưa ra như tua.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Từng sống ở rừng khộp và trảng cỏ ở bắc Campuchia, nam Lào, đông Thái Lan và Tây Nguyên Việt Nam.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn cỏ, sống theo đàn nhỏ, di chuyển theo mùa để tìm nước và cỏ non.",
        ),
        #(
          "Lịch sử khoa học",
          "Được mô tả khoa học năm 1937 từ một con non đưa về vườn thú Vincennes (Paris). Sau đó là chiến tranh kéo dài khắp Đông Dương nên hầu như không có nghiên cứu thực địa.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Săn bắn trong và sau chiến tranh, bệnh từ gia súc, mất rừng khộp. IUCN vẫn giữ ở mức Cực kỳ nguy cấp (có thể đã tuyệt chủng) vì chưa thể khẳng định chắc chắn.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Chúng tôi không đưa ảnh vì không có ảnh tự do nào cho thấy con vật thật; những gì tìm được trên iNaturalist chỉ là sừng trưng bày.",
        ),
      ],
    ),
    BaiViet(
      ma: "buoi",
      tom_tat: "Loài cam chanh có quả lớn nhất, một trong những tổ tiên của cam và bưởi chùm.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ nhỏ, lá có cánh ở cuống; hoa trắng rất thơm; quả to, vỏ dày, múi ngọt hoặc chua.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Nguồn gốc Đông Nam Á; Việt Nam có nhiều giống nổi tiếng: Năm Roi, Da Xanh, Diễn, Đoan Hùng.",
        ),
        #("Đặc điểm sinh học", "Hoa nở rộ vào mùa xuân, thụ phấn nhờ ong."),
        #(
          "Vai trò sinh thái",
          "Trong vườn bưởi truyền thống, kiến vàng được nuôi để trừ sâu.",
        ),
        #(
          "Bảo tồn",
          "Cây trồng phổ biến; nhiều giống bưởi đặc sản đã được bảo hộ chỉ dẫn địa lý.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Cam là con lai giữa bưởi và quýt; bưởi chùm (grapefruit) lại là con lai giữa bưởi và cam.",
        ),
      ],
    ),
    BaiViet(
      ma: "ca-chep",
      tom_tat: "Loài cá nước ngọt được nuôi từ lâu đời nhất, nhân vật của tích ‘cá chép hoá rồng’.",
      muc: [
        #(
          "Nhận dạng",
          "Thân dày, vảy lớn, miệng có hai đôi râu. Có nhiều giống nuôi khác nhau về vảy và màu sắc, như cá koi.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Nguồn gốc châu Âu và châu Á; được đưa đi khắp thế giới. Sống ở sông chậm, hồ, ao.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn tạp ở đáy: ấu trùng, ốc, giun, hạt cây, mùn bã.",
        ),
        #(
          "Sinh sản",
          "Đẻ trứng dính vào cây thuỷ sinh khi nước ấm; một con cái có thể đẻ hàng trăm nghìn trứng.",
        ),
        #(
          "Vai trò sinh thái",
          "Ở nơi bản địa là cá ăn đáy quan trọng; ở nhiều nơi bị đưa tới (Úc, Mỹ), cá chép làm đục nước và phá cây thuỷ sinh.",
        ),
        #(
          "Bảo tồn",
          "Cá nuôi rất phổ biến, nhưng dạng hoang dã ở châu Âu bị IUCN xếp ở mức Sắp nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Ở Việt Nam, ngày ông Công ông Táo (23 tháng Chạp) người ta thả cá chép để ‘tiễn ông Táo về trời’.",
        ),
      ],
    ),
    BaiViet(
      ma: "ca-map-ho",
      tom_tat: "Loài cá mập lớn có sọc như hổ, ăn được gần như mọi thứ.",
      muc: [
        #(
          "Nhận dạng",
          "Dài tới 4–5 m; con non có sọc tối rõ, mờ dần khi lớn. Đầu tù, răng cong có răng cưa.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Vùng biển nhiệt đới và ôn đới ấm, gần bờ và quanh đảo.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn rùa biển, cá, chim biển, xác cá voi; cũng từng nuốt cả biển số xe và lốp xe.",
        ),
        #("Sinh sản", "Đẻ con, mỗi lứa có thể vài chục con."),
        #(
          "Vai trò sinh thái",
          "Kẻ săn mồi chóp; sự hiện diện của cá mập hổ khiến rùa và bò biển không gặm quá mức thảm cỏ biển ở một chỗ.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Đánh bắt lấy vây và gan, mắc lưới. IUCN xếp ở mức Sắp bị đe doạ.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Cá mập hổ có thể nghe được những rung động rất nhỏ trong nước nhờ đường bên chạy dọc thân.",
        ),
      ],
    ),
    BaiViet(
      ma: "ca-map-voi",
      tom_tat: "Loài cá lớn nhất còn sống, hiền lành, ăn sinh vật phù du.",
      muc: [
        #(
          "Nhận dạng",
          "Thường dài 8–12 m, cá thể lớn nhất được ghi nhận khoảng 18 m. Lưng xám xanh với chấm trắng và vạch như bàn cờ; miệng rộng ở đầu mõm.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Các đại dương nhiệt đới. Ở Việt Nam thỉnh thoảng gặp ở Nha Trang, Côn Đảo, Phú Quốc.",
        ),
        #(
          "Tập tính và thức ăn",
          "Lọc nước để ăn sinh vật phù du, trứng cá, cá nhỏ; thường đến nơi cá đẻ để ăn trứng.",
        ),
        #(
          "Sinh sản",
          "Trứng nở trong bụng mẹ; một con cái từng được ghi nhận mang hơn 300 phôi.",
        ),
        #(
          "Vai trò sinh thái",
          "Là chỉ dấu cho nguồn phù du dồi dào; di cư rất xa giữa các đại dương.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Đánh bắt, va chạm tàu, mắc lưới. IUCN xếp ở mức Nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Họa tiết chấm trên lưng mỗi con là duy nhất, nên nhà khoa học nhận diện từng cá thể qua ảnh chụp như dấu vân tay.",
        ),
      ],
    ),
    BaiViet(
      ma: "ca-sau-nuoc-man",
      tom_tat: "Loài bò sát lớn nhất còn sống, có thể bơi ra biển xa giữa các đảo.",
      muc: [
        #(
          "Nhận dạng",
          "Con đực có thể dài trên 6 m, nặng hơn một tấn; mõm dài, rộng, có hai gờ chạy từ mắt xuống mõm.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Từ Ấn Độ qua Đông Nam Á tới bắc Úc và các đảo Thái Bình Dương. Ở Việt Nam gần như đã biến mất ngoài tự nhiên.",
        ),
        #(
          "Tập tính và thức ăn",
          "Phục kích con mồi ở mép nước: cá, chim, khỉ, cả trâu bò. Có tuyến muối ở lưỡi để thải muối thừa.",
        ),
        #(
          "Sinh sản",
          "Đắp tổ bằng cây cỏ trên bờ, con cái canh tổ và giúp con non ra nước.",
        ),
        #(
          "Vai trò sinh thái",
          "Là kẻ săn mồi chóp của vùng cửa sông và rừng ngập mặn.",
        ),
        #(
          "Bảo tồn",
          "Trên toàn cầu ít lo ngại nhờ quần thể lớn ở Úc; ở Việt Nam thì gần như tuyệt chủng trong tự nhiên.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Lực cắn của cá sấu nước mặn thuộc loại mạnh nhất từng được đo ở động vật.",
        ),
      ],
    ),
    BaiViet(
      ma: "ca-sau-xiem",
      tom_tat: "Loài cá sấu nước ngọt cỡ vừa, gần tuyệt chủng ngoài tự nhiên nhưng có rất nhiều trong trại nuôi.",
      muc: [
        #(
          "Nhận dạng",
          "Dài tới khoảng 3–4 m, mõm rộng, màu xám ô liu; có một gờ xương sau mắt.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Sông, hồ, đầm lầy nước ngọt ở Đông Nam Á. Ở Việt Nam đã được thả lại ở Bàu Sấu (Cát Tiên).",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn cá, ếch, rắn, chim nước và thú nhỏ. Thường nằm im trên mặt nước chỉ để lộ mắt và mũi.",
        ),
        #("Sinh sản", "Con cái đắp ụ từ lá mục để ấp trứng và canh giữ tổ."),
        #(
          "Vai trò sinh thái",
          "Là kẻ săn mồi đầu bảng của vùng đầm lầy; hố nước do cá sấu đào giữ nước cho nhiều loài khác qua mùa khô.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Bắt để nuôi lấy da, lai tạp với cá sấu nước mặn trong trại, mất đất ngập nước. Chương trình thả lại tại Bàu Sấu từ năm 2000 đã tạo ra một quần thể nhỏ đang sinh sản.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Nhiều cá sấu ‘Xiêm’ trong trại thật ra là con lai; các nhà khoa học phải xét nghiệm ADN để chọn con thuần chủng trước khi thả.",
        ),
      ],
    ),
    BaiViet(
      ma: "ca-thoi-loi",
      tom_tat: "Loài cá biết ‘đi bộ’ trên bãi bùn, thở bằng cả da và khoang miệng.",
      muc: [
        #(
          "Nhận dạng",
          "Mắt lồi trên đỉnh đầu, vây ngực khoẻ như cánh tay; thân nâu xám có chấm.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Bãi bùn rừng ngập mặn từ Ấn Độ tới Úc; ở Việt Nam có nhiều ở Cần Giờ, Cà Mau.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn cua nhỏ, côn trùng, giun; con đực nhảy cao và dựng vây lưng để giữ lãnh thổ.",
        ),
        #(
          "Sinh sản",
          "Đẻ trong hang bùn; con đực ngậm không khí xuống hang để cấp oxy cho trứng.",
        ),
        #(
          "Vai trò sinh thái",
          "Là mắt xích giữa động vật nhỏ trên bãi bùn và chim, rắn, cá lớn.",
        ),
        #(
          "Bảo tồn",
          "Ít lo ngại, nhưng phụ thuộc vào rừng ngập mặn còn nguyên vẹn.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Cá thòi lòi phải giữ da ẩm và hay lăn mình trong vũng bùn để không bị khô.",
        ),
      ],
    ),
    BaiViet(
      ma: "cam-lai",
      tom_tat: "Cây gỗ hồng mộc quý, bị khai thác trái phép mạnh vì gỗ đỏ thẫm có vân đen.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ lớn, lá kép lông chim, hoa nhỏ màu trắng; gỗ lõi đỏ tím có vân đen.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng rụng lá và nửa rụng lá ở Tây Nguyên, Đông Nam Bộ, Lào, Campuchia, Thái Lan, Myanmar.",
        ),
        #(
          "Đặc điểm sinh học",
          "Cây họ Đậu, sinh trưởng chậm; lõi gỗ hình thành sau nhiều thập niên.",
        ),
        #("Vai trò sinh thái", "Cố định đạm cho đất rừng nghèo dinh dưỡng."),
        #(
          "Mối đe doạ và bảo tồn",
          "Buôn lậu ‘gỗ trắc, gỗ cẩm lai’ sang thị trường đồ gỗ cổ điển; IUCN xếp ở mức Nguy cấp. Toàn bộ chi Dalbergia từng được đưa vào Phụ lục II của CITES.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Tên ‘hồng mộc’ trong đồ gỗ Trung Hoa chủ yếu là các loài thuộc chi Dalbergia như cẩm lai và trắc.",
        ),
      ],
    ),
    BaiViet(
      ma: "cha-va-chan-nau",
      tom_tat: "‘Nữ hoàng linh trưởng’ với bộ lông năm màu: biểu tượng của bán đảo Sơn Trà, Đà Nẵng.",
      muc: [
        #(
          "Nhận dạng",
          "Mặt vàng cam, quanh mắt có viền, râu trắng; thân xám, tay trắng, đùi đen, cẳng chân nâu đỏ như mang ‘tất’. Đuôi dài màu trắng.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Miền Trung Việt Nam và Lào, trong rừng thường xanh và nửa rụng lá. Sơn Trà (Đà Nẵng) có một quần thể lớn, dễ quan sát.",
        ),
        #(
          "Tập tính và thức ăn",
          "Sống theo đàn nhiều đực, nhiều cái; ăn chủ yếu là lá, ngoài ra có quả và hạt. Dạ dày nhiều ngăn giúp tiêu hoá lá cây giống như ở bò.",
        ),
        #("Sinh sản", "Mỗi lứa một con; con non có mặt đen, đổi màu dần."),
        #(
          "Vai trò sinh thái",
          "Là loài ăn lá chủ yếu ở tán rừng, phát tán hạt và là con mồi của báo, đại bàng.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Săn bắt, buôn bán làm thú cảnh, mất rừng do xây dựng và du lịch. Trung tâm cứu hộ linh trưởng Cúc Phương nuôi và thả lại nhiều cá thể. IUCN xếp ở mức Cực kỳ nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Chà vá chân nâu từng là linh vật của Hội nghị APEC 2017 tổ chức tại Đà Nẵng.",
        ),
      ],
    ),
    BaiViet(
      ma: "chau-chau",
      tom_tat: "Loài châu chấu di cư có thể biến thành những đàn tỷ con khi điều kiện thuận lợi.",
      muc: [
        #(
          "Nhận dạng",
          "Thân dài 4–6 cm, màu xanh hoặc nâu tuỳ pha; cánh dài vượt quá bụng.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rộng nhất trong các loài châu chấu: châu Phi, châu Âu, châu Á, Úc; đồng cỏ, ruộng lúa, bãi sông.",
        ),
        #("Tập tính và thức ăn", "Ăn lá cây họ lúa: cỏ, lúa, ngô, mía."),
        #(
          "Sinh sản",
          "Đẻ trứng thành ổ trong đất; châu chấu non (nhảy) lột xác nhiều lần trước khi mọc cánh.",
        ),
        #(
          "Vai trò sinh thái",
          "Là thức ăn của chim, ếch, thằn lằn; khi bùng phát lại trở thành dịch hại lớn.",
        ),
        #("Bảo tồn", "Phổ biến; được theo dõi để dự báo dịch."),
        #(
          "Có thể bạn chưa biết",
          "Khi mật độ cao, châu chấu đổi màu, đổi hình dạng và chuyển từ sống đơn độc sang ‘pha đàn’, cùng bay đi hàng trăm km.",
        ),
      ],
    ),
    BaiViet(
      ma: "chim-hong-hoang",
      tom_tat: "Loài chim lớn có mũ sừng vàng trên mỏ, ‘người làm vườn’ của rừng nhiệt đới.",
      muc: [
        #(
          "Nhận dạng",
          "Thân đen, cổ và bụng trắng, cánh có dải trắng; mỏ to màu vàng với mũ sừng lớn phía trên. Tiếng đập cánh bay nghe vù vù rất xa.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Ấn Độ, Nepal, Nam Trung Quốc, Đông Nam Á đến Sumatra. Ở Việt Nam còn ở các rừng lớn, già.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn quả, đặc biệt quả sung, si; ngoài ra bắt cả thằn lằn, chim nhỏ.",
        ),
        #(
          "Sinh sản",
          "Chim mái chui vào hốc cây và bịt kín cửa bằng bùn, phân, chỉ chừa khe nhỏ; chim trống mớm thức ăn qua khe suốt nhiều tuần.",
        ),
        #(
          "Vai trò sinh thái",
          "Phát tán hạt của những cây có quả to đi rất xa, giúp tái tạo rừng.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Mất cây cổ thụ làm tổ, săn bắt lấy mỏ và lông. IUCN xếp ở mức Sắp nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Vì cần cây to có hốc để làm tổ, hồng hoàng là dấu hiệu cho thấy rừng còn nguyên sinh.",
        ),
      ],
    ),
    BaiViet(
      ma: "chim-hut-mat",
      tom_tat: "Loài chim nhỏ màu đỏ rực, ‘chim ruồi của châu Á’, hút mật và thụ phấn cho hoa.",
      muc: [
        #(
          "Nhận dạng",
          "Chim trống ngực và lưng đỏ tươi, đầu tím ánh kim, đuôi lục; chim mái xám ô liu. Mỏ dài, cong.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Từ Ấn Độ qua Đông Nam Á, có cả ở vườn, rừng thứ sinh, ven rừng.",
        ),
        #(
          "Tập tính và thức ăn",
          "Hút mật hoa, ăn thêm côn trùng nhỏ và nhện. Khác chim ruồi, hút mật thường đậu để hút, ít khi bay đứng.",
        ),
        #("Sinh sản", "Làm tổ hình túi treo đầu cành, kết bằng tơ nhện và rêu."),
        #(
          "Vai trò sinh thái",
          "Thụ phấn cho chuối rừng, tầm gửi, và nhiều cây có hoa ống màu đỏ cam.",
        ),
        #(
          "Bảo tồn",
          "Ít lo ngại; ở Singapore loài này thường được coi là chim biểu tượng của đất nước.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Hút mật và chim ruồi giống nhau về hình dáng và lối ăn nhưng không có họ hàng gần: đây là ví dụ đẹp về tiến hoá hội tụ.",
        ),
      ],
    ),
    BaiViet(
      ma: "cho-soi-lua",
      tom_tat: "Loài chó hoang săn mồi theo bầy, có bộ lông đỏ lửa và tiếng gọi như huýt sáo.",
      muc: [
        #(
          "Nhận dạng",
          "Cỡ một con chó vừa, lông màu nâu đỏ, đuôi xù đen ở chóp. Khác chó nhà ở chỗ hàm có ít răng hàm hơn.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Từ Trung Á, Ấn Độ, Trung Quốc tới Đông Nam Á; từng rộng khắp, nay chỉ còn từng mảng. Ở Việt Nam đã rất hiếm.",
        ),
        #(
          "Tập tính và thức ăn",
          "Sống và săn theo bầy 5–12 con, có khi đông hơn. Bầy rượt đuổi con mồi lớn hơn mình nhiều lần như nai, hoẵng, lợn rừng cho đến khi con mồi kiệt sức.",
        ),
        #(
          "Sinh sản",
          "Chỉ cặp đầu đàn sinh sản; các thành viên khác cùng nuôi con, mang thức ăn về cho bầy con non.",
        ),
        #(
          "Vai trò sinh thái",
          "Là kẻ săn mồi lớn bên cạnh hổ, báo; ở nhiều nơi chó sói lửa là loài săn mồi lớn cuối cùng còn lại.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Mất con mồi, bị đầu độc vì xung đột với chăn nuôi, lây bệnh dại, sài sốt chó từ chó nhà. IUCN xếp ở mức Nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Tiếng anh gọi chó sói lửa là ‘whistling dog’ vì các thành viên trong bầy gọi nhau bằng tiếng huýt nghe như tiếng chim.",
        ),
      ],
    ),
    BaiViet(
      ma: "chuoi-rung",
      tom_tat: "Tổ tiên hoang dã của phần lớn giống chuối ăn ngày nay, quả có nhiều hạt cứng.",
      muc: [
        #(
          "Nhận dạng",
          "Cây thảo lớn cao 3–6 m, thân giả do bẹ lá ôm nhau; buồng hoa rủ, lá bắc đỏ tím; quả nhỏ chứa hạt đen cứng.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Đông Nam Á, ven suối, rừng thứ sinh, nương rẫy cũ.",
        ),
        #(
          "Đặc điểm sinh học",
          "Hoa tiết mật ban đêm và ban ngày, nên được cả dơi và chim hút mật thụ phấn.",
        ),
        #(
          "Vai trò sinh thái",
          "Mọc nhanh sau khi rừng bị phá, là thức ăn của voi, khỉ, dơi.",
        ),
        #(
          "Bảo tồn",
          "Phổ biến; có giá trị lớn cho chọn giống chuối kháng bệnh.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Chuối ăn không hạt ngày nay là con lai tam bội, phải nhân giống bằng chồi, nên rất dễ cùng lúc mắc một loại bệnh.",
        ),
      ],
    ),
    BaiViet(
      ma: "chuot-dong",
      tom_tat: "Loài chuột gây hại lúa nhiều nhất Đông Nam Á, con mồi chính của rắn, cú, mèo rừng.",
      muc: [
        #(
          "Nhận dạng",
          "Lông lưng nâu vàng, bụng bạc xám; đuôi dài xấp xỉ thân.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Đồng lúa ở Đông Nam Á, từ Việt Nam, Thái Lan đến Indonesia, Philippines.",
        ),
        #(
          "Tập tính và thức ăn",
          "Đào hang ở bờ ruộng, ăn lúa từ lúc mạ tới lúc chín, ngoài ra ăn cỏ, ốc, côn trùng.",
        ),
        #(
          "Sinh sản",
          "Sinh sản bùng nổ vào giai đoạn lúa làm đòng – trổ bông: mỗi lứa 6–12 con, con cái có thể đẻ lại sau vài tuần.",
        ),
        #(
          "Vai trò sinh thái",
          "Là con mồi chủ lực của rắn, cú, diều, mèo rừng; khi các loài săn mồi bị bắt hết, chuột bùng phát thành dịch.",
        ),
        #(
          "Bảo tồn",
          "Phổ biến; được coi là dịch hại. Biện pháp hợp lý là quản lý theo cộng đồng, gieo cấy đồng loạt và bảo vệ thiên địch thay vì dùng thuốc độc tràn lan.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Chuột đồng là nhân vật chính trong mô phỏng mồi – kẻ săn, mảnh nguồn – mảnh hút của dự án Sinh Quyển này.",
        ),
      ],
    ),
    BaiViet(
      ma: "co-bien",
      tom_tat: "Loài cỏ biển lá dài, thức ăn chính của bò biển và rùa xanh.",
      muc: [
        #(
          "Nhận dạng",
          "Lá dải dài tới hơn 1 m, mép cuộn; thân rễ dày có nhiều sợi đen.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Vùng biển nông ấm Ấn Độ – Thái Bình Dương; ở Việt Nam có thảm lớn ở Phú Quốc, Côn Đảo.",
        ),
        #(
          "Đặc điểm sinh học",
          "Là thực vật có hoa sống dưới nước biển: hoa đực tách ra nổi lên mặt nước trôi tới hoa cái khi triều thấp.",
        ),
        #(
          "Vai trò sinh thái",
          "Thảm cỏ biển là bãi ươm cho cá, tôm; giữ trầm tích và lưu giữ lượng lớn carbon.",
        ),
        #(
          "Bảo tồn",
          "Thảm cỏ biển suy giảm do nạo vét, ô nhiễm, nuôi trồng thuỷ sản.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Cỏ biển không phải rong biển: rong là tảo, còn cỏ biển có rễ, hoa, quả như cây trên cạn.",
        ),
      ],
    ),
    BaiViet(
      ma: "co-lau",
      tom_tat: "Loài cỏ cao mọc dọc bãi sông, bông trắng bạc trổ vào cuối thu.",
      muc: [
        #(
          "Nhận dạng",
          "Cao 2–4 m, lá dài hẹp, bông trắng mềm như lông. Là họ hàng hoang dại của cây mía.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Nam Á, Đông Nam Á, châu Phi; bãi sông, ven đường, đất bỏ hoang.",
        ),
        #(
          "Đặc điểm sinh học",
          "Lan nhanh bằng thân ngầm; hạt nhẹ bay theo gió.",
        ),
        #(
          "Vai trò sinh thái",
          "Giữ đất bãi bồi; là nơi ở của nhiều loài chim, chuột; là thức ăn của voi, tê giác ở các đồng cỏ Ấn Độ.",
        ),
        #("Bảo tồn", "Phổ biến; có nơi là cỏ dại khó diệt."),
        #(
          "Có thể bạn chưa biết",
          "Các nhà chọn giống dùng gen cỏ lau để lai tạo mía khoẻ hơn, chịu hạn và sâu bệnh tốt hơn.",
        ),
      ],
    ),
    BaiViet(
      ma: "co-nang",
      tom_tat: "Loài năng nhỏ ở đất ngập nước, củ năng là thức ăn ưa thích của sếu đầu đỏ.",
      muc: [
        #(
          "Nhận dạng",
          "Cây cỏ thấp, thân tròn như cọng kim, không có lá rõ ràng, đầu thân mang bông nhỏ.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Đầm lầy nước ngọt, đồng lụt; ở Việt Nam nhiều ở Đồng Tháp Mười.",
        ),
        #(
          "Đặc điểm sinh học",
          "Sinh sản bằng hạt và củ nhỏ dưới đất, mọc lại sau mùa lũ.",
        ),
        #(
          "Vai trò sinh thái",
          "Đồng cỏ năng là nơi kiếm ăn của sếu đầu đỏ ở Tràm Chim; mất đồng năng là mất sếu.",
        ),
        #("Bảo tồn", "Chưa được đánh giá; đồng năng bị chuyển thành ruộng lúa."),
        #(
          "Có thể bạn chưa biết",
          "Năng kim khác ‘củ năng’ ăn được (Eleocharis dulcis) nhưng cùng chi.",
        ),
      ],
    ),
    BaiViet(
      ma: "co-thia",
      tom_tat: "Loài cò mỏ thìa, một trong những loài chim nước hiếm nhất Đông Á, trú đông ở Xuân Thuỷ.",
      muc: [
        #(
          "Nhận dạng",
          "Lông trắng, mỏ dài dẹt màu đen loe ra như cái thìa, mặt đen.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Sinh sản trên các đảo đá ở bờ biển Triều Tiên, Hàn Quốc và đông bắc Trung Quốc; trú đông ở Đài Loan, Hồng Kông, Nhật Bản, Việt Nam (Xuân Thuỷ, Tiền Hải).",
        ),
        #(
          "Tập tính và thức ăn",
          "Quét mỏ qua lại trong nước nông để bắt cá nhỏ, tôm.",
        ),
        #("Sinh sản", "Làm tổ trên đảo đá, đẻ 2–3 trứng."),
        #(
          "Vai trò sinh thái",
          "Chỉ thị cho các bãi bồi ven biển, nơi cũng nuôi dưỡng nhiều loài chim di cư khác.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Từng chỉ còn khoảng 300 con năm 1988; nhờ bảo vệ bãi bồi và đếm hằng năm, nay đã có vài nghìn con. Mối đe doạ là lấn biển, nuôi trồng thuỷ sản và ô nhiễm.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Vườn quốc gia Xuân Thuỷ (Nam Định) là khu Ramsar đầu tiên của Việt Nam và Đông Nam Á, công nhận năm 1989.",
        ),
      ],
    ),
    BaiViet(
      ma: "co-trang",
      tom_tat: "Loài cò nhỏ màu trắng quen thuộc trên đồng ruộng Việt Nam, nổi bật với ‘đôi dép vàng’.",
      muc: [
        #(
          "Nhận dạng",
          "Lông trắng toàn thân, mỏ đen, chân đen với bàn chân vàng. Mùa sinh sản có lông mảnh dài trên đầu và lưng.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Châu Âu, châu Phi, châu Á, Úc; ở Việt Nam có khắp các đồng ruộng, ao hồ, bãi bồi.",
        ),
        #(
          "Tập tính và thức ăn",
          "Đi chậm trong nước nông, khuấy bằng chân rồi mổ nhanh cá nhỏ, tôm, ếch, côn trùng.",
        ),
        #(
          "Sinh sản",
          "Làm tổ tập đoàn trên cây (sân chim) cùng các loài cò khác.",
        ),
        #(
          "Vai trò sinh thái",
          "Kiểm soát cá nhỏ, côn trùng; phân cò ở sân chim làm giàu dinh dưỡng cho đất và nước xung quanh.",
        ),
        #(
          "Bảo tồn",
          "Phổ biến, ít lo ngại; các sân chim lớn như Bạc Liêu, Đầm Dơi được bảo vệ.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Đầu thế kỷ 20, lông mảnh của cò trắng được săn ráo riết để trang trí mũ ở châu Âu; phong trào phản đối đó đã góp phần thành lập các hội bảo vệ chim đầu tiên.",
        ),
      ],
    ),
    BaiViet(
      ma: "co-tranh",
      tom_tat: "Loài cỏ có thân ngầm sắc nhọn, xưa lợp nhà, nay là cỏ dại khó trị nhất thế giới.",
      muc: [
        #("Nhận dạng", "Cao 0,5–1 m, lá cứng mép sắc, bông trắng như bông tơ."),
        #(
          "Phân bố và sinh cảnh",
          "Châu Á, châu Phi, châu Úc; đồi trọc, đất bỏ hoang sau đốt rẫy.",
        ),
        #(
          "Đặc điểm sinh học",
          "Thân ngầm chằng chịt mọc lại nhanh sau cháy: đốt càng nhiều cỏ tranh càng lan.",
        ),
        #(
          "Vai trò sinh thái",
          "Che phủ đất trọc, nhưng cũng cản rừng tái sinh và giữ lửa cháy lan.",
        ),
        #("Bảo tồn", "Phổ biến; là loài xâm hại ở miền nam nước Mỹ."),
        #(
          "Có thể bạn chưa biết",
          "Rễ cỏ tranh (bạch mao căn) được dùng trong y học cổ truyền để nấu nước mát.",
        ),
      ],
    ),
    BaiViet(
      ma: "cong",
      tom_tat: "Công lục, loài chim hoang dã lộng lẫy, nay đã rất hiếm ở Việt Nam.",
      muc: [
        #(
          "Nhận dạng",
          "Chim trống có bộ lông xanh lục ánh kim, mào dựng đứng như bông lúa, đuôi dài với các ‘mắt’ xanh ánh kim. Khác với công Ấn Độ ở mào và màu cổ.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Từ Myanmar, Thái Lan, Đông Dương đến Java. Ở Việt Nam còn ở Yok Đôn, Cát Tiên và vài khu rừng khộp ở Tây Nguyên.",
        ),
        #(
          "Tập tính và thức ăn",
          "Kiếm ăn dưới đất: hạt, quả, côn trùng, cả rắn nhỏ. Đêm ngủ trên cây cao.",
        ),
        #(
          "Sinh sản",
          "Chim trống xoè đuôi múa để thu hút chim mái; chim mái đẻ vài trứng dưới đất.",
        ),
        #("Vai trò sinh thái", "Phát tán hạt và ăn côn trùng, rắn nhỏ."),
        #(
          "Mối đe doạ và bảo tồn",
          "Săn lấy lông và thịt, bẫy, mất rừng khộp. IUCN xếp ở mức Nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Bộ lông ‘đuôi’ mà công trống xoè thật ra là lông bao đuôi trên, mọc từ lưng; đuôi thật ngắn hơn nhiều.",
        ),
      ],
    ),
    BaiViet(
      ma: "cooksonia",
      tom_tat: "Một trong những cây có mạch đầu tiên trên cạn, chỉ cao vài centimet.",
      muc: [
        #(
          "Thời đại",
          "Kỷ Silur muộn đến đầu kỷ Devon, khoảng 430–400 triệu năm trước.",
        ),
        #(
          "Hình dáng",
          "Thân nhỏ phân nhánh đôi, không có lá, không có rễ thật; đầu mỗi nhánh mang túi bào tử.",
        ),
        #("Lối sống", "Mọc ở vùng đất ẩm ven nước, sinh sản bằng bào tử."),
        #(
          "Hoá thạch",
          "Tìm thấy ở Wales, Anh, Ireland, Séc, Mỹ và nhiều nơi khác.",
        ),
        #(
          "Ý nghĩa",
          "Đánh dấu bước thực vật chinh phục đất liền: có mô dẫn nước giúp cây vươn lên khỏi mặt đất.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Chi này được đặt tên năm 1937 để vinh danh nhà thực vật học Úc Isabel Cookson, người đã thu thập nhiều mẫu hoá thạch thực vật cổ.",
        ),
      ],
    ),
    BaiViet(
      ma: "cu-li-nho",
      tom_tat: "Loài linh trưởng nhỏ có đôi mắt to, hoạt động ban đêm và là một trong số ít loài linh trưởng có nọc độc.",
      muc: [
        #(
          "Nhận dạng",
          "Cỡ một nắm tay, lông màu nâu đỏ, sọc tối dọc lưng, mắt to tròn phản sáng ban đêm. Di chuyển chậm rãi, bám chắc vào cành.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Đông Dương: Việt Nam, Lào, Campuchia và một phần Nam Trung Quốc. Sống ở rừng thường xanh, rừng tre nứa và rừng thứ sinh.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn nhựa cây (gôm), mật hoa, côn trùng. Ban ngày cuộn tròn ngủ trên cây, đêm mới đi ăn.",
        ),
        #(
          "Sinh sản",
          "Thường sinh đôi; con non có thể được mẹ ‘gửi’ trên cành khi đi kiếm ăn.",
        ),
        #(
          "Vai trò sinh thái",
          "Có thể góp phần thụ phấn cho cây khi liếm mật hoa và kiểm soát côn trùng.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Bị bắt làm thú cảnh, làm thuốc và buôn bán; mất rừng. Trung tâm cứu hộ linh trưởng Cúc Phương đã nuôi và thả lại nhiều cá thể. Một số nhà khoa học đề xuất chuyển loài sang chi mới Xanthonycticebus.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Cu li có tuyến ở khuỷu tay tiết chất độc; khi trộn với nước bọt, vết cắn của nó có thể gây sưng đau nặng.",
        ),
      ],
    ),
    BaiViet(
      ma: "cua-la-duoc",
      tom_tat: "Loài cua rừng ngập mặn leo cây, ăn lá rụng, ‘máy nghiền’ của rừng đước.",
      muc: [
        #(
          "Nhận dạng",
          "Mai vuông, càng tím xanh, chân dài; hay bám trên thân đước.",
        ),
        #("Phân bố và sinh cảnh", "Rừng ngập mặn Đông Nam Á, Ấn Độ tới bắc Úc."),
        #(
          "Tập tính và thức ăn",
          "Ăn lá đước rụng hoặc còn trên cây; kéo lá về hang để ăn dần.",
        ),
        #(
          "Sinh sản",
          "Ấu trùng sống trôi nổi trong nước biển rồi mới định cư lại trong rừng.",
        ),
        #(
          "Vai trò sinh thái",
          "Chuyển lá rụng thành mùn, đưa dinh dưỡng xuống đất và nuôi chuỗi thức ăn rừng ngập mặn; hang cua giúp đất thoáng khí.",
        ),
        #(
          "Bảo tồn",
          "Chưa được đánh giá; phụ thuộc vào diện tích rừng ngập mặn.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Ở nhiều rừng ngập mặn, cua ăn hoặc chôn tới một nửa lượng lá rụng.",
        ),
      ],
    ),
    BaiViet(
      ma: "dau-rai",
      tom_tat: "Cây họ Dầu cao lớn, nhựa dầu dùng để trét thuyền, xưa thắp đuốc.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ thẳng cao tới 40 m, gốc có bạnh vè; quả có hai cánh dài màu đỏ hồng khi non.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Ven sông, đồng bằng và rừng thấp ở Nam Bộ, Tây Nguyên, Campuchia, Lào, Thái Lan; trồng ven đường ở TP. Hồ Chí Minh.",
        ),
        #(
          "Đặc điểm sinh học",
          "Khoét thân thì thu được nhựa dầu; quả có cánh xoay tròn như chong chóng khi rơi.",
        ),
        #("Vai trò sinh thái", "Là cây vượt tán của rừng đồng bằng nhiệt đới."),
        #(
          "Mối đe doạ và bảo tồn",
          "Rừng đồng bằng gần như đã mất hết; IUCN xếp ở mức Sắp nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Nhiều hàng dầu rái cổ thụ trên đường phố Sài Gòn được trồng từ thời Pháp.",
        ),
      ],
    ),
    BaiViet(
      ma: "dau-tra-beng",
      tom_tat: "Cây họ Dầu đặc trưng của rừng khộp Tây Nguyên, rụng lá vào mùa khô.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ cao 15–25 m, vỏ dày nứt dọc, lá to hình trứng có lông; quả có hai cánh dài.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng khộp (rừng thưa rụng lá) ở Tây Nguyên, Đông Nam Bộ, Lào, Campuchia, Thái Lan, Myanmar.",
        ),
        #(
          "Đặc điểm sinh học",
          "Chịu được lửa rừng và mùa khô kéo dài nhờ vỏ dày; trổ lá non đỏ khi mùa mưa đến.",
        ),
        #(
          "Vai trò sinh thái",
          "Là cây ưu thế của rừng khộp, nơi sống của bò tót, công, bò rừng, voi.",
        ),
        #("Bảo tồn", "Còn phổ biến nhưng rừng khộp đang bị chuyển đổi nhanh."),
        #(
          "Có thể bạn chưa biết",
          "Tên ‘tra beng’ có lẽ từ tiếng Khmer; cây cho nhựa dầu dùng để trét thuyền.",
        ),
      ],
    ),
    BaiViet(
      ma: "dieu-hau",
      tom_tat: "Loài chim săn mồi rất phổ biến, đuôi chẻ nhẹ, hay lượn vòng trên thành phố và bến cảng.",
      muc: [
        #(
          "Nhận dạng",
          "Lông nâu sẫm, đuôi hơi chẻ đôi (nhìn rõ khi bay). Sải cánh khoảng 1,5 m.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Châu Âu, châu Phi, châu Á, Úc; sống ở nhiều sinh cảnh từ đồng ruộng, ven sông tới thành phố.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn tạp: cá, động vật nhỏ, xác chết, rác thải; hay đi theo đám cháy để bắt côn trùng chạy trốn.",
        ),
        #("Sinh sản", "Làm tổ trên cây cao, đẻ 2–3 trứng."),
        #(
          "Vai trò sinh thái",
          "Là ‘đội dọn vệ sinh’ ăn xác và rác thải, cùng với kiểm soát chuột.",
        ),
        #(
          "Bảo tồn",
          "Ít lo ngại trên toàn cầu; ở Việt Nam đã thưa hơn trước do mất sinh cảnh và săn bắt.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Ở Úc, người ta quan sát thấy diều hâu và một số chim săn mồi nhặt cành đang cháy thả xuống chỗ khác để ‘lùa’ con mồi.",
        ),
      ],
    ),
    BaiViet(
      ma: "dimetrodon",
      tom_tat: "Động vật có ‘cánh buồm’ trên lưng, không phải khủng long mà là họ hàng xa của thú.",
      muc: [
        #(
          "Thời đại",
          "Kỷ Permi sớm, khoảng 295–272 triệu năm trước: sớm hơn khủng long hàng chục triệu năm.",
        ),
        #(
          "Hình dáng",
          "Dài 2–4 m; trên lưng có cánh buồm do các gai đốt sống kéo dài nối với nhau bằng da; hàm có răng to nhỏ khác nhau.",
        ),
        #(
          "Lối sống",
          "Kẻ săn mồi đầu bảng trên cạn, ăn cá, lưỡng cư và bò sát.",
        ),
        #("Hoá thạch", "Chủ yếu ở Texas, Oklahoma (Mỹ) và Đức."),
        #(
          "Ý nghĩa",
          "Thuộc nhóm synapsid, cùng dòng với tổ tiên của động vật có vú.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Người ta từng cho rằng cánh buồm dùng để điều hoà nhiệt; ngày nay nhiều nhà khoa học nghiêng về vai trò thu hút bạn tình.",
        ),
      ],
    ),
    BaiViet(
      ma: "doi-cho-canh-ngan",
      tom_tat: "Loài dơi ăn quả nhỏ hay sống trong vườn, biết ‘may lều’ từ lá cây để ngủ.",
      muc: [
        #(
          "Nhận dạng",
          "Mõm ngắn như mõm chó, mắt to, viền tai trắng; lông nâu.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Nam Á, Đông Nam Á, khắp nông thôn, vườn cây, ven làng.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn quả chín, mật hoa; thường mang quả đi chỗ khác mới ăn.",
        ),
        #("Sinh sản", "Mỗi lứa một con, một năm có thể hai lứa."),
        #(
          "Vai trò sinh thái",
          "Phát tán hạt và thụ phấn cho nhiều loài cây ăn quả, kể cả sung, chuối.",
        ),
        #("Bảo tồn", "Phổ biến; đôi khi bị coi là hại vườn quả."),
        #(
          "Có thể bạn chưa biết",
          "Dơi chó cắn gân lá cọ, lá chuối cho cụp xuống thành ‘lều’ để ngủ ban ngày.",
        ),
      ],
    ),
    BaiViet(
      ma: "doi-mat-hang",
      tom_tat: "Loài dơi hút mật sống trong hang, thụ phấn chính cho sầu riêng.",
      muc: [
        #(
          "Nhận dạng",
          "Dơi quả cỡ nhỏ, lông nâu, mõm dài, lưỡi dài có gai nhỏ ở đầu để liếm mật.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Ấn Độ đến Đông Nam Á; ngủ thành đàn lớn trong hang đá vôi.",
        ),
        #(
          "Tập tính và thức ăn",
          "Đêm bay đi rất xa để hút mật và ăn phấn hoa của sầu riêng, chuối, đước, gạo.",
        ),
        #(
          "Sinh sản",
          "Mỗi lứa một con; con non bám vào ngực mẹ trong những tuần đầu.",
        ),
        #(
          "Vai trò sinh thái",
          "Là thụ phấn viên quan trọng nhất của sầu riêng và nhiều cây ngập mặn; mất dơi đồng nghĩa với giảm mùa quả.",
        ),
        #(
          "Bảo tồn",
          "Ít lo ngại, nhưng bị đe doạ khi hang bị khai thác đá, bị làm phiền và săn ăn thịt.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Hoa sầu riêng nở về đêm và có mùi chua để thu hút dơi, không phải ong.",
        ),
      ],
    ),
    BaiViet(
      ma: "doi-moi",
      tom_tat: "Loài rùa biển có mai đẹp nhất, chuyên ăn bọt biển trên rạn san hô.",
      muc: [
        #(
          "Nhận dạng",
          "Mỏ nhọn như mỏ chim; các tấm mai xếp chồng lên nhau như ngói, có hoa văn hổ phách vàng nâu.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rạn san hô nhiệt đới ở cả ba đại dương. Ở Việt Nam có ở Côn Đảo, Phú Quốc, Cù Lao Chàm, Hoàng Sa, Trường Sa.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn chủ yếu bọt biển, kể cả những loài có chất độc, ngoài ra sứa, tảo.",
        ),
        #(
          "Sinh sản",
          "Con cái trở về bãi biển nơi mình sinh ra để đẻ, mỗi tổ hơn một trăm trứng.",
        ),
        #(
          "Vai trò sinh thái",
          "Khi ăn bọt biển, đồi mồi giúp san hô không bị bọt biển lấn át.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Bị săn lấy mai làm đồ mỹ nghệ, lấy trứng, mắc lưới. Mọi loài rùa biển ở Việt Nam đều bị cấm khai thác và buôn bán.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Nhiệt độ cát khi ấp quyết định giới tính rùa con: cát ấm cho nhiều con cái hơn, nên biến đổi khí hậu làm lệch tỷ lệ đực cái.",
        ),
      ],
    ),
    BaiViet(
      ma: "dong-trung-ha-thao",
      tom_tat: "Loài nấm ký sinh nhộng côn trùng, cho quả thể màu cam; dạng trồng phổ biến của ‘đông trùng hạ thảo’.",
      muc: [
        #(
          "Nhận dạng",
          "Quả thể hình chày, màu cam, mọc lên từ nhộng bướm trong đất hoặc từ môi trường nuôi cấy.",
        ),
        #("Phân bố và sinh cảnh", "Rừng ôn đới và cận nhiệt đới bắc bán cầu."),
        #(
          "Đặc điểm sinh học",
          "Bào tử bám vào sâu non hoặc nhộng, sợi nấm phát triển bên trong rồi mọc thành quả thể lên khỏi xác côn trùng.",
        ),
        #(
          "Vai trò sinh thái",
          "Kiểm soát quần thể côn trùng như một ký sinh tự nhiên.",
        ),
        #(
          "Bảo tồn",
          "Phổ biến; dễ trồng nên giá thấp hơn nhiều loài Ophiocordyceps sinensis ở Tây Tạng.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Loại ‘đông trùng hạ thảo’ quý ở cao nguyên Tây Tạng là một loài khác, đang bị khai thác quá mức.",
        ),
      ],
    ),
    BaiViet(
      ma: "dunkleosteus",
      tom_tat: "Cá giáp khổng lồ kỷ Devon, hàm có lưỡi xương sắc như kéo.",
      muc: [
        #("Thời đại", "Kỷ Devon muộn, khoảng 380–360 triệu năm trước."),
        #(
          "Hình dáng",
          "Đầu và ngực bọc giáp xương dày; không có răng thật mà có những tấm xương sắc tự mài nhọn. Các ước tính mới cho chiều dài khoảng 3–4 m.",
        ),
        #(
          "Lối sống",
          "Là kẻ săn mồi đầu bảng của biển Devon, ăn cá và cả cá giáp khác.",
        ),
        #("Hoá thạch", "Nổi tiếng ở đá phiến Cleveland (Ohio, Mỹ) và Morocco."),
        #(
          "Ý nghĩa",
          "Thuộc nhóm cá da phiến (Placodermi), một trong những nhóm động vật có hàm đầu tiên.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Các tính toán cho thấy hàm của nó mở và đóng cực nhanh, đủ tạo lực hút kéo con mồi vào miệng.",
        ),
      ],
    ),
    BaiViet(
      ma: "duoc",
      tom_tat: "Cây rừng ngập mặn với rễ chống chằng chịt và quả mọc mầm ngay trên cây.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ cao tới 20–30 m; rễ chống cong như càng nhện mọc từ thân xuống bùn; lá dày bóng.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng ngập mặn từ Ấn Độ tới bắc Úc; ở Việt Nam là cây chủ lực ở Cần Giờ, Cà Mau.",
        ),
        #(
          "Đặc điểm sinh học",
          "Quả nảy mầm khi còn trên cây (thai sinh): trụ mầm dài như chiếc đũa rơi cắm xuống bùn hoặc trôi theo nước tới nơi khác.",
        ),
        #(
          "Vai trò sinh thái",
          "Rễ chống chắn sóng, giữ phù sa, là nơi ươm của cá, tôm, cua. Rừng đước lưu giữ lượng carbon rất lớn.",
        ),
        #(
          "Bảo tồn",
          "Ít lo ngại, nhưng rừng ngập mặn đã mất nhiều do nuôi tôm. Rừng Cần Giờ được trồng lại sau chiến tranh, nay là Khu dự trữ sinh quyển thế giới.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Gỗ đước được dùng làm than: than đước Cà Mau nổi tiếng cháy lâu, ít khói.",
        ),
      ],
    ),
    BaiViet(
      ma: "duong-xi",
      tom_tat: "Loài dương xỉ có mặt ở gần như mọi châu lục, chiếm đồi trọc sau cháy rừng.",
      muc: [
        #(
          "Nhận dạng",
          "Lá lớn chia nhiều thuỳ, mọc lên từ thân ngầm; lá non cuộn tròn như đầu vĩ cầm.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Gần như toàn cầu, trừ vùng cực và sa mạc; đồi trống, ven rừng.",
        ),
        #(
          "Đặc điểm sinh học",
          "Sinh sản bằng bào tử, lan bằng thân ngầm; chứa chất độc giúp tránh bị ăn.",
        ),
        #(
          "Vai trò sinh thái",
          "Che phủ đất sau cháy, nhưng có thể lấn át cây con khiến rừng chậm tái sinh.",
        ),
        #(
          "Bảo tồn",
          "Rất phổ biến; có nơi phải kiểm soát vì dương xỉ chứa chất độc với gia súc.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Dương xỉ đã có mặt trên Trái Đất từ trước cả khủng long.",
        ),
      ],
    ),
    BaiViet(
      ma: "ech-dong",
      tom_tat: "Loài ếch quen thuộc trên đồng ruộng, vừa là thức ăn của người, vừa là kẻ diệt sâu bọ.",
      muc: [
        #(
          "Nhận dạng",
          "Da sần sùi màu nâu xám xen lục, có nếp gờ dọc lưng; chân sau dài, khoẻ.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Đông Nam Á và Nam Trung Quốc, ruộng lúa, ao, mương.",
        ),
        #(
          "Tập tính và thức ăn",
          "Hoạt động ban đêm, ăn côn trùng, giun, nhện, cả ếch nhỏ hơn.",
        ),
        #(
          "Sinh sản",
          "Đẻ trứng trong nước sau những trận mưa đầu mùa; nòng nọc lớn nhanh.",
        ),
        #(
          "Vai trò sinh thái",
          "Diệt côn trùng hại lúa; là con mồi của rắn, cò, chim săn mồi.",
        ),
        #(
          "Bảo tồn",
          "Phổ biến, được nuôi rộng rãi. Hiện nay nhiều nhà phân loại xếp chung vào loài Hoplobatrachus chinensis.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Ếch thở được qua da; vì vậy chúng rất nhạy cảm với thuốc trừ sâu trong nước ruộng.",
        ),
      ],
    ),
    BaiViet(
      ma: "ga-loi-lam",
      tom_tat: "Loài chim đặc hữu miền Trung, mất tích ngoài tự nhiên từ năm 2000 và đang được đưa về rừng.",
      muc: [
        #(
          "Nhận dạng",
          "Chim trống lông xanh lam đen bóng, mặt đỏ, mào trắng ngắn, đuôi cong; chim mái màu nâu.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng thường xanh đất thấp ở Quảng Bình, Quảng Trị, Thừa Thiên Huế.",
        ),
        #(
          "Tập tính và thức ăn",
          "Kiếm ăn dưới tán rừng: hạt, quả rụng, côn trùng, giun.",
        ),
        #("Sinh sản", "Mỗi lứa đẻ vài trứng trong tổ đơn giản trên mặt đất."),
        #(
          "Vai trò sinh thái",
          "Là loài chim rừng mặt đất, góp phần phát tán hạt và ăn côn trùng.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Mất rừng do chất độc hoá học thời chiến và khai thác gỗ, cùng bẫy bắt. Lần cuối được ghi nhận trong tự nhiên năm 2000. Hiện có vài trăm con trong các vườn thú trên thế giới, và đã có chương trình đưa cá thể thuần chủng về Việt Nam để nhân nuôi, chuẩn bị tái thả.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Vì đã vắng bóng ngoài tự nhiên, ảnh gà lôi lam mào trắng hiện nay gần như đều chụp cá thể nuôi trong vườn thú, như những ảnh ở đây.",
        ),
      ],
    ),
    BaiViet(
      ma: "gau-cho",
      tom_tat: "Loài gấu nhỏ nhất thế giới, có chiếc lưỡi dài để liếm mật ong và mối.",
      muc: [
        #(
          "Nhận dạng",
          "Lông đen ngắn, mõm màu vàng nhạt, trên ngực có mảng màu vàng cam hình chữ U hay vòng cung. Móng cong rất dài, dùng để leo cây và phá tổ mối.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng nhiệt đới từ đông bắc Ấn Độ qua Đông Nam Á tới Sumatra, Borneo. Ở Việt Nam còn rất ít trong tự nhiên.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn tạp: mối, kiến, ấu trùng ong, mật ong, quả. Lưỡi có thể dài tới 25 cm. Gấu chó leo cây giỏi và hay ngủ trên cây.",
        ),
        #("Sinh sản", "Sinh sản quanh năm, thường một hoặc hai con một lứa."),
        #(
          "Vai trò sinh thái",
          "Phát tán hạt của nhiều cây ăn quả; việc khoét thân cây tìm tổ ong tạo hốc cho chim và thú nhỏ làm tổ.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Giống gấu ngựa: săn lấy mật, bàn chân, buôn bán gấu con làm thú cảnh và mất rừng. Nhiều cá thể được cứu hộ tại Trung tâm cứu hộ gấu ở Tam Đảo và Cát Tiên.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Tên tiếng Anh ‘sun bear’ (gấu mặt trời) xuất phát từ mảng lông màu vàng trên ngực trông như mặt trời mọc.",
        ),
      ],
    ),
    BaiViet(
      ma: "gau-ngua",
      tom_tat: "Gấu đen châu Á, nhận ra ngay nhờ dải lông trắng hình chữ V trên ngực.",
      muc: [
        #(
          "Nhận dạng",
          "Lông đen dày, tai to tròn, trên ngực có vệt trắng hoặc vàng nhạt hình trăng lưỡi liềm. Con đực có thể nặng trên 100 kg.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng núi từ Afghanistan, Himalaya qua Trung Quốc, Đông Dương tới Hàn Quốc, Nhật Bản và Viễn Đông Nga. Ở Việt Nam sống trong rừng núi phía Bắc và Trường Sơn.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn tạp nhưng phần lớn là thực vật: quả, hạt dẻ, măng, mật ong, côn trùng; đôi khi ăn xác hoặc động vật nhỏ. Leo cây rất giỏi và hay bẻ cành làm 'tổ' trên cây để ăn quả.",
        ),
        #(
          "Sinh sản",
          "Thường sinh 1–2 con; con non ở với mẹ khoảng 2 năm. Ở vùng lạnh gấu ngủ đông, còn ở vùng nhiệt đới thì không nhất thiết.",
        ),
        #(
          "Vai trò sinh thái",
          "Khi ăn quả rồi đi xa, gấu phát tán hạt của nhiều loài cây rừng; việc phá tổ côn trùng cũng góp phần đảo trộn lớp đất mặt.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Bị săn và nuôi nhốt để lấy mật, buôn bán bàn chân, mất rừng. Việt Nam đã cấm nuôi gấu lấy mật và đang chuyển gấu nuôi nhốt về các trung tâm cứu hộ như ở Tam Đảo hay Cát Tiên.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Tên 'gấu ngựa' có lẽ do mõm dài và dáng to khoẻ; người ta còn gọi là gấu đen hay gấu ngực trắng.",
        ),
      ],
    ),
    BaiViet(
      ma: "gigantopithecus",
      tom_tat: "Loài vượn lớn nhất từng sống, sống ở Nam Trung Quốc và có thể cả miền Bắc Việt Nam.",
      muc: [
        #("Thời đại", "Khoảng 2 triệu đến 300 nghìn năm trước."),
        #(
          "Hình dáng",
          "Ước tính cao khoảng 3 m nếu đứng, nặng tới 200–300 kg. Họ hàng gần nhất còn sống là đười ươi.",
        ),
        #("Lối sống", "Ăn thực vật: quả, lá, có lẽ cả tre."),
        #(
          "Hoá thạch",
          "Chỉ biết từ răng và vài xương hàm, chủ yếu ở hang động Quảng Tây (Trung Quốc). Ở Việt Nam, răng được báo cáo ở hang Thẩm Khuyên (Lạng Sơn).",
        ),
        #(
          "Ý nghĩa",
          "Nghiên cứu năm 2024 cho rằng nó tuyệt chủng vì khí hậu thay đổi làm rừng thưa đi, quả ít hơn, trong khi loài này không thích nghi kịp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Răng Gigantopithecus đầu tiên được nhà cổ sinh vật học von Koenigswald mua ở một hiệu thuốc Bắc ở Hồng Kông năm 1935, nơi chúng được bán như ‘răng rồng’.",
        ),
      ],
    ),
    BaiViet(
      ma: "glossopteris",
      tom_tat: "Cây có lá hình lưỡi, bằng chứng đầu tiên cho thấy các lục địa từng nối liền.",
      muc: [
        #("Thời đại", "Kỷ Permi, khoảng 299–252 triệu năm trước."),
        #("Hình dáng", "Cây gỗ có lá hình lưỡi có gân lưới; sinh sản bằng hạt."),
        #(
          "Lối sống",
          "Mọc thành rừng ở vùng ôn đới lạnh của siêu lục địa Gondwana.",
        ),
        #("Hoá thạch", "Ở Nam Mỹ, châu Phi, Ấn Độ, Úc và cả Nam Cực."),
        #(
          "Ý nghĩa",
          "Việc tìm thấy cùng một loài cây trên các lục địa nay cách xa nhau là chứng cứ quan trọng cho thuyết trôi dạt lục địa.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Đoàn thám hiểm của Robert Scott, tử nạn ở Nam Cực năm 1912, vẫn mang theo đến cùng những mẫu hoá thạch Glossopteris.",
        ),
      ],
    ),
    BaiViet(
      ma: "go-do",
      tom_tat: "Cây gỗ quý của rừng khô Nam Bộ, gỗ đỏ có vân đẹp, quả có hạt mang ‘mũ’ đỏ cam.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ lớn rụng lá mùa khô; quả đậu dày, cứng, hạt đen có áo hạt màu vàng cam.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng khô và nửa rụng lá ở Đông Nam Bộ, Tây Nguyên, Campuchia, Lào, Thái Lan.",
        ),
        #(
          "Đặc điểm sinh học",
          "Gỗ cứng, bền, vân đẹp; u bướu trên thân (nu) rất được ưa chuộng.",
        ),
        #(
          "Vai trò sinh thái",
          "Hạt và áo hạt là thức ăn của chim, sóc, giúp phát tán.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Khai thác gỗ quá mức; IUCN xếp ở mức Nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Gõ đỏ còn có tên ‘cà te’; gỗ thường dùng làm đồ nội thất cao cấp.",
        ),
      ],
    ),
    BaiViet(
      ma: "heo-rung",
      tom_tat: "Tổ tiên của lợn nhà, một trong những loài thú phân bố rộng nhất thế giới.",
      muc: [
        #(
          "Nhận dạng",
          "Thân chắc, lông cứng màu xám đen hoặc nâu, mõm dài; con đực có răng nanh chìa ra ngoài. Lợn con có sọc dọc màu vàng nhạt.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Từ châu Âu, Bắc Phi qua khắp châu Á; được đưa sang châu Mỹ và Úc. Ở Việt Nam có ở hầu hết các khu rừng.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn tạp: củ, rễ, quả, giun, côn trùng, cả xác động vật. Sống theo đàn mẹ con, con đực trưởng thành thường đi riêng.",
        ),
        #(
          "Sinh sản",
          "Sinh sản nhanh: mỗi lứa 4–8 con hoặc hơn, sau khoảng 4 tháng mang thai.",
        ),
        #(
          "Vai trò sinh thái",
          "Việc ủi đất tìm thức ăn giúp đảo trộn đất, vùi hạt; nhưng ở nơi bị đưa đến, lợn rừng là loài xâm hại phá hoại mùa màng và hệ sinh thái.",
        ),
        #(
          "Bảo tồn",
          "Trên toàn cầu ít lo ngại. Gần đây, bệnh dịch tả lợn châu Phi đã làm chết nhiều lợn rừng ở châu Á và châu Âu.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Lợn được thuần hoá độc lập ít nhất hai lần: ở Cận Đông và ở Trung Quốc, đều từ loài này.",
        ),
      ],
    ),
    BaiViet(
      ma: "ho",
      tom_tat: "Loài mèo lớn nhất thế giới, kẻ săn mồi đứng đầu chuỗi thức ăn ở rừng châu Á.",
      muc: [
        #(
          "Nhận dạng",
          "Bộ lông màu cam đến vàng hung với các sọc đen dọc thân; mỗi cá thể có kiểu sọc riêng như vân tay. Con đực trưởng thành nặng khoảng 180–260 kg, dài tới gần 3 m tính cả đuôi; con cái nhỏ hơn rõ rệt.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Xưa kia trải từ Thổ Nhĩ Kỳ tới Viễn Đông Nga và Bali; nay chỉ còn ở những mảnh rừng rời rạc tại Ấn Độ, Nepal, Bhutan, Nga, Indonesia (Sumatra), Thái Lan, Malaysia và vài nơi khác. Ở Việt Nam, hổ hoang dã hầu như không còn được ghi nhận chắc chắn trong nhiều năm.",
        ),
        #(
          "Tập tính và thức ăn",
          "Sống đơn độc, mỗi con giữ một lãnh thổ rộng hàng chục đến hàng trăm km² và đánh dấu bằng nước tiểu, vết cào. Săn chủ yếu lúc chạng vạng và ban đêm bằng cách rình rồi vồ; con mồi chính là các loài móng guốc như nai, hươu, lợn rừng, bò tót non. Hổ bơi giỏi và thường ngâm mình trong nước khi trời nóng.",
        ),
        #(
          "Sinh sản",
          "Con cái mang thai khoảng 3,5 tháng, mỗi lứa thường 2–4 con. Hổ con ở với mẹ khoảng 2 năm để học săn mồi trước khi tách đi tìm lãnh thổ riêng.",
        ),
        #(
          "Vai trò sinh thái",
          "Là loài săn mồi chóp, hổ giữ số lượng thú ăn cỏ ở mức rừng chịu được, từ đó gián tiếp bảo vệ cây non và cả hệ sinh thái. Vì cần vùng sống rộng, bảo vệ hổ đồng nghĩa với bảo vệ cả một khu rừng lớn: đây là một loài ô dù.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Săn bắt để lấy xương, da, cao hổ; mất rừng và cạn kiệt con mồi do bẫy thòng lọng là ba nguyên nhân chính. Nhờ bảo vệ chặt chẽ, số hổ hoang dã toàn cầu đã tăng trở lại ở Ấn Độ, Nepal, Nga; nhưng ở Đông Dương xu hướng vẫn ngược lại. Việt Nam xếp hổ vào nhóm loài nguy cấp, quý, hiếm được ưu tiên bảo vệ.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Mặt sau tai hổ có một đốm trắng nổi bật; người ta cho rằng đốm này giúp hổ con theo sát mẹ trong rừng tối.",
        ),
      ],
    ),
    BaiViet(
      ma: "hoang-dan",
      tom_tat: "Cây bách cực hiếm trên núi đá vôi Lạng Sơn, gỗ thơm từng bị khai thác cạn kiệt.",
      muc: [
        #(
          "Nhận dạng",
          "Cây lá kim lá vảy, tán hình tháp; gỗ màu vàng, mùi thơm.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Đỉnh núi đá vôi ở Hữu Liên (Lạng Sơn) và một số nơi lân cận.",
        ),
        #(
          "Đặc điểm sinh học",
          "Mọc rất chậm trên đá vôi; gỗ và rễ chứa tinh dầu.",
        ),
        #("Vai trò sinh thái", "Là loài đặc hữu của karst Đông Bắc."),
        #(
          "Mối đe doạ và bảo tồn",
          "Bị chặt gần hết để lấy gỗ, rễ làm tinh dầu và hương. Chỉ còn rất ít cây ngoài tự nhiên; được bảo vệ ở Khu bảo tồn Hữu Liên.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Tinh dầu hoàng đàn từng là mặt hàng quý được xuất khẩu.",
        ),
      ],
    ),
    BaiViet(
      ma: "huou-sao",
      tom_tat: "Loài hươu có đốm trắng trên lưng, gắn với nghề nuôi hươu lấy nhung ở Nghệ An, Hà Tĩnh.",
      muc: [
        #(
          "Nhận dạng",
          "Lông mùa hè nâu đỏ với nhiều đốm trắng nhỏ xếp thành hàng; mùa đông lông sẫm hơn, đốm mờ. Con đực có gạc phân nhánh, rụng và mọc lại hằng năm.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Nguồn gốc Đông Á (Nhật Bản, Trung Quốc, Viễn Đông Nga, Đài Loan, Việt Nam); được đưa đi nhiều nơi ở châu Âu, New Zealand, Mỹ. Ở Việt Nam, hươu sao hoang dã gần như không còn, nhưng được nuôi rất nhiều.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn cỏ, lá, chồi non; sống theo đàn nhỏ, con đực tách riêng ngoài mùa giao phối.",
        ),
        #(
          "Sinh sản",
          "Mùa động dục vào thu, con đực kêu và đánh nhau bằng gạc; mang thai khoảng 7,5 tháng, mỗi lứa một con.",
        ),
        #(
          "Vai trò sinh thái",
          "Là con mồi của các loài thú ăn thịt lớn. Ở những nơi bị đưa tới và không có kẻ thù, hươu sao có thể ăn trụi cây non và trở thành loài xâm hại.",
        ),
        #(
          "Bảo tồn",
          "Trên toàn cầu ít lo ngại, nhưng phân loài Việt Nam (Cervus nippon pseudaxis) gần như tuyệt chủng ngoài tự nhiên.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Hươu ở công viên Nara (Nhật Bản) nổi tiếng biết ‘cúi chào’ để xin bánh chính là hươu sao.",
        ),
      ],
    ),
    BaiViet(
      ma: "ichthyostega",
      tom_tat: "Một trong những động vật bốn chân đầu tiên bò lên bờ.",
      muc: [
        #("Thời đại", "Kỷ Devon muộn, khoảng 365 triệu năm trước."),
        #(
          "Hình dáng",
          "Dài khoảng 1–1,5 m; có bốn chân với bảy ngón ở chân sau, đuôi còn vây như cá.",
        ),
        #(
          "Lối sống",
          "Phần lớn sống trong nước nông và đầm lầy; có thể trườn lên bờ bằng chân trước.",
        ),
        #("Hoá thạch", "Đông Greenland."),
        #(
          "Ý nghĩa",
          "Cho thấy bàn chân bốn chi tiến hoá từ vây cá khi động vật vẫn còn sống trong nước.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Những động vật bốn chân sớm nhất có nhiều hơn năm ngón: năm ngón chỉ trở thành ‘chuẩn’ về sau.",
        ),
      ],
    ),
    BaiViet(
      ma: "khi-duoi-dai",
      tom_tat: "Loài khỉ có đuôi dài hơn thân, quen sống ven rừng ngập mặn và gần người.",
      muc: [
        #(
          "Nhận dạng",
          "Lông nâu xám, mặt hồng nhạt với hai má có lông xoè; đuôi dài bằng hoặc hơn chiều dài thân.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Lục địa Đông Nam Á, Indonesia, Philippines; thích ven sông, rừng ngập mặn, rừng thứ sinh. Ở Việt Nam có nhiều ở Cần Giờ, Côn Đảo, Nam Bộ.",
        ),
        #(
          "Tập tính và thức ăn",
          "Sống theo đàn đông, ăn quả, lá, côn trùng; ở rừng ngập mặn biết bắt cua và đập vỏ ốc. Bơi và lặn giỏi.",
        ),
        #(
          "Sinh sản",
          "Mỗi lứa một con, con non bám dưới bụng mẹ những tháng đầu.",
        ),
        #(
          "Vai trò sinh thái",
          "Phát tán hạt của nhiều loài cây; là con mồi của trăn, báo, đại bàng.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Từng rất phổ biến nhưng bị bắt số lượng lớn để làm động vật thí nghiệm, cùng với mất sinh cảnh; IUCN nâng mức đe doạ lên Nguy cấp năm 2022.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Ở Thái Lan, khỉ đuôi dài được quan sát dùng đá làm ‘búa’ để đập vỏ hàu và ốc.",
        ),
      ],
    ),
    BaiViet(
      ma: "kien-vang",
      tom_tat: "Loài kiến khâu lá làm tổ, được nông dân Việt Nam dùng để bảo vệ vườn cam quýt từ hàng trăm năm.",
      muc: [
        #(
          "Nhận dạng",
          "Kiến thợ màu cam đỏ, chân dài; kiến chúa to, xanh lục nâu.",
        ),
        #("Phân bố và sinh cảnh", "Ấn Độ, Đông Nam Á tới bắc Úc, trên tán cây."),
        #(
          "Tập tính và thức ăn",
          "Kiến thợ xếp hàng kéo mép lá lại với nhau, rồi dùng ấu trùng tiết tơ để ‘khâu’ thành tổ. Ăn côn trùng, mật do rệp tiết ra.",
        ),
        #(
          "Sinh sản",
          "Một tập đoàn có thể chiếm nhiều cây, có hàng trăm tổ và hàng trăm nghìn kiến thợ.",
        ),
        #(
          "Vai trò sinh thái",
          "Diệt sâu hại cây ăn quả; được dùng như thiên địch trong vườn cam, bưởi, xoài, điều.",
        ),
        #(
          "Bảo tồn",
          "Phổ biến; ở Việt Nam, Thái Lan người ta còn thu trứng kiến vàng làm thức ăn.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Sách ‘Nam phương thảo mộc trạng’ ở thế kỷ 4 đã ghi người phương Nam mua kiến vàng để thả vào vườn cam: có lẽ là ghi chép sớm nhất về phòng trừ sinh học.",
        ),
      ],
    ),
    BaiViet(
      ma: "lan-hai-hong",
      tom_tat: "Loài lan hài đặc hữu Việt Nam với cánh môi hồng hình chiếc hài, từng tưởng đã tuyệt chủng ngoài tự nhiên.",
      muc: [
        #(
          "Nhận dạng",
          "Lá dày có vân khảm xanh đậm xanh nhạt; hoa trắng đến hồng nhạt, cánh môi phồng như chiếc hài màu hồng tím.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Chỉ có ở cao nguyên Lâm Đồng – Khánh Hoà (vùng Bidoup – Núi Bà, Hòn Bà), mọc trên đất mùn và khe đá.",
        ),
        #(
          "Đặc điểm sinh học",
          "Hoa có cấu trúc ‘bẫy’: côn trùng rơi vào chiếc hài phải bò qua nhị và nhuỵ mới thoát ra, nhờ đó thụ phấn.",
        ),
        #(
          "Vai trò sinh thái",
          "Như mọi loài lan, hạt lan hài cần nấm rễ cộng sinh để nảy mầm.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Cây được đưa về Pháp từ đầu thế kỷ 20 và được mô tả khoa học năm 1924; mọi cây ngoài tự nhiên bị săn hái gần hết, mãi đến đầu thập niên 1990 mới được tìm thấy lại. Nay được nhân giống rộng rãi bằng nuôi cấy mô.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Trong nhiều thập niên, gần như mọi cây lan hài hồng trồng trên thế giới đều xuất phát từ vài cây được đem sang châu Âu.",
        ),
      ],
    ),
    BaiViet(
      ma: "lepidodendron",
      tom_tat: "‘Cây vảy’ khổng lồ của rừng than đá, họ hàng xa của thạch tùng ngày nay.",
      muc: [
        #("Thời đại", "Kỷ Than đá, khoảng 360–300 triệu năm trước."),
        #(
          "Hình dáng",
          "Cây cao tới 30–40 m; thân phủ những vết sẹo lá hình thoi xếp xoắn như vảy rắn.",
        ),
        #("Lối sống", "Mọc trong đầm lầy nhiệt đới, sinh sản bằng bào tử."),
        #(
          "Hoá thạch",
          "Rất phổ biến trong các mỏ than ở châu Âu, Bắc Mỹ, Trung Quốc.",
        ),
        #(
          "Ý nghĩa",
          "Xác cây vảy vùi lấp qua hàng triệu năm đã tạo thành một phần lớn than đá ngày nay.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Vỏ hoá thạch của cây vảy trông giống da bò sát đến mức hay bị người không chuyên nhầm là ‘da rắn khổng lồ hoá đá’.",
        ),
      ],
    ),
    BaiViet(
      ma: "lim-xanh",
      tom_tat: "Một trong ‘tứ thiết’ của gỗ Việt Nam, gỗ lim làm nên những ngôi đình làng.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ lớn cao tới 30 m, lá kép lông chim; quả đậu dẹt dài.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng thường xanh miền Bắc và Bắc Trung Bộ Việt Nam, Nam Trung Quốc.",
        ),
        #(
          "Đặc điểm sinh học",
          "Gỗ rất nặng, chìm trong nước, bền với mối mọt; vỏ và hạt có chất độc.",
        ),
        #(
          "Vai trò sinh thái",
          "Là cây tầng trên của rừng, cùng họ đậu nên giúp cố định đạm cho đất.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Bị khai thác quá mức suốt nhiều thế kỷ; rừng lim tự nhiên nay rất ít, còn những rừng lim trồng như ở Hữu Lũng (Lạng Sơn).",
        ),
        #(
          "Có thể bạn chưa biết",
          "‘Tứ thiết’ là bốn loại gỗ cứng như sắt: đinh, lim, sến, táu.",
        ),
      ],
    ),
    BaiViet(
      ma: "linh-chi",
      tom_tat: "Nấm gỗ có mũ bóng như sơn mài, nổi tiếng trong y học cổ truyền phương Đông.",
      muc: [
        #(
          "Nhận dạng",
          "Mũ hình quạt hoặc thận, mặt trên đỏ nâu bóng loáng có vân đồng tâm, mặt dưới trắng có lỗ nhỏ; cuống bên.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Mọc trên gỗ mục, gốc cây lá rộng ở nhiều vùng ôn đới và nhiệt đới.",
        ),
        #(
          "Đặc điểm sinh học",
          "Là nấm phân huỷ gỗ gây mục trắng: phân giải được lignin, chất khó phân huỷ nhất của gỗ.",
        ),
        #(
          "Vai trò sinh thái",
          "Trả lại dinh dưỡng từ thân cây chết cho đất rừng.",
        ),
        #("Bảo tồn", "Phổ biến; nấm bán trên thị trường phần lớn là nấm trồng."),
        #(
          "Có thể bạn chưa biết",
          "Nghiên cứu ADN cho thấy ‘linh chi’ ở châu Á phần lớn là loài Ganoderma lingzhi, khác với Ganoderma lucidum ở châu Âu.",
        ),
      ],
    ),
    BaiViet(
      ma: "lua",
      tom_tat: "Cây lương thực nuôi sống hơn một nửa nhân loại, linh hồn của văn minh lúa nước.",
      muc: [
        #(
          "Nhận dạng",
          "Cây thân cỏ cao khoảng 1 m, lá dài hẹp; bông lúa rủ xuống khi chín vàng.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Nguồn gốc thuần hoá ở lưu vực sông Dương Tử từ khoảng 9.000 năm trước; nay trồng khắp vùng nhiệt đới, cận nhiệt đới.",
        ),
        #(
          "Đặc điểm sinh học",
          "Có mô xốp dẫn khí từ lá xuống rễ, nên sống được trong ruộng ngập nước.",
        ),
        #(
          "Vai trò sinh thái",
          "Ruộng lúa là một hệ sinh thái nhân tạo: cá, ếch, cò, rắn, chuột, sâu bọ cùng sống và tạo thành chuỗi thức ăn.",
        ),
        #(
          "Bảo tồn",
          "Hàng chục nghìn giống lúa cổ truyền đang mất dần; ngân hàng gen như IRRI (Philippines) đang lưu giữ hạt.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Ruộng lúa ngập nước thải ra khí mê-tan, nên cách tưới ‘ướt khô xen kẽ’ đang được khuyến khích để giảm phát thải.",
        ),
      ],
    ),
    BaiViet(
      ma: "mam-trang",
      tom_tat: "Cây tiên phong của rừng ngập mặn, mọc đầu tiên trên bãi bồi mới.",
      muc: [
        #(
          "Nhận dạng",
          "Cây bụi hay gỗ nhỏ, lá mặt dưới màu bạc trắng; quanh gốc mọc lên hàng ngàn rễ thở nhọn như bút chì.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Ven biển Ấn Độ – Thái Bình Dương; ở Việt Nam nhiều ở Cần Giờ, Cà Mau, cửa sông Hồng.",
        ),
        #(
          "Đặc điểm sinh học",
          "Lá có tuyến thải muối: sờ thấy những tinh thể muối nhỏ trên lá.",
        ),
        #(
          "Vai trò sinh thái",
          "Giữ phù sa, mở đường cho đước và các cây khác mọc theo; chắn sóng, bảo vệ bờ.",
        ),
        #(
          "Bảo tồn",
          "Phổ biến; nhưng rừng ngập mặn nói chung giảm mạnh do nuôi tôm.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Rễ thở (khí căn) giúp mắm lấy oxy khi bùn ngập nước, giống ống thở của người lặn.",
        ),
      ],
    ),
    BaiViet(
      ma: "mang-truong-son",
      tom_tat: "Một loài hoẵng nhỏ được phát hiện năm 1997 ở Trường Sơn, gần như chưa có nghiên cứu ngoài tự nhiên.",
      muc: [
        #(
          "Nhận dạng",
          "Hoẵng nhỏ, lông nâu sẫm, gạc con đực rất ngắn, gần như chỉ là hai mấu nhỏ trên cuống sừng dài.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng thường xanh trên núi của dãy Trường Sơn ở Việt Nam và Lào.",
        ),
        #(
          "Tập tính và thức ăn",
          "Có lẽ giống các loài mang khác: đơn độc, ăn lá, quả rụng, chồi non; hoạt động lúc chạng vạng.",
        ),
        #("Sinh sản", "Chưa có dữ liệu đáng tin cậy về mùa sinh sản và số con."),
        #(
          "Vai trò sinh thái",
          "Là con mồi của báo, chó sói lửa, trăn; phát tán hạt khi ăn quả rụng.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "IUCN xếp ở mức Thiếu dữ liệu. Giống sao la, mang Trường Sơn chịu ảnh hưởng nặng của bẫy thòng lọng.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Trường Sơn là nơi phát hiện nhiều loài mang mới trong thập niên 1990, như mang lớn và mang Trường Sơn, khiến các nhà khoa học bất ngờ.",
        ),
      ],
    ),
    BaiViet(
      ma: "megalodon",
      tom_tat: "Cá mập khổng lồ thời tiền sử với hàm răng to bằng bàn tay.",
      muc: [
        #("Thời đại", "Khoảng 23 đến 3,6 triệu năm trước."),
        #(
          "Hình dáng",
          "Chỉ biết từ răng và đốt sống; các ước tính chiều dài khoảng 15–20 m. Răng hình tam giác có răng cưa, dài tới hơn 17 cm.",
        ),
        #("Lối sống", "Kẻ săn mồi chóp, ăn cá voi, hải cẩu, rùa biển."),
        #(
          "Hoá thạch",
          "Răng tìm thấy ở khắp các đại dương, từ Mỹ, Peru, Malta đến Úc, Nhật Bản.",
        ),
        #(
          "Ý nghĩa",
          "Là một trong những kẻ săn mồi lớn nhất từng sống; tuyệt chủng có thể do biển lạnh đi và cạnh tranh với cá mập trắng.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Từ thời Trung cổ, răng megalodon bị coi là ‘lưỡi rắn hoá đá’ và được đeo làm bùa.",
        ),
      ],
    ),
    BaiViet(
      ma: "meganeura",
      tom_tat: "Côn trùng bay lớn nhất từng biết đến, sải cánh khoảng 70 cm.",
      muc: [
        #("Thời đại", "Kỷ Than đá muộn, khoảng 300 triệu năm trước."),
        #(
          "Hình dáng",
          "Giống chuồn chuồn nhưng lớn hơn nhiều, thuộc nhóm griffinfly (Meganisoptera).",
        ),
        #("Lối sống", "Săn côn trùng khác trên không, sống quanh rừng đầm lầy."),
        #("Hoá thạch", "Tìm thấy ở Commentry (Pháp)."),
        #(
          "Ý nghĩa",
          "Kích thước khổng lồ thường được giải thích bằng nồng độ oxy cao trong khí quyển kỷ Than đá.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Côn trùng thở qua ống khí, không có phổi; khi oxy giảm, những côn trùng lớn như vậy không còn đủ khí để thở.",
        ),
      ],
    ),
    BaiViet(
      ma: "moi",
      tom_tat: "Loài mối xây tổ ngầm trong đất và trồng nấm trong tổ, nhà nông của rừng nhiệt đới.",
      muc: [
        #(
          "Nhận dạng",
          "Mối thợ trắng nhạt, mối lính có đầu to màu vàng nâu với hàm khoẻ; mối cánh bay ra hàng loạt sau mưa đầu mùa.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Nam Trung Quốc, Đài Loan, Đông Nam Á; sống trong đất, đê điều, gốc cây.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn gỗ, lá khô và cỏ; mang về tổ để trồng nấm Termitomyces, rồi ăn nấm và vật liệu đã được nấm phân huỷ.",
        ),
        #(
          "Sinh sản",
          "Một mối chúa có thể sống nhiều năm và đẻ hàng nghìn trứng mỗi ngày.",
        ),
        #(
          "Vai trò sinh thái",
          "Phân huỷ gỗ, lá rụng, đảo trộn và làm thoáng đất; là thức ăn của tê tê, gấu chó, chim.",
        ),
        #("Bảo tồn", "Phổ biến; có thể gây hại cho đê, nhà gỗ."),
        #(
          "Có thể bạn chưa biết",
          "Nấm mối mọc lên sau mưa chính là ‘vườn nấm’ của tổ mối này nhú lên mặt đất.",
        ),
      ],
    ),
    BaiViet(
      ma: "mosasaurus",
      tom_tat: "Thương long, bò sát biển khổng lồ cuối kỷ Phấn trắng, họ hàng của thằn lằn và rắn.",
      muc: [
        #("Thời đại", "Kỷ Phấn trắng muộn, khoảng 82–66 triệu năm trước."),
        #(
          "Hình dáng",
          "Dài tới khoảng 12–17 m; chân biến thành vây chèo, đuôi có thuỳ như đuôi cá mập, hàm đầy răng hình nón.",
        ),
        #(
          "Lối sống",
          "Kẻ săn mồi chóp của biển: cá, mực, rùa và cả bò sát biển khác.",
        ),
        #(
          "Hoá thạch",
          "Mẫu đầu tiên tìm thấy ở mỏ đá gần Maastricht (Hà Lan) vào thế kỷ 18.",
        ),
        #(
          "Ý nghĩa",
          "Là một trong những hoá thạch đầu tiên khiến người ta nhận ra các loài có thể tuyệt chủng.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Không phải khủng long: thương long gần với kỳ đà và rắn hơn.",
        ),
      ],
    ),
    BaiViet(
      ma: "nai",
      tom_tat: "Loài hươu nai lớn nhất Đông Nam Á, con mồi chủ lực của hổ.",
      muc: [
        #(
          "Nhận dạng",
          "Lông nâu xám thô, không có đốm; cổ con đực có bờm. Gạc con đực thường chỉ có ba nhánh mỗi bên. Con đực có thể nặng trên 200 kg.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Ấn Độ, Sri Lanka, Nam Trung Quốc, khắp Đông Nam Á. Ở Việt Nam còn ở nhiều khu rừng lớn nhưng số lượng giảm nhiều.",
        ),
        #(
          "Tập tính và thức ăn",
          "Hoạt động ban đêm và chạng vạng, ăn cỏ, lá, quả rụng. Rất thích vũng bùn và ăn đất mặn ở các bãi liếm.",
        ),
        #("Sinh sản", "Mỗi lứa thường một con, mang thai khoảng 8 tháng."),
        #(
          "Vai trò sinh thái",
          "Là con mồi quan trọng của hổ, báo, chó sói lửa; khi nai giảm, các loài săn mồi lớn cũng suy theo.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Săn lấy thịt, gạc, bẫy thòng lọng và mất rừng. IUCN xếp ở mức Sắp nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Khi gặp nguy hiểm, nai giậm chân và kêu một tiếng ‘tóc’ lớn để báo động cho cả đàn.",
        ),
      ],
    ),
    BaiViet(
      ma: "nam-doc-tan-trang",
      tom_tat: "Một trong những loài nấm độc nhất, trắng tinh trông hiền lành nhưng có thể gây chết người.",
      muc: [
        #(
          "Nhận dạng",
          "Mũ, phiến và cuống đều trắng; có vòng trên cuống và bao gốc hình chén ở dưới chân (phải đào lên mới thấy).",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng lá rộng ở châu Âu, Bắc Phi; các loài giống nó mọc ở cả rừng Việt Nam.",
        ),
        #(
          "Đặc điểm sinh học",
          "Chứa amatoxin, phá huỷ gan và thận; triệu chứng xuất hiện muộn sau 6–24 giờ khiến người bệnh tưởng đã khỏi.",
        ),
        #(
          "Vai trò sinh thái",
          "Là nấm rễ cộng sinh với cây rừng, trao đổi dinh dưỡng qua rễ.",
        ),
        #(
          "Bảo tồn",
          "Phổ biến, không bị đe doạ. Ở Việt Nam, các ca ngộ độc nấm tán trắng xảy ra gần như mỗi năm, nhất là ở miền núi phía Bắc.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Đun nấu không phá được độc tố; cách an toàn duy nhất là không ăn nấm hoang lạ.",
        ),
      ],
    ),
    BaiViet(
      ma: "nam-huong",
      tom_tat: "Nấm shiitake, loài nấm ăn được trồng nhiều thứ hai thế giới.",
      muc: [
        #(
          "Nhận dạng",
          "Mũ nâu có vảy trắng nhỏ, phiến trắng, cuống chắc; mùi thơm đặc trưng khi phơi khô.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Gỗ mục của cây sồi, dẻ ở Đông Á; được trồng trên khúc gỗ hoặc mùn cưa.",
        ),
        #("Đặc điểm sinh học", "Phân huỷ gỗ, ra quả thể khi trời lạnh, ẩm."),
        #("Vai trò sinh thái", "Là nấm hoại sinh, phân giải gỗ chết."),
        #(
          "Bảo tồn",
          "Phổ biến; gần như toàn bộ nấm hương trên thị trường là nấm trồng, nhiều nhất ở Trung Quốc, Nhật Bản, Hàn Quốc.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Nghề trồng nấm hương trên khúc gỗ đã có ở Trung Quốc từ khoảng một nghìn năm trước.",
        ),
      ],
    ),
    BaiViet(
      ma: "nam-moi",
      tom_tat: "Loài nấm ngon nổi tiếng chỉ mọc ra từ tổ mối dưới đất, sau những cơn mưa đầu mùa.",
      muc: [
        #(
          "Nhận dạng",
          "Mũ màu xám nâu, đỉnh có núm nhọn; chân dài cắm sâu xuống đất tới tận tổ mối.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Châu Phi và châu Á nhiệt đới, nơi có tổ mối trồng nấm.",
        ),
        #(
          "Đặc điểm sinh học",
          "Sống cộng sinh bắt buộc với mối: mối nuôi nấm trên ‘vườn’ bằng mảnh gỗ, lá đã nhai; nấm giúp mối tiêu hoá cellulose.",
        ),
        #(
          "Vai trò sinh thái",
          "Là một ví dụ ‘nông nghiệp’ ngoài loài người: côn trùng chủ động trồng một loài nấm.",
        ),
        #("Bảo tồn", "Chưa được đánh giá; chưa trồng được ngoài tổ mối."),
        #(
          "Có thể bạn chưa biết",
          "Nấm mối chỉ mọc vào vài ngày đầu mùa mưa, nên rất đắt ở chợ quê.",
        ),
      ],
    ),
    BaiViet(
      ma: "nam-re-lan",
      tom_tat: "Nấm cộng sinh trong rễ lan, giúp hạt lan nhỏ như bụi nảy mầm.",
      muc: [
        #(
          "Nhận dạng",
          "Sống trong mô rễ lan dưới dạng sợi nấm cuộn thành búi (peloton); quả thể là lớp màng mỏng khó thấy.",
        ),
        #("Phân bố và sinh cảnh", "Khắp thế giới, trong đất và rễ lan."),
        #(
          "Đặc điểm sinh học",
          "Hạt lan gần như không có chất dinh dưỡng; nấm xâm nhập vào hạt và cung cấp đường cho cây con.",
        ),
        #(
          "Vai trò sinh thái",
          "Là đối tác ẩn mình đứng sau sự đa dạng của họ Lan, một trong những họ thực vật lớn nhất.",
        ),
        #(
          "Bảo tồn",
          "Chưa được đánh giá; vườn ươm dùng nấm này để nhân giống lan quý.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Khi lan trưởng thành và quang hợp được, một số loài lại ‘tiêu hoá’ dần những búi nấm trong rễ.",
        ),
      ],
    ),
    BaiViet(
      ma: "nap-am",
      tom_tat: "Cây ăn thịt có ‘bình’ bẫy côn trùng, mọc ở đất nghèo dinh dưỡng.",
      muc: [
        #(
          "Nhận dạng",
          "Cây leo hoặc bụi, đầu lá kéo dài thành tua và phình thành chiếc bình có nắp; trong bình chứa dịch tiêu hoá.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Nam Trung Quốc, Đông Nam Á tới bắc Úc; đất cát, đất chua, ven rừng.",
        ),
        #(
          "Đặc điểm sinh học",
          "Miệng bình trơn và tiết mật dụ côn trùng; côn trùng trượt chân rơi xuống và bị tiêu hoá để lấy đạm.",
        ),
        #(
          "Vai trò sinh thái",
          "Bổ sung đạm từ con mồi; trong bình có cả một cộng đồng nhỏ ấu trùng muỗi, vi khuẩn sống nhờ.",
        ),
        #(
          "Bảo tồn",
          "Phổ biến; một số loài nắp ấm khác rất hiếm do bị hái bán.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Ở Borneo có loài nắp ấm lớn làm ‘nhà vệ sinh’ cho con đồi (tree shrew): nó cung cấp mật, đổi lại nhận phân làm phân bón.",
        ),
      ],
    ),
    BaiViet(
      ma: "nghien",
      tom_tat: "Cây gỗ quý mọc trên núi đá vôi, gỗ cứng và nặng; còn gọi là ‘nghiến đỏ’.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ lớn cao tới 30 m, lá hình tim lệch; gỗ màu nâu đỏ, rất cứng, dùng làm thớt nổi tiếng. Ảnh trên trang là các quan sát trên iNaturalist ở vùng núi đá vôi Lạng Sơn – Cao Bằng, khớp mô tả nghiến nhưng chưa được cộng đồng xác minh loài.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Núi đá vôi Bắc Việt Nam (Hà Giang, Cao Bằng, Lạng Sơn, Tuyên Quang) và Nam Trung Quốc.",
        ),
        #(
          "Đặc điểm sinh học",
          "Ra hoa cuối mùa xuân, quả có cánh phát tán nhờ gió. Mọc chậm, rễ bám chặt khe đá.",
        ),
        #(
          "Vai trò sinh thái",
          "Là cây ưu thế của rừng núi đá vôi, giữ đất trên các sườn dốc.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Bị khai thác quá mức để làm thớt, đồ gỗ. Có trong Sách Đỏ Việt Nam và danh sách hạn chế khai thác.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Chúng tôi chưa có ảnh vì chưa tìm được ảnh có giấy phép tự do của loài này trên iNaturalist.",
        ),
      ],
    ),
    BaiViet(
      ma: "ong-mat",
      tom_tat: "Ong mật châu Á bản địa, nhỏ hơn ong Ý nhưng chịu bệnh và chống ong bắp cày giỏi hơn.",
      muc: [
        #("Nhận dạng", "Thân nhỏ, có sọc vàng đen ở bụng, cánh trong."),
        #(
          "Phân bố và sinh cảnh",
          "Nam và Đông Á: từ Afghanistan tới Nhật Bản, Indonesia. Ở Việt Nam được nuôi trong thùng gỗ, đõ.",
        ),
        #(
          "Tập tính và thức ăn",
          "Lấy mật và phấn hoa từ nhiều loài cây; làm tổ nhiều lớp bánh tổ trong hốc cây hoặc thùng nuôi.",
        ),
        #(
          "Sinh sản",
          "Một đàn có một ong chúa, hàng nghìn ong thợ; đàn tách tổ khi đông.",
        ),
        #("Vai trò sinh thái", "Thụ phấn cho rất nhiều cây rừng và cây trồng."),
        #(
          "Bảo tồn",
          "Phổ biến, nhưng bị ảnh hưởng bởi thuốc trừ sâu và mất cây có hoa.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Khi ong bắp cày tấn công, hàng trăm ong thợ vây kín nó thành một ‘quả bóng’ và rung cơ cánh nâng nhiệt độ lên đến mức ong bắp cày chết nóng.",
        ),
      ],
    ),
    BaiViet(
      ma: "ong-sung",
      tom_tat: "Một loài ong nhỏ xíu sống trọn đời trong quả sung, người thụ phấn duy nhất của cây sung.",
      muc: [
        #(
          "Nhận dạng",
          "Ong cái dài vài mm, màu đen; ong đực không có cánh, gần như mù, không bao giờ rời quả sung.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Ở đâu có cây sung (Ficus racemosa): Nam Á, Đông Nam Á, bắc Úc.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ong cái chui qua lỗ nhỏ ở đầu quả sung non, mất cánh khi chui vào, đẻ trứng trong một số hoa và thụ phấn cho những hoa khác.",
        ),
        #(
          "Sinh sản",
          "Ong đực nở trước, giao phối với ong cái ngay trong quả, rồi đục lỗ cho ong cái mang phấn hoa bay đi tìm quả mới.",
        ),
        #(
          "Vai trò sinh thái",
          "Là ví dụ kinh điển của cộng sinh bắt buộc: không có ong sung, cây sung không có hạt; không có sung, ong không đẻ được.",
        ),
        #("Bảo tồn", "Chưa được đánh giá; số phận gắn chặt với cây sung."),
        #(
          "Có thể bạn chưa biết",
          "Quả sung thật ra là một ‘túi hoa’ lộn trong: hàng trăm bông hoa nhỏ nằm bên trong.",
        ),
      ],
    ),
    BaiViet(
      ma: "paraceratherium",
      tom_tat: "Tê giác không sừng khổng lồ, một trong những thú trên cạn lớn nhất từng sống.",
      muc: [
        #("Thời đại", "Thế Oligocene, khoảng 34–23 triệu năm trước."),
        #(
          "Hình dáng",
          "Cao vai khoảng 4,5–5 m, nặng có thể hơn 15 tấn; cổ dài, chân dài, không có sừng.",
        ),
        #("Lối sống", "Ăn lá trên cây cao như hươu cao cổ."),
        #("Hoá thạch", "Trung Á: Mông Cổ, Kazakhstan, Pakistan, Trung Quốc."),
        #(
          "Ý nghĩa",
          "Cho thấy thú có vú đạt kích thước khổng lồ sau khi khủng long biến mất.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Chúng tôi chưa có ảnh tự do của mẫu vật Paraceratherium.",
        ),
      ],
    ),
    BaiViet(
      ma: "plateosaurus",
      tom_tat: "Một trong những khủng long ăn cỏ lớn đầu tiên, họ hàng sớm của khủng long cổ dài.",
      muc: [
        #("Thời đại", "Kỷ Trias muộn, khoảng 214–204 triệu năm trước."),
        #(
          "Hình dáng",
          "Dài 5–10 m, cổ dài, đầu nhỏ; đi bằng hai chân sau, chi trước có ngón cái mang vuốt lớn.",
        ),
        #("Lối sống", "Ăn cây cỏ, có thể đứng hai chân để với lá cao."),
        #("Hoá thạch", "Rất nhiều bộ xương ở Đức, Thuỵ Sĩ và Pháp."),
        #(
          "Ý nghĩa",
          "Là đại diện của nhóm prosauropod, tiền thân của những khủng long khổng lồ như Brachiosaurus.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Nhiều bộ xương nằm cùng một chỗ vì con vật bị sa lầy trong bùn, giống như rơi vào bẫy.",
        ),
      ],
    ),
    BaiViet(
      ma: "po-mu",
      tom_tat: "Cây lá kim quý của núi cao, gỗ có mùi thơm, dùng làm đồ mỹ nghệ.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ thẳng cao tới 30 m, lá vảy dẹt xếp thành cành phẳng như lá trắc bách.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng núi cao ở Việt Nam (Hoàng Liên Sơn, Tây Nguyên), Lào và Nam Trung Quốc.",
        ),
        #(
          "Đặc điểm sinh học",
          "Mọc chậm, sống rất lâu; gỗ màu vàng, mùi thơm, bền với mối mọt.",
        ),
        #("Vai trò sinh thái", "Cây ưu thế ở rừng lá kim hỗn giao trên núi."),
        #(
          "Mối đe doạ và bảo tồn",
          "Bị khai thác gỗ trái phép; IUCN xếp ở mức Sắp nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Tinh dầu pơ mu được chưng cất từ gốc, rễ cây đã chặt và dùng làm nước hoa.",
        ),
      ],
    ),
    BaiViet(
      ma: "quetzalcoatlus",
      tom_tat: "Thằn lằn bay khổng lồ, sải cánh ngang một chiếc máy bay nhỏ.",
      muc: [
        #("Thời đại", "Cuối kỷ Phấn trắng, khoảng 68–66 triệu năm trước."),
        #(
          "Hình dáng",
          "Sải cánh khoảng 10–11 m, cổ rất dài, mỏ dài không răng; khi đứng dưới đất cao ngang một con hươu cao cổ.",
        ),
        #(
          "Lối sống",
          "Có lẽ đi bộ trên đồng bằng để bắt động vật nhỏ như cò; bay lượn đường dài nhờ luồng khí nóng.",
        ),
        #("Hoá thạch", "Texas, Mỹ (Big Bend)."),
        #(
          "Ý nghĩa",
          "Là một trong những động vật bay lớn nhất từng biết đến; khiến các nhà khoa học suy nghĩ lại về giới hạn của việc bay.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Tên đặt theo vị thần rắn có lông Quetzalcoatl của người Aztec.",
        ),
      ],
    ),
    BaiViet(
      ma: "rai-ca-long-mui",
      tom_tat: "Loài rái cá hiếm nhất châu Á, từng bị coi là tuyệt chủng cho tới khi được phát hiện lại ở U Minh Hạ.",
      muc: [
        #(
          "Nhận dạng",
          "Lông nâu sẫm, cằm và họng màu nhạt, đặc biệt mũi phủ lông (các loài rái cá khác có mũi trần).",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng ngập nước than bùn và rừng tràm ở Đông Nam Á: Việt Nam (U Minh), Campuchia, Thái Lan, Malaysia, Sumatra, Borneo.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn cá, rắn nước, ếch, cua; hoạt động chủ yếu về đêm và rất kín đáo.",
        ),
        #(
          "Sinh sản",
          "Thông tin còn ít; giống các loài rái cá khác, sinh vài con trong hang ven nước.",
        ),
        #(
          "Vai trò sinh thái",
          "Là kẻ săn mồi đầu bảng trong vùng đầm lầy, chỉ báo sức khoẻ của hệ sinh thái nước ngọt.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Cháy rừng tràm, chuyển đổi đất ngập nước, đánh bắt cá cạn kiệt và buôn bán da, rái cá con làm thú cảnh. IUCN xếp ở mức Nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Năm 2008, rái cá lông mũi được ghi nhận lại ở Vườn quốc gia U Minh Hạ (Cà Mau) sau nhiều năm không ai thấy.",
        ),
      ],
    ),
    BaiViet(
      ma: "ran-ho-mang-chua",
      tom_tat: "Loài rắn độc dài nhất thế giới, chuyên ăn các loài rắn khác.",
      muc: [
        #(
          "Nhận dạng",
          "Thường dài 3–4 m, cá thể lớn nhất hơn 5 m; màu ô liu đến nâu với những vòng nhạt. Khi bị đe doạ, dựng phần trước thân cao tới ngang ngực người và bạnh cổ hẹp.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng Ấn Độ, Nam Trung Quốc và khắp Đông Nam Á.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn chủ yếu là rắn khác, kể cả rắn độc và trăn nhỏ; đôi khi ăn kỳ đà.",
        ),
        #(
          "Sinh sản",
          "Là loài rắn duy nhất làm tổ: con cái gom lá khô thành ụ để đẻ trứng và canh giữ.",
        ),
        #(
          "Vai trò sinh thái",
          "Kiểm soát quần thể các loài rắn khác, trong đó có những loài hay cắn người.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Mất rừng, bị bắt để ngâm rượu, làm thuốc. IUCN xếp ở mức Sắp nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Nghiên cứu gần đây cho thấy ‘rắn hổ mang chúa’ thật ra là một nhóm gồm vài loài khác nhau.",
        ),
      ],
    ),
    BaiViet(
      ma: "ran-rao",
      tom_tat: "Loài rắn không độc, nhanh nhẹn, quen thuộc ở đồng ruộng và vườn nhà, kẻ diệt chuột tự nhiên.",
      muc: [
        #("Nhận dạng", "Thân thon dài khoảng 1,5–2 m, màu nâu ô liu, mắt to."),
        #(
          "Phân bố và sinh cảnh",
          "Nam Á và Đông Nam Á, ruộng lúa, bờ ao, vườn và ven rừng.",
        ),
        #(
          "Tập tính và thức ăn",
          "Săn ban ngày: ếch, nhái, thằn lằn, chuột, chim non.",
        ),
        #(
          "Sinh sản",
          "Đẻ trứng, mỗi lứa khoảng 6–12 quả, thường vào đầu mùa mưa.",
        ),
        #(
          "Vai trò sinh thái",
          "Trong mô hình của dự án này, rắn ráo là kẻ săn chuột đồng; ngoài đời, rắn giúp giảm thiệt hại do chuột trên đồng lúa.",
        ),
        #(
          "Bảo tồn",
          "Còn phổ biến nhưng bị bắt nhiều để bán thịt; Việt Nam liệt kê rắn ráo trong Sách Đỏ vì suy giảm do khai thác.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Khi bị bắt, rắn ráo hay cắn nhưng không có nọc độc.",
        ),
      ],
    ),
    BaiViet(
      ma: "rau-muong",
      tom_tat: "Loại rau quen thuộc nhất Việt Nam, sống được cả trên cạn và nổi trên mặt nước.",
      muc: [
        #(
          "Nhận dạng",
          "Thân rỗng bò hoặc nổi, lá hình mũi tên, hoa loa kèn trắng hoặc tím nhạt.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Ao, ruộng, mương ở vùng nhiệt đới châu Á, châu Phi.",
        ),
        #("Đặc điểm sinh học", "Lớn rất nhanh, ngọn bị hái lại mọc chồi mới."),
        #(
          "Vai trò sinh thái",
          "Che bóng mặt nước, hút dinh dưỡng thừa; là nơi trú của cá con, ếch.",
        ),
        #("Bảo tồn", "Phổ biến; ở Mỹ bị coi là loài xâm hại vì lan quá nhanh."),
        #(
          "Có thể bạn chưa biết",
          "Cùng chi Ipomoea với khoai lang và hoa bìm bìm.",
        ),
      ],
    ),
    BaiViet(
      ma: "reu-nuoc",
      tom_tat: "Loài rêu than bùn giữ được nước nặng gấp nhiều lần chính nó, tạo nên các đầm lầy than bùn.",
      muc: [
        #(
          "Nhận dạng",
          "Thân mềm, nhánh xếp thành chùm, màu xanh lục đến hồng nâu; khi khô trở nên trắng nhạt.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Đầm lầy, vùng núi ẩm ở khắp bắc bán cầu; ở Việt Nam gặp trên núi cao như Hoàng Liên Sơn.",
        ),
        #(
          "Đặc điểm sinh học",
          "Có những tế bào chết rỗng để trữ nước; tiết axit làm chậm phân huỷ.",
        ),
        #(
          "Vai trò sinh thái",
          "Tích tụ thành than bùn qua hàng nghìn năm, lưu giữ lượng carbon rất lớn.",
        ),
        #(
          "Bảo tồn",
          "Phổ biến, nhưng đầm lầy than bùn bị khai thác và tháo nước.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Trong Thế chiến I, rêu nước được dùng làm băng gạc vì thấm hút tốt và có tính kháng khuẩn nhẹ.",
        ),
      ],
    ),
    BaiViet(
      ma: "rua-hoan-kiem",
      tom_tat: "Loài rùa mai mềm nước ngọt lớn nhất thế giới, gắn với truyền thuyết trả gươm ở Hồ Gươm.",
      muc: [
        #(
          "Nhận dạng",
          "Mai mềm phủ da, màu xám ô liu với đốm vàng nhạt; đầu to, mõm như chiếc vòi ngắn. Cá thể lớn có thể nặng trên 150 kg, mai dài hơn 1 m.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Từng sống ở lưu vực sông Hồng và các hồ lớn ở Bắc Việt Nam và Vân Nam (Trung Quốc). Nay chỉ còn rất ít cá thể, có thể ở hồ Đồng Mô và Xuân Khanh (Hà Nội).",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn cá, cua, ốc; vùi mình trong bùn, ngoi lên thở không thường xuyên.",
        ),
        #(
          "Sinh sản",
          "Đẻ trứng trên bãi cát ven sông, hồ. Ở cá thể nuôi tại Trung Quốc, trứng thu được nhiều năm không nở.",
        ),
        #(
          "Vai trò sinh thái",
          "Là động vật săn mồi lớn của các sông hồ nước ngọt.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Săn bắt, mất bãi đẻ, ô nhiễm và đập thuỷ điện. Cụ rùa Hồ Gươm qua đời năm 2016; cá thể cái cuối cùng biết đến ở Trung Quốc mất năm 2019. Các nhà khoa học đang tìm kiếm các cá thể còn sót trong tự nhiên.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Tiêu bản cụ rùa Hồ Gươm hiện được trưng bày tại đền Ngọc Sơn; ảnh trong bộ sưu tập này chụp tiêu bản đó.",
        ),
      ],
    ),
    BaiViet(
      ma: "rua-xanh",
      tom_tat: "Loài rùa biển ăn cỏ biển; tên ‘xanh’ đến từ màu mỡ dưới mai chứ không phải từ mai.",
      muc: [
        #(
          "Nhận dạng",
          "Mai trơn, màu nâu ô liu, đầu nhỏ tròn; có thể nặng trên 150 kg.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Vùng biển nhiệt đới và cận nhiệt đới. Côn Đảo là bãi đẻ quan trọng nhất của Việt Nam.",
        ),
        #(
          "Tập tính và thức ăn",
          "Con non ăn tạp, con trưởng thành chủ yếu ăn cỏ biển và rong tảo.",
        ),
        #(
          "Sinh sản",
          "Di cư hàng nghìn km về bãi biển quê để đẻ vào ban đêm, mỗi mùa đẻ nhiều lần.",
        ),
        #(
          "Vai trò sinh thái",
          "Gặm thảm cỏ biển, giữ cho cỏ khoẻ và không bị tảo phủ kín.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Mắc lưới, ăn phải rác nhựa, mất bãi đẻ do xây dựng. Côn Đảo đã cứu hộ và thả hàng triệu rùa con ra biển.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Rùa con vừa nở tìm đường ra biển nhờ ánh sáng phản chiếu trên mặt nước; đèn điện trên bờ có thể khiến chúng đi lạc.",
        ),
      ],
    ),
    BaiViet(
      ma: "ruoi-gia-ong",
      tom_tat: "Loài ruồi đội lốt ong vằn để doạ kẻ thù, con non lại là thợ săn rệp.",
      muc: [
        #(
          "Nhận dạng",
          "Bụng có sọc vàng cam và đen như ong; nhưng chỉ có một đôi cánh và mắt to như ruồi.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Châu Âu, châu Á, bắc Phi; vườn, đồng cỏ, rừng.",
        ),
        #(
          "Tập tính và thức ăn",
          "Con trưởng thành ăn phấn hoa, mật hoa, hay bay đứng một chỗ trên không; ấu trùng ăn rệp.",
        ),
        #(
          "Sinh sản",
          "Con cái đẻ trứng gần đàn rệp; mỗi ấu trùng có thể ăn hàng trăm con rệp.",
        ),
        #(
          "Vai trò sinh thái",
          "Thụ phấn cho nhiều loài hoa và là thiên địch quan trọng của rệp hại cây.",
        ),
        #(
          "Bảo tồn",
          "Phổ biến; mỗi mùa thu, hàng triệu con bay di cư qua các đèo núi ở châu Âu.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Bắt chước màu sắc của một loài có vũ khí (ong) để kẻ thù tránh xa gọi là ‘bắt chước kiểu Bates’.",
        ),
      ],
    ),
    BaiViet(
      ma: "sam",
      tom_tat: "‘Hoá thạch sống’ hơn 400 triệu năm, có máu màu xanh dùng để kiểm tra vắc xin.",
      muc: [
        #(
          "Nhận dạng",
          "Mai cứng hình móng ngựa, đuôi dài nhọn, mười chân ở dưới. Không phải cua: sam có họ hàng gần với nhện và bọ cạp.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Biển Đông Á: Nhật Bản, Trung Quốc, Việt Nam, Philippines, Indonesia; sống ở bãi cát, bùn nông.",
        ),
        #("Tập tính và thức ăn", "Ăn giun, ốc, hai mảnh vỏ nhỏ ở đáy biển."),
        #(
          "Sinh sản",
          "Theo cặp lên bãi cát đẻ trứng khi triều cường; người ta hay thấy sam ‘đi đôi’ nên gọi là cặp sam.",
        ),
        #(
          "Vai trò sinh thái",
          "Trứng sam là thức ăn quan trọng của chim di cư dọc bờ biển.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Mất bãi đẻ do lấn biển, khai thác làm thức ăn và lấy máu. IUCN xếp ở mức Nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Máu sam có màu xanh vì chứa đồng; chất chiết từ máu (LAL) được dùng để kiểm tra độ sạch của thuốc tiêm và vắc xin.",
        ),
      ],
    ),
    BaiViet(
      ma: "sam-ngoc-linh",
      tom_tat: "‘Quốc bảo’ dược liệu, chỉ mọc tự nhiên quanh núi Ngọc Linh ở độ cao trên 1.200 m.",
      muc: [
        #(
          "Nhận dạng",
          "Cây thảo cao 40–60 cm, lá kép chân vịt mọc vòng, quả chín đỏ; thân rễ có nhiều đốt, mỗi năm thêm một đốt.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Dãy núi Ngọc Linh (Kon Tum, Quảng Nam), dưới tán rừng ẩm, mát trên núi cao.",
        ),
        #(
          "Đặc điểm sinh học",
          "Sinh trưởng rất chậm: cần 5–7 năm mới có thể thu hoạch; nhiều cây chết vì nấm bệnh.",
        ),
        #("Vai trò sinh thái", "Là cây thảo tầng thấp của rừng núi cao."),
        #(
          "Mối đe doạ và bảo tồn",
          "Phát hiện năm 1973 và mô tả khoa học năm 1985. Bị đào trộm gần hết ngoài tự nhiên; nay được trồng dưới tán rừng có quản lý. Có trong Sách Đỏ Việt Nam ở mức Nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Sâm Ngọc Linh giả rất nhiều; cách chắc chắn nhất để nhận biết là xét nghiệm hoá học hoặc ADN.",
        ),
      ],
    ),
    BaiViet(
      ma: "san-ho",
      tom_tat: "San hô dạng cành, kiến trúc sư chính của các rạn san hô Biển Đông.",
      muc: [
        #(
          "Nhận dạng",
          "Tập đoàn phân nhánh như gạc hươu, màu nâu, xanh, tím nhạt; mỗi đầu nhánh là một polyp nhỏ.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rạn san hô nước nông Ấn Độ – Thái Bình Dương. Ở Việt Nam có ở Nha Trang, Cù Lao Chàm, Côn Đảo, Phú Quốc, Trường Sa.",
        ),
        #(
          "Tập tính và thức ăn",
          "Sống cộng sinh với tảo đơn bào (zooxanthellae) trong mô: tảo quang hợp cung cấp phần lớn năng lượng; ban đêm polyp còn bắt phù du.",
        ),
        #(
          "Sinh sản",
          "Sinh sản vô tính bằng gãy nhánh, và hữu tính bằng cách đẻ trứng hàng loạt vào một vài đêm trong năm.",
        ),
        #(
          "Vai trò sinh thái",
          "Tạo nơi ở cho hàng nghìn loài cá, giáp xác, nhuyễn thể; chắn sóng bảo vệ bờ biển.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Tẩy trắng do nước biển nóng lên, ô nhiễm, đánh cá bằng thuốc nổ, sao biển gai bùng phát, khai thác làm cảnh.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Khi nước quá nóng, san hô thải tảo cộng sinh ra ngoài và trắng bệch: hiện tượng tẩy trắng, nếu kéo dài san hô sẽ chết.",
        ),
      ],
    ),
    BaiViet(
      ma: "sao-la",
      tom_tat: "‘Kỳ lân châu Á’: loài thú lớn được khoa học phát hiện năm 1992 ở Vũ Quang, Hà Tĩnh.",
      muc: [
        #(
          "Nhận dạng",
          "Thú móng guốc cỡ con dê lớn, lông nâu sẫm, mặt có các mảng trắng. Cả hai giới đều có đôi sừng thẳng, dài, gần song song, nhìn nghiêng như một sừng duy nhất.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Chỉ có ở dãy Trường Sơn, dọc biên giới Việt – Lào, trong rừng thường xanh ẩm ở độ cao thấp và trung bình.",
        ),
        #(
          "Tập tính và thức ăn",
          "Gần như chưa được quan sát trong tự nhiên. Từ vài cá thể bị bắt và ảnh bẫy, người ta biết sao la ăn lá cây ven suối và có tuyến mùi lớn trên mặt.",
        ),
        #(
          "Sinh sản",
          "Thông tin rất ít; người dân địa phương cho biết thường sinh một con vào mùa mưa.",
        ),
        #(
          "Vai trò sinh thái",
          "Là loài đặc hữu chỉ có ở Trường Sơn, sao la trở thành biểu tượng cho tính độc đáo của hệ sinh thái vùng này.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Sao la không bị săn có chủ đích; mối đe doạ lớn nhất là hàng trăm nghìn bẫy thòng lọng đặt để bắt thú rừng nói chung. Các khu bảo tồn Sao la ở Thừa Thiên Huế, Quảng Nam và các đội tuần rừng đang tháo gỡ bẫy. Lần cuối sao la được bẫy ảnh ghi lại là năm 2013.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Sao la thuộc một chi riêng (Pseudoryx); việc phát hiện nó là một trong những phát hiện thú lớn đáng kinh ngạc nhất thế kỷ 20. Ảnh ở đây là mẫu vật và sừng do người dân lưu giữ.",
        ),
      ],
    ),
    BaiViet(
      ma: "sau-rieng",
      tom_tat: "‘Vua của các loại quả’ với mùi nồng và gai nhọn, thụ phấn nhờ dơi.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ cao tới 30 m; quả to có gai cứng, cơm vàng béo, mùi rất mạnh.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Nguồn gốc Borneo và Sumatra; trồng nhiều ở Thái Lan, Malaysia, Việt Nam (Đồng Nai, Tây Nguyên, Tiền Giang).",
        ),
        #(
          "Đặc điểm sinh học",
          "Hoa nở về đêm, mỗi hoa chỉ nở một đêm, do dơi ăn mật thụ phấn.",
        ),
        #(
          "Vai trò sinh thái",
          "Trong rừng, quả rụng nuôi voi, tê giác, gấu, khỉ; dơi mật hang là thụ phấn viên chính.",
        ),
        #(
          "Bảo tồn",
          "Cây trồng phổ biến; vườn trồng mở rộng gây mất rừng ở một số nơi.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Nhiều khách sạn, phương tiện công cộng ở Đông Nam Á cấm mang sầu riêng vì mùi quá nồng.",
        ),
      ],
    ),
    BaiViet(
      ma: "sen",
      tom_tat: "Quốc hoa không chính thức của Việt Nam, ‘gần bùn mà chẳng hôi tanh mùi bùn’.",
      muc: [
        #(
          "Nhận dạng",
          "Lá tròn lớn vươn lên khỏi mặt nước, hoa hồng hoặc trắng, gương sen chứa hạt; thân rễ (ngó sen) có lỗ khí.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Ao hồ, đầm nước ngọt từ Ấn Độ, Đông Á tới bắc Úc.",
        ),
        #(
          "Đặc điểm sinh học",
          "Lá sen chống thấm nhờ cấu trúc nano trên bề mặt: giọt nước lăn đi mang theo bụi bẩn.",
        ),
        #(
          "Vai trò sinh thái",
          "Che bóng và làm mát mặt hồ, là nơi ở của cá, ếch, côn trùng.",
        ),
        #("Bảo tồn", "Được trồng rộng rãi."),
        #(
          "Có thể bạn chưa biết",
          "Hạt sen có thể nảy mầm sau hơn một nghìn năm: các nhà khoa học đã gieo thành công hạt sen cổ tìm thấy ở Trung Quốc.",
        ),
      ],
    ),
    BaiViet(
      ma: "seu-dau-do",
      tom_tat: "Loài chim biết bay cao lớn nhất thế giới, về Tràm Chim mỗi mùa khô.",
      muc: [
        #(
          "Nhận dạng",
          "Thân xám, đầu và phần trên cổ trần màu đỏ; đứng cao tới khoảng 1,8 m.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Ấn Độ, Nepal, Đông Nam Á và bắc Úc. Ở Việt Nam, sếu về Vườn quốc gia Tràm Chim (Đồng Tháp) và Kiên Giang vào mùa khô.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn củ năng, hạt, côn trùng, ếch nhái trên đầm lầy và ruộng lúa.",
        ),
        #(
          "Sinh sản",
          "Đôi sếu gắn bó lâu dài, nhảy múa tán tỉnh rất đẹp; mỗi lứa 1–2 trứng.",
        ),
        #(
          "Vai trò sinh thái",
          "Chỉ thị cho đất ngập nước còn lành mạnh, đặc biệt vùng có cỏ năng.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Mất đất ngập nước do chuyển sang trồng lúa, nuôi tôm. Số sếu về Tràm Chim giảm từ hàng nghìn con thập niên 1980 xuống chỉ còn vài con hoặc không con nào trong nhiều năm gần đây; Việt Nam đang hợp tác với Thái Lan để đưa sếu về thả lại.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Sếu đầu đỏ có thể cao ngang một người trưởng thành; chưa loài chim nào biết bay đứng cao hơn.",
        ),
      ],
    ),
    BaiViet(
      ma: "stegodon",
      tom_tat: "Voi cổ có ngà rất dài, từng sống khắp châu Á, kể cả Việt Nam.",
      muc: [
        #("Thời đại", "Từ khoảng 11 triệu năm trước đến cuối Pleistocene."),
        #(
          "Hình dáng",
          "Giống voi hiện đại; ngà dài, cong, hai ngà sát nhau đến mức vòi phải đặt sang một bên. Răng hàm có các gờ hình mái nhà.",
        ),
        #("Lối sống", "Ăn lá, cỏ trong rừng và đồng cỏ."),
        #(
          "Hoá thạch",
          "Rất phổ biến ở Nam và Đông Nam Á; răng Stegodon đã được tìm thấy trong nhiều hang động ở miền Bắc Việt Nam.",
        ),
        #(
          "Ý nghĩa",
          "Sống cùng thời với người cổ; trên các đảo như Flores, Stegodon tiến hoá thành dạng voi lùn.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Chúng tôi chưa có ảnh tự do của mẫu vật Stegodon.",
        ),
      ],
    ),
    BaiViet(
      ma: "sung",
      tom_tat: "Cây sung với chùm quả mọc trên thân, nguồn thức ăn ‘cứu đói’ của rừng nhiệt đới.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ thường xanh có nhựa mủ trắng; quả mọc thành chùm dày trên thân và cành lớn, chín chuyển đỏ.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Nam Á, Đông Nam Á tới bắc Úc; ven suối, ao hồ, làng xóm.",
        ),
        #(
          "Đặc điểm sinh học",
          "Ra quả nhiều lần mỗi năm, không đồng loạt. Cây chỉ thụ phấn được nhờ loài ong sung chuyên biệt.",
        ),
        #(
          "Vai trò sinh thái",
          "Là ‘loài then chốt’: khi các cây khác hết quả, sung vẫn nuôi chim hồng hoàng, dơi, khỉ, gấu.",
        ),
        #("Bảo tồn", "Phổ biến, hay được trồng quanh ao làng và đình chùa."),
        #(
          "Có thể bạn chưa biết",
          "Trong mâm ngũ quả ngày Tết miền Bắc, quả sung tượng trưng cho mong ước ‘sung túc’.",
        ),
      ],
    ),
    BaiViet(
      ma: "t-rex",
      tom_tat: "Khủng long bạo chúa, một trong những loài thú săn mồi lớn nhất từng sống trên cạn.",
      muc: [
        #("Thời đại", "Cuối kỷ Phấn trắng, khoảng 68–66 triệu năm trước."),
        #(
          "Hình dáng",
          "Dài khoảng 12 m, nặng khoảng 8 tấn; đầu to với răng hình chuối dài tới 30 cm (kể cả chân răng); tay ngắn có hai ngón.",
        ),
        #(
          "Lối sống",
          "Kẻ săn mồi và ăn xác; con mồi gồm Triceratops, Edmontosaurus. Lực cắn đủ nghiền xương.",
        ),
        #(
          "Hoá thạch",
          "Miền tây Bắc Mỹ (Montana, Nam Dakota, Wyoming...). Bộ xương ‘Sue’ ở Chicago là một trong những bộ đầy đủ nhất.",
        ),
        #(
          "Ý nghĩa",
          "Là một trong những loài khủng long cuối cùng trước khi tiểu hành tinh rơi xuống Chicxulub.",
        ),
        #(
          "Có thể bạn chưa biết",
          "T. rex sống gần thời của chúng ta hơn là gần thời của khủng long Stegosaurus.",
        ),
      ],
    ),
    BaiViet(
      ma: "te-giac-java",
      tom_tat: "Một trong những loài thú lớn hiếm nhất Trái Đất; cá thể cuối cùng ở Việt Nam bị bắn chết năm 2010.",
      muc: [
        #(
          "Nhận dạng",
          "Tê giác một sừng, da xám có những nếp gấp lớn trông như áo giáp. Sừng ngắn, con cái thường không có sừng.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Xưa kia sống khắp Đông Nam Á, kể cả Việt Nam; nay chỉ còn một quần thể duy nhất ở Vườn quốc gia Ujung Kulon, cực tây đảo Java (Indonesia).",
        ),
        #(
          "Tập tính và thức ăn",
          "Sống đơn độc trong rừng rậm ẩm thấp, thích đầm lầy và vũng bùn. Ăn lá, chồi non, cành nhỏ và quả rụng, thường bẻ cây non để ăn phần ngọn.",
        ),
        #(
          "Sinh sản",
          "Sinh sản rất chậm: mỗi lứa một con, khoảng cách giữa hai lứa vài năm.",
        ),
        #(
          "Vai trò sinh thái",
          "Là loài ăn lá cỡ lớn, tê giác góp phần định hình thảm thực vật tầng thấp và phát tán hạt.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Bị săn lấy sừng suốt nhiều thế kỷ. Quần thể ở Cát Tiên (Việt Nam) được phát hiện lại năm 1988 nhưng biến mất hẳn sau khi con cuối cùng bị săn trộm năm 2010. Quần thể ở Java nhỏ, dễ tổn thương trước dịch bệnh, sóng thần hay núi lửa Krakatau gần đó.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Ảnh ở đây là hộp sọ trong bảo tàng: tê giác Java hoang dã cực khó chụp, phần lớn hình ảnh hiện nay đến từ bẫy ảnh tự động.",
        ),
      ],
    ),
    BaiViet(
      ma: "te-te",
      tom_tat: "Loài thú có vảy, cuộn tròn khi gặp nguy hiểm; là loài thú hoang bị buôn lậu nhiều nhất thế giới.",
      muc: [
        #(
          "Nhận dạng",
          "Toàn thân phủ vảy sừng màu nâu chồng lên nhau như vảy thông, bụng có lông thưa. Không có răng; lưỡi rất dài và dính.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Đông Nam Á: Myanmar, Thái Lan, Đông Dương, Malaysia, Indonesia, Philippines (một số đảo). Ở Việt Nam có ở rừng phía Nam.",
        ),
        #(
          "Tập tính và thức ăn",
          "Hoạt động ban đêm, sống đơn độc, leo cây được nhờ đuôi quấn. Ăn kiến và mối, dùng móng chân trước khoẻ để phá tổ.",
        ),
        #(
          "Sinh sản",
          "Mỗi lứa một con; con non bám vào gốc đuôi mẹ khi di chuyển.",
        ),
        #(
          "Vai trò sinh thái",
          "Một con tê tê có thể ăn hàng chục triệu con kiến, mối mỗi năm, giữ cân bằng quần thể côn trùng; việc đào tổ cũng làm đất tơi xốp.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Bị săn bắt để lấy vảy (theo quan niệm sai lầm là có tác dụng chữa bệnh) và thịt. Mọi loài tê tê đều thuộc Phụ lục I CITES từ năm 2017. Ở Việt Nam, Cúc Phương và tổ chức Save Vietnam's Wildlife cứu hộ và thả lại nhiều cá thể.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Vảy tê tê được làm từ keratin, giống chất tạo nên móng tay người: vì vậy không có tác dụng chữa bệnh như lời đồn.",
        ),
      ],
    ),
    BaiViet(
      ma: "thach-tung",
      tom_tat: "Loài thông đất nhỏ chứa huperzine A, chất được nghiên cứu trong điều trị suy giảm trí nhớ.",
      muc: [
        #(
          "Nhận dạng",
          "Cây thảo nhỏ mọc thành bụi, thân đứng phủ đầy lá nhỏ có răng cưa.",
        ),
        #("Phân bố và sinh cảnh", "Rừng ẩm núi cao ở Đông Á và Đông Nam Á."),
        #(
          "Đặc điểm sinh học",
          "Thuộc nhóm thạch tùng, sinh sản bằng bào tử; mọc rất chậm.",
        ),
        #("Vai trò sinh thái", "Là cây tầng thấp của rừng núi ẩm."),
        #(
          "Mối đe doạ và bảo tồn",
          "Bị thu hái nhiều để chiết huperzine A, nhiều nơi đã cạn kiệt.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Thạch tùng thuộc dòng thực vật có mạch cổ nhất còn sống: tổ tiên chúng từng là cây gỗ lớn trong rừng than đá.",
        ),
      ],
    ),
    BaiViet(
      ma: "thien-tue",
      tom_tat: "Loài tuế trông như cây cọ nhưng là họ hàng của thông, có từ thời khủng long.",
      muc: [
        #(
          "Nhận dạng",
          "Thân cột không phân nhánh, đỉnh mang vòng lá kép lông chim cứng; cây đực có nón lớn, cây cái mang hạt.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng thưa, núi đá ở Việt Nam, Lào, Thái Lan, Myanmar, đông bắc Ấn Độ.",
        ),
        #(
          "Đặc điểm sinh học",
          "Mọc rất chậm, sống lâu; rễ cộng sinh với vi khuẩn lam cố định đạm.",
        ),
        #(
          "Vai trò sinh thái",
          "Thuộc nhóm thực vật hạt trần cổ, từng là thức ăn của khủng long ăn cỏ.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Bị đào bán làm cây cảnh, mất sinh cảnh. IUCN xếp ở mức Sắp nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Hạt tuế có chất độc thần kinh; nhiều loài vẫn được người ăn sau khi chế biến kỹ.",
        ),
      ],
    ),
    BaiViet(
      ma: "thong-ba-la",
      tom_tat: "Loài thông của Đà Lạt, mỗi bó có ba lá kim.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ thẳng cao 30 m, lá kim mảnh mọc thành bó ba; quả nón hình trứng.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Từ đông bắc Ấn Độ qua Myanmar, Thái Lan tới Việt Nam, Philippines; ở Việt Nam nổi tiếng nhất ở Lâm Đồng.",
        ),
        #(
          "Đặc điểm sinh học",
          "Ưa sáng, mọc nhanh trên đất nghèo; chịu được cháy nhẹ.",
        ),
        #(
          "Vai trò sinh thái",
          "Tạo nên rừng thông thưa trên cao nguyên, nơi sống của nhiều loài chim, sóc.",
        ),
        #("Bảo tồn", "Phổ biến; được trồng rộng rãi lấy gỗ và nhựa thông."),
        #(
          "Có thể bạn chưa biết",
          "Đếm số lá trong một bó là cách đơn giản để phân biệt thông ba lá với thông hai lá.",
        ),
      ],
    ),
    BaiViet(
      ma: "thong-hai-la-det",
      tom_tat: "Loài thông độc nhất vô nhị: lá kim dẹt và rộng như lá tre, chỉ có ở Việt Nam.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ cao tới 40 m; lá dẹt mọc từng đôi, rộng vài mm, khác hẳn lá kim tròn của các loài thông khác.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng núi ở Lâm Đồng, Khánh Hoà, Ninh Thuận (Bidoup – Núi Bà, Hòn Bà).",
        ),
        #(
          "Đặc điểm sinh học",
          "Mọc xen trong rừng lá rộng thường xanh, vươn cao vượt tán.",
        ),
        #(
          "Vai trò sinh thái",
          "Là loài thông ‘cổ’ nhất của chi Pinus, giúp các nhà khoa học hiểu lịch sử tiến hoá của thông.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Khai thác gỗ và mất rừng; IUCN xếp ở mức Sắp nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Loài được đặt tên theo nhà thực vật học Pháp François Krempf.",
        ),
      ],
    ),
    BaiViet(
      ma: "thong-nuoc",
      tom_tat: "Loài thông rụng lá sống trong nước, chỉ còn vài trăm cây ngoài tự nhiên ở Đắk Lắk.",
      muc: [
        #(
          "Nhận dạng",
          "Cây lá kim rụng lá; gốc phình to, xung quanh mọc rễ thở nhô lên khỏi mặt nước như đầu gối.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Đầm lầy nước ngọt; ngoài tự nhiên chỉ còn ở Đắk Lắk (Việt Nam), một ít ở Lào và Nam Trung Quốc.",
        ),
        #(
          "Đặc điểm sinh học",
          "Sống được trong đất ngập nước quanh năm; lá chuyển đỏ nâu trước khi rụng.",
        ),
        #(
          "Vai trò sinh thái",
          "Là ‘hoá thạch sống’ của nhóm thực vật từng phân bố rộng khắp bắc bán cầu thời Đệ Tam.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Đầm lầy bị tháo nước làm ruộng, cháy, và cây không tái sinh tự nhiên. IUCN xếp ở mức Cực kỳ nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Ở Trung Quốc người ta trồng thông nước rất nhiều làm cảnh, nhưng gần như không còn cây hoang dã.",
        ),
      ],
    ),
    BaiViet(
      ma: "titanoboa",
      tom_tat: "Loài rắn lớn nhất từng biết đến, dài khoảng 13 m.",
      muc: [
        #(
          "Thời đại",
          "Thế Paleocene, khoảng 60–58 triệu năm trước, ngay sau khi khủng long tuyệt chủng.",
        ),
        #(
          "Hình dáng",
          "Dài khoảng 12–13 m, nặng hơn một tấn; họ hàng gần của trăn Nam Mỹ (boa).",
        ),
        #(
          "Lối sống",
          "Sống trong rừng mưa và sông nước nóng ẩm, có lẽ ăn cá và cá sấu.",
        ),
        #("Hoá thạch", "Mỏ than Cerrejón ở Colombia."),
        #(
          "Ý nghĩa",
          "Rắn là động vật biến nhiệt, nên kích thước khổng lồ của Titanoboa cho thấy khí hậu khi đó nóng hơn hiện nay.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Chúng tôi chưa có ảnh tự do của mẫu vật Titanoboa.",
        ),
      ],
    ),
    BaiViet(
      ma: "trai-ly",
      tom_tat: "Cây gỗ quý thuộc họ Bứa, mọc ở rừng ẩm miền Bắc, gỗ bền chịu nước.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ thường xanh, có nhựa vàng khi cắt vỏ; lá dày, mọc đối.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng núi đá vôi và rừng ẩm ở Bắc Việt Nam (Cúc Phương, Ninh Bình, Hoà Bình) và Nam Trung Quốc.",
        ),
        #(
          "Đặc điểm sinh học",
          "Cây sinh trưởng chậm, gỗ rất cứng và bền, xưa dùng đóng thuyền, làm cột đình.",
        ),
        #(
          "Vai trò sinh thái",
          "Là cây tầng cao của rừng già, quả là thức ăn của nhiều loài chim, thú.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Khai thác gỗ quá mức khiến cây lớn còn rất ít; có trong Sách Đỏ Việt Nam.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Cùng chi với cây măng cụt và cây bứa: chi Garcinia.",
        ),
      ],
    ),
    BaiViet(
      ma: "tram-huong",
      tom_tat: "Cây dó bầu: khi bị thương, gỗ tiết nhựa thơm tạo ra trầm hương, loại gỗ đắt nhất thế giới.",
      muc: [
        #(
          "Nhận dạng",
          "Cây gỗ vừa, vỏ xám nhạt dễ bóc thành dải, lá hình mũi mác, quả nang hình trứng.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Rừng ẩm Đông Dương và Thái Lan. Ở Việt Nam, Khánh Hoà và Quảng Nam nổi tiếng về trầm.",
        ),
        #(
          "Đặc điểm sinh học",
          "Gỗ dó bình thường trắng và nhẹ; chỉ khi bị thương và nhiễm nấm, cây tiết nhựa để tự vệ, sau nhiều năm mới tạo thành trầm.",
        ),
        #("Vai trò sinh thái", "Là cây tầng giữa của rừng nhiệt đới ẩm."),
        #(
          "Mối đe doạ và bảo tồn",
          "Bị chặt hạ để tìm trầm, cả những cây không có trầm. IUCN xếp ở mức Cực kỳ nguy cấp; trầm trồng bằng cách cấy nấm đang thay thế dần trầm tự nhiên.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Kỳ nam là loại trầm hiếm và quý nhất, từng là cống phẩm của các triều đình.",
        ),
      ],
    ),
    BaiViet(
      ma: "tran-dat",
      tom_tat: "Một trong những loài trăn lớn nhất thế giới, đã trở thành loài xâm hại ở Florida.",
      muc: [
        #(
          "Nhận dạng",
          "Có thể dài 5 m hoặc hơn; màu nâu vàng với những mảng nâu sẫm viền đen trông như mảnh ghép.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Từ Ấn Độ, Nam Trung Quốc tới Đông Nam Á, gần nước: đầm lầy, ven sông, rừng.",
        ),
        #(
          "Tập tính và thức ăn",
          "Phục kích, quấn chặt để làm con mồi ngạt thở rồi nuốt chửng: chim, thú nhỏ đến hoẵng, lợn.",
        ),
        #(
          "Sinh sản",
          "Con cái quấn quanh ổ trứng và co cơ để toả nhiệt ấp trứng.",
        ),
        #(
          "Vai trò sinh thái",
          "Kẻ săn mồi lớn; ngược lại, ở Everglades (Mỹ), trăn thả ra từ người nuôi đã làm suy giảm mạnh các loài thú bản địa.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Săn lấy da, thịt và mất sinh cảnh. IUCN xếp ở mức Sắp nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Một con trăn đất có thể nhịn ăn nhiều tháng sau khi nuốt một con mồi lớn.",
        ),
      ],
    ),
    BaiViet(
      ma: "trau",
      tom_tat: "Bạn của nhà nông Việt, được thuần hoá từ trâu rừng châu Á từ hàng nghìn năm trước.",
      muc: [
        #(
          "Nhận dạng",
          "Thân to, da xám đen ít lông, sừng cong hình lưỡi liềm hướng ra sau. Một số con có màu da hồng nhạt (trâu bạc).",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Nuôi khắp Nam Á, Đông Nam Á, Trung Quốc, cả Ai Cập, Ý, Brazil. Tổ tiên hoang dã (Bubalus arnee) nay chỉ còn ít ở Ấn Độ, Nepal, Thái Lan, Campuchia.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ăn cỏ, rơm rạ; vì ít tuyến mồ hôi nên rất thích đầm mình trong bùn nước để giải nhiệt và chống côn trùng.",
        ),
        #("Sinh sản", "Mang thai khoảng 10–11 tháng, mỗi lứa một nghé."),
        #(
          "Vai trò sinh thái",
          "Trong ruộng lúa truyền thống, trâu vừa cày kéo vừa cho phân bón; vũng đầm của trâu là chỗ ở của nhiều loài thuỷ sinh nhỏ.",
        ),
        #(
          "Bảo tồn",
          "Trâu nhà không bị đe doạ, nhưng nhiều giống trâu bản địa đang ít dần khi máy cày thay thế sức kéo.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Có hai nhóm trâu nhà: trâu đầm lầy (phổ biến ở Việt Nam, dùng cày kéo) và trâu sông (Ấn Độ, Ý), nuôi lấy sữa làm phô mai mozzarella.",
        ),
      ],
    ),
    BaiViet(
      ma: "tre-gai",
      tom_tat: "Loài tre có gai, ‘luỹ tre làng’ bao quanh làng quê Việt.",
      muc: [
        #("Nhận dạng", "Mọc thành bụi dày, thân cao 15–25 m, cành có gai nhọn."),
        #(
          "Phân bố và sinh cảnh",
          "Ấn Độ, Sri Lanka, Đông Nam Á; trồng quanh làng, ven sông.",
        ),
        #(
          "Đặc điểm sinh học",
          "Lớn rất nhanh, măng vươn cao hàng chục cm mỗi ngày; ra hoa đồng loạt sau nhiều chục năm rồi chết.",
        ),
        #(
          "Vai trò sinh thái",
          "Chắn gió, giữ đất ven sông; măng là thức ăn của voi, bò tót, gấu.",
        ),
        #(
          "Bảo tồn",
          "Phổ biến; nhiều luỹ tre làng đang bị chặt khi làng mở rộng đường và nhà.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Tre ra hoa đồng loạt khiến hạt tre rụng nhiều, thường kéo theo dịch chuột bùng phát ở vùng núi.",
        ),
      ],
    ),
    BaiViet(
      ma: "voi",
      tom_tat: "Loài thú trên cạn lớn nhất châu Á, kỹ sư của rừng nhiệt đới.",
      muc: [
        #(
          "Nhận dạng",
          "Nhỏ hơn voi châu Phi, tai nhỏ hơn và đỉnh đầu có hai bướu. Chỉ phần lớn con đực có ngà dài; con cái không có hoặc có ngà rất ngắn. Một con trưởng thành nặng khoảng 3–5 tấn.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Ấn Độ, Sri Lanka, Nepal, Myanmar, Thái Lan, Lào, Campuchia, Malaysia, Indonesia và một số vùng ở Trung Quốc, Việt Nam. Ở Việt Nam chỉ còn những đàn nhỏ ở Đắk Lắk, Đồng Nai, Nghệ An, Quảng Nam.",
        ),
        #(
          "Tập tính và thức ăn",
          "Sống thành đàn mẫu hệ do một con cái lớn tuổi dẫn đầu; con đực trưởng thành thường đi riêng. Ăn cỏ, lá, vỏ cây, tre, quả với lượng rất lớn mỗi ngày và cần nguồn nước thường xuyên.",
        ),
        #(
          "Sinh sản",
          "Mang thai khoảng 22 tháng, dài nhất trong các loài thú; mỗi lần thường sinh một con, cách nhau vài năm. Tốc độ sinh sản thấp khiến quần thể hồi phục rất chậm.",
        ),
        #(
          "Vai trò sinh thái",
          "Voi mở đường mòn, tạo khoảng trống trong rừng, đào hố tìm nước và phát tán hạt những cây có quả lớn mà ít loài khác nuốt nổi.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Mất và chia cắt sinh cảnh dẫn tới xung đột người – voi, săn lấy ngà và bắt voi con. IUCN xếp ở mức Nguy cấp; Việt Nam có các khu bảo tồn voi ở Đồng Nai và Đắk Lắk cùng chương trình thay voi cưỡi du lịch bằng mô hình thân thiện.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Vòi voi có hàng chục nghìn bó cơ và không có xương, đủ khéo để nhặt một hạt lạc nhưng cũng đủ khoẻ để nhổ cả cây non.",
        ),
      ],
    ),
    BaiViet(
      ma: "voi-ma-mut",
      tom_tat: "Voi ma mút lông xoăn của Kỷ băng hà, những con cuối cùng sống tới khoảng 4.000 năm trước.",
      muc: [
        #("Thời đại", "Khoảng 700 nghìn đến 4 nghìn năm trước."),
        #(
          "Hình dáng",
          "Cỡ voi châu Phi; bộ lông dài dày, tai nhỏ, đuôi ngắn để giữ nhiệt; ngà dài, cong xoắn.",
        ),
        #(
          "Lối sống",
          "Gặm cỏ trên thảo nguyên lạnh ‘mammoth steppe’ từ châu Âu tới Bắc Mỹ.",
        ),
        #(
          "Hoá thạch",
          "Nhiều xác đông lạnh còn cả da, lông, thịt ở Siberia; hàng trăm ngàn ngà ma mút nằm trong băng vĩnh cửu.",
        ),
        #(
          "Ý nghĩa",
          "Bị con người săn bắt và khí hậu ấm lên khiến tuyệt chủng; quần thể cuối cùng trên đảo Wrangel tồn tại tới khi Kim tự tháp Ai Cập đã được xây.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Voi ma mút có họ hàng gần với voi châu Á hơn là với voi châu Phi.",
        ),
      ],
    ),
    BaiViet(
      ma: "vooc-cat-ba",
      tom_tat: "Loài linh trưởng hiếm nhất Việt Nam: chỉ còn vài chục cá thể trên các vách núi đá vôi của đảo Cát Bà.",
      muc: [
        #(
          "Nhận dạng",
          "Lông thân đen tuyền, đầu và vai có ‘mũ’ lông vàng nhạt đến trắng; đuôi dài. Voọc con mới sinh có lông màu vàng cam rực rỡ, đổi dần sang màu đen trong vài tháng.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Chỉ có trên đảo Cát Bà (Hải Phòng), sống trên các vách và đỉnh núi đá vôi có rừng phủ.",
        ),
        #(
          "Tập tính và thức ăn",
          "Sống thành đàn nhỏ một đực nhiều cái, ngủ trong hang và hốc đá. Ăn chủ yếu lá non, cùng hoa, quả và vỏ cây.",
        ),
        #(
          "Sinh sản",
          "Mỗi lứa một con; các con cái trong đàn thường giúp nhau bế con non.",
        ),
        #(
          "Vai trò sinh thái",
          "Là loài ăn lá chuyên biệt trên núi đá vôi, góp phần phát tán hạt và cắt tỉa tán cây.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Bị săn trong quá khứ đã kéo số lượng xuống chỉ còn khoảng 50 con vào cuối thế kỷ 20. Nhờ chương trình bảo tồn ở Vườn quốc gia Cát Bà, các đàn được bảo vệ và số lượng đang tăng chậm. Mối lo hiện nay là du lịch, xây dựng và các đàn bị chia cắt khiến khó giao phối.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Voọc Cát Bà còn gọi là voọc đầu vàng; người Cát Bà xưa tin rằng cao nấu từ voọc là thuốc bổ, một quan niệm đã đẩy loài này tới bờ tuyệt chủng.",
        ),
      ],
    ),
    BaiViet(
      ma: "vooc-den-ma-trang",
      tom_tat: "Voọc đen tuyền với hai chòm ria trắng như bộ ria mép, sống ở núi đá vôi Đông Bắc.",
      muc: [
        #(
          "Nhận dạng",
          "Toàn thân đen bóng, chòm lông trắng kéo từ góc miệng tới tai, đỉnh đầu có mào lông nhọn.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Núi đá vôi ở Đông Bắc Việt Nam (Cao Bằng, Bắc Kạn, Lạng Sơn, Hà Giang) và Nam Trung Quốc.",
        ),
        #(
          "Tập tính và thức ăn",
          "Sống theo đàn, ngủ trong hang đá, ăn chủ yếu lá non, quả và hạt.",
        ),
        #("Sinh sản", "Mỗi lứa một con, lông con non màu vàng cam rực."),
        #(
          "Vai trò sinh thái",
          "Là loài đặc trưng của sinh cảnh karst, nơi có nhiều loài thực vật đặc hữu.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Săn bắt và mất rừng làm quần thể ở Việt Nam suy giảm mạnh, chỉ còn các đàn nhỏ rải rác.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Voọc đen má trắng được nuôi ở nhiều vườn thú châu Á và châu Âu; nhiều ảnh trong bộ sưu tập này chụp cá thể nuôi nhốt.",
        ),
      ],
    ),
    BaiViet(
      ma: "vooc-ha-tinh",
      tom_tat: "Voọc đen có vệt trắng chạy từ khoé miệng tới tai, sống ở vùng karst Quảng Bình – Hà Tĩnh.",
      muc: [
        #(
          "Nhận dạng",
          "Lông đen bóng, hai má có vệt trắng mảnh kéo dài tới mang tai. Đuôi rất dài.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Núi đá vôi ở Quảng Bình (Phong Nha – Kẻ Bàng), Hà Tĩnh và vùng giáp Lào.",
        ),
        #(
          "Tập tính và thức ăn",
          "Ngày kiếm ăn trên cây ven vách đá, đêm ngủ trong hang. Ăn lá, quả, hoa.",
        ),
        #("Sinh sản", "Mỗi lứa một con; con non lông vàng cam."),
        #(
          "Vai trò sinh thái",
          "Phát tán hạt, cắt tỉa tán cây trên các khối núi đá vôi.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Săn bắt và mất rừng; Phong Nha – Kẻ Bàng là nơi trú ẩn quan trọng nhất. IUCN xếp ở mức Nguy cấp.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Tên tiếng Anh ‘Hatinh langur’ gắn với tỉnh Hà Tĩnh, nơi mẫu vật đầu tiên được thu.",
        ),
      ],
    ),
    BaiViet(
      ma: "vooc-mong-trang",
      tom_tat: "Voọc đặc hữu Việt Nam với ‘chiếc quần soóc trắng’, sống trên núi đá vôi Ninh Bình.",
      muc: [
        #(
          "Nhận dạng",
          "Toàn thân đen, có hai vệt má trắng và mảng lông trắng lớn từ mông xuống đùi như mặc quần soóc. Đuôi dài, xù.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Chỉ có ở núi đá vôi miền Bắc: Ninh Bình, Hoà Bình, Thanh Hoá, Hà Nam. Khu bảo tồn Vân Long có quần thể lớn nhất.",
        ),
        #(
          "Tập tính và thức ăn",
          "Sống theo đàn nhỏ, ngủ trong hang đá, ăn lá non, chồi và quả.",
        ),
        #("Sinh sản", "Mỗi lứa một con; con non có màu vàng cam."),
        #(
          "Vai trò sinh thái",
          "Là loài ăn lá trên núi đá vôi, nơi thảm thực vật mỏng, nên rất nhạy cảm với khai thác đá và đốt rừng.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Săn bắt, khai thác đá vôi, du lịch thiếu kiểm soát. Nhờ Vân Long được bảo vệ, số lượng tại đây tăng dần.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Loài được đặt tên khoa học theo nhà động vật học người Pháp Jean Delacour.",
        ),
      ],
    ),
    BaiViet(
      ma: "vooc-mui-hech",
      tom_tat: "Linh trưởng đặc hữu miền Bắc Việt Nam, mũi hếch ngược lên và đôi môi hồng dày.",
      muc: [
        #(
          "Nhận dạng",
          "Lưng và tay chân màu đen, bụng và mặt trước màu kem nhạt; mũi hếch ngược, môi dày màu hồng. Con đực lớn hơn con cái.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Chỉ còn ở vài khu rừng núi đá vôi tại Tuyên Quang, Hà Giang (Khau Ca, Na Hang) và Bắc Kạn.",
        ),
        #(
          "Tập tính và thức ăn",
          "Sống thành đàn trên tán cây cao, ăn lá, quả, hạt và hoa. Ít khi xuống đất.",
        ),
        #(
          "Sinh sản",
          "Mỗi lứa một con; thông tin chi tiết còn ít vì loài rất khó quan sát.",
        ),
        #(
          "Vai trò sinh thái",
          "Là loài ăn lá và hạt trên tán rừng, góp phần định hình thảm thực vật của rừng núi đá vôi.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Từng bị săn bắn, nay chủ yếu đe doạ bởi mất rừng, làm thuỷ điện và chia cắt quần thể. Tổng số chỉ khoảng hơn một trăm cá thể; khu bảo tồn Khau Ca (Hà Giang) giữ quần thể lớn nhất.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Voọc mũi hếch thuộc cùng chi với voọc mũi hếch vàng ở Trung Quốc; tổ tiên chúng có lẽ phát triển mũi hếch để thích nghi với khí hậu lạnh.",
        ),
      ],
    ),
    BaiViet(
      ma: "vuon-cao-vit",
      tom_tat: "Một trong những loài vượn hiếm nhất thế giới, chỉ còn khoảng 100 cá thể ở biên giới Việt – Trung.",
      muc: [
        #(
          "Nhận dạng",
          "Con đực lông đen, có túm lông trên đầu; con cái màu vàng nhạt đến nâu, đỉnh đầu có mảng đen. Không có đuôi như mọi loài vượn.",
        ),
        #(
          "Phân bố và sinh cảnh",
          "Chỉ còn ở rừng núi đá vôi Trùng Khánh (Cao Bằng) và vùng giáp ranh Bang Lượng (Quảng Tây, Trung Quốc).",
        ),
        #(
          "Tập tính và thức ăn",
          "Sống theo nhóm gia đình nhỏ, di chuyển trên tán bằng cách đu tay. Ăn quả chín, lá non, hoa và côn trùng.",
        ),
        #("Sinh sản", "Mỗi lứa một con, khoảng cách giữa hai lứa vài năm."),
        #(
          "Vai trò sinh thái",
          "Là loài phát tán hạt quan trọng cho nhiều cây ăn quả trong rừng đá vôi.",
        ),
        #(
          "Mối đe doạ và bảo tồn",
          "Từng bị coi là đã tuyệt chủng, rồi được phát hiện lại năm 2002. Khu bảo tồn Vượn Cao vít được thành lập để bảo vệ; mối đe doạ lớn là phá rừng làm nương rẫy, lấy củi và chăn thả.",
        ),
        #(
          "Có thể bạn chưa biết",
          "Mỗi sáng sớm, các nhóm vượn hát ‘song ca’: con đực và con cái thay nhau hót để giữ lãnh thổ; các nhà khoa học đếm vượn bằng cách nghe tiếng hót.",
        ),
      ],
    ),
  ]
}

pub fn cua(ma: String) -> Result(BaiViet, Nil) {
  list.find(tat_ca(), fn(b) { b.ma == ma })
}
