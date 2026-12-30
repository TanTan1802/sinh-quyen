# 🌿 Sinh Quyển

Công cụ dòng lệnh để khám phá **động vật và thực vật, từ thời tiền sử tới Sách
Đỏ hôm nay**, tập trung vào Việt Nam. Viết bằng [**Gleam**](https://gleam.run):
một ngôn ngữ hàm, kiểu tĩnh, cú pháp gọn, biên dịch sang Erlang (BEAM) hoặc
JavaScript.

🌐 **Trang tương tác:** https://tantan1802.github.io/sinh-quyen/: mô phỏng chạy
ngay trong trình duyệt, 424 ảnh thật và bài viết cho 124 loài, dòng thời gian
538 triệu năm, đố vui nhận diện loài. Cài được như ứng dụng (PWA) và dùng được
khi mất mạng sau lần mở đầu (`docs/web/sw.js`).

| | |
|---|---|
| ![Thẻ Các loài: loài hôm nay và lưới ảnh](docs/chup/cac-loai.jpg) | ![Hồ sơ loài: bộ ảnh, bài viết, nguồn](docs/chup/ho-so.jpg) |
| ![Dòng thời gian sự sống 538 triệu năm](docs/chup/dong-thoi-gian.jpg) | ![Đố vui: đoán loài qua ảnh thật](docs/chup/do-vui.jpg) |
| ![Lưới 2 chiều: sóng xoắn ốc chuột – rắn](docs/chup/luoi.jpg) | |

**124 loài thuộc 3 giới**, gồm 103 loài đang sống (61 động vật, 36 thực vật,
6 nấm) và 21 sinh vật tiền sử, cùng **18 quan hệ cộng sinh, hợp tác, hội sinh
và thụ phấn**. Cùng với các "hóa thạch sống", dữ liệu có đại
diện cho cả 12 kỷ địa chất, từ Anomalocaris kỷ Cambri tới voi ma mút.

Ngoài lưới thức ăn chính (rừng mưa và đồng ruộng), dữ liệu có thêm **4 hệ sinh
thái đặc trưng** của Việt Nam, mỗi hệ là một lưới thức ăn con riêng:

| Hệ sinh thái | Sinh vật sản xuất | Ăn thực vật | Kẻ săn |
|---|---|---|---|
| Núi đá vôi (Vân Long, Phong Nha) | nghiến, trai lý | voọc mông trắng, voọc Hà Tĩnh, voọc đen má trắng | báo gấm |
| Rừng khộp Tây Nguyên | cỏ lau, dầu trà beng | nai, lợn rừng, công, mối | chó sói lửa, trăn đất, gấu chó |
| Rừng ngập mặn (Cần Giờ, U Minh) | đước, mắm trắng | cua ăn lá đước | khỉ đuôi dài, rái cá lông mũi, cò thìa, cá thòi lòi → cá sấu nước mặn |
| Biển (Côn Đảo) | cỏ biển | bò biển, rùa xanh | cá mập hổ |

Các hệ này không nối với nhau và không nối với lưới chính, vì chúng ở những
sinh cảnh khác nhau (có test kiểm tra). Nhờ vậy kết quả cũ của lưới chính giữ
nguyên. Mỗi hệ có ít nhất hai nguồn thức ăn ở gốc: bỏ đước thì cua vẫn còn
mắm, nên cây sung vẫn là tài nguyên then chốt số một.

**Giới Nấm** (`danh-sach nam`, `cay nam`): linh chi, nấm hương (hoại sinh), nấm
mối (cộng sinh với mối), đông trùng hạ thảo (ký sinh), nấm độc tán trắng (nấm
rễ). Nấm là sinh vật **phân giải**, không nằm trên chuỗi ăn.

Thêm cây quý hiếm (hoàng đàn Hữu Liên, thông hai lá dẹt, gõ đỏ, cẩm lai, dầu
rái), cây ăn thịt (nắp ấm), hai hóa thạch sống (thiên tuế, thạch tùng), các
loài độc đáo không có trong lưới (cu li nhỏ có nọc độc, cá mập voi, san hô)
và tiền sử (Ichthyostega, Glossopteris, thương long, Quetzalcoatlus, Titanoboa,
Megalodon).

| Chủ đề | Module | Câu hỏi trả lời được |
|---|---|---|
| Phân loại học | `phan_loai.gleam` | Vượn khổng lồ Gigantopithecus và vượn Cao vít gần nhau tới đâu? |
| Sinh thái học | `luoi_thuc_an.gleam` | Nếu cây sung biến mất, những loài nào bị kéo theo? |
| Động lực quần thể | `quan_the.gleam` | Rắn ráo và chuột đồng dao động theo chu kỳ bao lâu? Săn bắt làm gì với kẻ săn mồi? |
| Lưới thức ăn động | `luoi_dong.gleam` | Săn hổ thì cỏ tranh thay đổi ra sao? Bỏ diều hâu thì ai được lợi? |
| Tiền sử | `dia_chat.gleam` | T. rex có từng gặp tổ tiên cá sấu không? Kỷ Than Đá có những ai? |
| Bảo tồn | `bao_ton.gleam` | Mối đe dọa nào lớn nhất? Loài nào cần ưu tiên theo chỉ số EDGE? |
| Quần thể nhỏ | `gillespie.gleam` | 20 con vượn Cao vít, mỗi năm 5% có bão lớn: còn sống sau 100 năm không? |
| Cận huyết | `can_huyet.gleam` | 30 cá thể bị cô lập: cận huyết giết chúng nhanh cỡ nào, mấy cá thể nhập cư thì cứu được? |
| Mồi – kẻ săn ngẫu nhiên | `gillespie_san_moi.gleam` | Chu kỳ chuột – rắn sống mãi trên giấy; thật ra bao lâu thì một loài mất? |
| Nhiều mảnh sống | `manh_song.gleam` | Cùng 160 con chuột, 32 con rắn: một mảnh lớn hay 8 mảnh nhỏ nối nhau thì sống lâu hơn? |
| Lưới 2 chiều | `luoi_2d.gleam` | Trên một cánh đồng 60 × 60 mảnh, dao động của chuột và rắn tự xếp thành sóng xoắn ốc |
| Lưới ngẫu nhiên | `luoi_ngau_nhien.gleam` | Thêm may rủi sinh – tử: nhiễu phá vỡ xoắn ốc, hay sinh ra chúng? |
| Nguồn – hút | `nguon_hut.gleam` | Mảnh đông chuột chưa chắc quan trọng: phá mảnh nào thì cả vùng mất nhiều nhất? |
| Ổn định | `on_dinh_luoi.gleam` | Vì sao lưới thật ổn định dù lý thuyết ma trận ngẫu nhiên nói ngược lại? |

## 📷 Gương mặt các loài

Mỗi loài có một **bài viết chi tiết** và tới sáu **ảnh thật**: 424 ảnh cho 121 loài,
phần lớn do người quan sát ngoài thiên nhiên chia sẻ trên
[iNaturalist](https://www.inaturalist.org); hoá thạch thì có ảnh mẫu vật của Bảo tàng
Lịch sử Tự nhiên Smithsonian (CC0) và ảnh chụp mẫu trưng bày ở các bảo tàng khác trên Wikimedia Commons. Kèm liên kết Wikipedia và National Geographic.

- **Bài viết** (`docs/bai/*.json`, 124 bài): nhận dạng, phân bố và sinh cảnh,
  tập tính và thức ăn, sinh sản, vai trò sinh thái, mối đe doạ và bảo tồn, điều
  thú vị; loài tiền sử thì có thời đại, hình dáng, lối sống, nơi tìm thấy hoá
  thạch. Viết lại bằng tiếng Việt từ kiến thức phổ thông (Wikipedia, IUCN, Sách
  Đỏ Việt Nam); số liệu là ước lượng làm tròn, muốn chính xác hãy đọc nguồn gốc.
  `node scripts/tao_bai.mjs` sinh `src/sinh_quyen/du_lieu/bai_viet.gleam`.
- **Ảnh** lấy từ [bộ dữ liệu mở của iNaturalist](https://github.com/inaturalist/inaturalist-open-data)
  (lọc 294 triệu quan sát, 521 triệu ảnh theo mã loài), [Smithsonian Open Access](https://www.si.edu/openaccess)
  (ảnh mẫu vật hoá thạch, CC0, `scripts/inat/smithsonian.py`) và Wikimedia Commons. Chỉ nhận
  giấy phép Creative Commons: CC0, CC BY, CC BY-SA, và **CC BY-NC** (chỉ dùng phi
  thương mại; dự án này là dự án học tập). Tác giả, giấy phép, trang gốc của từng
  ảnh ghi trong `docs/anh/nguon.json`, trong lệnh `xem` và dưới ảnh trên trang web.
  Dùng lại ảnh thì phải giữ ghi công đó.
- Mọi ảnh đều được **duyệt bằng mắt**: bỏ ảnh dấu chân, phân, ảnh mờ hay con vật quá
  nhỏ, chọn tay trong `scripts/inat/chon_tay.json`. Loài khó gặp như sao la, tê giác
  Java chỉ có ảnh mẫu vật bảo tàng; 3 loài (bò xám, trai lý, Titanoboa) chưa có ảnh mở; ảnh nghiến là quan sát chưa được xác minh loài, có ghi rõ.
- **National Geographic** giữ bản quyền ảnh của họ, nên dự án chỉ dẫn đường
  liên kết tới bài viết (19 loài), không sao chép ảnh.
- Lấy lại: các bước trong `scripts/inat/` (`loc_obs.py` → `loc_anh.py` → `chon.py`
  → `gop.py`; ảnh hoá thạch từ Commons: `commons.py`), `node scripts/lay_natgeo.mjs`, rồi `node scripts/tao_anh.mjs` (sinh
  `src/sinh_quyen/du_lieu/anh.gleam` và bảng dưới đây) và `python3 scripts/tao_anh_nho.py`
  (ảnh thu nhỏ 360 px trong `docs/anh/nho/` cho lưới thẻ trên web, tải nhanh hơn).

```bash
gleam run -- xem ho        # hồ sơ, bài viết, rồi ảnh, tác giả, giấy phép, liên kết
```

Trang tương tác có thẻ **📷 Các loài**: mở đầu bằng **loài hôm nay** (đổi mỗi
ngày, kèm một điều thú vị từ bài viết), rồi lưới ảnh, lọc theo giới, Sách Đỏ, đặc
hữu, tìm theo tên; bấm một loài để xem hồ sơ, bộ ảnh (phím ← →), bài viết và nguồn.
Cuối thẻ là **dòng thời gian sự sống** 538,8 triệu năm (dùng `dia_chat.gleam`):
mỗi loài tiền sử và dòng dõi “hoá thạch sống” một vạch, kèm năm lần đại tuyệt chủng,
và công cụ “hai loài có từng sống cùng thời?” (như lệnh `cung-thoi`).
Trong hồ sơ, bấm tên loài ở mục "Ăn" / "Bị ăn bởi" để đi dọc chuỗi thức ăn; mỗi
hồ sơ có đường dẫn riêng, ví dụ
[#loai/sao-la](https://tantan1802.github.io/sinh-quyen/#loai/sao-la).

Thẻ **🎯 Đố vui** hỏi mười câu một lượt: nhìn ảnh thật, chọn đúng loài trong bốn
lựa chọn (các lựa chọn sai lấy từ cùng lớp nên không dễ), rồi đọc tóm tắt và mở
bài viết. Chọn nhóm: mọi loài, động vật, thực vật và nấm, loài Việt Nam bị đe
doạ, hay mẫu vật tiền sử; chế độ khó ẩn tên khoa học. Kỷ lục lưu trên máy.

Bấm một ảnh để đọc trang của loài đó ([mục lục 124 loài](docs/loai/README.md)): ảnh,
hồ sơ, bài viết và nguồn, đọc thẳng trên GitHub.

<!-- anh:bat-dau -->
<table>
<tr><td align="center" width="16%"><a href="docs/loai/ho.md"><img src="docs/anh/ho.jpg" width="120" alt="Hổ"><br><b>Hổ</b></a><br><i>Panthera tigris</i></td><td align="center" width="16%"><a href="docs/loai/bao-hoa-mai.md"><img src="docs/anh/bao-hoa-mai.jpg" width="120" alt="Báo hoa mai"><br><b>Báo hoa mai</b></a><br><i>Panthera pardus</i></td><td align="center" width="16%"><a href="docs/loai/gau-ngua.md"><img src="docs/anh/gau-ngua.jpg" width="120" alt="Gấu ngựa"><br><b>Gấu ngựa</b></a><br><i>Ursus thibetanus</i></td><td align="center" width="16%"><a href="docs/loai/voi.md"><img src="docs/anh/voi.jpg" width="120" alt="Voi châu Á"><br><b>Voi châu Á</b></a><br><i>Elephas maximus</i></td><td align="center" width="16%"><a href="docs/loai/te-giac-java.md"><img src="docs/anh/te-giac-java.jpg" width="120" alt="Tê giác Java"><br><b>Tê giác Java</b></a><br><i>Rhinoceros sondaicus</i></td><td align="center" width="16%"><a href="docs/loai/sao-la.md"><img src="docs/anh/sao-la.jpg" width="120" alt="Sao la"><br><b>Sao la</b></a><br><i>Pseudoryx nghetinhensis</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/bo-tot.md"><img src="docs/anh/bo-tot.jpg" width="120" alt="Bò tót"><br><b>Bò tót</b></a><br><i>Bos gaurus</i></td><td align="center" width="16%"><a href="docs/loai/trau.md"><img src="docs/anh/trau.jpg" width="120" alt="Trâu nhà"><br><b>Trâu nhà</b></a><br><i>Bubalus bubalis</i></td><td align="center" width="16%"><a href="docs/loai/huou-sao.md"><img src="docs/anh/huou-sao.jpg" width="120" alt="Hươu sao"><br><b>Hươu sao</b></a><br><i>Cervus nippon</i></td><td align="center" width="16%"><a href="docs/loai/mang-truong-son.md"><img src="docs/anh/mang-truong-son.jpg" width="120" alt="Mang Trường Sơn"><br><b>Mang Trường Sơn</b></a><br><i>Muntiacus truongsonensis</i></td><td align="center" width="16%"><a href="docs/loai/vooc-cat-ba.md"><img src="docs/anh/vooc-cat-ba.jpg" width="120" alt="Voọc Cát Bà"><br><b>Voọc Cát Bà</b></a><br><i>Trachypithecus poliocephalus</i></td><td align="center" width="16%"><a href="docs/loai/vooc-mui-hech.md"><img src="docs/anh/vooc-mui-hech.jpg" width="120" alt="Voọc mũi hếch"><br><b>Voọc mũi hếch</b></a><br><i>Rhinopithecus avunculus</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/cha-va-chan-nau.md"><img src="docs/anh/cha-va-chan-nau.jpg" width="120" alt="Chà vá chân nâu"><br><b>Chà vá chân nâu</b></a><br><i>Pygathrix nemaeus</i></td><td align="center" width="16%"><a href="docs/loai/vuon-cao-vit.md"><img src="docs/anh/vuon-cao-vit.jpg" width="120" alt="Vượn Cao vít"><br><b>Vượn Cao vít</b></a><br><i>Nomascus nasutus</i></td><td align="center" width="16%"><a href="docs/loai/chuot-dong.md"><img src="docs/anh/chuot-dong.jpg" width="120" alt="Chuột đồng"><br><b>Chuột đồng</b></a><br><i>Rattus argentiventer</i></td><td align="center" width="16%"><a href="docs/loai/te-te.md"><img src="docs/anh/te-te.jpg" width="120" alt="Tê tê Java"><br><b>Tê tê Java</b></a><br><i>Manis javanica</i></td><td align="center" width="16%"><a href="docs/loai/ga-loi-lam.md"><img src="docs/anh/ga-loi-lam.jpg" width="120" alt="Gà lôi lam mào trắng"><br><b>Gà lôi lam mào trắng</b></a><br><i>Lophura edwardsi</i></td><td align="center" width="16%"><a href="docs/loai/seu-dau-do.md"><img src="docs/anh/seu-dau-do.jpg" width="120" alt="Sếu đầu đỏ"><br><b>Sếu đầu đỏ</b></a><br><i>Antigone antigone</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/co-trang.md"><img src="docs/anh/co-trang.jpg" width="120" alt="Cò trắng"><br><b>Cò trắng</b></a><br><i>Egretta garzetta</i></td><td align="center" width="16%"><a href="docs/loai/dieu-hau.md"><img src="docs/anh/dieu-hau.jpg" width="120" alt="Diều hâu"><br><b>Diều hâu</b></a><br><i>Milvus migrans</i></td><td align="center" width="16%"><a href="docs/loai/rua-hoan-kiem.md"><img src="docs/anh/rua-hoan-kiem.jpg" width="120" alt="Giải Sin-hoe (Rùa Hồ Gươm)"><br><b>Giải Sin-hoe (Rùa Hồ Gươm)</b></a><br><i>Rafetus swinhoei</i></td><td align="center" width="16%"><a href="docs/loai/doi-moi.md"><img src="docs/anh/doi-moi.jpg" width="120" alt="Đồi mồi"><br><b>Đồi mồi</b></a><br><i>Eretmochelys imbricata</i></td><td align="center" width="16%"><a href="docs/loai/ca-sau-xiem.md"><img src="docs/anh/ca-sau-xiem.jpg" width="120" alt="Cá sấu Xiêm"><br><b>Cá sấu Xiêm</b></a><br><i>Crocodylus siamensis</i></td><td align="center" width="16%"><a href="docs/loai/ran-ho-mang-chua.md"><img src="docs/anh/ran-ho-mang-chua.jpg" width="120" alt="Rắn hổ mang chúa"><br><b>Rắn hổ mang chúa</b></a><br><i>Ophiophagus hannah</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/ran-rao.md"><img src="docs/anh/ran-rao.jpg" width="120" alt="Rắn ráo"><br><b>Rắn ráo</b></a><br><i>Ptyas korros</i></td><td align="center" width="16%"><a href="docs/loai/ech-dong.md"><img src="docs/anh/ech-dong.jpg" width="120" alt="Ếch đồng"><br><b>Ếch đồng</b></a><br><i>Hoplobatrachus rugulosus</i></td><td align="center" width="16%"><a href="docs/loai/ca-chep.md"><img src="docs/anh/ca-chep.jpg" width="120" alt="Cá chép"><br><b>Cá chép</b></a><br><i>Cyprinus carpio</i></td><td align="center" width="16%"><a href="docs/loai/sam.md"><img src="docs/anh/sam.jpg" width="120" alt="Sam ba gai"><br><b>Sam ba gai</b></a><br><i>Tachypleus tridentatus</i></td><td align="center" width="16%"><a href="docs/loai/chau-chau.md"><img src="docs/anh/chau-chau.jpg" width="120" alt="Châu chấu"><br><b>Châu chấu</b></a><br><i>Locusta migratoria</i></td><td align="center" width="16%"><a href="docs/loai/kien-vang.md"><img src="docs/anh/kien-vang.jpg" width="120" alt="Kiến vàng"><br><b>Kiến vàng</b></a><br><i>Oecophylla smaragdina</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/ong-mat.md"><img src="docs/anh/ong-mat.jpg" width="120" alt="Ong nội"><br><b>Ong nội</b></a><br><i>Apis cerana</i></td><td align="center" width="16%"><a href="docs/loai/nghien.md"><img src="docs/anh/nghien.jpg" width="120" alt="Nghiến"><br><b>Nghiến</b></a><br><i>Excentrodendron tonkinense</i></td><td align="center" width="16%"><a href="docs/loai/vooc-mong-trang.md"><img src="docs/anh/vooc-mong-trang.jpg" width="120" alt="Voọc mông trắng"><br><b>Voọc mông trắng</b></a><br><i>Trachypithecus delacouri</i></td><td align="center" width="16%"><a href="docs/loai/vooc-ha-tinh.md"><img src="docs/anh/vooc-ha-tinh.jpg" width="120" alt="Voọc Hà Tĩnh"><br><b>Voọc Hà Tĩnh</b></a><br><i>Trachypithecus hatinhensis</i></td><td align="center" width="16%"><a href="docs/loai/vooc-den-ma-trang.md"><img src="docs/anh/vooc-den-ma-trang.jpg" width="120" alt="Voọc đen má trắng"><br><b>Voọc đen má trắng</b></a><br><i>Trachypithecus francoisi</i></td><td align="center" width="16%"><a href="docs/loai/cu-li-nho.md"><img src="docs/anh/cu-li-nho.jpg" width="120" alt="Cu li nhỏ"><br><b>Cu li nhỏ</b></a><br><i>Nycticebus pygmaeus</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/bao-gam.md"><img src="docs/anh/bao-gam.jpg" width="120" alt="Báo gấm"><br><b>Báo gấm</b></a><br><i>Neofelis nebulosa</i></td><td align="center" width="16%"><a href="docs/loai/co-lau.md"><img src="docs/anh/co-lau.jpg" width="120" alt="Cỏ lau"><br><b>Cỏ lau</b></a><br><i>Saccharum spontaneum</i></td><td align="center" width="16%"><a href="docs/loai/dau-tra-beng.md"><img src="docs/anh/dau-tra-beng.jpg" width="120" alt="Dầu trà beng"><br><b>Dầu trà beng</b></a><br><i>Dipterocarpus obtusifolius</i></td><td align="center" width="16%"><a href="docs/loai/nai.md"><img src="docs/anh/nai.jpg" width="120" alt="Nai"><br><b>Nai</b></a><br><i>Rusa unicolor</i></td><td align="center" width="16%"><a href="docs/loai/heo-rung.md"><img src="docs/anh/heo-rung.jpg" width="120" alt="Lợn rừng"><br><b>Lợn rừng</b></a><br><i>Sus scrofa</i></td><td align="center" width="16%"><a href="docs/loai/cong.md"><img src="docs/anh/cong.jpg" width="120" alt="Công"><br><b>Công</b></a><br><i>Pavo muticus</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/moi.md"><img src="docs/anh/moi.jpg" width="120" alt="Mối đất"><br><b>Mối đất</b></a><br><i>Odontotermes formosanus</i></td><td align="center" width="16%"><a href="docs/loai/gau-cho.md"><img src="docs/anh/gau-cho.jpg" width="120" alt="Gấu chó"><br><b>Gấu chó</b></a><br><i>Helarctos malayanus</i></td><td align="center" width="16%"><a href="docs/loai/cho-soi-lua.md"><img src="docs/anh/cho-soi-lua.jpg" width="120" alt="Chó sói lửa"><br><b>Chó sói lửa</b></a><br><i>Cuon alpinus</i></td><td align="center" width="16%"><a href="docs/loai/tran-dat.md"><img src="docs/anh/tran-dat.jpg" width="120" alt="Trăn đất"><br><b>Trăn đất</b></a><br><i>Python bivittatus</i></td><td align="center" width="16%"><a href="docs/loai/mam-trang.md"><img src="docs/anh/mam-trang.jpg" width="120" alt="Mắm trắng"><br><b>Mắm trắng</b></a><br><i>Avicennia marina</i></td><td align="center" width="16%"><a href="docs/loai/cua-la-duoc.md"><img src="docs/anh/cua-la-duoc.jpg" width="120" alt="Cua ăn lá đước"><br><b>Cua ăn lá đước</b></a><br><i>Episesarma versicolor</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/khi-duoi-dai.md"><img src="docs/anh/khi-duoi-dai.jpg" width="120" alt="Khỉ đuôi dài"><br><b>Khỉ đuôi dài</b></a><br><i>Macaca fascicularis</i></td><td align="center" width="16%"><a href="docs/loai/rai-ca-long-mui.md"><img src="docs/anh/rai-ca-long-mui.jpg" width="120" alt="Rái cá lông mũi"><br><b>Rái cá lông mũi</b></a><br><i>Lutra sumatrana</i></td><td align="center" width="16%"><a href="docs/loai/co-thia.md"><img src="docs/anh/co-thia.jpg" width="120" alt="Cò thìa"><br><b>Cò thìa</b></a><br><i>Platalea minor</i></td><td align="center" width="16%"><a href="docs/loai/ca-thoi-loi.md"><img src="docs/anh/ca-thoi-loi.jpg" width="120" alt="Cá thòi lòi"><br><b>Cá thòi lòi</b></a><br><i>Periophthalmodon schlosseri</i></td><td align="center" width="16%"><a href="docs/loai/ca-sau-nuoc-man.md"><img src="docs/anh/ca-sau-nuoc-man.jpg" width="120" alt="Cá sấu nước mặn"><br><b>Cá sấu nước mặn</b></a><br><i>Crocodylus porosus</i></td><td align="center" width="16%"><a href="docs/loai/co-bien.md"><img src="docs/anh/co-bien.jpg" width="120" alt="Cỏ biển"><br><b>Cỏ biển</b></a><br><i>Enhalus acoroides</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/bo-bien.md"><img src="docs/anh/bo-bien.jpg" width="120" alt="Bò biển"><br><b>Bò biển</b></a><br><i>Dugong dugon</i></td><td align="center" width="16%"><a href="docs/loai/rua-xanh.md"><img src="docs/anh/rua-xanh.jpg" width="120" alt="Rùa xanh"><br><b>Rùa xanh</b></a><br><i>Chelonia mydas</i></td><td align="center" width="16%"><a href="docs/loai/ca-map-ho.md"><img src="docs/anh/ca-map-ho.jpg" width="120" alt="Cá mập hổ"><br><b>Cá mập hổ</b></a><br><i>Galeocerdo cuvier</i></td><td align="center" width="16%"><a href="docs/loai/ca-map-voi.md"><img src="docs/anh/ca-map-voi.jpg" width="120" alt="Cá mập voi"><br><b>Cá mập voi</b></a><br><i>Rhincodon typus</i></td><td align="center" width="16%"><a href="docs/loai/san-ho.md"><img src="docs/anh/san-ho.jpg" width="120" alt="San hô sừng hươu"><br><b>San hô sừng hươu</b></a><br><i>Acropora muricata</i></td><td align="center" width="16%"><a href="docs/loai/lua.md"><img src="docs/anh/lua.jpg" width="120" alt="Lúa"><br><b>Lúa</b></a><br><i>Oryza sativa</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/tre-gai.md"><img src="docs/anh/tre-gai.jpg" width="120" alt="Tre gai"><br><b>Tre gai</b></a><br><i>Bambusa bambos</i></td><td align="center" width="16%"><a href="docs/loai/co-tranh.md"><img src="docs/anh/co-tranh.jpg" width="120" alt="Cỏ tranh"><br><b>Cỏ tranh</b></a><br><i>Imperata cylindrica</i></td><td align="center" width="16%"><a href="docs/loai/co-nang.md"><img src="docs/anh/co-nang.jpg" width="120" alt="Năng kim"><br><b>Năng kim</b></a><br><i>Eleocharis ochrostachys</i></td><td align="center" width="16%"><a href="docs/loai/lan-hai-hong.md"><img src="docs/anh/lan-hai-hong.jpg" width="120" alt="Lan hài hồng"><br><b>Lan hài hồng</b></a><br><i>Paphiopedilum delenatii</i></td><td align="center" width="16%"><a href="docs/loai/sung.md"><img src="docs/anh/sung.jpg" width="120" alt="Sung"><br><b>Sung</b></a><br><i>Ficus racemosa</i></td><td align="center" width="16%"><a href="docs/loai/sen.md"><img src="docs/anh/sen.jpg" width="120" alt="Sen"><br><b>Sen</b></a><br><i>Nelumbo nucifera</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/rau-muong.md"><img src="docs/anh/rau-muong.jpg" width="120" alt="Rau muống"><br><b>Rau muống</b></a><br><i>Ipomoea aquatica</i></td><td align="center" width="16%"><a href="docs/loai/lim-xanh.md"><img src="docs/anh/lim-xanh.jpg" width="120" alt="Lim xanh"><br><b>Lim xanh</b></a><br><i>Erythrophleum fordii</i></td><td align="center" width="16%"><a href="docs/loai/tram-huong.md"><img src="docs/anh/tram-huong.jpg" width="120" alt="Trầm hương (Dó bầu)"><br><b>Trầm hương (Dó bầu)</b></a><br><i>Aquilaria crassna</i></td><td align="center" width="16%"><a href="docs/loai/sam-ngoc-linh.md"><img src="docs/anh/sam-ngoc-linh.jpg" width="120" alt="Sâm Ngọc Linh"><br><b>Sâm Ngọc Linh</b></a><br><i>Panax vietnamensis</i></td><td align="center" width="16%"><a href="docs/loai/duoc.md"><img src="docs/anh/duoc.jpg" width="120" alt="Đước"><br><b>Đước</b></a><br><i>Rhizophora apiculata</i></td><td align="center" width="16%"><a href="docs/loai/po-mu.md"><img src="docs/anh/po-mu.jpg" width="120" alt="Pơ mu"><br><b>Pơ mu</b></a><br><i>Fokienia hodginsii</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/bach-vang.md"><img src="docs/anh/bach-vang.jpg" width="120" alt="Bách vàng"><br><b>Bách vàng</b></a><br><i>Xanthocyparis vietnamensis</i></td><td align="center" width="16%"><a href="docs/loai/thong-nuoc.md"><img src="docs/anh/thong-nuoc.jpg" width="120" alt="Thông nước (Thủy tùng)"><br><b>Thông nước (Thủy tùng)</b></a><br><i>Glyptostrobus pensilis</i></td><td align="center" width="16%"><a href="docs/loai/thong-ba-la.md"><img src="docs/anh/thong-ba-la.jpg" width="120" alt="Thông ba lá"><br><b>Thông ba lá</b></a><br><i>Pinus kesiya</i></td><td align="center" width="16%"><a href="docs/loai/bach-qua.md"><img src="docs/anh/bach-qua.jpg" width="120" alt="Bạch quả (Ginkgo)"><br><b>Bạch quả (Ginkgo)</b></a><br><i>Ginkgo biloba</i></td><td align="center" width="16%"><a href="docs/loai/duong-xi.md"><img src="docs/anh/duong-xi.jpg" width="120" alt="Dương xỉ diều hâu"><br><b>Dương xỉ diều hâu</b></a><br><i>Pteridium aquilinum</i></td><td align="center" width="16%"><a href="docs/loai/reu-nuoc.md"><img src="docs/anh/reu-nuoc.jpg" width="120" alt="Rêu nước"><br><b>Rêu nước</b></a><br><i>Sphagnum palustre</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/hoang-dan.md"><img src="docs/anh/hoang-dan.jpg" width="120" alt="Hoàng đàn Hữu Liên"><br><b>Hoàng đàn Hữu Liên</b></a><br><i>Cupressus tonkinensis</i></td><td align="center" width="16%"><a href="docs/loai/thong-hai-la-det.md"><img src="docs/anh/thong-hai-la-det.jpg" width="120" alt="Thông hai lá dẹt"><br><b>Thông hai lá dẹt</b></a><br><i>Pinus krempfii</i></td><td align="center" width="16%"><a href="docs/loai/go-do.md"><img src="docs/anh/go-do.jpg" width="120" alt="Gõ đỏ"><br><b>Gõ đỏ</b></a><br><i>Afzelia xylocarpa</i></td><td align="center" width="16%"><a href="docs/loai/cam-lai.md"><img src="docs/anh/cam-lai.jpg" width="120" alt="Cẩm lai"><br><b>Cẩm lai</b></a><br><i>Dalbergia oliveri</i></td><td align="center" width="16%"><a href="docs/loai/dau-rai.md"><img src="docs/anh/dau-rai.jpg" width="120" alt="Dầu rái"><br><b>Dầu rái</b></a><br><i>Dipterocarpus alatus</i></td><td align="center" width="16%"><a href="docs/loai/nap-am.md"><img src="docs/anh/nap-am.jpg" width="120" alt="Nắp ấm"><br><b>Nắp ấm</b></a><br><i>Nepenthes mirabilis</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/thien-tue.md"><img src="docs/anh/thien-tue.jpg" width="120" alt="Thiên tuế"><br><b>Thiên tuế</b></a><br><i>Cycas pectinata</i></td><td align="center" width="16%"><a href="docs/loai/thach-tung.md"><img src="docs/anh/thach-tung.jpg" width="120" alt="Thạch tùng răng cưa"><br><b>Thạch tùng răng cưa</b></a><br><i>Huperzia serrata</i></td><td align="center" width="16%"><a href="docs/loai/linh-chi.md"><img src="docs/anh/linh-chi.jpg" width="120" alt="Nấm linh chi"><br><b>Nấm linh chi</b></a><br><i>Ganoderma lucidum</i></td><td align="center" width="16%"><a href="docs/loai/nam-huong.md"><img src="docs/anh/nam-huong.jpg" width="120" alt="Nấm hương"><br><b>Nấm hương</b></a><br><i>Lentinula edodes</i></td><td align="center" width="16%"><a href="docs/loai/nam-moi.md"><img src="docs/anh/nam-moi.jpg" width="120" alt="Nấm mối"><br><b>Nấm mối</b></a><br><i>Termitomyces eurrhizus</i></td><td align="center" width="16%"><a href="docs/loai/dong-trung-ha-thao.md"><img src="docs/anh/dong-trung-ha-thao.jpg" width="120" alt="Đông trùng hạ thảo"><br><b>Đông trùng hạ thảo</b></a><br><i>Cordyceps militaris</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/nam-doc-tan-trang.md"><img src="docs/anh/nam-doc-tan-trang.jpg" width="120" alt="Nấm độc tán trắng"><br><b>Nấm độc tán trắng</b></a><br><i>Amanita verna</i></td><td align="center" width="16%"><a href="docs/loai/sau-rieng.md"><img src="docs/anh/sau-rieng.jpg" width="120" alt="Sầu riêng"><br><b>Sầu riêng</b></a><br><i>Durio zibethinus</i></td><td align="center" width="16%"><a href="docs/loai/chuoi-rung.md"><img src="docs/anh/chuoi-rung.jpg" width="120" alt="Chuối rừng"><br><b>Chuối rừng</b></a><br><i>Musa acuminata</i></td><td align="center" width="16%"><a href="docs/loai/buoi.md"><img src="docs/anh/buoi.jpg" width="120" alt="Bưởi"><br><b>Bưởi</b></a><br><i>Citrus maxima</i></td><td align="center" width="16%"><a href="docs/loai/ong-sung.md"><img src="docs/anh/ong-sung.jpg" width="120" alt="Ong sung"><br><b>Ong sung</b></a><br><i>Ceratosolen fusciceps</i></td><td align="center" width="16%"><a href="docs/loai/doi-mat-hang.md"><img src="docs/anh/doi-mat-hang.jpg" width="120" alt="Dơi ăn mật hang"><br><b>Dơi ăn mật hang</b></a><br><i>Eonycteris spelaea</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/doi-cho-canh-ngan.md"><img src="docs/anh/doi-cho-canh-ngan.jpg" width="120" alt="Dơi chó cánh ngắn"><br><b>Dơi chó cánh ngắn</b></a><br><i>Cynopterus sphinx</i></td><td align="center" width="16%"><a href="docs/loai/chim-hut-mat.md"><img src="docs/anh/chim-hut-mat.jpg" width="120" alt="Hút mật đỏ"><br><b>Hút mật đỏ</b></a><br><i>Aethopyga siparaja</i></td><td align="center" width="16%"><a href="docs/loai/chim-hong-hoang.md"><img src="docs/anh/chim-hong-hoang.jpg" width="120" alt="Hồng hoàng"><br><b>Hồng hoàng</b></a><br><i>Buceros bicornis</i></td><td align="center" width="16%"><a href="docs/loai/ruoi-gia-ong.md"><img src="docs/anh/ruoi-gia-ong.jpg" width="120" alt="Ruồi giả ong"><br><b>Ruồi giả ong</b></a><br><i>Episyrphus balteatus</i></td><td align="center" width="16%"><a href="docs/loai/nam-re-lan.md"><img src="docs/anh/nam-re-lan.jpg" width="120" alt="Nấm rễ lan"><br><b>Nấm rễ lan</b></a><br><i>Tulasnella calospora</i></td><td align="center" width="16%"><a href="docs/loai/bo-ba-thuy.md"><img src="docs/anh/bo-ba-thuy.jpg" width="120" alt="Bọ ba thùy"><br><b>Bọ ba thùy</b></a><br><i>Paradoxides paradoxissimus</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/cooksonia.md"><img src="docs/anh/cooksonia.jpg" width="120" alt="Cooksonia"><br><b>Cooksonia</b></a><br><i>Cooksonia pertoni</i></td><td align="center" width="16%"><a href="docs/loai/dunkleosteus.md"><img src="docs/anh/dunkleosteus.jpg" width="120" alt="Cá giáp Dunkleosteus"><br><b>Cá giáp Dunkleosteus</b></a><br><i>Dunkleosteus terrelli</i></td><td align="center" width="16%"><a href="docs/loai/archaeopteris.md"><img src="docs/anh/archaeopteris.jpg" width="120" alt="Archaeopteris"><br><b>Archaeopteris</b></a><br><i>Archaeopteris hibernica</i></td><td align="center" width="16%"><a href="docs/loai/lepidodendron.md"><img src="docs/anh/lepidodendron.jpg" width="120" alt="Cây vảy (Lepidodendron)"><br><b>Cây vảy (Lepidodendron)</b></a><br><i>Lepidodendron aculeatum</i></td><td align="center" width="16%"><a href="docs/loai/meganeura.md"><img src="docs/anh/meganeura.jpg" width="120" alt="Chuồn chuồn khổng lồ Meganeura"><br><b>Chuồn chuồn khổng lồ Meganeura</b></a><br><i>Meganeura monyi</i></td><td align="center" width="16%"><a href="docs/loai/dimetrodon.md"><img src="docs/anh/dimetrodon.jpg" width="120" alt="Dimetrodon"><br><b>Dimetrodon</b></a><br><i>Dimetrodon limbatus</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/plateosaurus.md"><img src="docs/anh/plateosaurus.jpg" width="120" alt="Plateosaurus"><br><b>Plateosaurus</b></a><br><i>Plateosaurus engelhardti</i></td><td align="center" width="16%"><a href="docs/loai/archaeopteryx.md"><img src="docs/anh/archaeopteryx.jpg" width="120" alt="Chim thủy tổ (Archaeopteryx)"><br><b>Chim thủy tổ (Archaeopteryx)</b></a><br><i>Archaeopteryx lithographica</i></td><td align="center" width="16%"><a href="docs/loai/t-rex.md"><img src="docs/anh/t-rex.jpg" width="120" alt="Khủng long bạo chúa (T. rex)"><br><b>Khủng long bạo chúa (T. rex)</b></a><br><i>Tyrannosaurus rex</i></td><td align="center" width="16%"><a href="docs/loai/paraceratherium.md"><img src="docs/anh/paraceratherium.jpg" width="120" alt="Tê giác khổng lồ Paraceratherium"><br><b>Tê giác khổng lồ Paraceratherium</b></a><br><i>Paraceratherium transouralicum</i></td><td align="center" width="16%"><a href="docs/loai/gigantopithecus.md"><img src="docs/anh/gigantopithecus.jpg" width="120" alt="Vượn khổng lồ Gigantopithecus"><br><b>Vượn khổng lồ Gigantopithecus</b></a><br><i>Gigantopithecus blacki</i></td><td align="center" width="16%"><a href="docs/loai/stegodon.md"><img src="docs/anh/stegodon.jpg" width="120" alt="Voi cổ Stegodon"><br><b>Voi cổ Stegodon</b></a><br><i>Stegodon orientalis</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/voi-ma-mut.md"><img src="docs/anh/voi-ma-mut.jpg" width="120" alt="Voi ma mút lông xoăn"><br><b>Voi ma mút lông xoăn</b></a><br><i>Mammuthus primigenius</i></td><td align="center" width="16%"><a href="docs/loai/anomalocaris.md"><img src="docs/anh/anomalocaris.jpg" width="120" alt="Anomalocaris"><br><b>Anomalocaris</b></a><br><i>Anomalocaris canadensis</i></td><td align="center" width="16%"><a href="docs/loai/ichthyostega.md"><img src="docs/anh/ichthyostega.jpg" width="120" alt="Ichthyostega"><br><b>Ichthyostega</b></a><br><i>Ichthyostega stensioei</i></td><td align="center" width="16%"><a href="docs/loai/mosasaurus.md"><img src="docs/anh/mosasaurus.jpg" width="120" alt="Thương long"><br><b>Thương long</b></a><br><i>Mosasaurus hoffmannii</i></td><td align="center" width="16%"><a href="docs/loai/quetzalcoatlus.md"><img src="docs/anh/quetzalcoatlus.jpg" width="120" alt="Quetzalcoatlus"><br><b>Quetzalcoatlus</b></a><br><i>Quetzalcoatlus northropi</i></td><td align="center" width="16%"><a href="docs/loai/megalodon.md"><img src="docs/anh/megalodon.jpg" width="120" alt="Cá mập Megalodon"><br><b>Cá mập Megalodon</b></a><br><i>Otodus megalodon</i></td></tr>
<tr><td align="center" width="16%"><a href="docs/loai/glossopteris.md"><img src="docs/anh/glossopteris.jpg" width="120" alt="Glossopteris"><br><b>Glossopteris</b></a><br><i>Glossopteris browniana</i></td></tr>
</table>

<details><summary>Tác giả và giấy phép của 424 ảnh (121 loài)</summary>

**Hổ**: [1](https://commons.wikimedia.org/wiki/File:HML_8946_(final).jpg) Himel140, CC BY-SA 4.0; [2](https://www.inaturalist.org/photos/1826212) Kiloueka (@kiloueka), CC BY-NC; [3](https://www.inaturalist.org/photos/1826208) Kiloueka (@kiloueka), CC BY-NC; [4](https://www.inaturalist.org/photos/304833803) Vivek Patel (@vivek_patel), CC BY-NC; [5](https://www.inaturalist.org/photos/1826218) Kiloueka (@kiloueka), CC BY-NC · **Báo hoa mai**: [1](https://www.inaturalist.org/photos/30850975) Ivan Khh (@ivankhh), CC BY-NC; [2](https://www.inaturalist.org/photos/381046177) Chris Sanders (@cdsanders), CC BY-NC; [3](https://www.inaturalist.org/photos/467075183) Chris Rehberg | Sydney Birding (@sydneybirding), CC BY-NC · **Gấu ngựa**: [1](https://www.inaturalist.org/photos/84760288) Luca Napelo (@nappe89), CC BY; [2](https://www.inaturalist.org/photos/535305810) Juggree Chobchai (@juggree_chobchai), CC BY-NC; [3](https://www.inaturalist.org/photos/92934895) Sandipan Das (@sandipan2001), CC BY; [4](https://www.inaturalist.org/photos/260388897) Maryse (@rollier), CC BY-NC · **Voi châu Á**: [1](https://www.inaturalist.org/photos/5782059) Giverny (@givernykate), CC BY-NC; [2](https://www.inaturalist.org/photos/32079659) Tiara Putri Kusuma (@tiaraputrik), CC BY-NC; [3](https://www.inaturalist.org/photos/4101120) Floyd A. Reed (@floydreed), CC BY · **Tê giác Java**: [1](https://www.inaturalist.org/photos/631796122) Niran Anurakpongsathorn (@niran_anurakpongsathorn), CC BY-NC · **Sao la**: [1](https://www.inaturalist.org/photos/318196) James Hardcastle (@surfbirder), CC BY; [2](https://www.inaturalist.org/photos/318197) James Hardcastle (@surfbirder), CC BY · **Bò tót**: [1](https://www.inaturalist.org/photos/47634273) Sushant More (@sushantmore), CC0; [2](https://www.inaturalist.org/photos/23828198) Ashwin Srinivasan (@ash2016), CC BY; [3](https://www.inaturalist.org/photos/98267502) Ansil B.R. (@ansilbr), CC BY; [4](https://www.inaturalist.org/photos/32811662) Harshad Sharma (@hiway), CC BY · **Trâu nhà**: [1](https://www.inaturalist.org/photos/71976630) B. P. White (@brentwhite1213), CC BY-SA; [2](https://www.inaturalist.org/photos/87831702) Thomas Galewski (@galewski), CC BY; [3](https://www.inaturalist.org/photos/12954513) Austin 0201 (@austin0201), CC BY; [4](https://www.inaturalist.org/photos/60068630) Christoph Moning (@christoph_moning), CC BY · **Hươu sao**: [1](https://www.inaturalist.org/photos/1150351) harum.koh (@harumkoh), CC BY-SA; [2](https://www.inaturalist.org/photos/58256932) James Preston Tetlow (@jamestetlow), CC BY-NC; [3](https://www.inaturalist.org/photos/31156145) Dennis White (@yawwhite), CC0; [4](https://www.inaturalist.org/photos/77043355) onkelgino, CC BY-NC · **Mang Trường Sơn**: [1](https://www.inaturalist.org/photos/630927122) pfaucher, CC BY-NC; [2](https://www.inaturalist.org/photos/630854717) the_taxanaut, CC BY-NC · **Voọc Cát Bà**: [1](https://www.inaturalist.org/photos/334509474) uzifix, CC BY-NC; [2](https://www.inaturalist.org/photos/503144785) Gregoire Dubois (@gregoiredubois), CC BY-NC; [3](https://www.inaturalist.org/photos/588382255) Royle Safaris (@roylesafaris), CC BY-NC; [4](https://www.inaturalist.org/photos/105144835) hainanbrian, CC BY-NC · **Voọc mũi hếch**: [1](https://www.inaturalist.org/photos/345368518) Royle Safaris (@roylesafaris), CC BY-NC; [2](https://www.inaturalist.org/photos/70494550) mark_spence, CC BY-NC · **Chà vá chân nâu**: [1](https://www.inaturalist.org/photos/530059728) Chris Oldnall (@chris_joldnall), CC BY-SA; [2](https://www.inaturalist.org/photos/99593716) Long Vu (@longvu_cbes), CC BY; [3](https://www.inaturalist.org/photos/365027497) Chris Oldnall (@chris_joldnall), CC BY-SA; [4](https://www.inaturalist.org/photos/563589333) the_taxanaut, CC BY-NC · **Vượn Cao vít**: [1](https://www.inaturalist.org/photos/265907245) huangmingpan (@huangmp), CC BY-NC · **Chuột đồng**: [1](https://www.inaturalist.org/photos/251736773) Jan Ebr &amp; Ivana Ebrová (@opisska), CC BY; [2](https://www.inaturalist.org/photos/356964584) Sam Hambly (@hamsambly), CC BY-NC; [3](https://www.inaturalist.org/photos/356964575) Sam Hambly (@hamsambly), CC BY-NC · **Tê tê Java**: [1](https://www.inaturalist.org/photos/155302540) Binturong27 (@binturong27), CC BY-NC; [2](https://www.inaturalist.org/photos/101596) Firman (@myfier), CC BY; [3](https://www.inaturalist.org/photos/54208886) Nadège Lanau (@rimba), CC BY-NC; [4](https://www.inaturalist.org/photos/599491363) Kwok Wai Chan (@kwok_wai1), CC BY-NC · **Gà lôi lam mào trắng**: [1](https://www.inaturalist.org/photos/470533260) Nico Hernandez (@nickmaz), CC BY; [2](https://www.inaturalist.org/photos/232136189) Se Lena (@se1), CC BY; [3](https://www.inaturalist.org/photos/421835941) Chalon Boesel (@chalon9), CC BY-NC; [4](https://www.inaturalist.org/photos/321554315) rubenbc, CC BY-NC · **Sếu đầu đỏ**: [1](https://www.inaturalist.org/photos/29045326) Julien Renoult (@jujurenoult), CC BY; [2](https://www.inaturalist.org/photos/235932975) Greg Tasney (@gregtasney), CC BY-SA · **Cò trắng**: [1](https://www.inaturalist.org/photos/2781173) Duarte Frade (@duarte), CC BY; [2](https://www.inaturalist.org/photos/3895030) Julien Renoult (@jujurenoult), CC BY; [3](https://www.inaturalist.org/photos/554681) Sterling Sheehy (@sterling), CC BY; [4](https://www.inaturalist.org/photos/2854284) Duarte Frade (@duarte), CC BY · **Diều hâu**: [1](https://www.inaturalist.org/photos/4058089) Martin Grimm (@martingrimm), CC BY-NC; [2](https://www.inaturalist.org/photos/462362) Sterling Sheehy (@sterling), CC BY; [3](https://www.inaturalist.org/photos/322412) Sterling Sheehy (@sterling), CC BY · **Giải Sin-hoe (Rùa Hồ Gươm)**: [1](https://www.inaturalist.org/photos/520742454) 李俊衡 (@adenia_jun), CC BY-NC; [2](https://www.inaturalist.org/photos/371625589) shiguangshi, CC BY-NC; [3](https://www.inaturalist.org/photos/428031999) chrisrobert, CC BY-NC; [4](https://www.inaturalist.org/photos/520742496) 李俊衡 (@adenia_jun), CC BY-NC · **Đồi mồi**: [1](https://www.inaturalist.org/photos/2683461) BJ Smit (@bjsmit), CC BY; [2](https://www.inaturalist.org/photos/90006) BJ Smit (@bjsmit), CC BY; [3](https://www.inaturalist.org/photos/12616763) Richard Poort (@rpoort), CC BY; [4](https://www.inaturalist.org/photos/3427566) João Pedro Silva (@jpsilva), CC BY-NC · **Cá sấu Xiêm**: [1](https://www.inaturalist.org/photos/597417898) James Hunt (@james1203), CC BY; [2](https://www.inaturalist.org/photos/250228515) Sergey Birds-n-roll (@birds_n_roll), CC BY-NC; [3](https://www.inaturalist.org/photos/596535678) Next Continent: Wildlife, Photography and Natural History Tours (@nextcontinenttours), CC BY-NC; [4](https://www.inaturalist.org/photos/42296591) Yuzefovich Alexander (@alexanderyuz), CC BY-NC · **Rắn hổ mang chúa**: [1](https://www.inaturalist.org/photos/307874053) Daniel Liepack (@daniel_liepack), CC BY-NC; [2](https://www.inaturalist.org/photos/364031794) Vivek.N.Rathod (@vivek32), CC BY-NC-SA; [3](https://www.inaturalist.org/photos/278152097) thebladedbird, CC BY-NC; [4](https://www.inaturalist.org/photos/615997897) Robinp24 (@robinpring), CC BY-NC · **Rắn ráo**: [1](https://www.inaturalist.org/photos/49568346) Rohit (@rohitmg), CC BY-SA; [2](https://www.inaturalist.org/photos/102022908) Gerard Chartier (@geechartier), CC BY; [3](https://www.inaturalist.org/photos/166753843) Chris Oldnall (@chris_joldnall), CC BY-SA · **Ếch đồng**: [1](https://www.inaturalist.org/photos/43261) kogia, CC BY-NC; [2](https://www.inaturalist.org/photos/34700602) wangleeping, CC BY-NC; [3](https://www.inaturalist.org/photos/49863035) Andrew Pierce (@andrewpierce), CC BY-NC; [4](https://www.inaturalist.org/photos/161276439) Liu JimFood (@liujimfood), CC BY-NC · **Cá chép**: [1](https://www.inaturalist.org/photos/3133121) hummer56, CC BY-NC; [2](https://www.inaturalist.org/photos/4248285) Joelle Belmonte (@joelle), CC BY-NC; [3](https://www.inaturalist.org/photos/1658468) Alfonso Gutiérrez Aldana (@poncho), CC BY-NC; [4](https://www.inaturalist.org/photos/155163) Tim Hite (@hitefamily), CC BY · **Sam ba gai**: [1](https://www.inaturalist.org/photos/413853666) 曾昱承 Yu-Cheng Zeng (@forestmimi), CC BY; [2](https://www.inaturalist.org/photos/38484780) shau mag (@shuimag), CC BY-NC; [3](https://www.inaturalist.org/photos/224498149) Andrew Lai (@andrewlai530), CC BY; [4](https://www.inaturalist.org/photos/578931027) zixuan, CC BY-NC · **Châu chấu**: [1](https://www.inaturalist.org/photos/26297475) Benoit NABHOLZ (@benoitnabholz), CC BY-SA; [2](https://www.inaturalist.org/photos/32260704) Uwe Schneehagen (@schneehagen), CC BY-SA; [3](https://www.inaturalist.org/photos/11785659) Benoit NABHOLZ (@benoitnabholz), CC BY-SA; [4](https://www.inaturalist.org/photos/39319630) Crebassa Jason (@crebassa), CC0 · **Kiến vàng**: [1](https://www.inaturalist.org/photos/13505316) Kristof Zyskowski (@kristofz), CC BY; [2](https://www.inaturalist.org/photos/5945742) Ryan McMinds (@rmcminds), CC BY; [3](https://www.inaturalist.org/photos/2491210) Lek Khauv (@lek), CC BY; [4](https://www.inaturalist.org/photos/710468) Vijay Barve (@vijaybarve), CC0 · **Ong nội**: [1](https://www.inaturalist.org/photos/18544041) budak (@budak), CC BY-NC; [2](https://www.inaturalist.org/photos/12600517) patrickc, CC BY · **Nghiến**: [1](https://www.inaturalist.org/photos/620816709) 王以悉 (@yixiwang), CC BY-NC; [2](https://www.inaturalist.org/photos/509979963) niveum, CC BY-NC; [3](https://www.inaturalist.org/photos/509979939) niveum, CC BY-NC · **Voọc mông trắng**: [1](https://www.inaturalist.org/photos/451551989) Huey (@hueyl), CC BY; [2](https://www.inaturalist.org/photos/581604706) Nathan Ruser (@nrg800), CC BY; [3](https://www.inaturalist.org/photos/613913855) Russ Namitz (@russnamitz), CC0; [4](https://www.inaturalist.org/photos/99592476) Long Vu (@longvu_cbes), CC BY · **Voọc Hà Tĩnh**: [1](https://www.inaturalist.org/photos/637138522) the_taxanaut, CC BY-NC; [2](https://www.inaturalist.org/photos/529684202) Jacques Turner-Moss (@jactm), CC BY-NC · **Voọc đen má trắng**: [1](https://www.inaturalist.org/photos/148866174) Nat Panda (@redpandacat), CC BY-NC-SA; [2](https://www.inaturalist.org/photos/554210800) Royle Safaris (@roylesafaris), CC BY-NC; [3](https://www.inaturalist.org/photos/625527723) Matthew Inabinett (@matthewinabinett), CC BY · **Cu li nhỏ**: [1](https://www.inaturalist.org/photos/568797599) Next Continent: Wildlife, Photography and Natural History Tours (@nextcontinenttours), CC BY-NC; [2](https://www.inaturalist.org/photos/99592661) Long Vu (@longvu_cbes), CC BY; [3](https://www.inaturalist.org/photos/231423238) Yuzefovich Alexander (@alexanderyuz), CC BY-NC; [4](https://www.inaturalist.org/photos/652111434) Thành Phan (@thanhphan47), CC BY-NC · **Báo gấm**: [1](https://www.inaturalist.org/photos/604099194) Aparajita Datta (@aparajita_datta), CC BY-NC; [2](https://www.inaturalist.org/photos/157727495) Woraphot Bunkhwamdi (@woraphot), CC BY-NC; [3](https://www.inaturalist.org/photos/340876090) Ethan Gilham (@ethangilham), CC BY-NC; [4](https://www.inaturalist.org/photos/183336702) Diogo Sebastião (@diogo_sebas), CC BY-NC · **Cỏ lau**: [1](https://www.inaturalist.org/photos/176101911) Kevin Faccenda (@kevinfaccenda), CC BY; [2](https://www.inaturalist.org/photos/222182630) liushengyu (@liushengyu), CC BY-NC; [3](https://www.inaturalist.org/photos/163335417) 陳界良 (@chiehliangchen), CC BY-NC; [4](https://www.inaturalist.org/photos/207096987) Hong (@doggy0406), CC BY-NC · **Dầu trà beng**: [1](https://www.inaturalist.org/photos/606542990) Libertad_Jiangtao (@libertad_jiangtao), CC BY-NC; [2](https://www.inaturalist.org/photos/135675967) Thanyarat Sukruan (@thanyarat_bo), CC BY-NC; [3](https://www.inaturalist.org/photos/627973190) Kuo-Hsiang Chien (@kuohsiang), CC BY-NC; [4](https://www.inaturalist.org/photos/606543799) Libertad_Jiangtao (@libertad_jiangtao), CC BY-NC · **Nai**: [1](https://www.inaturalist.org/photos/70380188) scaup, CC BY; [2](https://www.inaturalist.org/photos/52318) Ken-ichi Ueda (@kueda), CC BY; [3](https://www.inaturalist.org/photos/15894403) Richard Fuller (@rich_fuller), CC0; [4](https://www.inaturalist.org/photos/62835999) John Brew (@brewbooks), CC BY · **Lợn rừng**: [1](https://www.inaturalist.org/photos/1674894) Mark (@markkir), CC BY-NC; [2](https://www.inaturalist.org/photos/1961157) Hamid Ghanavi (@hamidhrg), CC BY-NC; [3](https://www.inaturalist.org/photos/6096395) Grace Shen (@graceshen), CC BY-NC · **Công**: [1](https://www.inaturalist.org/photos/344725333) Tristan Jobin (@ziggypop74), CC BY; [2](https://www.inaturalist.org/photos/459437689) Andreas Christian Yudhistira (@andreaschristian), CC BY; [3](https://www.inaturalist.org/photos/468356935) Guy Babineau (@guy23), CC BY; [4](https://www.inaturalist.org/photos/588049468) egorbirder, CC BY · **Mối đất**: [1](https://www.inaturalist.org/photos/355969053) Licheng Shih (@papilioshih), CC BY; [2](https://www.inaturalist.org/photos/173059863) Licheng Shih (@papilioshih), CC BY · **Gấu chó**: [1](https://www.inaturalist.org/photos/84760320) Luca Napelo (@nappe89), CC BY; [2](https://www.inaturalist.org/photos/2895462) dpadley, CC BY-NC; [3](https://www.inaturalist.org/photos/8254442) portioid (@portioid), CC BY; [4](https://www.inaturalist.org/photos/196484674) jpbuenorodrigues, CC BY-NC · **Chó sói lửa**: [1](https://www.inaturalist.org/photos/487071728) Luciano Massa (@lucianomassa), CC BY; [2](https://www.inaturalist.org/photos/487071731) Luciano Massa (@lucianomassa), CC BY; [3](https://www.inaturalist.org/photos/224468651) Morten Ross (@morten), CC BY; [4](https://www.inaturalist.org/photos/224468270) Morten Ross (@morten), CC BY · **Trăn đất**: [1](https://www.inaturalist.org/photos/56087430) Wayne Fidler (@wayne_fidler), CC BY-NC; [2](https://www.inaturalist.org/photos/145171119) Parinya Pawangkhanant (@parinyaherp), CC BY-NC; [3](https://www.inaturalist.org/photos/105043571) Rajib Rudra Tariang (@rajibrudratariang), CC BY-NC · **Mắm trắng**: [1](https://www.inaturalist.org/photos/34781889) Tony Rebelo (@tonyrebelo), CC BY-SA; [2](https://www.inaturalist.org/photos/1769408) Lek Khauv (@lek), CC BY; [3](https://www.inaturalist.org/photos/42378908) Thibaud Aronson (@thibaudaronson), CC BY-SA; [4](https://www.inaturalist.org/photos/19265177) Tony Rebelo (@tonyrebelo), CC BY-SA · **Cua ăn lá đước**: [1](https://www.inaturalist.org/photos/249957542) Axl P. (@axl_), CC BY-NC; [2](https://www.inaturalist.org/photos/306439585) mai_tati, CC BY-NC; [3](https://www.inaturalist.org/photos/256736103) Soh Kam Yung (@sohkamyung), CC BY-NC · **Khỉ đuôi dài**: [1](https://www.inaturalist.org/photos/3349252) Julien Renoult (@jujurenoult), CC BY; [2](https://www.inaturalist.org/photos/7933122) budak (@budak), CC BY-NC; [3](https://www.inaturalist.org/photos/3542125) Carissa G (@carissaaa), CC BY-NC; [4](https://www.inaturalist.org/photos/11596199) John Dumbacher (@johndumbacher), CC BY-NC · **Rái cá lông mũi**: [1](https://www.inaturalist.org/photos/571702164) Dixon Lau (@dixonlau), CC BY-NC; [2](https://www.inaturalist.org/photos/422644607) Stefanie De Win (@stefanie_de_win), CC BY-NC; [3](https://www.inaturalist.org/photos/607916603) Dixon Lau (@dixonlau), CC BY-NC; [4](https://www.inaturalist.org/photos/624808569) Dixon Lau (@dixonlau), CC BY-NC · **Cò thìa**: [1](https://www.inaturalist.org/photos/39032350) Tatsutomo Chin (@tatsutomo), CC BY; [2](https://www.inaturalist.org/photos/39507653) Tatsutomo Chin (@tatsutomo), CC BY; [3](https://www.inaturalist.org/photos/39111609) Tatsutomo Chin (@tatsutomo), CC BY; [4](https://www.inaturalist.org/photos/57688333) Salomine Falck (@salominefalck), CC BY-NC · **Cá thòi lòi**: [1](https://www.inaturalist.org/photos/93763067) Jiro Iguchi (@jiroiguchi), CC BY; [2](https://www.inaturalist.org/photos/102603617) Muhd Nasry (@birdnasfern), CC BY-NC; [3](https://www.inaturalist.org/photos/24004177) mike_hoit, CC BY-NC; [4](https://www.inaturalist.org/photos/60120216) Franz Anthony (@franzanth), CC BY · **Cá sấu nước mặn**: [1](https://www.inaturalist.org/photos/23222940) coenobita, CC BY; [2](https://www.inaturalist.org/photos/33534651) Rolf Lawrenz (@rlawrenz), CC BY; [3](https://www.inaturalist.org/photos/44276779) Thibaud Aronson (@thibaudaronson), CC BY-SA; [4](https://www.inaturalist.org/photos/47781698) Andrew Thornhill (@andrew_thornhill), CC BY · **Cỏ biển**: [1](https://www.inaturalist.org/photos/307362206) budak (@budak), CC BY-NC; [2](https://www.inaturalist.org/photos/21869549) budak (@budak), CC BY-NC; [3](https://www.inaturalist.org/photos/154934640) Binturong27 (@binturong27), CC BY-NC · **Bò biển**: [1](https://www.inaturalist.org/photos/340447312) Tom Heijnen (@tomheijnen), CC BY; [2](https://www.inaturalist.org/photos/449434788) Philip Precey (@philip_precey), CC0; [3](https://www.inaturalist.org/photos/9229323) melianie_max_and_asker, CC BY; [4](https://www.inaturalist.org/photos/432997840) guillaumecalcagni, CC BY-NC · **Rùa xanh**: [1](https://www.inaturalist.org/photos/259824) Brian Gratwicke (@briangratwicke), CC BY; [2](https://www.inaturalist.org/photos/239593) Rusty (@crusty), CC BY; [3](https://www.inaturalist.org/photos/437200) Juan Cruzado Cortés (@juancruzado), CC BY-SA; [4](https://www.inaturalist.org/photos/90649) BJ Smit (@bjsmit), CC BY · **Cá mập hổ**: [1](https://www.inaturalist.org/photos/293163766) Vsevolod Rudyi (@ruseva), CC BY; [2](https://www.inaturalist.org/photos/8006805) Mark Rosenstein (@maractwin), CC BY-NC; [3](https://www.inaturalist.org/photos/92190638) Adam Cohen (@cohen), CC BY; [4](https://www.inaturalist.org/photos/8036545) Mark Rosenstein (@maractwin), CC BY-NC · **Cá mập voi**: [1](https://www.inaturalist.org/photos/11105394) B. Phalan (@deboas), CC BY; [2](https://www.inaturalist.org/photos/11105204) B. Phalan (@deboas), CC BY; [3](https://www.inaturalist.org/photos/18967277) Carlos Domínguez-Rodríguez (@blakesito), CC BY; [4](https://www.inaturalist.org/photos/11105320) B. Phalan (@deboas), CC BY · **San hô sừng hươu**: [1](https://www.inaturalist.org/photos/231835653) Andrew Allen (@andrew_allen), CC BY; [2](https://www.inaturalist.org/photos/160510502) Paul Asman (@paulasman), CC BY; [3](https://www.inaturalist.org/photos/226571193) brieaspasia (@brieaspasia), CC BY-NC; [4](https://www.inaturalist.org/photos/234538334) Adam Smith (@adam_smith3), CC BY-NC · **Lúa**: [1](https://www.inaturalist.org/photos/492154473) Aditya Rao (@adityarrao), CC BY; [2](https://www.inaturalist.org/photos/102782140) Aitor (@agonzalo), CC BY; [3](https://www.inaturalist.org/photos/623527995) labuchejr, CC BY-NC; [4](https://www.inaturalist.org/photos/334175706) Вячеслав Юсупов (@tomegatherion), CC BY · **Tre gai**: [1](https://www.inaturalist.org/photos/551334997) Vikas D Prasad (@vikasdprasad), CC BY-SA; [2](https://www.inaturalist.org/photos/264747750) Oliver Komar (@oliverkomar), CC BY-NC; [3](https://www.inaturalist.org/photos/349769380) Jonathan M (@isidoreajar), CC BY-NC · **Cỏ tranh**: [1](https://www.inaturalist.org/photos/20938115) Cheng-Tao Lin (@mutolisp), CC BY; [2](https://www.inaturalist.org/photos/17363848) Tony Rebelo (@tonyrebelo), CC BY-SA; [3](https://www.inaturalist.org/photos/7284201) harum.koh (@harumkoh), CC BY-SA; [4](https://www.inaturalist.org/photos/35887902) Cheng-Tao Lin (@mutolisp), CC BY · **Năng kim**: [1](https://www.inaturalist.org/photos/559351076) scallions, CC BY; [2](https://www.inaturalist.org/photos/350607245) pbsg (@plantbrosg), CC BY; [3](https://www.inaturalist.org/photos/67761185) 長鬃山羊 (@capricornis), CC BY-NC; [4](https://www.inaturalist.org/photos/414000041) Kenneth R. Wood (NTBG) (@kenneth_r_wood), CC BY-NC · **Lan hài hồng**: [1](https://www.inaturalist.org/photos/5962545) Steven Kurniawidjaja (@neontetraploid), CC BY-NC; [2](https://www.inaturalist.org/photos/488180301) 丁洪波 (@bolin-1988), CC BY-NC · **Sung**: [1](https://www.inaturalist.org/photos/235715064) Greg Tasney (@gregtasney), CC BY-SA; [2](https://www.inaturalist.org/photos/172765456) Dinesh Valke (@dineshvalke), CC BY-SA; [3](https://www.inaturalist.org/photos/232290996) Andrew Allen (@andrew_allen), CC BY; [4](https://www.inaturalist.org/photos/189132204) Kristof Zyskowski (@kristofz), CC BY · **Sen**: [1](https://www.inaturalist.org/photos/42739408) Zoltán Stekkelpak (@stekkelpak), CC0; [2](https://www.inaturalist.org/photos/55692709) Paulius Rupšas (@solokultas), CC BY; [3](https://www.inaturalist.org/photos/26138280) coenobita, CC BY; [4](https://www.inaturalist.org/photos/49037159) Karen (with occasional help from Mike) (@mpkw), CC BY · **Rau muống**: [1](https://www.inaturalist.org/photos/69118329) Luc Strydom (@lucstrydom), CC BY; [2](https://www.inaturalist.org/photos/31460249) coenobita, CC BY; [3](https://www.inaturalist.org/photos/83555545) Franz Anthony (@franzanth), CC BY; [4](https://www.inaturalist.org/photos/60144905) Sushant More (@sushantmore), CC0 · **Lim xanh**: [1](https://www.inaturalist.org/photos/394710626) 江国彬 (@gbno), CC BY-NC; [2](https://www.inaturalist.org/photos/602967705) 鐦鍆錒/锎钔锕（Man Hoimoon） (@pandahead_hoimoon), CC BY-NC; [3](https://www.inaturalist.org/photos/430676500) Agnes Trekker (@agnestrekker), CC0; [4](https://www.inaturalist.org/photos/595200925) ecolanbo, CC BY-NC · **Trầm hương (Dó bầu)**: [1](https://www.inaturalist.org/photos/288455328) Woraphot Bunkhwamdi (@woraphot), CC BY-NC; [2](https://www.inaturalist.org/photos/603177679) naturalistchu (@naturalistchu), CC BY-NC; [3](https://www.inaturalist.org/photos/250669192) anurak_, CC BY-NC; [4](https://www.inaturalist.org/photos/343075189) Nareerat Boonchai (@nareeratboonchai), CC BY-NC · **Sâm Ngọc Linh**: [1](https://n2t.net/ark:/65665/32365827b-821f-48a0-b153-e7f081fba940) Smithsonian NMNH (Panax vietnamensis Ha & Grushv.), CC0 · **Đước**: [1](https://www.inaturalist.org/photos/284743728) Thomas Mesaglio (@thebeachcomber), CC BY; [2](https://www.inaturalist.org/photos/144169520) Philipp (@phiro), CC0; [3](https://www.inaturalist.org/photos/220625689) Dinesh Valke (@dineshvalke), CC BY-SA; [4](https://www.inaturalist.org/photos/337028176) Pete Woodall (@nyoni-pete), CC BY-NC · **Pơ mu**: [1](https://www.inaturalist.org/photos/416126130) Temnurus (@bowenwu-twsq), CC BY-NC; [2](https://www.inaturalist.org/photos/249297780) 江国彬 (@gbno), CC BY-NC; [3](https://www.inaturalist.org/photos/228144242) 桃子 (@tausher), CC BY-NC; [4](https://www.inaturalist.org/photos/462512311) 江国彬 (@gbno), CC BY-NC · **Bách vàng**: [1](https://www.inaturalist.org/photos/455740924) Grzegorz Grzejszczak (@grzegorz_grzejszczak), CC BY-SA; [2](https://www.inaturalist.org/photos/455754418) Grzegorz Grzejszczak (@grzegorz_grzejszczak), CC BY-SA; [3](https://www.inaturalist.org/photos/62135604) photosynthesis_slaps, CC BY-NC; [4](https://www.inaturalist.org/photos/423525148) cicihuang, CC BY-NC · **Thông nước (Thủy tùng)**: [1](https://www.inaturalist.org/photos/370123443) Agnes Trekker (@agnestrekker), CC0; [2](https://www.inaturalist.org/photos/251289674) leung-, CC BY-NC; [3](https://www.inaturalist.org/photos/6441045) Alan Rockefeller (@alan_rockefeller), CC BY · **Thông ba lá**: [1](https://www.inaturalist.org/photos/241910701) avocat, CC BY; [2](https://www.inaturalist.org/photos/627900928) Zac Peterson (@zacpeterson), CC BY; [3](https://www.inaturalist.org/photos/462299587) Samuel Brillo (@sambrilliance), CC BY-NC; [4](https://www.inaturalist.org/photos/586769336) Franklin Charles Graham IV (@franklincgrahamiv), CC BY-NC · **Bạch quả (Ginkgo)**: [1](https://www.inaturalist.org/photos/205995542) 桃子 (@tausher), CC BY-NC; [2](https://www.inaturalist.org/photos/397250525) 鐦鍆錒/锎钔锕（Man Hoimoon） (@pandahead_hoimoon), CC BY-NC; [3](https://www.inaturalist.org/photos/46151598) leithallb, CC BY-NC; [4](https://www.inaturalist.org/photos/343545534) Douglas Goldman (@douggoldman), CC BY-SA · **Dương xỉ diều hâu**: [1](https://www.inaturalist.org/photos/427984) Laura Gaudette (@gaudettelaura), CC BY; [2](https://www.inaturalist.org/photos/354289) Laura Gaudette (@gaudettelaura), CC BY; [3](https://www.inaturalist.org/photos/786135) Gena Bentall (@gbentall), CC BY-NC; [4](https://www.inaturalist.org/photos/761441) Todd Plummer (@toddplummer), CC BY-NC-SA · **Rêu nước**: [1](https://www.inaturalist.org/photos/180395283) Violet T. (@nflicker101), CC BY; [2](https://www.inaturalist.org/photos/100156941) Andrew Melton (@andrewmelton), CC BY; [3](https://www.inaturalist.org/photos/179106965) Данилова Валерия (@valeriya_xoma), CC BY-NC · **Hoàng đàn Hữu Liên**: [1](https://www.inaturalist.org/photos/594569786) drphuongthaoduoc, CC BY-NC · **Thông hai lá dẹt**: [1](https://www.inaturalist.org/photos/247605179) Eugene Popov (@epopov), CC BY; [2](https://www.inaturalist.org/photos/248434780) Eugene Popov (@epopov), CC BY; [3](https://www.inaturalist.org/photos/62163453) Dmitry Ivanov (@ivanovdg19), CC BY-NC; [4](https://www.inaturalist.org/photos/393111959) batworker, CC BY-NC · **Gõ đỏ**: [1](https://www.inaturalist.org/photos/480359693) Tony Rodd (@tonyrodd), CC BY-NC; [2](https://www.inaturalist.org/photos/61584778) Eugene Popov (@epopov), CC BY; [3](https://www.inaturalist.org/photos/596429274) kenhe, CC BY-NC · **Cẩm lai**: [1](https://www.inaturalist.org/photos/365958800) Sam Hambly (@hamsambly), CC BY-NC; [2](https://www.inaturalist.org/photos/37330738) sugumaran, CC BY-NC; [3](https://www.inaturalist.org/photos/340289939) Steven Chong (@plaintiger), CC BY-NC; [4](https://www.inaturalist.org/photos/359222296) junnkaiii, CC BY-NC · **Dầu rái**: [1](https://www.inaturalist.org/photos/175909828) eec (@eec2022), CC BY-NC; [2](https://www.inaturalist.org/photos/259109117) bowterfly, CC BY-NC; [3](https://www.inaturalist.org/photos/212741669) Wangworn Sankamethawee (@wangworn), CC BY-NC · **Nắp ấm**: [1](https://www.inaturalist.org/photos/59374064) Oleg Kosterin (@oleg_kosterin), CC BY; [2](https://www.inaturalist.org/photos/28483519) Ryan McMinds (@rmcminds), CC BY; [3](https://www.inaturalist.org/photos/110260904) leithallb, CC BY-NC; [4](https://www.inaturalist.org/photos/109449350) emanon, CC BY-NC · **Thiên tuế**: [1](https://www.inaturalist.org/photos/636493926) SSNVBSusBioCon (@biodiversityssnvb), CC BY-NC; [2](https://www.inaturalist.org/photos/28988623) Phuentsho (@phuentsho), CC BY-NC-SA; [3](https://www.inaturalist.org/photos/626034374) SSNVBSusBioCon (@biodiversityssnvb), CC BY-NC; [4](https://www.inaturalist.org/photos/213034240) Wangworn Sankamethawee (@wangworn), CC BY-NC · **Thạch tùng răng cưa**: [1](https://www.inaturalist.org/photos/251312966) りなべる (@re_nebel), CC BY; [2](https://www.inaturalist.org/photos/155645863) Nina Filippova (@ninacourlee), CC BY; [3](https://www.inaturalist.org/photos/3389690) harum.koh (@harumkoh), CC BY-SA; [4](https://www.inaturalist.org/photos/157695929) Nina Filippova (@ninacourlee), CC BY · **Nấm linh chi**: [1](https://www.inaturalist.org/photos/148504009) Tatiana Strus (@tls-60), CC BY; [2](https://www.inaturalist.org/photos/48805909) Björn Sothmann (@bjoerns), CC BY-SA; [3](https://www.inaturalist.org/photos/89235250) Nico Hernandez (@nickmaz), CC BY; [4](https://www.inaturalist.org/photos/77028546) Nina Filippova (@ninacourlee), CC BY · **Nấm hương**: [1](https://www.inaturalist.org/photos/152920444) Nina Filippova (@ninacourlee), CC BY; [2](https://www.inaturalist.org/photos/152912573) Nina Filippova (@ninacourlee), CC BY; [3](https://www.inaturalist.org/photos/557574776) Masaki Hamaguchi (@masaki_hamaguchi), CC BY-NC; [4](https://www.inaturalist.org/photos/596961703) kenhe, CC BY-NC · **Nấm mối**: [1](https://www.inaturalist.org/photos/208420977) Huang,Yu-Shiang (@yuluhuang), CC BY-NC; [2](https://www.inaturalist.org/photos/243616567) anneanitakuo (@anneanitakuo), CC BY-NC; [3](https://www.inaturalist.org/photos/316143134) Cho Fungi (@chofungi), CC BY-NC · **Đông trùng hạ thảo**: [1](https://www.inaturalist.org/photos/10244280) Garrett Taylor (@fungee), CC0; [2](https://www.inaturalist.org/photos/92928148) Eugene Popov (@epopov), CC BY; [3](https://www.inaturalist.org/photos/48022809) Garrett Taylor (@fungee), CC0; [4](https://www.inaturalist.org/photos/59552912) Björn Sothmann (@bjoerns), CC BY-SA · **Nấm độc tán trắng**: [1](https://www.inaturalist.org/photos/12823593) Davide Puddu (@davidepuddu), CC BY; [2](https://www.inaturalist.org/photos/29238677) Davide Puddu (@davidepuddu), CC BY; [3](https://www.inaturalist.org/photos/233573170) amots, CC BY-NC; [4](https://www.inaturalist.org/photos/397269365) Nicolas Schwab (@nschwab), CC BY-NC · **Sầu riêng**: [1](https://www.inaturalist.org/photos/209815229) Samuel Lee (@samuel_lee), CC BY; [2](https://www.inaturalist.org/photos/20821047) Bronze Cheung Kwok Yee (@bronzecky), CC BY-NC; [3](https://www.inaturalist.org/photos/293610539) zicky (@zicky), CC BY-NC · **Chuối rừng**: [1](https://www.inaturalist.org/photos/54733744) Marco (@biochinantla), CC BY-NC; [2](https://www.inaturalist.org/photos/55404865) andreaarangok, CC BY-NC; [3](https://www.inaturalist.org/photos/34452536) Eric Koberle (@ekoberle), CC BY-NC; [4](https://www.inaturalist.org/photos/42973117) belyykit, CC BY-NC · **Bưởi**: [1](https://www.inaturalist.org/photos/444751041) 一颗行走的白菜 (@zoeaa), CC BY-NC; [2](https://www.inaturalist.org/photos/327943596) Haneesh K M (@haneesh), CC0; [3](https://www.inaturalist.org/photos/643341077) Dinesh Valke (@dineshvalke), CC BY-SA; [4](https://www.inaturalist.org/photos/450140612) Andrew Lai (@andrewlai530), CC BY · **Ong sung**: [1](https://www.inaturalist.org/photos/480620324) Dinesh Sharma (@dineshs), CC BY-NC; [2](https://www.inaturalist.org/photos/379690228) Dinesh Sharma (@dineshs), CC BY-NC · **Dơi ăn mật hang**: [1](https://www.inaturalist.org/photos/63894278) Desita Dyah D A Kusumaningrum (@aozurea), CC BY-NC; [2](https://www.inaturalist.org/photos/473209930) José G. Martínez-Fonseca (@svaldvard), CC BY-NC; [3](https://www.inaturalist.org/photos/229040435) Miranda Octaviana (@mirandaoctaviana), CC BY-NC · **Dơi chó cánh ngắn**: [1](https://www.inaturalist.org/photos/96817316) Ansil B.R. (@ansilbr), CC BY; [2](https://www.inaturalist.org/photos/34934990) Ashwin Srinivasan (@ash2016), CC BY; [3](https://www.inaturalist.org/photos/238481758) jinze, CC BY-NC; [4](https://www.inaturalist.org/photos/128129954) lingyuetyin, CC BY-NC · **Hút mật đỏ**: [1](https://www.inaturalist.org/photos/67396734) scaup, CC BY; [2](https://www.inaturalist.org/photos/53104400) saydelah, CC BY; [3](https://www.inaturalist.org/photos/26075535) Ellen Rykers (@ellerykr), CC BY; [4](https://www.inaturalist.org/photos/57222769) Shawn O'Donnell (@shawnodonnell), CC BY · **Hồng hoàng**: [1](https://www.inaturalist.org/photos/175533332) Jay Pruett (@greenjay6), CC BY; [2](https://www.inaturalist.org/photos/175550314) Jay Pruett (@greenjay6), CC BY; [3](https://www.inaturalist.org/photos/20772433) Rinzy Wangchuk (@rinzywangchuk), CC BY-NC; [4](https://www.inaturalist.org/photos/173365322) Adam Kamal (@amkamal12), CC BY · **Ruồi giả ong**: [1](https://www.inaturalist.org/photos/3837816) Eric Verna (@eric_v), CC BY-SA; [2](https://www.inaturalist.org/photos/8498225) portioid (@portioid), CC BY · **Nấm rễ lan**: [1](https://www.inaturalist.org/photos/398970633) rodrimarquez, CC BY-NC; [2](https://www.inaturalist.org/photos/340454339) rodrimarquez, CC BY-NC · **Bọ ba thùy**: [1](https://n2t.net/ark:/65665/30bb1cfa6-24e6-4584-9594-95e817eee198) Smithsonian NMNH (Paradoxides carens (Barrande, 1846)), CC0 · **Cooksonia**: [1](https://n2t.net/ark:/65665/3a62a31bd-5589-439e-bfbb-48842fb7a3a3) Smithsonian NMNH (Cooksonia pertoni), CC0; [2](https://n2t.net/ark:/65665/3a62a31bd-5589-439e-bfbb-48842fb7a3a3) Smithsonian NMNH (Cooksonia pertoni), CC0 · **Cá giáp Dunkleosteus**: [1](https://n2t.net/ark:/65665/3ec33152b-62d5-4288-86fc-7f445189e3ab) Smithsonian NMNH (Dunkleosteus terrelli (Newberry)), CC0; [2](https://n2t.net/ark:/65665/3ec33152b-62d5-4288-86fc-7f445189e3ab) Smithsonian NMNH (Dunkleosteus terrelli (Newberry)), CC0; [3](https://www.inaturalist.org/photos/534768057) Collier Sparks (@sardinemachine), CC0; [4](https://www.inaturalist.org/photos/554409958) Adam (@r4ndompers0n), CC BY-NC; [5](https://www.inaturalist.org/photos/591370333) sparrowsinn (@sparrowsinn), CC BY-NC · **Archaeopteris**: [1](https://n2t.net/ark:/65665/3f4eefdcc-106d-484b-a3b2-773aed265f1e) Smithsonian NMNH (Archaeopteris macilenta Lesquereux), CC0; [2](https://n2t.net/ark:/65665/370a30ee1-8420-4bef-a3ab-8d08e74cc19b) Smithsonian NMNH (Archaeopteris macilenta Lesquereux), CC0; [3](https://n2t.net/ark:/65665/3e0af2abb-8247-4260-bea8-38bc89c9d21d) Smithsonian NMNH (Archaeopteris macilenta Lesquereux), CC0 · **Cây vảy (Lepidodendron)**: [1](https://n2t.net/ark:/65665/3a7d4aaa7-25f0-4a7a-8483-9e3c433e0864) Smithsonian NMNH (Lepidodendron rimosum Sternberg), CC0; [2](https://n2t.net/ark:/65665/3560e0c79-73c5-4576-9618-d6f5c4d6c09e) Smithsonian NMNH (Lepidodendron brittsii Lesquereux), CC0; [3](https://n2t.net/ark:/65665/31570a320-647e-49d8-ae4f-73917b8ab02e) Smithsonian NMNH (Lepidodendron lanceolatum Lesquereux), CC0; [4](https://www.inaturalist.org/photos/47974443) Matt Schultz (@matthias55), CC0 · **Chuồn chuồn khổng lồ Meganeura**: [1](https://commons.wikimedia.org/wiki/File:Meganeura_monyi_MNHN_R51142_1.jpg) Gaëlle Doitteau & Sandra Daillie (mẫu chuẩn MNHN R51142, Bảo tàng Lịch sử Tự nhiên Paris), CC BY 4.0; [2](https://commons.wikimedia.org/wiki/File:Meganeura_monyi_wings.jpg) Ghedo (cánh hóa thạch, Galerie de Paléontologie, Paris), CC BY-SA 4.0; [3](https://commons.wikimedia.org/wiki/File:Meganeura_monyi_type.jpg) Ghedo (phiến đá chứa mẫu, Galerie de Paléontologie, Paris), CC BY-SA 4.0 · **Dimetrodon**: [1](https://n2t.net/ark:/65665/3cd79f7de-95dc-4bc6-a624-f577839d13ee) Smithsonian NMNH (Dimetrodon grandis Romer & Price, 1940), CC0; [2](https://n2t.net/ark:/65665/3cd79f7de-95dc-4bc6-a624-f577839d13ee) Smithsonian NMNH (Dimetrodon grandis Romer & Price, 1940), CC0; [3](https://n2t.net/ark:/65665/3cd79f7de-95dc-4bc6-a624-f577839d13ee) Smithsonian NMNH (Dimetrodon grandis Romer & Price, 1940), CC0; [4](https://n2t.net/ark:/65665/30e59e96b-eab7-4be6-bd92-6617e1f3e834) Smithsonian NMNH (Dimetrodon limbatus Romer & Price, 1940), CC0 · **Plateosaurus**: [1](https://commons.wikimedia.org/wiki/File:Plateosaurus_engelhardti%2C_view_1_-_Naturhistorisches_Museum_N%C3%BCrnberg_-_Nuremberg%2C_Gemany_-_DSC04236.jpg) Daderot (bộ xương, Naturhistorisches Museum Nürnberg), CC0; [2](https://commons.wikimedia.org/wiki/File:Plateosaurus_engelhardti%2C_Munich%2C_2017-09-11.jpg) Szilas (bộ xương, Paläontologisches Museum München), Public domain; [3](https://commons.wikimedia.org/wiki/File:Plateosaurus_engelhardti_-_Frick_-_Naturhistorisches_Museum_Bern.jpg) DagdaMor (bộ xương P. engelhardti từ Frick, Naturhistorisches Museum Bern), CC BY 4.0 · **Chim thủy tổ (Archaeopteryx)**: [1](https://www.inaturalist.org/photos/380614773) clt74, CC BY-NC; [2](https://www.inaturalist.org/photos/58857902) Dewald du Plessis (@dewald2), CC BY-NC; [3](https://www.inaturalist.org/photos/463209320) wilderbombyx, CC0; [4](https://www.inaturalist.org/photos/547810594) Emilio Rio (@erior), CC0 · **Khủng long bạo chúa (T. rex)**: [1](https://www.inaturalist.org/photos/555421345) The Vertebrate Pokédex (@thevertebratepokedex), CC0; [2](https://www.inaturalist.org/photos/577888834) Ethan A. Teague (@ethanteaguester), CC BY-NC; [3](https://www.inaturalist.org/photos/10350115) Neil Gilham (@brownsbay), CC BY-NC; [4](https://www.inaturalist.org/photos/263249196) jpbuenorodrigues, CC BY-NC; [5](https://n2t.net/ark:/65665/31aab5e2e-7f43-4cd8-8912-cc1e4907e56b) Smithsonian NMNH (Tyrannosaurus rex Osborn, 1905), CC0 · **Tê giác khổng lồ Paraceratherium**: [1](https://commons.wikimedia.org/wiki/File:Paraceratherium_transouralicum_teeth.JPG) Ghedoghedo (răng hàm trên P. transouralicum, Bảo tàng Lịch sử Tự nhiên Paris), CC BY-SA 3.0; [2](https://commons.wikimedia.org/wiki/File:Indricotherium_transouralicum_hind_foot.jpg) Ryan Somma (xương bàn chân sau P. transouralicum), CC BY-SA 2.0; [3](https://commons.wikimedia.org/wiki/File:Paraceratherium_at_the_Beijing_Museum_of_Natural_History.jpg) BleachedRice (bộ xương dựng, Bảo tàng Lịch sử Tự nhiên Bắc Kinh), CC BY-SA 4.0 · **Vượn khổng lồ Gigantopithecus**: [1](https://commons.wikimedia.org/wiki/File:Gigantopithecus_blacki_mandible_010112.jpg) Wilson44691 (bản đúc hàm dưới, mẫu PA83, College of Wooster), CC BY-SA 3.0; [2](https://commons.wikimedia.org/wiki/File:Gigantopithecus_mandible.jpg) James St. John (bản đúc hàm dưới, Cleveland Museum of Natural History), CC BY 2.0; [3](https://commons.wikimedia.org/wiki/File:Gigantopithecus_UIMNH.jpg) Jonathan Chen (bản đúc hàm dưới, University of Iowa Museum of Natural History), CC BY-SA 4.0 · **Voi cổ Stegodon**: [1](https://commons.wikimedia.org/wiki/File:Stegodon_orientalis.jpg) 宜蘭第一公民 (hóa thạch hàm trên, Trung Pleistocen, đồi Tân Hóa, Đài Loan), CC BY-SA 4.0; [2](https://commons.wikimedia.org/wiki/File:Stegodon_orientalis_molar_-_Kyoto_University_Museum_-_DSC06416.JPG) Daderot (răng hàm, Bảo tàng Đại học Kyoto), CC0; [3](https://commons.wikimedia.org/wiki/File:Anhui_Museum_20240810_163537.jpg) Dlyj0604 (răng hàm, Bảo tàng An Huy), CC BY-SA 4.0 · **Voi ma mút lông xoăn**: [1](https://n2t.net/ark:/65665/3a0f8f423-9320-45fc-93c0-6f5cabd957bf) Smithsonian NMNH (Mammuthus primigenius (Blumbach)), CC0; [2](https://n2t.net/ark:/65665/3394848c4-2d21-4f55-a2c3-d6ea219ab57d) Smithsonian NMNH (Mammuthus primigenius (Blumbach)), CC0; [3](https://n2t.net/ark:/65665/368dc21da-cb91-4933-a271-157c88a0aad9) Smithsonian NMNH (Mammuthus primigenius (Blumbach)), CC0; [4](https://www.inaturalist.org/photos/263346181) jpbuenorodrigues, CC BY-NC; [5](https://www.inaturalist.org/photos/616614985) The Vertebrate Pokédex (@thevertebratepokedex), CC0 · **Anomalocaris**: [1](https://n2t.net/ark:/65665/32cd5569a-762a-45a5-931b-717784d20bc9) Smithsonian NMNH (Anomalocaris canadensis Whiteaves, 1892), CC0; [2](https://n2t.net/ark:/65665/32cd5569a-762a-45a5-931b-717784d20bc9) Smithsonian NMNH (Anomalocaris canadensis Whiteaves, 1892), CC0; [3](https://n2t.net/ark:/65665/300a82b7b-7a7c-4ced-bb7e-05af392b7031) Smithsonian NMNH (Anomalocaris canadensis Whiteaves, 1892), CC0; [4](https://www.inaturalist.org/photos/115674319) Tom Lloyd Evans (@tomlloydevans), CC BY-SA; [5](https://www.inaturalist.org/photos/97189088) James Telford (@jtelford), CC BY; [6](https://www.inaturalist.org/photos/463203927) wilderbombyx, CC0 · **Ichthyostega**: [1](https://commons.wikimedia.org/wiki/File:Skeleton_of_Ichthyostega.JPG) OlegTarabanov (bộ xương, Bảo tàng Cổ sinh vật Orlov, Moskva), CC BY-SA 3.0; [2](https://commons.wikimedia.org/wiki/File:Ichthyostega_tail.jpg) FunkMonk (một phần đuôi có tia vây, mẫu A.69, Bảo tàng Động vật học Copenhagen), CC BY-SA 3.0; [3](https://commons.wikimedia.org/wiki/File:Ichthyostega_caudal_skeleton.jpg) Ghedo (xương đuôi), CC BY-SA 4.0 · **Thương long**: [1](https://n2t.net/ark:/65665/3c5a7de68-f1ca-47c2-8177-b23818b88b69) Smithsonian NMNH (Mosasaurus conodon (Cope, 1881)), CC0; [2](https://n2t.net/ark:/65665/3c5a7de68-f1ca-47c2-8177-b23818b88b69) Smithsonian NMNH (Mosasaurus conodon (Cope, 1881)), CC0 · **Quetzalcoatlus**: [1](https://www.inaturalist.org/photos/217998883) amphibians_are_cool, CC BY-NC; [2](https://www.inaturalist.org/photos/463354740) Kaden Slone (@kaden_slone04), CC BY; [3](https://www.inaturalist.org/photos/130559244) Austin R. Kelly (@austinrkelly), CC BY-NC; [4](https://www.inaturalist.org/photos/348323759) Shane S (@shane567), CC BY-NC · **Cá mập Megalodon**: [1](https://www.inaturalist.org/photos/555362779) The Vertebrate Pokédex (@thevertebratepokedex), CC0; [2](https://www.inaturalist.org/photos/263345825) jpbuenorodrigues, CC BY-NC; [3](https://www.inaturalist.org/photos/251907987) Lloyd Esler (@lloyd_esler), CC BY-NC; [4](https://www.inaturalist.org/photos/17635248) Bill Levine (@blevine), CC BY; [5](https://n2t.net/ark:/65665/3c58d5a83-ed23-49e1-ba43-a0cc8c0a02d4) Smithsonian NMNH (Carcharocles megalodon), CC0; [6](https://n2t.net/ark:/65665/3e76f2f6c-26ad-499f-8f12-aa81733edfa8) Smithsonian NMNH (Carcharocles megalodon), CC0 · **Glossopteris**: [1](https://n2t.net/ark:/65665/33bc67379-63df-4bc9-b57f-88112d95cf58) Smithsonian NMNH (Glossopteris occidentalis White), CC0; [2](https://n2t.net/ark:/65665/3b1eb06d6-a2f6-4ced-bdb7-b76b21b22ac1) Smithsonian NMNH (Glossopteris sp), CC0; [3](https://n2t.net/ark:/65665/37e18e376-bda1-422f-adf2-05971e465013) Smithsonian NMNH (Glossopteris elongata Dana), CC0

</details>
<!-- anh:het -->

<p align="center">
  <img src="docs/hinh/terminal-ngau-nhien.png" width="760" alt="Ảnh chụp terminal: lệnh ngau-nhien vẽ 12 quỹ đạo Gillespie bằng chữ braille có màu, rồi biểu đồ cột năm tuyệt chủng và bảng quần thể tối thiểu">
</p>

## Chạy thử

Cần Gleam ≥ 1.14 và Node.js ≥ 18. Thư viện chuẩn đã được để sẵn trong
`vendor/`, nên không cần mạng.

```bash
gleam run -- tro-giup
```

```bash
gleam test
```

### Chạy trên Erlang/BEAM

Cùng mã nguồn chạy được trên máy ảo Erlang, không cần Node. Cần **Erlang/OTP ≥ 27**
(bản 25 đi kèm Ubuntu 24.04 quá cũ, thư viện chuẩn của Gleam không biên dịch được).

```bash
gleam run --target erlang -- tim rùa
```

```bash
gleam test --target erlang
```

Mặc định vẫn là JavaScript, vì trang web dùng bản đó. `node scripts/so_sanh_dich.mjs`
chạy 226 lệnh trên cả hai bản (đã build) rồi so đầu ra và tệp SVG/CSV/JSON: hiện
**giống nhau từng ký tự**. Lần so đầu lộ ra những chỗ mà test thường không thấy:

| Khác nhau | Nguyên nhân | Cách sửa |
|---|---|---|
| Khoảng tin cậy của *a* khi h → 0: `[—]` hay `[0.0671; 0.101]` | Hessian suy biến, sai phân chỉ còn nhiễu làm tròn | Đạo hàm bậc hai nhỏ hơn mức nhiễu thì coi là không xác định (`[—]`) |
| Tên loài trên biểu đồ khi hai loài mất cùng lúc | Thứ tự duyệt `Dict` khác nhau | Hòa thì xét thứ tự loài |
| Điểm trên biểu đồ lệch một hàng, thứ tự trị riêng trong SVG | Giá trị đúng nửa ô, lệch nhau 10⁻¹⁶ | Làm tròn có biên 10⁻⁹ |
| `1.0e6` và `1000000.0` | Cách in số thực | `so.viet` |
| `tim rùa` không ra gì khi máy không đặt locale UTF-8 | Erlang đọc tham số theo latin1 | Ghép lại đúng byte gốc |

Thông báo lỗi cú pháp JSON là của từng nền nên câu chữ khác nhau.

**Song song trên nhiều nhân.** Trên BEAM, các lần mô phỏng độc lập được chia cho
nhiều tiến trình (`song_song.gleam`). Mỗi lần có hạt ngẫu nhiên riêng và kết quả
ráp lại đúng thứ tự, nên số luồng **không làm đổi đầu ra**. Thời gian (giây, một lần
đo, kể cả khởi động, máy 4 nhân, OTP 27, Node 22):

| Lệnh | Node | BEAM 1 luồng | 2 luồng | 4 luồng |
|---|---:|---:|---:|---:|
| `cau-truc` | 22.6 | 34.4 | 18.6 | **10.3** |
| `quan-the chuot-dong ran-rao ngau-nhien` | 5.7 | 4.2 | 2.9 | **2.1** |
| `quan-the chuot-dong ran-rao manh-song` | 3.4 | 3.4 | 2.6 | **1.9** |
| `ngau-nhien` | 4.4 | 3.0 | 2.2 | **1.7** |
| `on-dinh` | 4.9 | 6.2 | 4.9 | **4.4** |

Lệnh chỉ có một quỹ đạo dài (`luoi-dong`, lưới 2 chiều không quét) không nhanh hơn, vì
bước sau cần kết quả bước trước. Mặc định dùng mọi nhân CPU; giới hạn bằng biến môi trường:

```bash
SINH_QUYEN_LUONG=2 gleam run --target erlang -- cau-truc
```

### Các lệnh

| Nhóm | Lệnh | Mô tả |
|---|---|---|
| Tra cứu | `danh-sach [dong-vat\|thuc-vat\|nam\|tien-su]` | Liệt kê |
| | `xem <mã>` | Hồ sơ: phân loại, IUCN, thức ăn, niên đại, mối đe dọa, nơi bảo tồn |
| | `do-vui [số]` | Phiếu đố vui 10 câu có đáp án và lời giải (lớp, Sách Đỏ, đặc hữu, chuỗi thức ăn, kỷ địa chất); mỗi số một bộ đề cố định |
| | `tim <từ khóa>` | Tìm theo tên Việt, tên khoa học, họ, và trong nội dung bài viết (kèm đoạn trích) |
| Phân loại | `cay [dong-vat\|thuc-vat\|nam]` | Cây Giới → Loài (dấu † = tuyệt chủng) |
| | `ho-hang <mã1> <mã2>` | Tổ tiên chung gần nhất |
| Sinh thái | `chuoi <mã1> <mã2>` | Chuỗi thức ăn ngắn nhất (BFS) |
| | `chuoi-dai-nhat` | Chuỗi dài nhất (DFS) |
| | `tuyet-chung <mã>` | Tuyệt chủng dây chuyền |
| | `then-chot` | Xếp hạng loài then chốt |
| Cộng sinh | `cong-sinh [mã]` | Cộng sinh, hợp tác, hội sinh, lợi dụng; tuyệt chủng đồng hành |
| | `thu-phan` | Mạng thụ phấn: ma trận, độ kết nối, độ lồng NODF, sức chịu đựng |
| | `ho-sinh <mã1> <mã2> [h=] [b=] [x0=] [y0=] [nam=]` | Động lực hai loài hỗ trợ nhau (xem bên dưới) |
| | `quan-the <mồi> <kẻ săn> [tùy chọn]` | Lotka–Volterra cho một cặp (xem bên dưới) |
| | `quan-the <mồi> <kẻ săn> ngau-nhien [quy-mo=] [lan=] [hat=] [svg=<tệp>]` | Bản ngẫu nhiên (Gillespie) của cặp đó: bao lâu thì mất một loài |
| | `quan-the <mồi> <kẻ săn> manh-song [manh=] [di-cu=] [quet] [svg=<tệp>]` | Nhiều mảnh sống nối nhau bằng di cư (thí nghiệm Huffaker) |
| | `quan-the <mồi> <kẻ săn> luoi [n=] [di-cu=] [dau=xoay\|ngau-nhien\|diem\|dong] [svg=<tệp>]` | Lưới 2 chiều: sóng tròn, sóng xoắn ốc, đếm lõi xoáy |
| | `quan-the <mồi> <kẻ săn> luoi ngau-nhien [quy-mo=] [dau=] [hat=] [quet] [svg=<tệp>]` | Lưới 2 chiều có nhiễu nhân khẩu học (tau-leap) |
| | `quan-the <mồi> <kẻ săn> nguon-hut [manh=] [nguon=] [hut=] [di-cu=] [svg=<tệp>]` | Mảnh nguồn – mảnh hút: phá / phục hồi mảnh, quét di cư |
| | `luoi-dong [bo=<mã>] [san=<mã>:<e>] [h=<số>] [xn=<số>] [c=<số>] [ag] [hs=<γ>] [hsh=<h>]` | Lotka–Volterra cho cả lưới thức ăn (xem bên dưới) |
| | `on-dinh [tùy chọn luoi-dong] [quet] [svg=<tệp>]` | Ổn định của lưới: điểm cân bằng, phổ trị riêng đầy đủ, May, định luật elip |
| | `on-dinh ngau-nhien [s=] [c=] [sigma=] [pm=] [d=] [hat=]` | Phổ trị riêng của một ma trận cộng đồng ngẫu nhiên, so với elip |
| | `cau-truc [ho-sinh\|san-moi] [c=] [khoi=] [lap=] [ket-noi] [svg=]` | Cấu trúc lồng / mô-đun và ổn định của mạng hỗ sinh và lưới săn mồi |
| | `phan-ung [gammarus\|bythotrephes] [nhom=] [svg=]` | Ước lượng phản ứng chức năng từ thí nghiệm cho ăn thật, chọn mô hình bằng AICc |
| | `phan-ung tep=<tệp.csv\|tệp.json> T=<giờ> [nhom=]` · `phan-ung <bộ> xuat=<tệp>` | Khớp dữ liệu cho ăn của bạn; ghi bộ dữ liệu có sẵn ra CSV / JSON |
| | `ngau-nhien [mã] [n=] [k=] [b=] [d=] [mt=] [th=] [thm=] [svg=<tệp>]` | Quần thể nhỏ & may rủi (Gillespie), quần thể tối thiểu (MVP) |
| | `can-huyet [mã] [B=] [ne=] [g=] [nhap=] [n=] …` | Cận huyết, vòng xoáy tuyệt chủng, cứu hộ di truyền |
| Tiền sử | `dong-thoi-gian` | 538 triệu năm sự sống, 5 lần đại tuyệt chủng, "đồng hồ 24 giờ" |
| | `ky <mã-kỷ>` | Các loài sống trong một kỷ (`cambri`, `devon`, `than-da`, `jura`, `phan-trang`, `de-tu`…) |
| | `cung-thoi <mã1> <mã2>` | Hai loài có từng cùng thời? |
| | `hoa-thach-song` | Những dòng dõi sống sót từ thời xa xưa |
| Bảo tồn | `bao-ton` | Tổng quan Sách Đỏ |
| | `sach-do [cr\|en\|vu\|lc\|dd]` | Danh sách theo mức |
| | `de-doa` | Thống kê 8 nhóm mối đe dọa |
| | `bao-ve` | Nhóm bảo vệ theo pháp luật Việt Nam (Thông tư 85/2025/TT-BNNMT) |
| | `uu-tien [tat-ca]` | Xếp hạng EDGE với ED thật từ cây phát sinh có định tuổi |
| | `tuyet-chung-vn` | Loài đã mất tại Việt Nam, loài đặc hữu cực kỳ nguy cấp |

### Ví dụ

```
$ gleam run -- cung-thoi t-rex ca-sau-xiem
Khủng long bạo chúa (T. rex) (68 → 66 triệu năm trước)
Cá sấu Xiêm (Bộ Cá sấu (Crocodylia) có từ ~95 triệu năm trước)

✅ Có! Chúng (hoặc dòng dõi của chúng) cùng tồn tại trong khoảng 68 → 66 triệu năm trước.
```

```
$ gleam run -- tuyet-chung sung
☠ Nếu Sung biến mất, 5 loài sẽ mất toàn bộ nguồn thức ăn theo dây chuyền:
  1. Chà vá chân nâu
  2. Sao la
  3. Voọc Cát Bà
  4. Voọc mũi hếch
  5. Vượn Cao vít
```

```
$ gleam run -- dong-thoi-gian
━━ Kỷ Cambri · Đại Cổ sinh · 538,8 – 485,4 triệu năm trước  ⏰ 00:00:00
   🦴 Bọ ba thùy                          506 → 497
━━ Kỷ Ordovic · Đại Cổ sinh · 485,4 – 443,8 triệu năm trước  ⏰ 02:22:43
   🌱 Xuất hiện: Bộ Sam (Xiphosura) (nay còn: Sam ba gai)
   ☄  ĐẠI TUYỆT CHỦNG CUỐI ORDOVIC ...
...
   👣 Người hiện đại xuất hiện lúc ⏰ 23:59:12, tức chưa tới 1 phút cuối cùng của ngày.
```

## 🐇🦊 Mô phỏng quần thể Lotka–Volterra

```
dx/dt = α·x·(1 − x/K) − β·x·y − e·x      (con mồi)
dy/dt = δ·x·y − γ·y − e·y                (kẻ săn)
```

Giải bằng **Runge–Kutta bậc 4** (bước 0,01 năm). Kết quả gồm biểu đồ ASCII
theo thời gian, biểu đồ pha, điểm cân bằng, chu kỳ dao động và cảnh báo
tuyệt chủng cục bộ (quần thể dưới 1 cá thể).

```bash
gleam run -- quan-the chuot-dong ran-rao pha
```

```bash
gleam run -- quan-the huou-sao ho k=150
```

```bash
gleam run -- quan-the chuot-dong ran-rao khai_thac=0.6
```

| Tùy chọn | Ý nghĩa |
|---|---|
| `nam=60` | Số năm mô phỏng |
| `x0=40 y0=8` | Số lượng ban đầu |
| `k=200` | Sức chứa môi trường của con mồi (bỏ qua = mô hình cổ điển) |
| `khai_thac=0.2` | Con người khai thác cả hai loài với cường độ `e` |
| `alpha= beta= delta= gamma=` | Ghi đè tham số |
| `h=0.2` | Thời gian xử lý mồi, phản ứng chức năng Holling loại II (bỏ qua = loại I) |
| `pha` | Vẽ thêm biểu đồ pha |
| `xn=20` | Mật độ mồi cho nửa hiệu quả tìm kiếm, phản ứng Holling loại III |
| `c=0.1` | Mức cản trở giữa kẻ săn, phản ứng Beddington–DeAngelis |
| `ag` | Phản ứng tỉ lệ Arditi–Ginzburg (cần `c > 0`, `h > 0`, `k=`) |
| `quet-k` | Quét sức chứa K, vẽ biểu đồ rẽ nhánh (cần `h > 0`, `xn > 0` hoặc `c > 0`) |

Có sẵn 4 kịch bản (chuột đồng ← rắn ráo, hươu sao ← hổ, châu chấu ← ếch
đồng, cá chép ← cò trắng). Cặp nào cũng được kiểm tra với lưới thức ăn:
`quan-the lua ho` bị từ chối vì hổ không ăn lúa.

Những điều mô phỏng cho thấy (và được kiểm chứng bằng test):
- **Dao động lệch pha:** đỉnh kẻ săn luôn đến sau đỉnh con mồi.
- **Chu kỳ:** với dao động nhỏ, T ≈ 2π/√(αγ). Test so sánh và sai lệch dưới 1%.
- **Định lý trung bình:** trung bình theo thời gian đúng bằng điểm cân bằng
  (chạy 1000 năm: trung bình chuột đồng 25,03 so với điểm cân bằng 25).
- **Đại lượng bảo toàn** V = δx − γ ln x + βy − α ln y gần như không đổi.
  Test dùng V để kiểm tra độ chính xác của RK4 (sai lệch < 10⁻⁶).
- **Sức chứa K** làm dao động tắt dần. Biểu đồ pha thành đường xoắn ốc hội tụ.
- **Nguyên lý Volterra:** khai thác đều cả hai loài làm con mồi *tăng* và kẻ
  săn *giảm*.
- **Khai thác quá mức:** ngay cả khi vẫn còn điểm cân bằng, dao động lớn có
  thể kéo quần thể kẻ săn xuống dưới 1 cá thể, và nó không hồi phục.

⚠ Tham số chỉ để minh họa, không phải số đo thực địa.

### 🍽 Phản ứng chức năng Holling loại II

Trong Lotka–Volterra gốc, mỗi kẻ săn ăn tỷ lệ thuận với số mồi (`β·x`, loại I),
mồi càng nhiều thì ăn càng nhiều, không có giới hạn. Thực tế mỗi lần bắt mồi
tốn thời gian **h** để đuổi, giết và tiêu hóa, nên lượng ăn bão hòa:

```
f(x) = β·x / (1 + β·h·x)    → tiến tới 1/h khi x rất lớn
dx/dt = α·x·(1 − x/K) − f(x)·y
dy/dt = δ/β · f(x)·y − γ·y
```

Đây là mô hình **Rosenzweig–MacArthur** (1963). Lệnh in đồ thị phản ứng chức
năng (loại II so với loại I và trần 1/h), điểm cân bằng và tính ổn định.

```bash
gleam run -- quan-the chuot-dong ran-rao h=0.2 k=100 pha
```

```bash
gleam run -- quan-the chuot-dong ran-rao h=0.2 k=300 pha
```

```bash
gleam run -- quan-the chuot-dong ran-rao h=0.2 quet-k
```

- **Tiêu chí ổn định:** đường đẳng tăng của con mồi có dạng bướu, đỉnh ở
  `x_bướu = K(α−e)/(2α) − 1/(2βh)`. Cân bằng ổn định khi `x*` nằm bên phải
  đỉnh bướu.
- **Nghịch lý làm giàu** (Rosenzweig, 1971): tăng sức chứa K, tức "làm giàu"
  môi trường cho con mồi, lại làm hệ **mất ổn định**. Vượt quá
  `K_c = 2α(x* + 1/(2βh))/(α−e)` thì cân bằng biến thành chu kỳ giới hạn
  (rẽ nhánh Hopf). Với chuột đồng ← rắn ráo, h = 0,2:
  - K = 100: hội tụ về (50; 10).
  - K = 140: vẫn hội tụ.
  - **K_c = 150.**
  - K = 180: dao động 12,5–127.
  - K = 300: dao động quá lớn, chuột xuống dưới 1 con năm 12 và rắn chết theo.
- **`quet-k`** vẽ biểu đồ rẽ nhánh. Mỗi hàng là một giá trị K, thanh là khoảng
  dao động sau 150 năm chuyển tiếp: một điểm (ổn định), rồi mở rộng thành
  dải (chu kỳ), rồi × (sụp đổ).
- **Kẻ săn không thể "no" mãi:** nếu δ ≤ (γ+e)·β·h, kẻ săn không bao giờ bù
  được tỷ lệ chết dù mồi vô hạn, nên hệ không có cân bằng.

### 🦎 Phản ứng chức năng Holling loại III

Khi mồi hiếm, kẻ săn khó tìm: mồi trốn vào nơi trú ẩn, kẻ săn chưa "học" cách
săn hoặc chuyển sang mồi khác. Theo Hassell, Lawton & Beddington (1977), tốc
độ tấn công tăng theo mật độ mồi:

```
s(x) = x / (x + xₙ)                  hiệu quả tìm kiếm, từ 0 đến 1
f(x) = s·x / (1 + β·h·s·x)           ≈ βx²/xₙ khi mồi hiếm, → 1/h khi mồi đông
```

Đường phản ứng có hình chữ S. `xn=0` cho lại đúng loại II, `h=0, xn=0` cho
lại loại I, nên cả ba loại là một họ liên tục.

```bash
gleam run -- quan-the chuot-dong ran-rao h=0.05 k=1000 pha
```

```bash
gleam run -- quan-the chuot-dong ran-rao h=0.05 xn=20 k=1000 pha
```

```bash
gleam run -- quan-the chuot-dong ran-rao h=0.05 xn=20 quet-k
```

- **Tiêu chí ổn định tổng quát:** đường đẳng tăng của kẻ săn thẳng đứng nên
  ổn định chỉ phụ thuộc dấu của J₁₁ = ∂(dx/dt)/∂x tại x*. Rút gọn được
  `J₁₁ = A − B/K` với `A = (α−e)(1−η)`, `B = αx*(2−η)`, trong đó
  **η = x·f′/f** là độ đàn hồi của phản ứng: tăng 1% mồi thì lượng ăn tăng η%.
  Từ đó `K_c = B/A`. Với loại II, công thức này cho lại đúng
  `2α(x* + 1/(2βh))/(α−e)`, và có test kiểm tra.
- **η < 1** (đoạn bão hòa): mồi càng đông thì tỉ lệ bị ăn càng giảm, gây bất
  ổn khi K lớn. **η > 1** (đoạn tăng tốc của chữ S): A < 0 nên J₁₁ < 0 với
  mọi K, tức **không còn nghịch lý làm giàu**.
- Chuột đồng ← rắn ráo:
  - h = 0,2: K_c = 150 khi xn = 0, 235,9 khi xn = 20, 500 khi xn = 100.
  - h = 0,05, K = 1000, loại II: chuột tuyệt chủng năm 37.
  - Cùng tham số, thêm xn = 20: η = 1,16 và hệ hội tụ về (42,1; 16,1).

### 🤼 Phản ứng phụ thuộc kẻ săn: Beddington–DeAngelis

Các loại I–III chỉ phụ thuộc con mồi. Thực tế kẻ săn đông thì tốn thời gian
đụng độ, tranh mồi, giữ lãnh thổ, nên mỗi con ăn ít hơn (Beddington 1975,
DeAngelis và cộng sự 1975):

```
f(x, y) = s·x / (1 + β·h·s·x + c·y)
```

`c=0` cho lại phản ứng chỉ phụ thuộc con mồi. Khi c > 0, x* phụ thuộc cả y*,
nên điểm cân bằng được giải bằng chia đôi trên phương trình một ẩn
`g(x) = u(x)(1 − c₀βh) − c₀ − (c/β)·r(x)·x` (g lồi, g(0) < 0, nên có nhiều
nhất một nghiệm). Đường đẳng tăng của kẻ săn không còn thẳng đứng, nên ổn
định xét bằng **vết và định thức của ma trận Jacobi** (sai phân trung tâm).
K_c tìm bằng chia đôi trên K.

```bash
gleam run -- quan-the chuot-dong ran-rao h=0.2 k=300 c=0.1 pha
```

```bash
gleam run -- quan-the chuot-dong ran-rao h=0.2 c=0.05 quet-k
```

```bash
gleam run -- quan-the chuot-dong ran-rao h=0.2 c=0.1 quet-k
```

- Chuột đồng ← rắn ráo, h = 0,2:
  - K_c = 150 khi c = 0.
  - K_c = 1250 khi c = 0,05. Mô phỏng khớp: K = 1150 hội tụ, K = 1350 dao động.
  - **Không còn K tới hạn** khi c = 0,1.
- Ở k=300 c=0.1: cân bằng (189,6; 27,9), và mỗi rắn ăn ít hơn 36,8% so với
  khi săn một mình. Đồ thị phản ứng vẽ thêm đường ○ là lượng ăn khi có y*
  kẻ săn cùng tranh mồi.
- **x* tăng theo K**: khác loại I–III, thêm thức ăn cho con mồi thì cả hai
  loài cùng tăng, vì kẻ săn không kìm con mồi chặt như trước.
- `c=0.1` mà không có `k=`: kẻ săn cản trở nhau quá mạnh nên không kìm nổi
  con mồi, và con mồi tăng vô hạn.

### ⚖ Phản ứng tỉ lệ: Arditi–Ginzburg

Arditi & Ginzburg (1989): kẻ săn không "đếm" con mồi mà **chia nhau** con mồi.
Bỏ số hạng 1 trong mẫu số Beddington–DeAngelis:

```
f(x, y) = s·x / (c·y + β·h·s·x)  =  g(x/y)
```

Lượng ăn chỉ phụ thuộc **tỉ lệ** mồi trên kẻ săn. Mô hình này là giới hạn
của BD khi sự cản trở lấn át mọi thứ khác. Bật bằng cờ `ag`, dùng chung `c`
với BD nên so sánh được ngay. Cần `h > 0`: không có thời gian xử lý thì
lượng ăn β·x/(c·y) → ∞ khi y → 0, tức một kẻ săn đơn độc ăn vô hạn. Đây là
điểm yếu nổi tiếng của mô hình phụ thuộc tỉ lệ.

```bash
gleam run -- quan-the chuot-dong ran-rao h=0.2 c=0.1 k=300 ag pha
```

```bash
gleam run -- quan-the chuot-dong ran-rao h=0.2 c=0.04 k=300 ag
```

```bash
gleam run -- quan-the chuot-dong ran-rao h=0.2 c=0.055 ag quet-k
```

- **Cân bằng dạng đóng:** `x* = K·(1 − e/α − β(1 − c₀βh)/(cα))` với c₀ = m/δ.
  Với c = 0,1, K = 300, cân bằng là (150; 30). Với loại III, x* giải bằng
  chia đôi.
- **Bất biến theo K:** đổi biến x = K·X, y = K·Y thì K biến mất khỏi phương
  trình. Vì vậy x*, y* tỉ lệ thuận với K (K = 3000 cho (1500; 300)), tỉ lệ
  y*/x* = 0,2 không đổi, và **ổn định không phụ thuộc K**. Không có nghịch lý
  làm giàu, K chỉ phóng to cả hệ.
- **Ổn định phụ thuộc c:**
  - c = 0,1: hội tụ.
  - c = 0,06: đúng điểm Hopf (vết Jacobi = 0), quỹ đạo trung tính.
  - c = 0,055: mất ổn định, và quỹ đạo bị hút về gốc (0, 0) ở mọi K.
- **Tuyệt chủng tất định:** c < c_min = β(1 − c₀βh)/(α − e) = 0,05 thì không
  còn cân bằng dương. Kẻ săn quá hiệu quả, ăn cạn con mồi rồi chết theo. Mô
  hình chỉ phụ thuộc con mồi không cho phép cả hai cùng tuyệt chủng như vậy.
- Đây là **tranh luận lớn** của sinh thái học thập niên 1990: tự nhiên giống
  phụ thuộc con mồi (Holling) hay phụ thuộc tỉ lệ (AG)? Beddington–DeAngelis
  nằm giữa hai cực.

## 🕸 Lotka–Volterra nhiều loài: cả lưới thức ăn chuyển động

```
dxᵢ/dt = xᵢ · (rᵢ + Σⱼ aᵢⱼ · xⱼ)
```

Ma trận tương tác **A** được dựng tự động từ lưới thức ăn: 62 loài và 77
quan hệ ăn, lưu dạng thưa.

| Hệ số | Ý nghĩa |
|---|---|
| rᵢ > 0 | Thực vật quang hợp, có sức chứa K (aᵢᵢ = −r/K) |
| rᵢ < 0 | Động vật chết đói nếu không ăn. Bậc càng cao chết càng chậm (quy luật trao đổi chất) |
| aᵢᵢ < 0 | Cạnh tranh trong loài |
| p ăn q | a_qp = −β/n (q bị ăn), a_pq = +ε·β/n (p chỉ nhận ε phần năng lượng) |

```bash
gleam run -- luoi-dong
```

```bash
gleam run -- luoi-dong san=ho:0.05
```

```bash
gleam run -- luoi-dong bo=dieu-hau
```

```bash
gleam run -- luoi-dong bo=sung
```

Mỗi loài được vẽ bằng sparkline `▁▂▃▄▅▆▇█`. Khi có thí nghiệm, chương trình chạy
song song kịch bản gốc và kịch bản có tác động, rồi tự động:
- tính **% thay đổi** sinh khối của từng loài;
- tìm **thác dinh dưỡng**: kẻ săn ↓ → con mồi ↑ → thực vật ↓;
- phân loại cơ chế: 🦌 con mồi được giải phóng, 🐍 **giải phóng kẻ săn trung
  gian** (mesopredator release), 🤝 giải phóng cạnh tranh, 🍽 mất nguồn thức ăn
  trực tiếp, 🔗 lan truyền gián tiếp;
- **so sánh với mô hình tĩnh** (lệnh `tuyet-chung`).

```
$ gleam run -- luoi-dong san=ho:0.05
🌊 THÁC DINH DƯỠNG (trophic cascade): bớt kẻ săn → con mồi tăng → thức ăn của con mồi giảm
   Hổ ↓ → Hươu sao +16.93% → Cỏ tranh -9.69%
   Hổ ↓ → Bò tót +18.05% → Tre gai -8.04%
🔗 CƠ CHẾ TÁC ĐỘNG
   🦌 Con mồi được giải phóng: Hươu sao +16.93%, vì bớt bị Hổ săn
   🤝 Giải phóng cạnh tranh: Báo hoa mai +24.65%, vì bớt Hổ tranh mồi
   🔗 Lan truyền gián tiếp: Bò xám (Kouprey) -24.14%, dù không trực tiếp ăn hay bị ăn bởi loài bị tác động
```

Những gì mô hình cho thấy (đều có test):
- **Kim tự tháp sinh khối** tự hình thành: bậc 1 → 5 là 216 → 94 → 11 → 3,6 → 0,1.
- **Loại trừ cạnh tranh (Gause):** ngay cả khi không có con người, ếch đồng
  thua cò trắng, gà lôi và kiến vàng vì cùng ăn châu chấu và kiến. Tê tê chỉ
  ăn kiến vàng nên chết đói rất chậm (khoảng năm 600, xem với `nam=1500`).
- **Săn hổ** → hươu sao và bò tót tăng → cỏ tranh và tre giảm. Báo hoa mai được
  lợi. Bò xám bị thiệt dù không liên quan trực tiếp tới hổ.
- **Bỏ diều hâu** → rắn ráo tăng gấp đôi (giải phóng kẻ săn trung gian), rắn hổ
  mang chúa tăng 160%.
- **Bỏ cây sung** → 5 loài linh trưởng và sao la biến mất. Gấu ngựa giảm 47% nhưng
  sống sót nhờ còn ong mật, còn báo hoa mai giảm 51% vì mất chà vá.

**Holling II cho cả lưới (`h=`)**: kẻ săn nhiều con mồi dùng mẫu số chung

```
F_pq = β_pq · x_q · x_p / (1 + h · Σ_k β_pk · x_k)
```

nghĩa là thời gian xử lý được chia cho mọi loại mồi: bận ăn loài này thì bớt
săn loài kia. `h=0` cho đúng GLV tuyến tính (có test kiểm tra).

```bash
gleam run -- luoi-dong h=0.5
```

```bash
gleam run -- luoi-dong h=5
```

- Kẻ săn ăn tối đa 1/h nên tăng trưởng tối đa là `ε/h − m`. Lệnh liệt kê các
  loài có `ε/h ≤ m`, tức chắc chắn suy giảm dù mồi vô hạn.
- `h=1` làm thực vật nhiều lên và bậc trên cùng giảm, vì kẻ săn "no" sớm.
- `h=5` làm sinh vật ăn cỏ không còn đủ năng lượng, kéo theo hổ, báo và rắn
  ráo biến mất trong 300 năm.

**Holling III cho cả lưới (`xn=`)**: tốc độ tấn công của mỗi cặp nhân với
`s_q = x_q/(x_q + xₙ)`:

```
F_pq = β_pq · s_q · x_q · x_p / (1 + h · Σ_k β_pk · s_k · x_k)
```

Khi một con mồi hiếm đi, kẻ săn tự **chuyển** sang con mồi đông hơn (prey
switching, Murdoch 1969).

```bash
gleam run -- luoi-dong h=0.5 xn=0.5
```

- Với `h=0.5`, ếch đồng bị loại trừ cạnh tranh vào năm 167,7. Thêm `xn=0.5`
  thì **mọi loài cùng tồn tại**. Lệnh chỉ ra ếch đồng đang ở "vùng trú ẩn"
  (x < xₙ, s = 0,16): con mồi hiếm được nghỉ nên không bị dồn tới đường cùng.
- Loại III bảo vệ **con mồi**, không bảo vệ kẻ săn chuyên một mồi. Chạy
  `nam=1500` thì tê tê (chỉ ăn kiến) vẫn chết đói, ở năm 636,7. Lệnh liệt kê
  các kẻ săn bậc ≥ 3 chỉ có một con mồi.
- `h=5 xn=1` vẫn sụp đổ: loại III không bù được giới hạn `ε/h ≤ m`.

**Beddington–DeAngelis cho cả lưới (`c=`)**: mẫu số cộng thêm `c·x_p`, tức
kẻ săn cùng loài cản trở nhau:

```
F_pq = β_pq · s_q · x_q · x_p / (1 + h · Σ_k β_pk · s_k · x_k + c · x_p)
```

```bash
gleam run -- luoi-dong h=0.5 c=0.5
```

```bash
gleam run -- luoi-dong h=0.5 c=0.5 nam=1500
```

- Lệnh báo phần lượng ăn bị mất do cản trở, trung bình theo bậc. Với
  `h=0.5 c=0.5`: bậc 2 mất 43,3%, bậc 3 mất 21,1%, bậc 4 mất 7,7%, bậc 5
  mất 2,2%. Loài đông cản trở nhau nhiều nhất.
- **Ổn định ngắn hạn:** sau 300 năm mọi loài cùng tồn tại, trong khi riêng
  `h=0.5` đã mất ếch đồng ở năm 167,7. Tự giới hạn làm loại trừ cạnh tranh
  chậm lại.
- **Cái giá dài hạn:** ít năng lượng lên bậc trên hơn. Với `nam=1500`:
  - c = 0,5: ếch đồng (năm 495,9), tê tê (564,4) và rắn hổ mang chúa
    (1246,3) vẫn mất.
  - c = 2: mất thêm cả diều hâu.
  - Bài học: một cơ chế ổn định chưa chắc đã giúp kẻ săn đầu bảng tồn tại.

**Arditi–Ginzburg cho cả lưới (`ag`)**:

```
F_pq = β_pq · s_q · x_q · x_p / (c · x_p + h · Σ_k β_pk · s_k · x_k)
```

```bash
gleam run -- luoi-dong h=0.5 c=0.5 ag nam=1500
```

- Cùng `h=0.5 c=0.5`, chạy 1500 năm:
  - BD mất ếch đồng, tê tê và rắn hổ mang chúa.
  - **AG giữ đủ 62 loài**, và sinh khối bậc 5 vẫn là 0,31 (BD: 0,04 ở năm 300, về 0 ở năm 1500).
- **Vì sao:** lệnh tính **tốc độ tăng trưởng khi hiếm** (invasion growth rate)
  của từng kẻ săn. Đẩy một loài xuống gần 0, giữ nguyên các loài khác, rồi
  xem nó có tự hồi phục không.
  - Với AG: 48/48 kẻ săn hồi phục. Với BD cùng c: 37/48.
  - Ba loài BD làm mất đều nằm trong số chỉ hồi phục được với AG.
  - Theo AG, kẻ săn tụt xuống gần 0 thì tỉ lệ mồi/kẻ săn tăng vọt, nên lượng
    ăn lại về gần 1/h. Theo BD, số hạng 1 giới hạn lượng ăn khi hiếm ở
    β·x/(1 + β·h·x).
- **Mặt trái:** `c=0.1` làm kẻ săn quá hiệu quả. Cây sung sụp đổ ở năm 13, cua ăn lá đước
  ở năm 7,6, kéo theo tổng cộng 25 loài.

⚠ Một bộ tham số chung cho mọi loài, chọn bằng cách quét nhiều cấu hình rồi giữ
cấu hình mà gần như mọi loài cùng tồn tại. Đây là thí nghiệm tư duy về **cấu
trúc** lưới, không phải dự báo cho hệ sinh thái thật.

## 🤝 Cộng sinh và thụ phấn

Lưới thức ăn chỉ cho biết ai ăn ai. Nhưng sung không ra hạt nếu thiếu ong sung,
hạt lan không nảy mầm nếu thiếu nấm. `du_lieu/quan_he.gleam` ghi 18 quan hệ
hỗ trợ. Mỗi quan hệ ghi ảnh hưởng lên từng bên (+, 0, −) và bên đó có **phụ
thuộc bắt buộc** (⚓) hay không. Từ đó xếp loại theo sách Sinh học 12:

| Loại | Dấu | Ví dụ trong dữ liệu |
|---|---|---|
| Cộng sinh | +/+, cả hai bắt buộc | sung ⇄ ong sung, mối ⇄ nấm mối, thông ba lá ⇄ nấm rễ |
| Hợp tác | +/+, không bắt buộc cả hai | ong nội ⇄ sen, dơi ⇄ sầu riêng, kiến vàng ⇄ bưởi, hồng hoàng ⇄ sung |
| Hội sinh | +/0 | cò ⇄ trâu, lan hài ⇄ nấm rễ lan |
| Lợi dụng | +/− | lan hài lừa ruồi giả ong thụ phấn mà không cho mật |

Cơ chế: thụ phấn, phát tán hạt, nấm rễ, nuôi trồng (mối trồng nấm), bảo vệ
(kiến vàng bảo vệ cây có múi, ghi trong sách năm 304), kiếm ăn cùng.

Các loài thụ phấn và phát tán hạt ăn mật, phấn, quả. Phần "ăn" đó không đưa
vào lưới thức ăn, nên kết quả của `luoi-dong` giữ nguyên.

### Tuyệt chủng đồng hành (co-extinction)

```bash
gleam run -- tuyet-chung ong-sung
```

```
Nếu Ong sung biến mất, không loài nào trong dữ liệu mất hết nguồn thức ăn.

🤝 Tính cả cộng sinh bắt buộc, nếu Ong sung biến mất thì 6 loài mất theo:
  1. Sung · mất đối tác thụ phấn bắt buộc (Ong sung)
  2. Chà vá chân nâu · hết thức ăn
  ...
```

Một loài mất khi nó mất hết thức ăn, **hoặc** mất mọi đối tác bắt buộc theo
một cơ chế. Lặp tới khi ổn định. Với quy tắc này, `then-chot` và `cong-sinh`
cho kết quả:

- **Ong sung**, dài chưa tới 2 mm và không ai ăn, đứng đầu bảng then chốt:
  kéo theo 6 loài. Chỉ nhìn lưới thức ăn thì con số là 0.
- Nấm mối → mối → gấu chó: một loài nấm kéo theo một loài thú lớn.

### Mạng thụ phấn

```bash
gleam run -- thu-phan
```

Mạng hai phía: 6 cây × 5 loài thụ phấn, 9 liên kết.

- **Độ kết nối** C = L/(cây × con) = 0,30.
- **Độ lồng NODF** (Almeida-Neto và cộng sự, 2008) = 32/100. Mạng thụ phấn
  thật thường lồng nhau: loài chuyên hóa dùng những cây mà loài đa năng cũng
  dùng. Ở đây ong nội là lõi đa năng. Sung – ong sung và lan – ruồi là hai cặp
  tách rời, kéo NODF xuống.
- **Sức chịu đựng** (Memmott và cộng sự, 2004): xóa dần loài thụ phấn và đếm
  cây mất hết loài thụ phấn.
  - Xóa loài đa năng trước: 2, 3, 4, 5, 6 trên 6 cây.
  - Xóa loài chuyên hóa trước: 1, 2, 2, 2, 6 trên 6 cây.
  - Mất ong nội gây hại nhiều nhất. Nhưng các cặp chuyên hóa không ai dự phòng.

### Động lực hai loài hỗ trợ nhau

```
dx/dt = x · (r₁ − a₁·x + b₁·y / (1 + h·|b₁|·y))
dy/dt = y · (r₂ − a₂·y + b₂·x / (1 + h·|b₂|·x))
```

Loài bắt buộc có r = −0,1 (thiếu đối tác thì suy giảm), loài không bắt buộc
có r = 0,5 và K = 50. Lợi ích b = 0,05 trên mỗi cá thể đối tác (bị hại: −b/5),
bão hòa ở 1/h. Điểm cân bằng nội được tìm bằng cách quét đường đẳng tăng rồi
chia đôi. Ổn định xét qua vết và định thức của ma trận Jacobi số.

- **Cộng sinh bắt buộc tạo hiệu ứng Allee** (`ho-sinh sung ong-sung`). Với tham
  số mặc định, x* là nghiệm của x² − 70x + 200 = 0:
  - (2,98; 2,98) là điểm yên ngựa, tức **ngưỡng sụp đổ**;
  - (67,02; 67,02) ổn định;
  - (0; 0) cũng ổn định.
  - Bắt đầu từ 2 cá thể mỗi loài thì cả hai cùng mất. Từ 3,5 thì cả hai lên 67.
  - Ngưỡng tìm bằng chia đôi trên điều kiện đầu khớp với điểm yên ngựa.
  - Ý nghĩa bảo tồn: mất sinh cảnh có thể đẩy cả cặp qua ngưỡng dù chưa ai bị
    săn. Phải bảo tồn cả hai cùng lúc.
- **"Cuộc truy hoan của lợi ích qua lại"** (May, 1981). Với `h=0`, lợi ích tuyến
  tính và b₁b₂ = 0,0025 > a₁a₂ = 0,0001, nên hai quần thể kéo nhau tăng vô hạn
  (`ho-sinh sen ong-mat h=0`). Lợi ích phải bão hòa thì mô hình mới hợp lý.
  Với h = 1, sen và ong cùng dừng ở 137,28, cao hơn 175% so với K một mình.
- **Một bên bắt buộc** (`ho-sinh sau-rieng doi-mat-hang`): sầu riêng chỉ tồn tại
  khi có dơi (76,60), còn dơi sống được một mình (K = 50, có sầu riêng thì 129,30).
- **Lợi dụng** (`ho-sinh lan-hai-hong ruoi-gia-ong`): lan tăng 51%, ruồi giảm 86%
  nhưng vẫn còn, vì thiệt hại bão hòa và ruồi có nguồn sống khác.

### Hỗ sinh trong cả lưới thức ăn (`luoi-dong hs=1`)

Bật `hs=<γ>` thì 18 quan hệ hỗ trợ đi vào GLV, cùng với quan hệ ăn. Lưới tăng
từ 62 lên 76 loài: 14 loài chỉ vào lưới nhờ hỗ sinh (ong sung, dơi, chim hút
mật, nấm rễ, sầu riêng, thông ba lá...). Lợi ích bão hòa như Holling II:

```
φ(nhóm) = Σⱼ γ·xⱼ / (1 + h_m · Σⱼ γ·xⱼ)
Mᵢ = sᵢ · φ_bắt_buộc · (w + φ_khác / 2)   loài phụ thuộc bắt buộc
Mᵢ = sᵢ · φ_khác / 2                      loài không bắt buộc
dxᵢ/dt = xᵢ · (rᵢ + aᵢᵢxᵢ + Mᵢ) + (phần ăn được) − (phần bị ăn)
```

- **sᵢ là thang tốc độ của từng loài**: r của thực vật, tỷ lệ chết m của động
  vật. Bản đầu tiên cho mọi loài cùng lợi ích tối đa 1/h_m = 1, nên voi, ong,
  dơi (m ≈ 0,05) tăng vọt, ăn cạn cỏ và kéo theo 16 loài. Lợi ích của một
  con voi không thể nhanh như của một bụi cỏ.
- **Loài bắt buộc** có r < 0 khi thiếu đối tác: thực vật r = −0,1, động vật và
  nấm r = −m, với w = 1 (thực vật) hoặc 2.
- **Lợi ích phụ nhân với φ_bắt_buộc**: không có thụ phấn thì không có hạt, nên
  chim, dơi phát tán hạt không cứu được cây sung. Ở bản trước đó, sung vẫn sống
  khi mất ong sung vì lợi ích từ hồng hoàng bù vào, sai về sinh học.
- **Động vật bắt buộc tiêu hóa nhờ đối tác**: hiệu suất ε của mối nhân với
  h_m·φ_bb ∈ [0, 1), vì nấm mới là thứ phân giải cỏ khô.
- γ ≈ 1 khớp với thang sinh khối của mô hình (động vật vài đơn vị). Với
  γ = 0,05, các cặp bắt buộc khởi đầu dưới ngưỡng Allee và sụp ngay.
- `hs=0` (mặc định) cho đúng lưới cũ (có test so sánh từng nút).

Kết quả (Holling I, 300 năm, γ = 1, h_m = 1):

| Thí nghiệm | Mô hình động | Mô hình tĩnh (`tuyet-chung`) |
|---|---|---|
| Gốc | Chỉ ếch đồng bị loại (năm 91,3), như lưới không hỗ sinh | |
| `bo=ong-sung` | Sung chết năm 20,4, rồi chà vá (118,2), sao la và 2 voọc (145,9), vượn Cao vít (147,1) | Đúng 6 loài đó |
| `bo=doi-mat-hang` | Sầu riêng chết năm 90,3 dù ong nội vẫn ghé hoa | Sầu riêng |
| `bo=nam-moi` | Mối chết năm 124,2, gấu chó năm 242,3 (dù cỏ còn đầy) | Mối, gấu chó |
| `bo=nam-doc-tan-trang` | Thông ba lá chết năm 90,3 | Thông ba lá |
| `hsh=0` | 💥 Bùng nổ ở năm 0,3 | |

- **Bùng nổ trong thời gian hữu hạn.** Với `hsh=0`, hai loài nuôi nhau theo
  dx/dt ∝ x², nên sinh khối không chỉ tăng mũ mà nổ ra vô cực sau một thời
  gian hữu hạn. Bản đầu tiên chỉ kiểm `x > 10⁶`. Giá trị nhảy thẳng từ dưới
  ngưỡng lên vô cực / NaN trong một bước, nên mô phỏng chạy tiếp với NaN và
  báo nhầm "mọi loài cùng tồn tại". Giờ kiểm `!(x < 10⁶)`, đúng cả với NaN.
- **Kẻ săn + ngưỡng Allee.** `h=0.5 c=0.5 ag hs=1 nam=1500`: chỉ AG thì giữ đủ
  loài, nhưng thêm hỗ sinh thì mối (năm 765,6), nấm mối (826,9) và gấu chó
  (947,9) cùng mất. Gấu chó chỉ ăn mối, và AG giữ kẻ săn hiệu quả cả khi
  hiếm. Áp lực săn ép cặp mối – nấm mối chậm chạp xuống dưới ngưỡng Allee,
  rồi cả cặp sụp, kéo theo kẻ săn. Đây là cơ chế mà phân tích từng cặp
  (`ho-sinh`) không thấy được.
- Với Beddington–DeAngelis (`h=0.5 c=0.5 hs=1 nam=1500`): vẫn mất ếch đồng
  (năm 381,7, sớm hơn 495,9 khi không hỗ sinh), tê tê (822,1, muộn hơn 564,4)
  và rắn hổ mang chúa (1246,5).

## 🎲 Quần thể nhỏ và may rủi (`ngau-nhien`)

Mô hình tất định nói 20 con vượn ở sức chứa K = 20 sẽ sống mãi. Nhưng mỗi lần
sinh, mỗi cái chết là một sự kiện rời rạc. Một chuỗi xui đủ dài đưa quần thể
về 0, và 0 là trạng thái không quay lại được.

```bash
gleam run -- ngau-nhien vuon-cao-vit n=20 th=0.05 svg=docs/hinh/ngau-nhien.svg
```

<p align="center"><img src="docs/hinh/ngau-nhien.svg" width="760" alt="Ba biểu đồ: 12 quỹ đạo Gillespie quanh đường logistic phẳng ở 20 cá thể, một quỹ đạo tuyệt chủng năm 26; biểu đồ cột năm tuyệt chủng của 228 trong 500 lần; xác suất còn sống sau 100 năm theo số cá thể cho ba kịch bản"></p>

**Mô hình.** Chuỗi sinh – tử logistic: tốc độ sinh λₙ = b·n, tốc độ chết
μₙ = (d + (b − d)·n/K)·n. Trung bình đúng là dn/dt = rn(1 − n/K). Thuật toán
**Gillespie (1977)** mô phỏng chính xác chuỗi này: thời gian chờ tới sự kiện kế
tiếp ~ Mũ(λₙ + μₙ), và sự kiện là sinh với xác suất λₙ/(λₙ + μₙ).

Ba loại may rủi:

| Loại | Trong mô hình | Tùy chọn |
|---|---|---|
| Nhân khẩu | Mỗi lần sinh / chết là ngẫu nhiên | (luôn có) |
| Môi trường | Mỗi năm một hệ số sinh b·exp(σZ − σ²/2), Z ~ N(0, 1) | `mt=σ` |
| Thảm họa | Mỗi năm xác suất q, mỗi cá thể chết với xác suất f | `th=q thm=f` |

Quá trình không có trí nhớ, nên có thể cắt bước chờ tại ranh giới năm rồi rút
lại mà vẫn chính xác.

**Kiểm chứng bằng công thức chính xác.** Với chỉ nhân khẩu, thời gian trung
bình tới tuyệt chủng có lời giải đóng. Đặt Dₙ = Tₙ − Tₙ₋₁, ta có
μₙDₙ = 1 + λₙDₙ₊₁. Tính lùi từ một trạng thái đủ xa (Dₘ ≈ 0) rồi cộng dồn.

| K = N₀ | 10 | 20 | 50 | 100 | 250 |
|---|---|---|---|---|---|
| T trung bình (năm) | 182 | 1 269 | 7,3·10⁵ | 5,7·10¹⁰ | 5,9·10²⁵ |

Với K = 10, công thức cho 182 năm và 400 lần Gillespie cho 195 ± 10 năm (có
test). T tăng **theo hàm mũ** của K. Chỉ riêng nhân khẩu thì một quần thể vài
chục cá thể đã gần như an toàn.

**Quần thể tối thiểu để tồn tại (MVP)**, tức xác suất còn sống sau 100 năm
≥ 95%. Mỗi ô là 100 lần mô phỏng, b = 0,2, d = 0,12:

| Kịch bản | N = 10 | 20 | 50 | 100 | 200 | 500 | MVP |
|---|---|---|---|---|---|---|---|
| Chỉ nhân khẩu | 59% | 88% | 100% | 100% | 100% | 100% | ≈ 50 |
| + môi trường σ = 0,5 | 57% | 92% | 100% | 100% | 100% | 100% | ≈ 50 |
| + thảm họa 5%/năm, chết 50% | 21% | 48% | 83% | 95% | 99% | 100% | ≈ 100 |

- Ngẫu nhiên môi trường đặt lên hệ số sinh **yếu hơn ta tưởng**. Với r = 0,08,
  σ = 0,5 trên b chỉ làm r dao động khoảng ±0,1 mỗi năm, và quần thể ở K tự
  kéo lại. Còn **thảm họa** thì gấp đôi MVP. Điều này khớp với Mangel & Tier
  (1994): thảm họa thường là yếu tố quyết định.
- Với loài CR / EN / VU, N₀ mặc định là ngưỡng tiêu chí D của IUCN (50 / 250
  / 1000 cá thể trưởng thành). Đây là ngưỡng phân hạng, không phải số đếm
  thật của loài.
- Tham số sinh – tử dùng chung, chỉ để minh họa. Tổng hợp của Traill và cộng
  sự (2007) cho MVP thực tế trung vị cỡ vài nghìn cá thể.

### 🐇🎲 Mồi – kẻ săn ngẫu nhiên (`quan-the ... ngau-nhien`)

Lotka–Volterra cổ điển có vô số chu kỳ khép kín: chuột đồng và rắn ráo dao
động mãi, không bao giờ chạm 0. Bản ngẫu nhiên thì **lần nào cũng mất một
loài**, chỉ khác nhau ở thời gian chờ.

```bash
gleam run -- quan-the chuot-dong ran-rao ngau-nhien
gleam run -- quan-the chuot-dong ran-rao ngau-nhien k=100          # cân bằng hút
gleam run -- quan-the chuot-dong ran-rao ngau-nhien quy-mo=4 svg=moi-san.svg
```

Mỗi số hạng của phương trình tất định thành một sự kiện rời rạc. Với hệ số
quy mô Ω (số cá thể trên một đơn vị mật độ), x = X/Ω, y = Y/Ω:

| Sự kiện | Thay đổi | Tốc độ |
|---|---|---|
| mồi sinh | X + 1 | Ω·α·x |
| mồi chết (chật, khai thác, bị ăn) | X − 1 | Ω·(α·x²/K + e·x + β·f(x, y)·y) |
| kẻ săn sinh | Y + 1 | Ω·δ·f(x, y)·y |
| kẻ săn chết | Y − 1 | Ω·(γ + e)·y |

f(x, y) là đúng phản ứng chức năng của `quan_the.gleam`, nên Holling II / III,
Beddington–DeAngelis, Arditi–Ginzburg đều có bản ngẫu nhiên. Trung bình của
chuỗi này đúng bằng hệ tất định, và khi Ω → ∞ thì hai bên trùng nhau
(Kurtz 1970).

<p align="center"><img src="docs/hinh/moi-san-ngau-nhien.svg" width="760" alt="Bốn biểu đồ: một quỹ đạo chuột đồng và rắn ráo dao động rồi rắn mất ở năm 9,8; mặt phẳng pha với chu kỳ tất định khép kín và quỹ đạo ngẫu nhiên lang thang ra ngoài; biểu đồ cột năm mất loài của 200 lần, trung vị năm 12; trung vị năm mất loài theo quy mô, đường cổ điển tăng chậm còn đường có sức chứa tăng vọt"></p>

Kết quả (chuột đồng ← rắn ráo, 40 chuột, 8 rắn, 200 lần, 400 năm):

- **200/200 lần mất một loài.** Trung vị năm 12. Con mồi mất trước 139 lần:
  ở đáy chu kỳ chỉ còn vài con chuột giữa nhiều con rắn vừa ăn no.
- **Quần thể đông hơn chỉ sống lâu hơn tỉ lệ thuận** (không có sức chứa):

  | Ω | N₀ (chuột, rắn) | Trung vị năm mất loài: cổ điển | Có sức chứa K = 100 |
  |---|---|---|---|
  | 0,5 | (20, 4) | 7 | 7 |
  | 1 | (40, 8) | 14 | 23 |
  | 2 | (80, 16) | 22 | 131 |
  | 5 | (200, 40) | 67 | > 400 |

  Chu kỳ cổ điển là "trung tính": không chu kỳ nào hút chu kỳ khác, nên mỗi
  sự kiện ngẫu nhiên đẩy quỹ đạo sang chu kỳ bên cạnh, và đại lượng bảo toàn
  V đi lang thang như bước ngẫu nhiên cho tới khi chu kỳ chạm trục. Thời gian
  chờ tăng gần tỉ lệ thuận với quy mô (Parker & Kamenev 2009). Sức chứa K biến
  các chu kỳ thành một điểm cân bằng hút, nên thời gian tăng theo hàm mũ.
- **Có sức chứa thì kẻ săn hay mất trước** (165/200 lần với K = 100): dao động
  bị kéo nhỏ lại, và rắn ít cá thể hơn chuột.
- **Holling II không có K** (`h=0.2`): kẻ săn "no", con mồi bùng nổ. Mô phỏng
  dừng khi mật độ mồi vượt 5000 và ghi kết cục "bùng nổ" riêng.
- Ví dụ thật: thí nghiệm ve của Huffaker (1958) chỉ giữ được dao động khi chia
  môi trường thành nhiều mảnh cho mồi trốn; các đảo nhỏ của hồ Guri (Terborgh
  và cộng sự 2001) mất kẻ săn trước tiên.

### 🍊 Nhiều mảnh sống (`quan-the ... manh-song`)

Huffaker (1958) nuôi ve ăn cam và ve săn mồi trên những quả cam. Trên vài quả
cam, kẻ săn xóa sạch mồi rồi chết theo. Trên 120 quả cam ngăn bằng rào
vaseline (làm chậm kẻ săn) và que gỗ (cho mồi thả tơ bay đi), hai loài dao
động ba đợt trong khoảng 70 tuần. Lệnh này lặp lại thí nghiệm đó.

```bash
gleam run -- quan-the chuot-dong ran-rao manh-song
gleam run -- quan-the chuot-dong ran-rao manh-song di-cu=0     # các mảnh tách biệt
gleam run -- quan-the chuot-dong ran-rao manh-song quet         # quét tốc độ di cư (~30 giây)
```

- **M mảnh xếp thành vòng** (mặc định 8). Trong mỗi mảnh là bốn sự kiện của
  `gillespie_san_moi`; thêm hai sự kiện di cư: một con mồi rời mảnh với tốc độ
  m·Xᵢ, một kẻ săn với m·Yᵢ, sang mảnh bên trái hoặc bên phải.
- **Các mảnh bắt đầu lệch pha** (rải đều trên một chu kỳ tất định).
- **Không đặt `k=`, `h=` thì dùng K = 300, h = 0.2**: mỗi mảnh dao động mạnh
  (nghịch lý làm giàu), như ve trên một quả cam. Không có K thì vô nghĩa: mảnh
  mất kẻ săn sẽ có mồi tăng vô hạn.
- **Kết cục toàn cục**: một loài mất khỏi MỌI mảnh.
- **Tối ưu**: mỗi mảnh nhớ sẵn tốc độ của nó; một sự kiện chỉ tính lại một
  hoặc hai mảnh.

<p align="center"><img src="docs/hinh/manh-song.svg" width="760" alt="Ba biểu đồ: tổng số chuột và rắn trên 8 mảnh dao động suốt 100 năm; bản đồ nhiệt chuột trên từng mảnh cho thấy các mảnh lệch pha, mảnh này trống thì mảnh bên cạnh còn; xác suất cả hai loài còn sau 100 năm theo tốc độ di cư có hình cái bướu, cao nhất khoảng 85% ở di cư 0,1"></p>

Kết quả (chuột đồng ← rắn ráo, mỗi mảnh 20 chuột, 4 rắn, 20 lần, 100 năm):

| Thiết kế | Mất một loài | Trung vị năm |
|---|---|---|
| Một mảnh (20 chuột, 4 rắn) | 20/20 | 13 |
| Một mảnh lớn (cùng tổng số: 160 chuột, 32 rắn) | 20/20 | 31 |
| 8 mảnh tách biệt (không di cư) | 20/20 | 22 |
| **8 mảnh nối nhau (di cư 0,1)** | **3/20** | **> 100** |

Quét tốc độ di cư (`quet`), P(cả hai còn sau 100 năm):

| Di cư | 0,003 | 0,01 | 0,03 | 0,1 | 0,3 | 1 | 3 |
|---|---|---|---|---|---|---|---|
| P | 0% | 5% | 80% | 85% | 80% | 20% | 10% |

- **Gộp chung gần như không giúp gì**: một mảnh lớn có cùng hình dạng chu kỳ,
  nên vẫn sụp (31 năm so với 13).
- **Di cư quá ít**: mỗi mảnh tự mất, không ai tái định cư.
- **Di cư quá nhiều**: các mảnh đồng bộ, cả hệ thành một mảnh lớn.
- **Ở giữa**: các mảnh lệch pha (bản đồ nhiệt), mảnh này trống thì mồi từ mảnh
  bên cạnh tái định cư trước khi kẻ săn tìm tới. Đây là cơ sở của lý thuyết
  quần thể nhiều mảnh (Levins 1969) và của hành lang sinh thái trong bảo tồn.

### 🌀 Lưới 2 chiều: sóng xoắn ốc (`quan-the ... luoi`)

Đặt các mảnh lên một lưới N × N thay vì một vòng. Mỗi cá thể di cư với tốc
độ m sang một trong bốn mảnh kề. Đây là bản tất định (quy mô lớn) của
`manh-song`:

```
dxᵢ/dt = (phương trình của quan-the tại mảnh i) + (m/4)·Σⱼ (xⱼ − xᵢ)
```

j chạy qua các mảnh kề; biên kín (không ai rời khỏi cánh đồng).

```bash
gleam run -- quan-the chuot-dong ran-rao luoi                    # mặt sóng gãy → một cặp xoắn ốc
gleam run -- quan-the chuot-dong ran-rao luoi dau=ngau-nhien     # pha ngẫu nhiên → nhiều xoắn ốc
gleam run -- quan-the chuot-dong ran-rao luoi dau=diem           # kẻ săn xâm nhập ở giữa → sóng tròn
```

- **Tính:** tách toán tử. Phản ứng tại chỗ dùng RK4 (`qt.buoc_rk4`), di cư
  dùng Euler hiện, tự chia nhỏ bước khi m·dt lớn. Bước 0,1 năm; đổi xuống
  0,05 năm cho cùng kết quả. 60 × 60 mảnh, 100 năm chạy khoảng 2 giây.
- **Mặc định K = 300, h = 0.2** như `manh-song`, để mỗi mảnh tự dao động.
- **Lõi xoáy:** pha của một mảnh là góc của điểm (mồi, kẻ săn) quanh điểm cân
  bằng. Ô 2 × 2 nào mà đi quanh bốn góc thấy pha quay trọn một vòng (±2π) là
  một lõi. Lõi có dấu (quay thuận / nghịch), nên luôn sinh và mất theo cặp.

<p align="center"><img src="docs/hinh/luoi-2d.svg" width="760" alt="Bốn ảnh chuột đồng trên lưới 60 × 60 mảnh ở năm 0, 33, 67, 100: một dải mồi bị cắt cuộn thành hai xoắn ốc ngược chiều. Bên dưới: chuột ở mảnh giữa dao động từ 0,5 đến 282, trung bình cả vùng chỉ từ 79 đến 172"></p>

Kết quả (chuột đồng ← rắn ráo, 60 × 60, di cư 0,1, 100 năm):

| Khởi đầu | Lõi xoáy ở năm 0 → 100 | Mảnh giữa (nửa sau) | Trung bình vùng |
|---|---|---|---|
| Mặt sóng gãy (`xoay`) | 2 → 2 (1 thuận, 1 nghịch) | 0,5 – 282 | 79 – 172 |
| Pha ngẫu nhiên | 1130 → 45 | 1,2 – 243 | 46 – 158 |
| Kẻ săn xâm nhập ở giữa | 0 → 8 | 1,4 – 237 | 194 – 269 |

- **Sóng từ đâu ra:** mỗi mảnh tự dao động; di cư kéo mảnh bên cạnh theo sau,
  chậm hơn một chút, nên pha lệch dần theo khoảng cách.
- **Lõi gộp dần:** với pha ngẫu nhiên, các cặp lõi ngược chiều gặp nhau thì
  triệt tiêu (1130 → 45 lõi).
- **Cùng cơ chế với Huffaker:** từng mảnh vẫn suýt mất mồi mỗi chu kỳ, nhưng
  lúc nào cũng có mảnh đang đông, nên cả vùng êm hơn nhiều.
- **Ngoài thực địa:** sóng bùng phát sâu cuốn lá thông rụng lá lan qua dãy
  Alps (Bjørnstad và cộng sự, 2002); sóng chu kỳ chuột đồng ở rừng Kielder,
  Anh (Lambin và cộng sự, 1998). Mô hình vật chủ – ký sinh trên lưới:
  Hassell, Comins và May (1991). Mặt sóng gãy: Sherratt và cộng sự (1997).

### 🎲🌀 Lưới 2 chiều ngẫu nhiên (`quan-the ... luoi ngau-nhien`)

Bản tất định ở trên coi mỗi ô có vô số cá thể. Thật ra mỗi ô chỉ có vài
chục con, và mỗi lần sinh, chết, di cư là một sự kiện may rủi. Câu hỏi:
nhiễu đó phá vỡ sóng xoắn ốc, hay sinh ra chúng?

```bash
gleam run -- quan-the chuot-dong ran-rao luoi ngau-nhien              # nhiễu phá vỡ cặp xoắn ốc (~8 giây)
gleam run -- quan-the chuot-dong ran-rao luoi ngau-nhien dau=dong     # nhiễu sinh ra xoắn ốc
gleam run -- quan-the chuot-dong ran-rao luoi ngau-nhien quet         # quét Ω mỗi ô (~1 phút)
```

- **Tốc độ** giống hệt `gillespie_san_moi` và `manh-song`. Ω là quy mô của
  MỘT ô: Ω = 1 nghĩa là lúc cân bằng mỗi ô có 50 chuột, 17 rắn.
- **Tau-leap** (Gillespie 2001), bước 0,1 năm. Mỗi bước, số lần sinh, chết,
  di cư ở mỗi ô là một số Poisson. Gillespie chính xác phải dò cả lưới cho
  mỗi sự kiện nên quá chậm trên 1600 ô; bước 0,05 năm cho kết quả tương tự.
- **Đếm lõi xoáy sau khi làm mịn 3 × 3**: vài chục con mỗi ô làm pha nhảy
  lung tung, sinh ra lõi giả. Ảnh lưới cũng vẽ bản đã làm mịn.
- Mặc định 40 × 40 ô, Ω = 1, K = 300, h = 0.2, cùng khởi đầu với bản tất
  định để so sánh trực tiếp.

<p align="center"><img src="docs/hinh/luoi-ngau-nhien.svg" width="760" alt="Ba biểu đồ. Bốn ảnh chuột đồng trên lưới 40 × 40 ô có nhiễu, bắt đầu đồng bộ: từ năm 33 đã vỡ thành nhiều mảnh sóng. Trung bình cả vùng có nhiễu dao động nhẹ quanh 100, còn bản tất định dao động cùng nhịp từ 0,5 đến 280. Độ dao động của cả vùng tăng theo Ω mỗi ô: gấp 1,1 lần ở Ω = 0,3 tới gấp 40 lần ở Ω = 10, so với 626 lần khi không có nhiễu"></p>

Kết quả (chuột đồng ← rắn ráo, 40 × 40 ô, di cư 0,1, 100 năm, hạt 1):

| Khởi đầu, Ω = 1 | Lõi xoáy năm 0 → 33 → 67 → 100 | Tất định | Cả vùng dao động (có nhiễu / tất định) |
|---|---|---|---|
| Mặt sóng bị cắt (mặc định) | 2 → 39 → 42 → 47 | 2 → 2 → 2 → 2 | 1,6 lần / 2 lần |
| Đồng bộ (`dau=dong`) | 0 → 97 → 47 → 44 | 0 → 0 → 0 → 0 | 2,2 lần / 626 lần |

Quét Ω (`quet`), lõi xoáy ở năm 100 và độ dao động của cả vùng:

| Ω mỗi ô | 0,3 | 1 | 3 | 10 | không nhiễu |
|---|---|---|---|---|---|
| Đồng bộ: lõi xoáy | 10 | 43 | 4 | 2 | 0 |
| Đồng bộ: cả vùng dao động | 1,1 lần | 2,2 lần | 10 lần | 40 lần | 626 lần |
| Mặt sóng bị cắt: lõi xoáy | 19 | 60 | 21 | 14 | 2 |

- **Nhiễu phá vỡ xoắn ốc:** cặp xoắn ốc tất định bị cắt thành hàng chục
  mảnh sóng nhỏ; Ω càng nhỏ, vỡ càng nhanh.
- **Nhiễu cũng sinh ra xoắn ốc:** bản tất định bắt đầu đồng bộ thì đồng bộ
  mãi mãi, cả vùng là một ô lớn suýt mất mồi mỗi chu kỳ. Có nhiễu, vài ô lệch
  nhịp, di cư kéo lệch đó thành mặt sóng, mặt sóng đứt cuộn thành xoắn ốc, và
  cả vùng êm hẳn (2,2 lần so với 626 lần).
- **Với Ω rất nhỏ** (0,3: vài con mỗi ô) sóng gần như tan vào nhiễu; số lõi
  đếm được lúc đó ít ý nghĩa, nhưng cả vùng gần như phẳng (1,1 lần).
- Trong 100 năm không lần nào mất hẳn một loài: từng ô vẫn thường mất hết
  mồi hoặc kẻ săn, ô bên cạnh tái định cư (Huffaker trên lưới 2 chiều).

### 🏞 Mảnh nguồn – mảnh hút (`quan-the ... nguon-hut`)

Các mảnh sống không như nhau. Ở **mảnh nguồn**, chuột sinh nhiều hơn chết;
ở **mảnh hút**, chết nhiều hơn sinh, không ai đến thì trống (Pulliam 1988).

```bash
gleam run -- quan-the chuot-dong ran-rao nguon-hut                 # 10 mảnh vòng, 3 nguồn, 7 hút
gleam run -- quan-the chuot-dong ran-rao nguon-hut hut=1 nguon=2   # hút mạnh hơn, ít nguồn hơn
```

- Mô hình tất định, 10 mảnh xếp vòng, RK4 bước 0,05 năm. Chuột tự tăng
  +1 / năm ở nguồn, −0,5 / năm ở mảnh hút (`hut=`); chen chúc K = 300 và
  rắn như nhau ở mọi mảnh. Di cư 1 / cá thể / năm chia đều hai bên.
- Bảng từng mảnh: mật độ trung bình và dòng di cư (nguồn xuất, hút nhập).
- Thí nghiệm phá / phục hồi mảnh, và quét tốc độ di cư từ 0,01 tới 100.

<p align="center"><img src="docs/hinh/nguon-hut.svg" width="760" alt="Hai biểu đồ. Trên: mật độ chuột theo mảnh; không di cư thì 3 mảnh nguồn có 25 con, 7 mảnh hút trống; di cư 1 thì nguồn có 32 – 36 con và mảnh hút sát nguồn có 10 con. Dưới: tổng chuột theo tốc độ di cư, tăng từ 75 lên 244 ở di cư 10 rồi rơi về 0 ở di cư 100; rắn giảm dần về 0 từ di cư 30"></p>

Kết quả (chuột đồng ← rắn ráo, mặc định):

| Thiết kế (di cư 1) | Chuột cả vùng | Rắn cả vùng |
|---|---|---|
| Như hiện tại | 130 | 29 |
| Phá hết 7 mảnh hút | 115 (−12%) | 16 (−44%) |
| Phá 1 mảnh nguồn | 107 (−17%) | 13 (−57%) |
| Phục hồi 1 mảnh hút sát nguồn | 149 (+15%) | 38 (+31%) |

- **Mảnh hút giữ 24% số chuột** dù ở đó chết nhiều hơn sinh. Phá cả 7 mảnh
  hút mất ít hơn phá **một** mảnh nguồn. Với `hut=1 nguon=2` khoảng cách
  còn lớn hơn: phá 8 mảnh hút mất 3%, phá 1 nguồn mất 56% và mất hẳn rắn.
  Bảo tồn: đếm cá thể không cho biết mảnh nào sinh ra chúng.
- **Di cư vừa phải có lợi:** 75 chuột khi không di cư, 244 ở di cư 10. Rắn
  theo di cư vào mảnh hút, nơi ít mồi, rồi chết đói.
- **Di cư quá nhiều có hại:** cả vùng hòa thành một mảnh trung bình, nơi
  chuột tự tăng −0,05 / năm. Rắn mất ở di cư 30, chuột mất ở di cư 100:
  mảnh hút hút cạn nguồn.

### 🧬 Cận huyết và vòng xoáy tuyệt chủng (`can-huyet`)

Quần thể nhỏ mất dần độ dị hợp. Mỗi thế hệ hệ số cận huyết tăng
F' = 1/(2Nₑ) + (1 − 1/(2Nₑ))·F. Cá thể cận huyết sinh ít hơn: sức sinh nhân
e^(−B·F), B là số đương lượng gây chết. Sinh ít thì quần thể nhỏ đi, F lại
tăng nhanh hơn: **vòng xoáy tuyệt chủng** (Gilpin & Soulé 1986). Một vài cá
thể nhập cư mỗi thế hệ mang gen mới vào kéo F về một mức cân bằng
(mô hình đảo của Wright): **cứu hộ di truyền**.

```bash
gleam run -- can-huyet n=30 nam=200
gleam run -- can-huyet n=30 nam=200 nhap=3
gleam run -- can-huyet vooc-cat-ba ne=0.2
```

Với 30 cá thể, b = 0,2, d = 0,12, B = 3, Nₑ/N = 0,5, thế hệ 5 năm, sau 200 năm:

| Kịch bản | Tuyệt chủng |
|---|---|
| Không cận huyết (B = 0) | 1,8% |
| Cận huyết, cô lập | 100% |
| Cận huyết + 1 nhập cư / thế hệ | 96,6% |
| Cận huyết + 3 nhập cư / thế hệ | 35,8% |

- **Ngưỡng:** sức sinh b·e^(−BF) tụt dưới d khi F > ln(b/d)/B (ở đây
  0,17). Từ đó quần thể tự suy giảm dù không gặp năm xấu nào.
- **Một di cư mỗi thế hệ chưa đủ** khi biên sinh – tử hẹp như ở đây:
  Mills & Allendorf (1996) coi một là mức tối thiểu và khuyên 1 đến 10.
- Mặc định B = 3: Ralls, Ballou & Templeton (1988) đo trung vị khoảng 3,14
  ở thú nuôi nhốt; O'Grady và cộng sự (2006) ước tính khoảng 12 trên toàn
  vòng đời ở quần thể hoang dã. Frankham (1995): Nₑ/N trung bình khoảng 0,1.
- Khi B = 0, mô hình rút đúng các số ngẫu nhiên như `gillespie.gleam`, nên
  kết quả trùng khớp từng lần chạy (có kiểm thử).
- Mô hình bỏ qua đột biến và chọn lọc loại bỏ alen có hại (purging), nên
  thiên về bi quan. Nhập cư chỉ đổi gen, không đổi số cá thể.

Trên trang web, phần này nằm ngay dưới thẻ **🎲 Một quần thể** và dùng chung
các thiết lập ở đó.

## 🖼 Giao diện và hình ảnh

Mọi biểu đồ được mô tả **một lần** (`bieu_do.gleam`) rồi vẽ ra hai nơi.

**Terminal: chữ braille.** Mỗi ô chữ chứa một ký tự braille 2×4 chấm
(U+2800 + 8 bit), nên độ phân giải gấp 8 lần biểu đồ khối thông thường. Đường
nối giữa các điểm được rải chấm theo thuật toán DDA. Nhãn trục đặt đúng vị trí
vạch chia "đẹp" (1, 2, 5 × 10ᵏ, hoặc lũy thừa của 10 trên thang log).

- **Có màu ANSI 24 bit** chỉ khi in ra terminal thật. Khi bị pipe, khi chạy
  test hay CI thì không có màu. Tuân theo `NO_COLOR` và `FORCE_COLOR`.
- **Biểu đồ cột** dùng 8 mức ▏▎▍▌▋▊▉█ để chiều dài chính xác tới 1/8 ô.

**SVG: `svg=<tệp>.svg`** (với `ngau-nhien`, `luoi-dong`, `on-dinh`):

- **Tự đổi màu sáng / tối** theo người xem (`prefers-color-scheme` trong
  `<style>` của SVG), kể cả khi nhúng làm `<img>` như ở README này.
- **Bảng màu:** 3 ô đầu của một bảng màu phân loại đã kiểm định (xanh
  `#257de0`, cam `#f47230`, ngọc `#00b894`, mỗi màu có bản riêng cho nền
  tối). Cả 3 cặp phân biệt được với người mù màu (ΔE ≥ 12). Biểu đồ không
  bao giờ dùng quá 3 màu: loài thứ 4 trở đi gộp thành "các loài khác", vẽ
  mờ. Xám chỉ dành cho đường tham chiếu (tất định, ngưỡng, λ₁ = 0).
- **Chữ:** luôn dùng màu chữ, không dùng màu của số liệu. Có chú giải khi từ
  2 chuỗi trở lên.
- **Nét:** nét chính 2 px, quỹ đạo phụ 1 px mờ 35%, điểm có viền màu nền 2 px.
  Đầu cột bo 4 px, chân vuông, khe 2 px giữa các cột.
- **Chú thích khi rê chuột:** mỗi điểm, mỗi cột có `<title>`.
- **Một trục đứng:** hai đại lượng khác thang đo thì vẽ hai biểu đồ.

<p align="center"><img src="docs/hinh/luoi-dong-ong-sung.svg" width="760" alt="Hai biểu đồ: sinh khối ba bậc dinh dưỡng ổn định suốt 300 năm; và đường sinh khối của sung, chà vá chân nâu, voọc Cát Bà giảm theo hàm mũ tới ngưỡng biến mất sau khi bỏ ong sung"></p>

<p align="center"><img src="docs/hinh/on-dinh.svg" width="760" alt="Bốn biểu đồ: trị riêng phải nhất của ma trận ngẫu nhiên tăng theo tỉ lệ hỗ sinh, khớp định luật elip; phổ trị riêng của ma trận thuần săn mồi nằm trong một elip cao dọc, bên trái đường Re = 0; phổ của ma trận thuần hỗ sinh nằm trong elip bè ngang, vượt qua Re = 0, cùng một trị riêng ngoại lai ở khoảng +3,7; và trị riêng của lưới thật theo cường độ hỗ sinh, thấp nhất ở γ = 0,5 – 1"></p>

```bash
gleam run -- luoi-dong hs=1 bo=ong-sung svg=docs/hinh/luoi-dong-ong-sung.svg
gleam run -- on-dinh hs=1 quet svg=docs/hinh/on-dinh.svg
```

Ảnh terminal ở đầu README được chụp từ đầu ra `FORCE_COLOR=1` của chính chương
trình.

## 🕹 Trang tương tác (`docs/web`)

Mô phỏng Gillespie chạy ngay trong trình duyệt, kéo thanh trượt là thấy kết quả.
Trang không viết lại thuật toán bằng JavaScript: nó gọi thẳng `gillespie.gleam`
và `ngau_so.gleam` sau khi Gleam biên dịch, nên **cùng hạt giống thì cùng kết
quả với dòng lệnh** (trang hiện sẵn lệnh tương ứng, có nút sao chép).

<p align="center"><img src="docs/hinh/web.jpg" width="760" alt="Trang tương tác: dải số liệu 45,6% tuyệt chủng, trung vị năm 52, MVP khoảng 100; bên trái là các thanh trượt, bên phải là 12 quỹ đạo ngẫu nhiên, biểu đồ cột năm tuyệt chủng và đường P(còn sống) theo N₀"></p>

- **Thiết lập:** chọn loài (N₀ theo tiêu chí D của IUCN), N₀ và K (thang log
  5–1000), b, d, σ môi trường, xác suất và mức độ thảm họa, số năm, hạt giống.
  Ba nút kịch bản nhanh, hoàn tác, đặt lại; thiết lập được ghi nhớ.
- **Số liệu:** tỉ lệ tuyệt chủng với khoảng tin cậy Wilson, trung vị năm
  tuyệt chủng, MVP, thời gian trung bình chính xác (khi không có môi trường
  hay thảm họa).
- **Biểu đồ:** 12 quỹ đạo (quỹ đạo xui nhất màu cam, logistic nét đứt), có
  đường dóng và chú thích khi rê chuột; biểu đồ cột năm tuyệt chủng; đường
  P(còn sống) theo N₀ so với chỉ có may rủi nhân khẩu. Có bảng số liệu.
- **Mở nhanh trên mạng chậm:** khi đưa lên Pages, `scripts/gop_web.mjs` gộp và
  nén các module bằng esbuild; trong repo vẫn là tệp rời, dễ đọc và chạy thẳng
  được. Trên mạng 4G chậm giả lập (trễ 150 ms, 1,6 Mbit/s), số liệu đầu tiên
  hiện sau 2,3 giây thay vì 5,6 giây, 39 yêu cầu thay vì 190.
- **Kiểm tra trước khi đưa lên:** `scripts/kiem_tra_trinh_duyet.mjs` mở trang
  bằng trình duyệt thật, so bản đã gộp với bản tệp rời ở cả 6 thẻ, thử màn hình
  hẹp, mất mạng, không có Web Worker và tốc độ. Hỏng một mục thì không triển khai.
- **Không làm đứng trang:** các phép tính lặp nhiều lần chia thành mẻ nhỏ, chạy
  song song trong **Web Worker** (`nhom_tho.js` chia việc, `tho.js` là luồng,
  `tinh.js` gọi mã Gleam), biểu đồ hiện dần; đổi thiết lập giữa chừng thì các
  mẻ cũ bị hủy. Số luồng là số nhân CPU trừ một (tối đa 8), không làm đổi
  kết quả; trình duyệt không nạp được Worker thì tự tính trên luồng chính.
  Thêm `?luong=N` vào địa chỉ để thử số luồng khác (0 = không dùng Worker).

  | Thẻ (tới khi xong hết) | Trước | Web Worker, 3 luồng |
  |---|---:|---:|
  | Tuyệt chủng | 4.5 s | **1.8 s** |
  | Mồi – kẻ săn (cả mạng, phổ, khớp mô hình) | 18.2 s | **5.8 s** |
  | Nhiều mảnh | 21.1 s | **7.5 s** |

  Đo một lần bằng Chromium trên máy 4 nhân. Lần khựng dài nhất của trang giảm từ
  0,9 giây còn 0,2 giây.

  Hoạt hình lưới 2 chiều có Worker riêng (`tho_luoi.js`, `luoi_may.js`): lưới
  100 × 100 có nhiễu, ở 25 năm/giây, vẽ được 60 hình/giây thay vì 9. Thời gian
  mô phỏng không trôi nhanh hơn, vì mỗi bước phụ thuộc bước trước.
- **Thẻ thứ hai, "Mồi – kẻ săn"** (`#moi-san`): chọn cặp (chuột đồng ← rắn
  ráo, hươu sao ← hổ, châu chấu ← ếch đồng, cá chép ← cò trắng), kéo Ω, K,
  h, α, β, δ, γ. Có quỹ đạo trọn đời, mặt phẳng pha so với chu kỳ tất định,
  năm mất loài, đường quét Ω (cổ điển so với có sức chứa). Gọi thẳng
  `gillespie_san_moi.gleam`, nên ra đúng 139 / 61 lần như dòng lệnh.

  <p align="center"><img src="docs/hinh/web-moi-san.jpg" width="760" alt="Thẻ mồi – kẻ săn: 100% mất một loài trong 400 năm, trung vị năm 12, 69,5% con mồi mất trước, chu kỳ tất định 8,9 năm; quỹ đạo chuột và rắn, mặt phẳng pha, biểu đồ cột năm mất loài và đường quét quy mô"></p>
- **Thẻ thứ ba, "Nhiều mảnh"** (`#manh-song`): kéo số mảnh, tốc độ di cư, Ω,
  K, h. Có tổng số cá thể, bản đồ nhiệt mồi từng mảnh (di chuột xem từng ô),
  bốn cách chia cùng số cá thể, đường quét di cư so với một mảnh lớn. Gọi
  thẳng `manh_song.gleam`, nên ra đúng 17/20 như dòng lệnh. Các
  con số hiện dần.

  <p align="center"><img src="docs/hinh/web-manh-song.jpg" width="760" alt="Thẻ nhiều mảnh: 8 mảnh nối nhau còn đủ hai loài 17/20 lần, một mảnh lớn cùng tổng số 0/20; tổng số chuột và rắn theo thời gian, bản đồ nhiệt chuột trên 8 mảnh, thanh so sánh bốn cách chia và đường quét di cư hình cái bướu"></p>
- **Thẻ thứ tư, "Lưới 2 chiều"** (`#luoi`): hoạt hình sóng xoắn ốc trên
  cánh đồng 20 × 20 tới 100 × 100 ô, xem chuột hoặc rắn, chỉnh tốc độ, dừng,
  chạy lại. Bấm vào cánh đồng để thả rắn và tạo sóng mới. Đếm lõi xoáy, so
  một ô với cả vùng. Gọi thẳng `luoi_2d.gleam`, nên tới năm 100 cho đúng 2 lõi
  như dòng lệnh. Công tắc **Nhiễu nhân khẩu học** chuyển sang
  `luoi_ngau_nhien.gleam` (chỉnh Ω mỗi ô, khởi đầu "Mọi ô đồng bộ"), cùng hạt
  với `luoi ngau-nhien` nên ra đúng 47 lõi ở năm 100.

  <p align="center"><img src="docs/hinh/web-luoi.jpg" width="760" alt="Thẻ lưới 2 chiều ở năm 100: hai xoắn ốc chuột đồng ngược chiều trên cánh đồng 60 × 60 ô, 2 lõi xoáy, chuột ở ô giữa dao động từ 0,5 đến 282 còn trung bình cả vùng chỉ từ 79 đến 172"></p>
- Sáng / tối theo hệ thống, dùng được trên điện thoại.

```bash
gleam build && node scripts/xay_web.mjs   # chép module cần thiết vào docs/web/js
cd docs/web && python3 -m http.server     # mở http://localhost:8000
```

Mô phỏng phải chạy được trong trình duyệt, nên phần FFI dùng `node:fs` được tách
riêng sang `sinh_quyen_node.mjs`. CI kiểm tra `docs/web/js` khớp với mã Gleam
và cho đúng 228/500 lần tuyệt chủng như dòng lệnh.

## ⚖ Ổn định của cả lưới (`on-dinh`)

Mô phỏng chỉ cho biết lưới *có vẻ* đứng yên. `on-dinh` trả lời bằng toán:

1. Chạy `luoi-dong` 300 năm, rồi giải **chính xác** điểm cân bằng f(x*) = 0
   bằng Newton giảm chấn (tìm theo đường, giữ mọi loài dương). Nếu nghiệm
   buộc một loài âm, loài đó không có chỗ ở cân bằng: đặt về 0 rồi giải lại
   (cân bằng biên).
2. Ma trận Jacobi Jᵢⱼ = ∂fᵢ/∂xⱼ tại x* bằng sai phân trung tâm.
3. **Phổ trị riêng đầy đủ** bằng QR (xem mục dưới), rồi lấy trị riêng phải
   nhất λ₁ (max Re λ). Véc-tơ riêng của λ₁ tính bằng lặp nghịch đảo.
4. Loài đã mất: Jᵢᵢ chính là tốc độ tăng khi hiếm. Tất cả âm nghĩa là
   cân bằng **chống xâm nhập**.

Kết quả (Holling I, 300 năm):

| | Lưới thức ăn thuần | Có hỗ sinh γ = 1 |
|---|---|---|
| Loài ở cân bằng | 61/62 (mất ếch đồng) | 75/76 |
| λ₁ | −0,0022 → ổn định, hồi phục ≈ 452 năm | −0,0024, hồi phục ≈ 418 năm |
| May σ√(SC) − d | +0,54 → dự đoán **không** ổn định | +3,06 |
| Định luật elip | λ₁ ≈ +0,57 | λ₁ ≈ +3,04 |
| 5 bản xáo trộn | 0/5 bất ổn | 3/5 bất ổn |

- **Nghịch lý của May.** May (1972) chứng minh hệ ngẫu nhiên lớn gần như chắc
  chắn bất ổn khi σ√(SC) > d. Lưới thật vượt ngưỡng đó, ở γ = 1 tới 15 lần,
  mà vẫn ổn định. Phần lớn tương tác rất yếu, tự điều chỉnh khác nhau giữa
  thực vật (mạnh) và động vật (≈ 0), và săn mồi cho ρ < 0.
- **Xáo trộn đối chứng.** Giữ nguyên từng cặp (Jᵢⱼ, Jⱼᵢ), nên độ lớn, dấu, ρ
  và đường chéo đều không đổi. Chỉ đổi **ai nối với ai**. Lưới thức ăn thuần
  xáo vẫn ổn định. Lưới có hỗ sinh xáo thì 3/5 lần bất ổn: hỗ sinh chỉ an toàn
  khi đi theo cặp khép kín (sung – ong sung, mối – nấm mối). Rải ngẫu nhiên
  các cặp +/+ mạnh lên các loài tự điều chỉnh yếu thì lưới vỡ.
- **Tổ hợp ngẫu nhiên** (S = 50, C = 0,2, σ = 0,5, d = 1, trung bình 3 ma
  trận), so với định luật elip của Allesina & Tang (2012),
  λ₁ ≈ max(−d − μ + √(SV)(1+ρ), (S−1)μ − d):

  | Tỉ lệ hỗ sinh | 0% | 25% | 50% | 75% | 100% |
  |---|---|---|---|---|---|
  | λ₁ đo | −0,55 | +0,02 | +0,86 | +2,14 | +3,40 |
  | Lý thuyết | −0,43 | +0,04 | +0,95 | +1,93 | +2,91 |

  Ở ma trận ngẫu nhiên, hỗ sinh luôn phá ổn định, theo hướng đơn điệu.
- **Quét γ trên lưới thật** (`on-dinh hs=1 quet`, ≈ 40 giây):

  | γ | 0 | 0,5 | 1 | 2 |
  |---|---|---|---|---|
  | Loài ở cân bằng | 61/62 | 75/76 | 75/76 | 75/76 |
  | λ₁ | −0,0022 | **−0,0024** | **−0,0024** | −0,0010 |
  | May | 0,54 | 2,24 | 3,06 | 5,15 |
  | Xáo trộn bất ổn | 0/5 | 3/5 | 3/5 | 3/5 |

  Độ đàn hồi cao nhất ở **hỗ sinh vừa phải** (γ = 0,5 và 1 gần như bằng
  nhau: −0,002388 và −0,002390), cao hơn lưới thuần khoảng 8% và gấp
  đôi hỗ sinh mạnh: hình bướu như Mougi & Kondoh (2012) dự đoán, nhưng thấp. Ma trận ngẫu nhiên
  không cho thấy điều này. Nó cần bão hòa (lợi ích không tăng mãi) và cấu
  trúc (cặp khép kín).
- **Hai lỗi đã sửa trong lúc làm:**
  - Bản Newton đầu tiên loại một loài ngay khi bước Newton làm nó âm tạm
    thời, nên cho 60 thay vì 61 loài. Giờ chỉ loại khi bước đã thu nhỏ hết
    cỡ mà loài vẫn âm.
  - Lời giải thích ban đầu luôn nói "xáo trộn thì mất ổn định", trong khi
    lưới thuần 0/5. Giờ lời giải thích đi theo đúng số liệu.
  - Bản đầu tìm λ₁ bằng lặp lũy thừa trên exp(J·T). Lưới có hỗ sinh có hai
    trị riêng chỉ cách nhau 6·10⁻⁵ (−0,00239 và −0,00245), lặp lũy thừa hội
    tụ rất chậm và dừng ở một giá trị lẫn giữa hai chế độ: −0,0028 ở γ = 1,
    −0,0030 ở γ = 0,5. Phổ QR (khớp numpy tới 10⁻¹⁴) cho −0,0024 ở cả hai.
    "Bướu" ở γ = 0,5 từng trông rõ gấp bốn lần thực tế.

### 🌌 Phổ trị riêng đầy đủ

`ma_tran.pho` tính **mọi** trị riêng, không chỉ λ₁:

1. **Dạng Hessenberg.** Biến đổi đồng dạng sơ cấp có chọn trụ (như `elmhes`
   của EISPACK) đưa J về ma trận chỉ còn một đường chéo phụ dưới đường chéo
   chính. Trị riêng không đổi.
2. **QR có dịch chuyển trên số phức.** H − μI = QR, rồi H ← RQ + μI, với n − 1
   phép quay Givens nên mỗi bước chỉ tốn O(n²). Dịch chuyển Wilkinson μ là
   trị riêng của khối 2×2 góc dưới gần H[n−1][n−1] hơn: hội tụ bậc hai,
   thường 2–3 bước cho mỗi trị riêng. Cứ 11 bước không tách được thì dùng
   một dịch chuyển "ngoại lệ" để phá chu trình.
3. **Tách khối.** Khi |H[k+1][k]| ≤ 10⁻¹⁵·(|H[k][k]| + |H[k+1][k+1]|), ma
   trận tách thành hai khối độc lập, giải đệ quy. Khối 2×2 giải trực tiếp
   bằng căn bậc hai phức.

Kiểm chứng: ±i của phép quay 90°, nghiệm 1…5 của ma trận đồng hành,
Σλ = vết J, Σλ² = vết J², và khớp `numpy.linalg.eigvals` tới 3·10⁻¹⁴ trên ma
trận ngẫu nhiên 100×100 (≈ 1,2 giây trong Node).

**Định luật elip** (Sommers và cộng sự 1988; Allesina & Tang 2012): trị riêng
của ma trận ngẫu nhiên S×S, phần tử ngoài đường chéo trung bình μ, phương sai
V, tương quan cặp ρ, rải đều trong elip tâm −d − μ, bán trục ngang
√(SV)(1 + ρ), bán trục dọc √(SV)(1 − ρ). Trung bình μ > 0 đẩy thêm một trị
riêng ngoại lai ra ≈ (S − 1)μ − d.

```
gleam run -- on-dinh ngau-nhien          # thuần săn mồi
gleam run -- on-dinh ngau-nhien pm=1     # thuần hỗ sinh
```

| S = 50, C = 0,2, σ = 0,5, d = 1, hạt 11 | Thuần săn mồi | Thuần hỗ sinh |
|---|---|---|
| ρ | < 0: elip hẹp ngang (0,57), cao dọc (2,59) | > 0: bè ngang (2,34), dẹt dọc (0,62) |
| λ₁ | −0,568 ± 0,528i → ổn định | +3,74 (ngoại lai, dự đoán +2,91) |
| Trị riêng trong elip | 96% | 98% |
| Re λ > 0 | 0/50 | 13/50 |

**Lưới thật thì khác hẳn.** 61 trị riêng của lưới thức ăn (21 thực, 20 cặp
phức) nằm gọn trong khoảng −0,74 … −0,0022, trong khi elip của một ma trận
ngẫu nhiên cùng S, V, ρ, d có mép phải ở +0,57. Phần lớn trị riêng dồn sát
trục thực gần −dᵢ của từng loài, chỉ vài cặp mồi – kẻ săn mạnh tạo dao động
(nhanh nhất chu kỳ ≈ 13,5 năm). Cấu trúc, không phải độ lớn tương tác, quyết
định phổ.

Trên trang web, thẻ **Mồi – kẻ săn** có phần "elip trị riêng": kéo S, C, σ,
tỉ lệ hỗ sinh, d và xem trị riêng (tính bằng chính `ma_tran.pho` đã biên
dịch) di chuyển so với elip và đường Re λ = 0.

## 🕸 Cấu trúc mạng và ổn định (`cau-truc`)

Thébault & Fontaine (2010, *Science* 329: 853) thấy kiến trúc giữ cho cộng
đồng ổn định **ngược nhau** ở hai loại mạng: mạng hỗ sinh (thụ phấn, phát tán
hạt) ổn định hơn khi **lồng** và kết nối nhiều, còn lưới săn mồi ổn định hơn
khi **chia khối** và kết nối ít. `cau-truc` dựng lại thí nghiệm đó, có kiểm
soát:

1. **Mạng hai phía** 15 cây × 15 động vật, luôn đúng 34 liên kết (C = 0,15),
   mỗi loài ít nhất một đối tác. Một tham số t ∈ [0, 1] kéo mạng từ ngẫu
   nhiên (t = 0) tới cấu trúc hoàn hảo nhất có thể (t = 1) theo một trong hai
   trục. Mỗi ô (i, j) có khóa t·d + (1 − t)·u, với d là "khoảng cách" tới cấu
   trúc lý tưởng, u ngẫu nhiên; chọn 34 ô có khóa nhỏ nhất.
   - **Lồng:** d nhỏ ở góc của các loài đa năng. Đo bằng NODF
     (Almeida-Neto và cộng sự 2008, dùng lại `cong_sinh.nodf`).
   - **Mô-đun:** d = 0 trong cùng khối, 1 giữa các khối (3 khối). Đo bằng độ
     mô-đun Q của Barber (2007) cho mạng hai phía với phân hoạch đã cài:
     ngẫu nhiên ≈ 0, tách khối hoàn toàn → 1 − 1/k.
2. **Động lực học** Lotka–Volterra, Holling II, tích phân RK4 300 năm rồi giải
   Newton tới cân bằng (loài đang chết dần bị loại, loài đã mất phải không
   xâm nhập lại được).
   - Hỗ sinh: dxᵢ/dt = xᵢ(rᵢ − xᵢ + Bᵢ/(1 + h·Bᵢ)), Bᵢ = Σⱼ aᵢⱼxⱼ;
     r ~ Đều(−0,4; 0,2) nên phần lớn loài cần đối tác mới tăng được.
   - Săn mồi: cây mất Σⱼ aᵢⱼAⱼ/(1 + h·Σₖ aₖⱼPₖ), động vật được 0,5 lần lượng
     ăn, chết 0,1–0,4/năm nếu không ăn.
3. **Đo** độ bền (tỉ lệ loài còn sống) và độ đàn hồi (−Re λ₁ tại cân bằng,
   phổ QR). Mạng thứ i của mọi điểm dùng **chung** bộ tham số loài: giữa các
   điểm chỉ cấu trúc khác.

Tham số chọn trước khi xem kết quả, theo một tiêu chí: mạng ngẫu nhiên giữ
khoảng 70–75% loài (không quá dễ, không quá khó). Kết quả với 20 mạng mỗi
điểm (`cau-truc ket-noi lap=20`, ± là sai số chuẩn):

| Độ bền | t = 0 | 0,25 | 0,5 | 0,75 | 1 |
|---|---|---|---|---|---|
| Hỗ sinh, lồng | 67,8 ± 3,3% | 69,5% | 81,0% | 94,0% | **98,5 ± 0,7%** |
| Hỗ sinh, mô-đun | 67,8% | 66,0% | 64,2% | 61,7% | 57,2 ± 3,7% |
| Săn mồi, lồng | 76,2 ± 1,4% | 65,8% | 54,5% | 42,2% | **27,5 ± 1,7%** |
| Săn mồi, mô-đun | 76,2% | 74,0% | 74,0% | 74,0% | 76,3 ± 1,1% |

| Độ bền theo độ kết nối C (mạng ngẫu nhiên) | 0,15 | 0,2 | 0,3 | 0,4 |
|---|---|---|---|---|
| Hỗ sinh | 67,8% | 93,2% | 99,8% | 100% |
| Săn mồi | 76,2% | 71,7% | 64,5% | 56,0% |

- **Khớp:** mạng hỗ sinh bền hơn khi lồng (+31 điểm %) và khi kết nối nhiều;
  lưới săn mồi bền hơn khi kết nối ít, và cấu trúc lồng hại nó rất nặng
  (−49 điểm %). Hỗ sinh: loài chuyên hóa bám vào lõi các loài đa năng nuôi lẫn
  nhau, lõi này hiếm khi sụp. Săn mồi: mạng lồng dồn mọi kẻ ăn vào vài cây đa
  năng, cây bị ăn kiệt rồi kéo theo các loài chuyên hóa.
- **Không khớp:**
  - Ở lưới săn mồi, mô-đun **không** làm tăng độ bền: 76,2% → 76,3%, nằm trong
    nhiễu (với 30 mạng: 75,9% → 76,1%).
  - Độ đàn hồi của lưới săn mồi lại **giảm** theo mô-đun (0,015 → 0,009/năm),
    trong khi Thébault & Fontaine thấy nó tăng. Các khối gần như tách rời nên
    nhiễu trong một khối lan sang khối khác rất chậm, và chế độ hồi phục chậm
    nhất càng chậm. Lợi ích của mô-đun mà họ thấy có thể cần những thứ mô hình
    này không có: phân bố độ mạnh tương tác khác, cạnh tranh giữa cây, hoặc
    mạng lớn hơn.
- **Cảnh báo:** đổi cấu trúc cũng đổi phân bố bậc (mạng lồng có vài loài rất
  đa năng), nên "lồng" ở đây gồm cả hiệu ứng của sự không đồng đều về bậc.

<p align="center"><img src="docs/hinh/cau-truc.svg" width="760" alt="Bốn biểu đồ theo độ cấu trúc t từ 0 tới 1: độ bền của mạng hỗ sinh tăng từ 69% lên 99% theo trục lồng nhưng giảm xuống 52% theo trục mô-đun; độ đàn hồi hỗ sinh tăng theo trục lồng; độ bền lưới săn mồi giảm từ 77% xuống 26% theo trục lồng và gần như không đổi theo trục mô-đun; độ đàn hồi săn mồi dao động, thấp nhất ở mô-đun hoàn hảo"></p>

```bash
gleam run -- cau-truc                      # cả hai loại, khoảng 30 giây
gleam run -- cau-truc ho-sinh ket-noi      # thêm quét độ kết nối
gleam run -- cau-truc svg=docs/hinh/cau-truc.svg
```

Trên trang web, thẻ **Mồi – kẻ săn** có phần "Ai nối với ai": chọn loại tương
tác, trục và t để xem ma trận của một mạng mẫu (loài chết hiện rỗng), cùng
đường quét độ bền tính dần ngay trong trình duyệt, khớp từng số với lệnh CLI.

## 🌳 ED thật từ cây phát sinh chủng loại (`uu-tien`)

Chỉ số EDGE (Isaac và cộng sự 2007) cộng hai thứ: loài **khác biệt tiến hóa** đến đâu
(ED) và **nguy cấp** đến đâu (GE). ED đo bằng thời gian, tức chiều dài các nhánh trên
cây phát sinh có định tuổi. Mỗi nhánh dài L có n loài con cháu thì chia đều L cho n
loài ấy (*fair proportion*):

```
ED(loài) = Σ  L(nhánh) / n(nhánh)      trên mọi nhánh từ gốc tới loài
EDGE     = ln(1 + ED) + GE · ln 2      GE: LC=0, NT=1, VU=2, EN=3, CR=4
```

Trước đây dự án chỉ **xấp xỉ** ED bằng Σ 1/n qua các bậc Lớp, Bộ, Họ, Chi trong chính
bộ dữ liệu nhỏ này. Bây giờ ED được tính trên **cây đã công bố của cả nhóm**, chẳng hạn
cả 5 911 loài thú chứ không chỉ 31 loài thú của dự án:

| Nhóm | Cây | Nguồn |
|---|---|---|
| Thú | 100 cây hậu nghiệm × 5 911 loài | Upham, Esselstyn & Jetz 2019, *PLoS Biology* 17: e3000494 |
| Chim | 100 × 9 993 | Jetz và cộng sự 2012, *Nature* 491: 444 |
| Bò sát có vảy | 100 × 9 755 | Tonini và cộng sự 2016, *Biological Conservation* 204: 23 |
| Rùa | 100 × 286 (chưa phủ hết) | Thomson, Spinks & Shaffer 2021, *PNAS* 118: e2012215118 |
| Cá sấu | 1 × 23 | Oaks 2011, *Evolution* 65: 3285 |
| Lưỡng cư | 100 × 7 238 | Jetz & Pyron 2018, *Nature Ecology & Evolution* 2: 850 |
| Cá sụn | 100 × 1 192 | Stein và cộng sự 2018, *Nature Ecology & Evolution* 2: 288 |
| Cá vây tia | 1 × 11 638 (loài có dữ liệu gen) | Rabosky và cộng sự 2018, *Nature* 559: 392 |
| Dương xỉ, thực vật có hạt | 100 cây bootstrap × 117 924 | Carruthers và cộng sự 2026, *Applications in Plant Sciences* e70092 |

Phần lớn cây lấy qua gói R [megatrees](https://github.com/daijiang/megatrees) 1.0.4
(Daijiang Li, MIT). Cây rùa là 100 cây hậu nghiệm trong bộ dữ liệu Dryad của tác giả
([doi:10.5061/dryad.jh9w0vt8w](https://doi.org/10.5061/dryad.jh9w0vt8w)). Cây cá sấu là
cây loài định tuổi của Oaks 2011, lấy bản do TimeTree lưu. Với nhóm có 100 cây, ED là **trung vị** và `[ ]` là khoảng 2,5–97,5% qua các cây:
cây khác nhau cho tuổi tách nhánh khác nhau, nên đó là độ bất định thật của ED.

```bash
gleam run -- uu-tien
```

```
  #  Loài                        IUCN    ED (triệu năm)          hạng    EDGE   Cây
  1. Bạch quả (Ginkgo)           EN     299                  99.999%    7.78   Dương xỉ và thực vật có hạt (Euphyllophyta)  (xấp xỉ cũ: 13)
  2. Giải Sin-hoe (Rùa Hồ Gươm)  CR    48.0 [38.0–58.9]        95.8%    6.66   Rùa (Testudines)                (xấp xỉ cũ: 4)
  3. Đồi mồi                     CR    39.6 [33.3–49.0]        92.8%    6.48   Rùa (Testudines)                (xấp xỉ cũ: 8)
  4. Bách vàng                   CR    37.7 [29.3–47.9]        98.3%    6.43   Dương xỉ và thực vật có hạt (Euphyllophyta)  (xấp xỉ cũ: 10)
  5. Cá mập voi                  EN    57.3 [36.1–102]         89.5%    6.14   Cá sụn (Chondrichthyes)         (xấp xỉ cũ: 18)
  6. Rùa xanh                    EN    48.4 [39.0–60.6]        96.2%    5.98   Rùa (Testudines)                (xấp xỉ cũ: 29)
  7. Hoàng đàn Hữu Liên          CR    16.6 [13.1–22.4]        90.0%    5.64   Dương xỉ và thực vật có hạt (Euphyllophyta)  (xấp xỉ cũ: 11)
  8. Cá sấu Xiêm                 CR    13.6                    30.4%    5.46   Cá sấu (Crocodylia)             (xấp xỉ cũ: 9)
  9. Tê giác Java                CR    12.9 [10.1–16.1]        94.0%    5.40   Thú (Mammalia)                  (xấp xỉ cũ: 2)
 10. Tê tê Java                  CR    12.5 [9.21–19.6]        93.5%    5.38   Thú (Mammalia)                  (xấp xỉ cũ: 3)
 11. Cá mập hổ                   NT    87.9 [60.6–106]         97.1%    5.18   Cá sụn (Chondrichthyes)         (xấp xỉ cũ: 51)
 12. Gõ đỏ                       EN    20.7 [7.50–25.9]        89.6%    5.16   Dương xỉ và thực vật có hạt (Euphyllophyta)  (xấp xỉ cũ: 31)
 13. Sao la                      CR    8.60 [4.16–11.5]        84.3%    5.03   Thú (Mammalia)                  (xấp xỉ cũ: 15)
 14. Lan hài hồng                CR    7.69 [4.18–9.92]        57.2%    4.93   Dương xỉ và thực vật có hạt (Euphyllophyta)  (xấp xỉ cũ: 1)
 15. Cò thìa                     EN    15.8 [9.75–26.5]        89.8%    4.90   Chim (Aves)                     (xấp xỉ cũ: 22)
 16. Thông hai lá dẹt            VU    32.0 [23.8–50.1]        98.2%    4.88   Dương xỉ và thực vật có hạt (Euphyllophyta)  (xấp xỉ cũ: 49)
```

Vài điều đọc được từ bảng:

- **Rùa Hồ Gươm** (giải Sin-hoe) đứng thứ 2, ngay sau bạch quả: ED 48 triệu năm, khác
  biệt hơn 95,8% loài rùa. Rùa biển cũng có ED cao (đồi mồi 39,6, rùa xanh 48,4). Tuy vậy,
  cây rùa mới có 286 loài trên khoảng 360. Cây **thiếu họ hàng gần** của cả ba loài này
  (*Rafetus euphraticus*, loài duy nhất cùng chi với rùa Hồ Gươm; *Natator depressus*;
  *Lepidochelys kempii*), nên nhánh chung chỉ chia cho ít loài hơn và **ED cao hơn thực
  tế**. Lệnh `uu-tien` và `xem` in rõ cảnh báo này; con số không bị sửa tay.
- **Cá sấu Xiêm** chỉ khác biệt hơn 30% trong 23 loài cá sấu, vì chi *Crocodylus* tỏa nhánh
  rất gần đây (Oaks 2011). Nó vẫn đứng thứ 8 nhờ mức CR.
- **Sao la** từng đứng thứ 15 theo cách xấp xỉ cũ vì họ Trâu bò có nhiều đại diện trong
  dữ liệu. Trên cây thật, sao la có ED 8,6 triệu năm và khác biệt hơn 84% loài thú, vì
  chi *Pseudoryx* chỉ có một loài.
- **Bạch quả** có ED 299 triệu năm, khác biệt hơn 99,999% trong 117 924 loài cây: cả một
  lớp thực vật chỉ còn một loài sống.
- **Lan hài hồng** từng đứng đầu theo cách cũ (ít họ hàng trong dữ liệu) nhưng
  trên cây thật chỉ hơn 57% loài cây, vì họ Lan có gần 30 nghìn loài.
- Hai cách tính ED có xếp hạng giống nhau đến đâu? Tương quan hạng Spearman trong cùng một
  cây là 0,58 cho thú, 0,41 cho chim, 0,21 cho thực vật. Cách xấp xỉ theo bậc phân loại
  sai nhiều nhất ở thực vật.

Lưu ý:

- ED **chỉ so được trong cùng một cây**: cây càng nhiều loài thì ED trung bình càng nhỏ.
  Bảng gộp chỉ để tham khảo; danh sách EDGE chính thức của ZSL lập riêng từng nhóm.
- Tên trên cây khác tên dự án chỉ được ghép khi có cơ sở: sếu đầu đỏ là *Grus antigone*
  trong Jetz 2012 (nay là *Antigone antigone*), trâu nhà dùng trâu rừng *Bubalus arnee*.
  Trên cây rùa, lá `Rafetus_sp` là mẫu AMNH 200163, được ghi là *Rafetus swinhoei* trong
  cây đầy đủ của cùng bộ dữ liệu; đồi mồi bị ghi sai chính tả thành `Eretmocelys`.
- **34 loài chưa vào bảng** và được liệt kê kèm lý do, không bị đoán ED. Lý do gồm:
  chưa có cây định tuổi cho côn trùng, nấm, san hô, rêu;
  một số loài không có trên cây (pơ mu, thủy tùng, nghiến); IUCN chưa đánh giá loài (không có GE).
- Mỗi trang loài trong [`docs/loai/`](docs/loai/) có thêm dòng *Khác biệt tiến hóa (ED)*.

Cách tính được kiểm chứng ba lớp:

1. **Test trên cây nhỏ tính tay**: ví dụ hình 1 của Isaac và cộng sự 2007, và tổng ED
   của mọi loài phải bằng đúng tổng chiều dài cây (PD).
2. **Tổng ED = PD trên cây thật** (thú, chim, thực vật 117 924 lá).
3. **Đối chiếu độc lập** bằng Python, tính thẳng từ ma trận cạnh trong tệp `.rda`
   (không qua Newick, không qua Gleam): sao la 8,5974 [4,1581; 11,5084], bách vàng
   37,6926 [29,2544; 47,9050], khớp đến chữ số cuối. Cây rùa và cá sấu được tính lại
   bằng một đoạn Python riêng trên cùng tệp Newick: rùa Hồ Gươm 47,9728 [37,9991; 58,8922],
   cá sấu Xiêm 13,6354, khớp với Gleam.

Cách tạo lại dữ liệu: xem [`scripts/cay/README.md`](scripts/cay/README.md).

## 🛡 Nhóm bảo vệ theo pháp luật Việt Nam (`bao-ve`)

Danh lục Đỏ IUCN cho biết loài nguy cấp đến đâu **trên toàn cầu**. Còn ở Việt Nam,
việc được khai thác hay buôn bán một loài phụ thuộc vào việc loài có tên trong danh
mục loài nguy cấp, quý, hiếm của Nhà nước hay không. Danh mục hiện hành là **Phụ lục
I của Thông tư 85/2025/TT-BNNMT** (Bộ Nông nghiệp và Môi trường, ký 31/12/2025, hiệu
lực 01/01/2026; Thông tư 27/2025/TT-BNNMT hết hiệu lực từ ngày đó). Phụ lục này đặt hai
danh mục vào cùng một bảng. Trước đây hai danh mục ấy được ban hành kèm Nghị định
64/2019/NĐ-CP và Nghị định 84/2021/NĐ-CP:

- **Nhóm I**: nghiêm cấm khai thác và sử dụng mẫu vật khai thác từ tự nhiên vì
  mục đích thương mại. **Nhóm II**: hạn chế.
- Cột **X**: Danh mục loài nguy cấp, quý, hiếm được ưu tiên bảo vệ (Luật Đa dạng
  sinh học). Cột **IA/IB/IIA/IIB**: Danh mục thực vật rừng (A), động vật rừng (B)
  nguy cấp, quý, hiếm (Luật Lâm nghiệp).

```
$ gleam run -- bao-ve
🛡  BẢO VỆ THEO PHÁP LUẬT VIỆT NAM
Phụ lục I "Loài nguy cấp, quý, hiếm", Thông tư 85/2025/TT-BNNMT (ký 31/12/2025, hiệu lực 01/01/2026)

Nhóm I : nghiêm cấm khai thác và sử dụng mẫu vật khai thác từ tự nhiên vì mục đích thương mại.
Nhóm II: hạn chế khai thác và sử dụng mẫu vật khai thác từ tự nhiên vì mục đích thương mại.
X      : có tên trong Danh mục loài nguy cấp, quý, hiếm được ưu tiên bảo vệ.
IA–IIB : Danh mục thực vật rừng (A), động vật rừng (B) nguy cấp, quý, hiếm.

  Loài                        IUCN  Ưu tiên  Rừng    TT  Trang

Nhóm I · Động vật (33)
  Cá sấu nước mặn             LC    –        IB       1      4
  Cá sấu Xiêm                 CR    –        IB       2      4
  Rắn hổ mang chúa            VU    X        IB       6      4
  Giải Sin-hoe (Rùa Hồ Gươm)  CR    X        IB      15      5
  Rùa xanh                    EN    X        –       17      5
  …
Tổng: 51/103 loài đang sống có tên (Nhóm I: 38, Nhóm II: 13). TT = số thứ tự trong văn bản, Trang = trang bản PDF Phụ lục I, ?? = IUCN chưa xác minh.

Luật VN khác IUCN:
  • Nhóm I dù IUCN chưa xếp vào nhóm bị đe dọa: Mang Trường Sơn (DD), Cá sấu nước mặn (LC)
  • IUCN bị đe dọa (CR/EN/VU) nhưng không có tên: Bò xám (Kouprey) (CR), Cá chép (VU), Sam ba gai (EN), Cá mập voi (EN), Trầm hương (Dó bầu) (CR), Bạch quả (Ginkgo) (EN), Dầu rái (VU)
```

Bảng không bị gõ tay. `scripts/bao_ve/tao_bao_ve.py` đọc chữ của bản PDF chính thức
([Phụ lục I](https://datafiles.chinhphu.vn/cpp/files/vbpq/2026/01/85-bnnmt-pl1.pdf),
bản chữ trích ra nằm trong `docs/du_lieu/tt-85-2025-phu-luc-1.txt`) và sinh
`du_lieu/bao_ve_vn.gleam`. Script tìm từng loài theo tên khoa học, sau đó tìm theo mục
chung cả chi (`Cycas spp.`). Tên lệch chỉ được ghép khi có lý do ghi rõ, chẳng hạn sếu
đầu đỏ (văn bản ghi *Grus antigone*) hay cu li nhỏ (*Xanthonycticebus pygmaeus*). Kết quả
đã được đối chiếu bằng mắt với ảnh các trang PDF. Một số điều đáng chú ý:

- **Cá sấu nước mặn** chỉ ở mức LC trên Danh lục Đỏ, nhưng ở Việt Nam thuộc Nhóm I.
  Ngược lại, **bò xám** CR mà không có tên. Bò xám từng có tên ở mục 50 của danh mục
  ưu tiên bảo vệ kèm Nghị định 64/2019.
- **Sâm Ngọc Linh** có hai mục: Nhóm I nếu từ rừng tự nhiên, Nhóm II nếu trồng cấy nhân tạo.
- Rùa biển và bò biển chỉ có trong danh mục ưu tiên bảo vệ. Chúng không thuộc
  danh mục động vật **rừng**.
- Giống lúa, giống lợn địa phương trong Phụ lục I là giống cây trồng và vật nuôi,
  không phải loài hoang dã, nên không được tính cho lúa hay lợn rừng.
- Theo văn bản, tên gọi chính thức của loài là tên khoa học; tên tiếng Việt chỉ để
  tham khảo. Vì vậy *Paphiopedilum delenatii* trong văn bản là "Lan hài đỏ".

Lệnh `xem <mã>`, trang Markdown của từng loài (`docs/loai/`) và trang web đều có dòng
"Bảo vệ tại VN". Trên web, thẻ loài có huy hiệu VN I / VN II, và ô lọc có thêm hai mục
theo danh mục này.

**Sách Đỏ Việt Nam (2007)** là một cuốn sách, không phải văn bản pháp luật. Bậc đánh giá
của sách chưa được điền vì chưa tìm được bản chính thức trực tuyến để đối chiếu. Các
trang Wikipedia đang dùng lẫn thang cũ (E/V/R/T) với thang mới và hầu như không dẫn
trang sách, nên không được dùng làm nguồn.

## 🦐 Ước lượng phản ứng chức năng từ thí nghiệm thật (`phan-ung`)

Mọi phần trên đều **giả định** sẵn phản ứng Holling. `phan-ung` làm ngược lại:
lấy số liệu thí nghiệm cho ăn đã công bố rồi hỏi dữ liệu ủng hộ đường cong
nào. Mỗi lần thí nghiệm là một kẻ săn, N₀ con mồi, đếm số bị ăn sau T giờ.

**Dữ liệu thật, không tự đặt:** chép nguyên từ tệp `.RData` của gói R
[`frair`](https://github.com/dpritchard/frair) 0.5.203 (Pritchard và cộng sự
2017, GPL-2) bằng `scripts/sinh_cho_an.py`, kiểm tra lại cỡ mẫu và tổng trong test.

| Bộ dữ liệu | Kẻ săn → con mồi | T | Nhóm | Nguồn |
|---|---|---|---|---|
| `gammarus` | tôm nước ngọt *Gammarus* → ấu trùng ruồi đen *Simulium* | 40 giờ | *G. pulex* (xâm hại), *G. d. celticus* (bản địa), 112 lần mỗi nhóm | Paterson và cộng sự 2014, *J. Anim. Ecol.* 84: 453–463 |
| `bythotrephes` | bọ nước *Bythotrephes* → phù du ba cỡ | 12 giờ | mồi nhỏ, vừa, lớn, 24 lần mỗi nhóm | Barrios-O'Neill (dữ liệu mẫu của `frair`) |

**Mồi không được thay** nên mồi cạn dần trong lúc thí nghiệm, và không thể
khớp thẳng f(N) = aN/(1 + ahN). Phải tích phân dN/dt = −f(N) trên [0, T].
Với loại II, nghiệm là phương trình kẻ săn ngẫu nhiên Royama (1971) – Rogers
(1972), giải gọn bằng hàm Lambert W:

```
Nₑ = N₀(1 − e^(a(Nₑh − T)))   ⇒   Nₑ = N₀ − W(ahN₀·e^(−a(T − hN₀))) / (ah)
```

| Mô hình | Số bị ăn kỳ vọng | k |
|---|---|---|
| Loại I | N₀(1 − e^(−aT)) | 1 |
| Loại II (Rogers) | như trên, a hằng | 2 |
| Loại III (Hassell 1978) | Rogers với a = b·N₀ | 2 |
| Lũy thừa (Real 1977) | Rogers với a = b·N₀^q | 3 |

- **Khớp:** hợp lý cực đại, số bị ăn ~ Nhị thức(N₀, Nₑ/N₀). Tối ưu bằng
  Nelder–Mead trên log a, log h từ 6–12 điểm xuất phát rồi khởi động lại.
  Hàm W tính trên thang log (Halley, hoặc Newton trên w + ln w = L) để không
  tràn số khi e^L vượt 10³⁰⁸.
- **Khoảng tin cậy 95%:** Wald trên thang log, từ nghịch đảo Hessian sai phân
  trung tâm của −ln L.
- **Chọn mô hình:** AICc = −2 ln L + 2k + 2k(k+1)/(n−k−1), ΔAICc và trọng số
  Akaike w. Trong các mô hình có ΔAICc ≤ 2, chọn mô hình ít tham số nhất.
- **Phép thử Juliano (2001):** hồi quy logistic bậc ba (IRLS) của tỉ lệ bị
  ăn theo N₀. Hệ số bậc một âm là kiểu loại II, dương là kiểu loại III.
- **Đối chiếu:** chạy lại cùng phép khớp bằng scipy (Nelder–Mead + `lambertw`).
  Mọi −ln L và AICc khớp tới 0,001; khoảng tin cậy khớp tới 3 chữ số.

Kết quả (`gleam run -- phan-ung`):

| Nhóm | Loại I | Loại II | Loại III | Lũy thừa | Chọn | h (giờ/con) | Juliano |
|---|---|---|---|---|---|---|---|
| *G. pulex* (xâm hại) | 758,41 | 587,26 | 625,62 | **583,63** | Lũy thừa (w = 0,86) | 1,34 [0,04; 40] | −, z = −5,4 |
| *G. d. celticus* (bản địa) | 702,33 | **502,24** | 508,48 | 504,17 | Loại II (w = 0,70) | 5,61 [4,84; 6,50] | −, z = −2,5 |
| *Bythotrephes*, mồi nhỏ | 90,67 | 93,06 | **84,50** | 85,84 | Loại III (w = 0,64) | 1,09 [0,82; 1,45] | +, z = +2,2 |
| *Bythotrephes*, mồi vừa | 80,27 | 82,66 | 70,02 | **68,97** | Loại III (tiết kiệm) | 0,86 [0,62; 1,22] | +, z = +1,5 |
| *Bythotrephes*, mồi lớn | 98,20 | 77,44 | **74,79** | 77,33 | Loại III (w = 0,65) | 1,69 [1,40; 2,05] | +, z = +0,8 |

<p align="center"><img src="docs/hinh/phan-ung.svg" width="760" alt="Năm biểu đồ số mồi bị ăn theo mật độ ban đầu, chấm là từng lần thí nghiệm, hai đường là mô hình loại II và loại III đã khớp: hai loài Gammarus cong bão hòa quanh 6–10 con, ba cỡ mồi của Bythotrephes cong hình chữ S nhẹ ở mật độ thấp"></p>

Những điều số liệu nói:

- **Loài xâm hại ăn khỏe hơn.** Theo loại II, *G. pulex* có h = 3,42 giờ
  [2,93; 4,00], *G. d. celticus* có h = 5,61 giờ [4,84; 6,50]. Hai khoảng tin
  cậy không chồng nhau, nên trần ăn T/h là 11,7 con so với 7,1 con trong 40
  giờ. Tốc độ tấn công a gần như bằng nhau (0,062 và 0,059). Điều này khớp
  với lập luận của Paterson và cộng sự: phản ứng chức năng mạnh hơn dự báo tác
  động lớn hơn của loài xâm hại.
- **AICc chọn mô hình lũy thừa cho *G. pulex* nhưng q = −0,61 [−1,28; 0,06].**
  q âm nghĩa là tốc độ tấn công *giảm* khi mồi nhiều, ngược với loại III, và
  khoảng tin cậy vẫn chứa 0 (tức loại II). h của mô hình này trải từ 0,04 đến
  40 giờ. Lệnh in cảnh báo này thay vì báo "29,8 con" như một kết quả chắc chắn.
- **Bythotrephes là loại III**, đúng như lý do bộ dữ liệu này được đưa vào
  `frair`. Với mồi nhỏ và mồi vừa, loại II còn tệ hơn loại I: h chạm biên 0,
  và lệnh in "h → 0 (chạm biên: về loại I)" thay cho một khoảng tin cậy vô nghĩa.
- **Hai phép thử không phải lúc nào cũng đồng ý.** Với mồi lớn, hồi quy bậc
  một cho tỉ lệ bị ăn giảm rõ (z = −4,4) nhưng hệ số bậc một của hồi quy bậc
  ba chỉ hơi dương (z = +0,8), còn AICc chọn loại III. Một hệ số không rõ dấu
  không phải là bằng chứng, nên lệnh ghi "nghiêng về" chứ không ghi "là".

**Một lỗi đã gặp:** bản đầu tính sai hằng số tổ hợp, −ln L lệch 31 đơn vị so
với scipy. Nguyên nhân là `int.range(2, n + 1, …)` của Gleam **đếm ngược** khi
điểm đầu lớn hơn điểm cuối. Với n = 0 nó cộng ln 2 + ln 1 thay vì không cộng gì,
nên 0! bị tính thành 2. Hằng số này không đổi theo tham số nên ước lượng vẫn
đúng, nhưng AIC so giữa các bộ dữ liệu thì sai. Có test riêng cho trường hợp
N₀ = 1.

```bash
gleam run -- phan-ung                              # cả hai bộ dữ liệu, ~6 giây
gleam run -- phan-ung gammarus                     # kèm so sánh h giữa hai loài
gleam run -- phan-ung bythotrephes nhom=vua svg=vua.svg
```

Trên trang web, thẻ **Mồi – kẻ săn** có phần "Đường cong ăn mồi đo từ thí
nghiệm thật": chọn nhóm để xem các chấm thí nghiệm (to hơn khi nhiều lần trùng
nhau), bốn đường đã khớp, bảng AICc và phép thử Juliano. Bấm một dòng của bảng
để làm nổi đường cong tương ứng. Trình duyệt khớp lại từ đầu bằng chính
`phan_ung.gleam` đã biên dịch.

### 📂 Dữ liệu của bạn: CSV và JSON (`tep=`, `xuat=`)

`phan-ung` khớp được cả dữ liệu thí nghiệm của bạn. Bộ đọc nằm trong
`doc_du_lieu.gleam`, thuần Gleam, nên chạy y hệt trên dòng lệnh lẫn trong
trình duyệt:

- **CSV** theo RFC 4180: ô trong ngoặc kép, `""` là một dấu ngoặc kép, xuống
  dòng trong ô, CRLF, BOM của Excel. Dấu phân cách `,` `;` hoặc tab được tự nhận
  từ dòng đầu, vì Excel tiếng Việt hay xuất bằng `;`. Cột nhận theo tên:
  `density`/`n0`/`mat_do`, `eaten`/`an`/`bi_an`, tùy chọn `alive`/`con_song`
  (khi có thì phải bằng N₀ − số bị ăn) và `group`/`nhom`/`spp`. Số dạng `12`,
  `12.0` hay `12,0` đều đọc được.
- **JSON** qua `JSON.parse` thành `Dynamic`, rồi giải bằng
  `gleam/dynamic/decode`. Nhận hai dạng: mảng bản ghi
  `[{"density": 2, "eaten": 1, "group": "A"}, …]`, hoặc đối tượng có siêu dữ
  liệu `{"thoi_gian": 24, "nguon": …, "nhom": [{"ten": …, "thi_nghiem": [[2, 1], …]}]}`,
  là dạng mà `xuat=…json` ghi ra.
- **Lỗi chỉ đúng chỗ**: "CSV dòng 3: số bị ăn 5 phải trong [0, N₀ = 2]",
  "JSON: cần số nguyên, gặp số ở [1].density", hay thiếu T. Mỗi nhóm phải
  có ít nhất 5 lần thí nghiệm ở ít nhất 2 mật độ, đủ để so bốn mô hình bằng AICc.
- **Đọc–ghi vòng tròn** được kiểm tra trong test: ghi cả hai bộ dữ liệu có sẵn
  ra CSV và JSON rồi đọc lại, phải được đúng từng lần thí nghiệm. Khớp từ
  `gammarus.csv` cho −ln L = 249.06, giống hệt bộ có sẵn.

```bash
gleam run -- phan-ung gammarus xuat=gammarus.csv     # ghi mẫu
gleam run -- phan-ung tep=docs/du_lieu/gammarus.csv T=40
gleam run -- phan-ung tep=docs/du_lieu/bythotrephes.json   # T có trong tệp
```

Hai tệp mẫu nằm trong [`docs/du_lieu/`](docs/du_lieu/), kèm nguồn trích dẫn.
Trên trang web, nút **📂 Dùng dữ liệu của bạn** (bấm hoặc kéo thả) đọc tệp ngay
trong trình duyệt, không gửi đi đâu. Các nhóm trong tệp hiện thành nút mới,
và trang cũng cho tải hai tệp mẫu về.

## Các khái niệm khoa học được mô hình hóa

**Phân loại & tiến hóa**
- **Tổ tiên chung gần nhất:** so dòng dõi Giới → Ngành → Lớp → Bộ → Họ → Chi → Loài.
  Ví dụ: voi ma mút và voi châu Á cùng họ Elephantidae; chim thủy tổ
  Archaeopteryx và cò trắng cùng lớp Aves.
- **Hóa thạch sống:** loài nay còn sống, thuộc dòng dõi gần như không đổi suốt
  hàng chục tới hàng trăm triệu năm (sam, bạch quả, thông nước, cá sấu, dương xỉ, rêu).

**Thời gian địa chất**
- 12 kỷ theo Bảng niên đại địa tầng quốc tế (ICS), 5 lần đại tuyệt chủng ("Big Five").
- **Đồng hồ 24 giờ:** nén 538,8 triệu năm vào một ngày để thấy con người
  xuất hiện muộn tới mức nào.
- **Cùng thời:** phép giao hai khoảng thời gian `[đến, từ]`.

**Sinh thái**
- **Bậc dinh dưỡng:** sinh vật sản xuất = 1; sinh vật tiêu thụ = 1 + trung bình
  bậc của các con mồi (công thức Levine).
- **Tuyệt chủng dây chuyền** (secondary extinction): xóa một loài, rồi lặp lại
  việc xóa mọi loài mất *hết* nguồn thức ăn, tới khi ổn định.
- **Tài nguyên then chốt:** cây sung (Ficus) đứng đầu bảng. Kết quả này khớp
  với nhận định phổ biến trong sinh thái học rằng Ficus là "tài nguyên then
  chốt" của rừng nhiệt đới.

**Bảo tồn**
- Sách Đỏ IUCN: EX, CR, EN, VU, NT, LC, DD.
- 8 nhóm mối đe dọa: săn bắt, bẫy dây, buôn bán, mất sinh cảnh, khai thác,
  ô nhiễm, biến đổi khí hậu, xung đột với con người.
- **Chỉ số EDGE** (*Evolutionarily Distinct & Globally Endangered*, Isaac và cộng
  sự, 2007): `EDGE = ln(1 + ED) + GE · ln 2`. ED là tổng chiều dài nhánh chia đều cho
  số loài con cháu (*fair proportion*), tính trên cây phát sinh có định tuổi đã công
  bố của cả nhóm (`cay_phat_sinh.gleam`, `du_lieu/ed_cay.gleam`). Loài chưa có trên cây
  nào thì chỉ còn cách xấp xỉ cũ, Σ 1/n qua các bậc Lớp, Bộ, Họ, Chi (`bao_ton.ed`).
- **Tuyệt chủng cục bộ:** tê giác Java biến mất khỏi Việt Nam năm 2010 nhưng
  vẫn còn ở Indonesia.

## Những gì học được về Gleam

1. **Kiểu tùy biến thay cho enum, class và null.** `NienDai` có 3 biến thể
   (`HienDai`, `HoaThachSong`, `DaTuyetChung`), mỗi biến thể mang dữ liệu
   riêng. Nếu một `case` quên xử lý biến thể nào, trình biên dịch báo lỗi ngay.
2. **Cập nhật bản ghi + pipe = DSL dữ liệu:**
   `dv(...) |> de_doa([SanBat]) |> bao_ton_tai(["VQG Cát Bà"])`.
   Mỗi bước tạo một bản ghi mới bằng `Loai(..l, truong: x)`.
3. **Bất biến hoàn toàn.** Gleam không có vòng `for` và không có biến gán lại.
   BFS, DFS và mô phỏng lan truyền đều dùng đệ quy với tập `da_tham` truyền qua tham số.
4. **`use` để làm phẳng callback:** `use l <- result.try(dict.get(luoi, ma))`.
5. **Pattern matching** cho bộ phân tích CLI (`["cung-thoi", a, b] -> ...`) và
   để lấy dữ liệu ra (`let assert HoaThachSong(dong_doi:, ..) = l.nien_dai`).
6. **Phép toán số thực có toán tử riêng:** `+.`, `/.`, `<.`. Gleam không tự đổi
   `Int` sang `Float`.
7. **FFI hai nền:** mỗi hàm ngoài có một `@external(erlang, …)` và một `@external(javascript, …)`: đọc
   tham số, kiểm tra terminal để tô màu, đọc/ghi tệp, `cos`, JSON.
8. **Hàm thuần dễ test:** `chay(args) -> String` không đụng tới I/O. Có 191 test,
   một số test kiểm tra *toàn vẹn dữ liệu*: các kỷ phải liên tục, loài bị đe
   dọa phải ghi mối đe dọa, loài tuyệt chủng phải mang nhãn EX…

## ⚠️ Lưu ý về dữ liệu

Bộ dữ liệu chỉ phục vụ việc học:
- **Lưới thức ăn đã được giản lược rất nhiều.** Bốn hệ sinh thái được tách rời hoàn toàn, dù ngoài tự nhiên một số loài (khỉ đuôi dài, lợn rừng) sống ở nhiều sinh cảnh. Ngoài tự nhiên, voọc, chà vá và
  sao la ăn lá của hàng chục loài cây; ở đây chỉ ghi cây sung. Thức ăn của sao
  la dựa trên các ghi nhận ít ỏi khi nuôi nhốt.
- **Quan hệ cộng sinh cũng được giản lược.** "Bắt buộc" nghĩa là bắt buộc *trong bộ dữ liệu*. Ngoài tự nhiên, Ficus racemosa chỉ có một loài ong thụ phấn, nhưng sầu riêng hay thông còn có thêm đối tác dự phòng. Thức ăn của loài thụ phấn (mật, phấn, quả) không đưa vào lưới thức ăn.
- **Tình trạng IUCN có thể đã thay đổi.** Nhãn `?? – Chưa xác minh` nghĩa là dự
  án chưa kiểm chứng số liệu, không có nghĩa là IUCN chưa đánh giá.
- **Niên đại hóa thạch là khoảng gần đúng.**
- Trước khi trích dẫn, hãy kiểm tra trên [iucnredlist.org](https://www.iucnredlist.org)
  và Sách Đỏ Việt Nam. Danh mục bảo vệ của Việt Nam được sửa đổi định kỳ, nên hãy xem
  văn bản hiện hành trên [vanban.chinhphu.vn](https://vanban.chinhphu.vn).

## Hướng nghiên cứu tiếp

- [x] Bổ sung thức ăn cho sao la, voọc, chà vá
- [x] Thêm sinh vật tiền sử & thời gian địa chất
- [x] Mở rộng Sách Đỏ: mối đe dọa, nơi bảo tồn, EDGE, tuyệt chủng cục bộ
- [x] Thêm nhóm bảo vệ theo pháp luật VN (Phụ lục I, Thông tư 85/2025/TT-BNNMT): `bao-ve`
- [ ] Thêm bậc Sách Đỏ Việt Nam 2007 (cần bản chính thức để đối chiếu)
- [x] Đọc dữ liệu từ file JSON/CSV bằng `gleam/dynamic/decode` (`phan-ung tep=`)
- [x] Thêm quan hệ **cộng sinh** và **thụ phấn**: phân loại +/+, +/0, +/−, tuyệt chủng đồng hành, mạng thụ phấn (NODF), mô hình hỗ sinh có ngưỡng Allee
- [x] Đưa quan hệ hỗ sinh vào `luoi-dong`: lợi ích bão hòa theo thang tốc độ, tuyệt chủng đồng hành động, bùng nổ thời gian hữu hạn
- [x] Ổn định của lưới khi tỉ lệ hỗ sinh / ăn thịt thay đổi (Mougi & Kondoh 2012): trị riêng ma trận Jacobi tại điểm cân bằng
- [x] Mô phỏng quần thể Lotka–Volterra (RK4, sức chứa K, khai thác)
- [x] Lotka–Volterra nhiều loài (ma trận tương tác cho cả lưới thức ăn)
- [x] Tìm điểm cân bằng của GLV (Newton, cân bằng biên) và xét ổn định qua trị riêng ma trận Jacobi
- [x] Phổ trị riêng đầy đủ (QR) để vẽ elip trị riêng, không chỉ trị riêng phải nhất
- [x] Ổn định theo cấu trúc mô-đun và lồng (Thébault & Fontaine 2010): mạng hỗ sinh lồng, lưới săn mồi mô-đun
- [x] Phản ứng chức năng Holling loại II (kẻ săn "no" khi mồi nhiều), nghịch lý làm giàu, biểu đồ rẽ nhánh
- [x] Phản ứng Holling loại III (chữ S, nơi trú ẩn, chuyển mồi), tiêu chí ổn định tổng quát qua độ đàn hồi η
- [x] Phản ứng phụ thuộc kẻ săn Beddington–DeAngelis: cân bằng bằng chia đôi, ổn định qua ma trận Jacobi, K_c bằng chia đôi
- [x] Phản ứng tỉ lệ Arditi–Ginzburg: bất biến theo K, tuyệt chủng tất định, tốc độ tăng trưởng khi hiếm
- [x] Ước lượng tham số phản ứng chức năng từ dữ liệu thí nghiệm cho ăn (hợp lý cực đại, Rogers + Lambert W) và chọn mô hình bằng AICc
- [x] Thêm yếu tố ngẫu nhiên (Gillespie): nhân khẩu, môi trường, thảm họa; MVP; công thức chính xác thời gian tới tuyệt chủng
- [x] Biểu đồ braille có màu trong terminal và ảnh SVG sáng / tối
- [x] Gillespie cho cặp mồi – kẻ săn: chu kỳ Lotka–Volterra tất định sống mãi, bản ngẫu nhiên sớm muộn cũng mất một loài
- [x] Mồi – kẻ săn ngẫu nhiên trên nhiều mảnh sống có di cư (metapopulation, như thí nghiệm Huffaker)
- [x] Nhiều mảnh trên lưới 2 chiều (sóng xoắn ốc)
- [x] Lưới 2 chiều ngẫu nhiên (tau-leap): nhiễu phá vỡ và sinh ra xoắn ốc
- [x] Mảnh có chất lượng khác nhau (nguồn – hút)
- [x] Ảnh thật cho từng loài (iNaturalist, Smithsonian, Wikimedia Commons, giấy phép mở)
- [x] Bài viết chi tiết cho từng loài, một trang Markdown cho mỗi loài
- [x] Tìm trong bài viết, đố vui (web và dòng lệnh), dòng thời gian 538 triệu năm
- [x] Dùng khi mất mạng (PWA)
- [x] Ảnh mẫu vật cho 6 hoá thạch còn thiếu (Wikimedia Commons, duyệt bằng mắt từng ảnh)
- [ ] Ảnh cho 3 loài còn thiếu (bò xám, trai lý, Titanoboa): Commons chỉ có tranh vẽ hoặc tranh phục dựng
- [x] Suy thoái cận huyết, vòng xoáy tuyệt chủng và cứu hộ di truyền (nhập cư)
- [x] Trang HTML tương tác (kéo thanh trượt b, d, K, th rồi xem quỹ đạo ngay)
- [x] Tính ED thật từ cây phát sinh chủng loại có chiều dài nhánh
- [x] Chạy trên Erlang/BEAM (OTP ≥ 27), đầu ra giống bản JavaScript từng ký tự
- [x] Chạy song song các lần mô phỏng trên BEAM
- [x] Chạy song song trên trang web (Web Worker), kể cả hoạt hình lưới
- [x] Gộp và nén JavaScript khi đưa lên GitHub Pages, mở trang nhanh hơn trên mạng chậm
- [x] Kiểm tra trang bằng trình duyệt thật trong CI trước khi triển khai

## Cấu trúc

```
src/
  sinh_quyen.gleam              CLI: phân tích tham số → chuỗi kết quả
  sinh_quyen_ffi.mjs            Cầu nối JavaScript thuần (chạy cả trong trình duyệt)
  sinh_quyen_node.mjs           Cầu nối chỉ cho Node (argv, isTTY, ghi tệp)
  sinh_quyen_ffi.erl            Cầu nối cho Erlang/BEAM (cả hai phần trên)
  sinh_quyen_song_song.erl      list.map song song trên BEAM (cho song_song.gleam)
  sinh_quyen/
    loai.gleam                  Kiểu dữ liệu: Loai, PhanLoai, TinhTrang, NienDai, MoiDeDoa
    du_lieu.gleam               Gộp toàn bộ dữ liệu
    du_lieu/
      tao.gleam                 Hàm dựng + bộ biến đổi (de_doa, bao_ton_tai, nien_dai...)
      dong_vat.gleam            32 loài động vật của lưới chính
      he_sinh_thai.gleam        4 hệ sinh thái: núi đá vôi, rừng khộp, rừng ngập mặn, biển
      thuc_vat.gleam            27 loài thực vật
      nam.gleam                 5 loài nấm
      thu_phan.gleam            Loài thụ phấn, phát tán hạt, nấm rễ lan và cây của chúng
      quan_he.gleam             18 quan hệ hỗ trợ giữa các loài
      tien_su.gleam             21 sinh vật tiền sử
      cho_an.gleam              Thí nghiệm cho ăn thật (gói R frair): Gammarus, Bythotrephes
      bao_ve_vn.gleam           51 loài có tên trong Phụ lục I TT 85/2025/TT-BNNMT (sinh bởi scripts/bao_ve/tao_bao_ve.py)
      ed_cay.gleam              ED thật của 80 loài trên 9 cây có định tuổi (sinh bởi scripts/cay/tinh_ed.mjs)
    phan_loai.gleam             Cây phân loại, họ hàng
    luoi_thuc_an.gleam          Bậc dinh dưỡng, BFS, DFS, tuyệt chủng dây chuyền
    quan_the.gleam              Lotka–Volterra: RK4, cân bằng, chu kỳ, đại lượng bảo toàn
    lenh_quan_the.gleam         Lệnh CLI quan-the: kịch bản, tùy chọn, biểu đồ ASCII
    luoi_dong.gleam             GLV nhiều loài: ma trận thưa, RK4, hỗ sinh bão hòa, kim tự tháp sinh khối
    lenh_luoi_dong.gleam        Lệnh CLI luoi-dong: thí nghiệm, thác dinh dưỡng, so sánh tĩnh–động
    ma_tran.gleam               Đại số tuyến tính: khử Gauss, exp(J·T), Hessenberg + QR (phổ đầy đủ)
    on_dinh_luoi.gleam          Cân bằng Newton, Jacobi, May, định luật elip, xáo trộn
    lenh_on_dinh.gleam          Lệnh CLI on-dinh
    cau_truc.gleam              Mạng lồng / mô-đun, NODF, Q (Barber), Lotka–Volterra Holling II, độ bền, đàn hồi
    lenh_cau_truc.gleam         Lệnh CLI cau-truc
    doc_du_lieu.gleam           CSV (RFC 4180, tự nhận dấu phân cách), JSON → gleam/dynamic/decode, ghi CSV / JSON
    phan_ung.gleam              Lambert W, Rogers, Nelder–Mead, hợp lý cực đại nhị thức, AICc, Juliano
    lenh_phan_ung.gleam         Lệnh CLI phan-ung
    ngau_so.gleam               Số giả ngẫu nhiên có hạt giống (Park–Miller), Box–Muller
    gillespie.gleam             Chuỗi sinh – tử: Gillespie, thảm họa, thời gian tuyệt chủng chính xác
    can_huyet.gleam             Cận huyết F, suy thoái sức sinh, nhập cư (mô hình đảo của Wright)
    gillespie_san_moi.gleam     Gillespie cho cặp mồi – kẻ săn (mọi phản ứng chức năng), quy mô Ω
    lenh_san_moi_ngau_nhien.gleam  quan-the ... ngau-nhien: quỹ đạo, mặt phẳng pha, quét quy mô
    manh_song.gleam             Nhiều mảnh sống: Gillespie trên vòng M mảnh có di cư
    lenh_manh_song.gleam        quan-the ... manh-song: so sánh cách chia, bản đồ nhiệt, quét di cư
    luoi_2d.gleam               Lưới N × N mảnh tất định: RK4 + di cư, đếm lõi xoáy
    lenh_luoi_2d.gleam          quan-the ... luoi: ảnh lưới, lõi xoáy, một mảnh so với cả vùng
    luoi_ngau_nhien.gleam       Lưới N × N có nhiễu: tau-leap, số cá thể nguyên mỗi ô
    lenh_luoi_ngau_nhien.gleam  quan-the ... luoi ngau-nhien: có nhiễu so với tất định, quét Ω
    nguon_hut.gleam             Mảnh nguồn – mảnh hút: vòng M mảnh chất lượng khác nhau
    lenh_nguon_hut.gleam        quan-the ... nguon-hut: từng mảnh, phá / phục hồi, quét di cư
    du_lieu/anh.gleam           Ảnh và nguồn của từng loài (sinh bởi scripts/tao_anh.mjs)
    du_lieu/bai_viet.gleam      Bài viết chi tiết của từng loài (sinh bởi scripts/tao_bai.mjs)
    lenh_ngau_nhien.gleam       Lệnh CLI ngau-nhien: quỹ đạo, nguy cơ, MVP
    lenh_can_huyet.gleam        Lệnh CLI can-huyet: ba kịch bản, ngưỡng F
    bieu_do.gleam               Biểu đồ: braille + ANSI cho terminal, SVG sáng / tối, bản đồ nhiệt, ảnh lưới
    dia_chat.gleam              Các kỷ, đại tuyệt chủng, cùng thời, đồng hồ 24h
    do_vui.gleam                Đố vui trắc nghiệm sinh từ dữ liệu (lệnh do-vui)
    bao_ton.gleam               Thống kê Sách Đỏ, mối đe dọa, EDGE (ED thật và xấp xỉ), Spearman
    cay_phat_sinh.gleam         Đọc Newick (BitArray, 117 924 lá), ED fair proportion, PD, phân vị
    hien_thi.gleam              Định dạng dùng chung
    lenh_tien_su.gleam          Lệnh CLI nhóm tiền sử
    lenh_bao_ton.gleam          Lệnh CLI nhóm bảo tồn
    cong_sinh.gleam             Phân loại quan hệ, tuyệt chủng đồng hành, mạng thụ phấn, NODF
    ho_sinh.gleam               Mô hình hai loài hỗ sinh: RK4, cân bằng, ngưỡng Allee
    lenh_cong_sinh.gleam        Lệnh CLI cong-sinh, thu-phan, ho-sinh
test/sinh_quyen_test.gleam      191 test (gleeunit), chạy trên cả hai nền
vendor/                         gleam_stdlib + gleeunit (bản offline)
docs/hinh/                      Ảnh SVG / PNG do chính chương trình vẽ
docs/du_lieu/                   Thí nghiệm cho ăn mẫu (CSV, JSON) cho phan-ung tep=; chữ của Phụ lục I TT 85/2025
docs/web/                       Trang tương tác: index.html, app.js, moi_san.js, on_dinh.js, cau_truc.js, phan_ung.js, manh.js, luoi.js, loai.js, kieu.js, tinh.js + nhom_tho.js + tho.js + luoi_may.js + tho_luoi.js (Web Worker), do_vui.js, tabs.js, sw.js, js/ (mã Gleam đã biên dịch)
docs/anh/                       Ảnh thật của các loài + nguon.json (tác giả, giấy phép, trang gốc)
docs/bai/                       Bài viết chi tiết từng loài (JSON, theo nhóm)
docs/loai/                      Một trang Markdown cho mỗi loài (sinh bởi scripts/tao_trang_loai.mjs)
docs/chup/                      Ảnh chụp trang web cho README
scripts/                        xay_web.mjs (chép module cho trang), kiem_tra_web.mjs, so_sanh_dich.mjs (so bản JavaScript với bản Erlang), tao_anh.mjs, tao_anh_nho.py, tao_trang_loai.mjs, tao_bai.mjs, lay_natgeo.mjs; cay/ (cây phát sinh: rda_luong.py, tinh_ed.mjs, doi_chieu_ed.py)
scripts/inat/                   Lọc dữ liệu mở iNaturalist, chọn và duyệt ảnh, gộp vào docs/anh
```
