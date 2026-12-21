# 🌿 Sinh Quyển

Công cụ dòng lệnh để khám phá **động vật và thực vật, từ thời tiền sử tới Sách
Đỏ hôm nay**, tập trung vào Việt Nam. Viết bằng [**Gleam**](https://gleam.run):
một ngôn ngữ hàm, kiểu tĩnh, cú pháp gọn, biên dịch sang Erlang (BEAM) hoặc
JavaScript.

**65 loài**, gồm 51 loài đang sống (32 động vật, 19 thực vật) và 14 sinh vật
tiền sử. Cùng với các "hóa thạch sống", dữ liệu có đại diện cho cả 12 kỷ địa chất, từ bọ ba thùy kỷ Cambri tới voi ma mút.

| Chủ đề | Module | Câu hỏi trả lời được |
|---|---|---|
| Phân loại học | `phan_loai.gleam` | Vượn khổng lồ Gigantopithecus và vượn Cao vít gần nhau tới đâu? |
| Sinh thái học | `luoi_thuc_an.gleam` | Nếu cây sung biến mất, những loài nào bị kéo theo? |
| Động lực quần thể | `quan_the.gleam` | Rắn ráo và chuột đồng dao động theo chu kỳ bao lâu? Săn bắt làm gì với kẻ săn mồi? |
| Tiền sử | `dia_chat.gleam` | T. rex có từng gặp tổ tiên cá sấu không? Kỷ Than Đá có những ai? |
| Bảo tồn | `bao_ton.gleam` | Mối đe dọa nào lớn nhất? Loài nào cần ưu tiên theo chỉ số EDGE? |

## Chạy thử

Cần Gleam ≥ 1.14 và Node.js ≥ 18. Thư viện chuẩn đã được để sẵn trong
`vendor/`, nên không cần mạng.

```bash
gleam run -- tro-giup
```

```bash
gleam test
```

### Các lệnh

| Nhóm | Lệnh | Mô tả |
|---|---|---|
| Tra cứu | `danh-sach [dong-vat\|thuc-vat\|tien-su]` | Liệt kê |
| | `xem <mã>` | Hồ sơ: phân loại, IUCN, thức ăn, niên đại, mối đe dọa, nơi bảo tồn |
| | `tim <từ khóa>` | Tìm theo tên Việt, tên khoa học, họ |
| Phân loại | `cay [dong-vat\|thuc-vat]` | Cây Giới → Loài (dấu † = tuyệt chủng) |
| | `ho-hang <mã1> <mã2>` | Tổ tiên chung gần nhất |
| Sinh thái | `chuoi <mã1> <mã2>` | Chuỗi thức ăn ngắn nhất (BFS) |
| | `chuoi-dai-nhat` | Chuỗi dài nhất (DFS) |
| | `tuyet-chung <mã>` | Tuyệt chủng dây chuyền |
| | `then-chot` | Xếp hạng loài then chốt |
| | `quan-the <mồi> <kẻ săn> [tùy chọn]` | Mô phỏng Lotka–Volterra (xem bên dưới) |
| Tiền sử | `dong-thoi-gian` | 538 triệu năm sự sống, 5 lần đại tuyệt chủng, "đồng hồ 24 giờ" |
| | `ky <mã-kỷ>` | Các loài sống trong một kỷ (`cambri`, `devon`, `than-da`, `jura`, `phan-trang`, `de-tu`…) |
| | `cung-thoi <mã1> <mã2>` | Hai loài có từng cùng thời? |
| | `hoa-thach-song` | Những dòng dõi sống sót từ thời xa xưa |
| Bảo tồn | `bao-ton` | Tổng quan Sách Đỏ |
| | `sach-do [cr\|en\|vu\|lc\|dd]` | Danh sách theo mức |
| | `de-doa` | Thống kê 8 nhóm mối đe dọa |
| | `uu-tien` | Xếp hạng theo chỉ số EDGE |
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
| `pha` | Vẽ thêm biểu đồ pha |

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
  sự, 2007): `EDGE = ln(1 + ED) + GE · ln 2`. Ở đây ED được **xấp xỉ** bằng
  Σ 1/n qua các bậc Lớp, Bộ, Họ, Chi trong bộ dữ liệu. ED thật tính từ chiều dài
  nhánh trên cây phát sinh chủng loại.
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
7. **FFI:** `sinh_quyen_ffi.mjs` đọc `process.argv` của Node qua `@external`.
8. **Hàm thuần dễ test:** `chay(args) -> String` không đụng tới I/O. Có 46 test,
   một số test kiểm tra *toàn vẹn dữ liệu*: các kỷ phải liên tục, loài bị đe
   dọa phải ghi mối đe dọa, loài tuyệt chủng phải mang nhãn EX…

## ⚠️ Lưu ý về dữ liệu

Bộ dữ liệu chỉ phục vụ việc học:
- **Lưới thức ăn đã được giản lược rất nhiều.** Ngoài tự nhiên, voọc, chà vá và
  sao la ăn lá của hàng chục loài cây; ở đây chỉ ghi cây sung. Thức ăn của sao
  la dựa trên các ghi nhận ít ỏi khi nuôi nhốt.
- **Tình trạng IUCN có thể đã thay đổi.** Nhãn `?? – Chưa xác minh` nghĩa là dự
  án chưa kiểm chứng số liệu, không có nghĩa là IUCN chưa đánh giá.
- **Niên đại hóa thạch là khoảng gần đúng.**
- Trước khi trích dẫn, hãy kiểm tra trên [iucnredlist.org](https://www.iucnredlist.org)
  và Sách Đỏ Việt Nam.

## Hướng nghiên cứu tiếp

- [x] Bổ sung thức ăn cho sao la, voọc, chà vá
- [x] Thêm sinh vật tiền sử & thời gian địa chất
- [x] Mở rộng Sách Đỏ: mối đe dọa, nơi bảo tồn, EDGE, tuyệt chủng cục bộ
- [ ] Thêm cột Sách Đỏ Việt Nam và nhóm bảo vệ theo Nghị định (cần nguồn chính thức)
- [ ] Đọc dữ liệu từ file JSON/CSV bằng `gleam/dynamic/decode`
- [ ] Thêm quan hệ **cộng sinh** và **thụ phấn** (ong ↔ sen), không chỉ quan hệ ăn
- [x] Mô phỏng quần thể Lotka–Volterra (RK4, sức chứa K, khai thác)
- [ ] Lotka–Volterra nhiều loài (ma trận tương tác cho cả lưới thức ăn)
- [ ] Thêm yếu tố ngẫu nhiên (mô hình ngẫu nhiên Gillespie) để thấy quần thể nhỏ dễ tuyệt chủng
- [ ] Tính ED thật từ cây phát sinh chủng loại có chiều dài nhánh
- [ ] Chạy trên Erlang/BEAM (cần OTP ≥ 27) và so sánh với target JavaScript

## Cấu trúc

```
src/
  sinh_quyen.gleam              CLI: phân tích tham số → chuỗi kết quả
  sinh_quyen_ffi.mjs            Cầu nối JavaScript (đọc argv)
  sinh_quyen/
    loai.gleam                  Kiểu dữ liệu: Loai, PhanLoai, TinhTrang, NienDai, MoiDeDoa
    du_lieu.gleam               Gộp toàn bộ dữ liệu
    du_lieu/
      tao.gleam                 Hàm dựng + bộ biến đổi (de_doa, bao_ton_tai, nien_dai...)
      dong_vat.gleam            32 loài động vật
      thuc_vat.gleam            19 loài thực vật
      tien_su.gleam             14 sinh vật tiền sử
    phan_loai.gleam             Cây phân loại, họ hàng
    luoi_thuc_an.gleam          Bậc dinh dưỡng, BFS, DFS, tuyệt chủng dây chuyền
    quan_the.gleam              Lotka–Volterra: RK4, cân bằng, chu kỳ, đại lượng bảo toàn
    lenh_quan_the.gleam         Lệnh CLI quan-the: kịch bản, tùy chọn, biểu đồ ASCII
    dia_chat.gleam              Các kỷ, đại tuyệt chủng, cùng thời, đồng hồ 24h
    bao_ton.gleam               Thống kê Sách Đỏ, mối đe dọa, EDGE
    hien_thi.gleam              Định dạng dùng chung
    lenh_tien_su.gleam          Lệnh CLI nhóm tiền sử
    lenh_bao_ton.gleam          Lệnh CLI nhóm bảo tồn
test/sinh_quyen_test.gleam      46 test (gleeunit)
vendor/                         gleam_stdlib + gleeunit (bản offline)
```
