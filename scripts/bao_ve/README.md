# Nhóm bảo vệ theo pháp luật Việt Nam

Tạo `src/sinh_quyen/du_lieu/bao_ve_vn.gleam` từ Phụ lục I "Loài nguy cấp, quý, hiếm"
của Thông tư 85/2025/TT-BNNMT (ký 31/12/2025, hiệu lực 01/01/2026).

- Văn bản: https://vanban.chinhphu.vn/?pageid=27160&docid=216525
- Phụ lục I (PDF có lớp chữ, 25 trang): https://datafiles.chinhphu.vn/cpp/files/vbpq/2026/01/85-bnnmt-pl1.pdf

```bash
curl -o /tmp/pl1/85-bnnmt-pl1.pdf https://datafiles.chinhphu.vn/cpp/files/vbpq/2026/01/85-bnnmt-pl1.pdf
pdftotext -layout /tmp/pl1/85-bnnmt-pl1.pdf docs/du_lieu/tt-85-2025-phu-luc-1.txt
gleam build && node scripts/bao_ve/xuat_loai.mjs > /tmp/loai.tsv
python3 -I scripts/bao_ve/tao_bao_ve.py docs/du_lieu/tt-85-2025-phu-luc-1.txt /tmp/loai.tsv
gleam format src
```

Các bước của script:

1. Cắt văn bản thành từng mục theo số thứ tự, trong các phần Nhóm I / Nhóm II × Thực vật /
   Động vật. Phần giống cây trồng và giống vật nuôi bị bỏ qua.
2. Mỗi mục có cột "X" (Danh mục loài được ưu tiên bảo vệ), cột IA/IB/IIA/IIB (Danh mục
   thực vật rừng, động vật rừng) và điều kiện nếu có (ví dụ "từ rừng tự nhiên").
3. Tìm loài theo tên khoa học, sau đó theo mục chung cả chi (`Cycas spp.`). Tên khác với
   dự án chỉ được ghép qua bảng `DONG_NGHIA`, mỗi dòng ghi rõ lý do.

Kết quả đã được đối chiếu bằng mắt với ảnh các trang PDF (trang 3, 5 và 14), cùng các
danh mục cũ trong Nghị định 84/2021/NĐ-CP và 64/2019/NĐ-CP.
