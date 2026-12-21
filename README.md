# 🌿 Sinh Quyển

Công cụ dòng lệnh để khám phá **động vật và thực vật Việt Nam**, viết bằng
[**Gleam**](https://gleam.run): một ngôn ngữ hàm, kiểu tĩnh, cú pháp gọn,
biên dịch sang Erlang (BEAM) hoặc JavaScript.

Dự án có hai mục đích: học một ngôn ngữ mới, và dùng nó để mô hình hóa ba
ý tưởng cốt lõi của sinh học:

| Chủ đề | Module | Câu hỏi trả lời được |
|---|---|---|
| Phân loại học | `phan_loai.gleam` | Hổ và báo gần nhau tới bậc nào? Cây sự sống trông thế nào? |
| Sinh thái học | `luoi_thuc_an.gleam` | Năng lượng đi từ lúa tới rắn hổ mang chúa qua những ai? Loài nào là then chốt? |
| Bảo tồn | `bao_ton.gleam` | Bao nhiêu phần trăm loài đang bị đe dọa? |

## Chạy thử

Cần Gleam ≥ 1.14 và Node.js ≥ 18. Thư viện chuẩn đã được để sẵn trong
`vendor/`, nên không cần mạng.

```bash
gleam run -- tro-giup
```

```bash
gleam run -- xem sao-la
```

```bash
gleam run -- ho-hang ho bao-hoa-mai
```

```bash
gleam run -- chuoi lua ran-ho-mang-chua
```

```bash
gleam run -- tuyet-chung chau-chau
```

```bash
gleam run -- cay thuc-vat
```

```bash
gleam test
```

Ví dụ kết quả:

```
$ gleam run -- tuyet-chung chau-chau
☠ Nếu Châu chấu biến mất, 4 loài sẽ mất toàn bộ nguồn thức ăn theo dây chuyền:
  1. Gà lôi lam mào trắng
  2. Kiến vàng
  3. Ếch đồng
  4. Tê tê Java
```

## Những gì học được về Gleam

1. **Kiểu tùy biến thay cho enum, class và null.** `TinhTrang` có 7 biến thể.
   Nếu một `case` quên xử lý biến thể nào, trình biên dịch báo lỗi ngay.
   Gleam không có `null`: giá trị có thể vắng mặt thì dùng `Option`, còn
   phép tính có thể thất bại thì dùng `Result`.
2. **Bất biến hoàn toàn.** Gleam không có vòng `for` và không có biến gán lại.
   BFS trong `luoi_thuc_an.gleam` truyền hàng đợi và tập `da_tham` qua lời
   gọi đệ quy thay vì sửa tại chỗ.
3. **Toán tử pipe `|>`.** Dữ liệu chảy từ trên xuống dưới, giống một chuỗi
   thức ăn:
   `ds |> list.filter(...) |> list.map(...) |> list.sort(...)`.
4. **`use` để làm phẳng callback.** Xem `tinh_bac`:
   `use l <- result.try(dict.get(luoi, ma))`.
5. **Pattern matching trên danh sách** cho bộ phân tích tham số CLI:
   `["ho-hang", a, b] -> ...`.
6. **Phép toán số thực có toán tử riêng:** `+.` và `/.`. Gleam không tự đổi
   `Int` sang `Float`.
7. **FFI:** `sinh_quyen_ffi.mjs` gọi `process.argv` của Node qua `@external`.
8. **Hàm thuần dễ test:** `chay(args) -> String` không đụng tới I/O, nên
   test gọi thẳng được.

## Các khái niệm sinh học được mô hình hóa

- **Bậc dinh dưỡng** (trophic level): sinh vật sản xuất = 1; sinh vật tiêu
  thụ = 1 + trung bình bậc của các con mồi (công thức Levine). Ví dụ:
  rắn ráo ăn chuột đồng (2.0) và ếch đồng (3.5), nên đạt bậc 3.75.
- **Tuyệt chủng dây chuyền** (secondary extinction): xóa một loài, rồi lặp
  lại việc xóa mọi loài mất *hết* nguồn thức ăn, tới khi không còn gì thay đổi.
- **Loài then chốt** (keystone species): loài mà khi mất đi kéo theo nhiều
  loài khác nhất.
- **Tổ tiên chung gần nhất:** so sánh dòng dõi Giới → Ngành → Lớp → Bộ → Họ →
  Chi → Loài từ trên xuống.

## ⚠️ Lưu ý về dữ liệu

`du_lieu.gleam` có 34 loài và chỉ phục vụ việc học. Lưới thức ăn đã được
đơn giản hóa rất nhiều. Ở ngoài tự nhiên, tê tê ăn hàng chục loài kiến và
mối, không chỉ kiến vàng. Tình trạng IUCN có thể đã thay đổi. Loài nào ghi
`?? – Chưa xác minh` là loài dự án chưa kiểm chứng số liệu; nhãn này không
có nghĩa là IUCN chưa đánh giá. Trước khi trích dẫn, hãy kiểm tra trên
[iucnredlist.org](https://www.iucnredlist.org) và Sách Đỏ Việt Nam.

## Hướng nghiên cứu tiếp

- [ ] Bổ sung thức ăn cho sao la, voọc, chà vá (lá cây cụ thể)
- [ ] Đọc dữ liệu từ file JSON/CSV bằng `gleam/dynamic/decode`
- [ ] Thêm quan hệ **cộng sinh** và **thụ phấn** (ong ↔ sen), không chỉ quan hệ ăn
- [ ] Mô phỏng quần thể Lotka–Volterra (thú săn mồi và con mồi) theo thời gian
- [ ] Chạy trên Erlang/BEAM (cần OTP ≥ 27) và so sánh với target JavaScript
- [ ] Xuất cây phân loại ra Mermaid hoặc Graphviz để vẽ hình

## Cấu trúc

```
src/
  sinh_quyen.gleam            CLI: phân tích tham số → chuỗi kết quả
  sinh_quyen_ffi.mjs          Cầu nối JavaScript (đọc argv)
  sinh_quyen/
    loai.gleam                Kiểu dữ liệu: Loai, PhanLoai, TinhTrang...
    du_lieu.gleam             34 loài mẫu
    phan_loai.gleam           Cây phân loại, họ hàng
    luoi_thuc_an.gleam        Bậc dinh dưỡng, BFS, DFS, tuyệt chủng dây chuyền
    bao_ton.gleam             Thống kê Sách Đỏ
test/sinh_quyen_test.gleam    21 test (gleeunit)
vendor/                       gleam_stdlib + gleeunit (bản offline)
```
