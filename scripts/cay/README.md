# ED thật từ cây phát sinh có định tuổi

Các bước tạo `src/sinh_quyen/du_lieu/ed_cay.gleam`:

1. Tải các tệp `.rda` của gói R [megatrees](https://github.com/daijiang/megatrees)
   1.0.4 (Daijiang Li, giấy phép MIT). Các bộ 100 cây nằm ở bản phát hành
   `large_multiPhylo` (`…/releases/download/large_multiPhylo/<tệp>.rda`); cây cá nằm
   trong thư mục `data/` của kho:

   | Tệp | Nhóm | Cây × loài | Nguồn gốc |
   |---|---|---|---|
   | `tree_mammal_n100_vertlife.rda` | Thú | 100 × 5 911 | Upham, Esselstyn & Jetz 2019, *PLoS Biol* 17: e3000494 |
   | `tree_bird_n100.rda` | Chim | 100 × 9 993 | Jetz và cộng sự 2012, *Nature* 491: 444 |
   | `tree_reptile_n100.rda` | Bò sát có vảy | 100 × 9 755 | Tonini và cộng sự 2016, *Biol Conserv* 204: 23 |
   | `turtle_thomson2021` (xem dưới) | Rùa | 100 × 286 | Thomson, Spinks & Shaffer 2021, *PNAS* 118: e2012215118 |
| `crocodylia_oaks2011` (xem dưới) | Cá sấu | 1 × 23 | Oaks 2011, *Evolution* 65: 3285 |
| `tree_amphibian_n100.rda` | Lưỡng cư | 100 × 7 238 | Jetz & Pyron 2018, *Nat Ecol Evol* 2: 850 |
   | `tree_shark_ray_n100.rda` | Cá sụn | 100 × 1 192 | Stein và cộng sự 2018, *Nat Ecol Evol* 2: 288 |
   | `tree_fish_12k.rda` | Cá vây tia | 1 × 11 638 | Rabosky và cộng sự 2018, *Nature* 559: 392 |
   | `tree_plant_n100_Carruthers.rda` | Dương xỉ và thực vật có hạt | 100 cây bootstrap × 117 924 | Carruthers và cộng sự 2026, *Appl Plant Sci* e70092 |

2. Chuyển sang Newick, mỗi dòng một cây (chỉ cần `numpy`). `rda_luong.py` tự đọc
   định dạng tuần tự hóa XDR của R theo luồng; 100 cây thực vật dùng khoảng 2,7 GB RAM,
   trong khi gói `rdata` hết bộ nhớ:

   ```bash
   python3 -I scripts/cay/rda_luong.py tree_mammal_n100_vertlife.rda newick/tree_mammal_n100_vertlife.nwk
   ```

   Hai cây không có trong megatrees:

   - **Rùa**: `sampleFromPosterior.100.tre` (100 cây hậu nghiệm định tuổi, một mẫu mỗi
     loài) trong bộ dữ liệu Dryad [doi:10.5061/dryad.jh9w0vt8w](https://doi.org/10.5061/dryad.jh9w0vt8w)
     (bản 2021-01-22, CC0). Datadryad.org không mở được từ môi trường dựng dự án, nên tệp
     được lấy từ bản sao nguyên thư mục trong kho
     `emersonjr25/PlasticityOnEvolution-Database-Chapter-2` (`data/raw/doi_10_5061_dryad_jh9w0vt8w__v20210122/`).
     Tệp `turtle.mcc.tre` ở bản sao đó trùng từng byte với bản ở ba kho khác (cùng SHA-256).
     Chuyển NEXUS sang Newick:

     ```bash
     python3 -I scripts/cay/nexus_sang_newick.py sampleFromPosterior.100.tre newick/turtle_thomson2021.nwk
     ```

     Script bỏ chú thích `[&…]` và rút tên mẫu vật về `Chi_loai`. Nếu hai mẫu rút về
     cùng một tên (`Cyclemys_sp`, `Gopherus_morafkai`) thì giữ nguyên nhãn đầy đủ.
   - **Cá sấu**: `22023592_TV.nwk` (cây của Oaks 2011, PMID 22023592) trong kho
     [timetree-of-life/timetree-study-data](https://github.com/timetree-of-life/timetree-study-data),
     đổi tên thành `newick/crocodylia_oaks2011.nwk`. Cây có gốc 87,1 triệu năm và là cây siêu đo.

3. Tính ED bằng chính module Gleam `cay_phat_sinh.gleam` (khoảng 7,5 phút, phần lớn cho cây thực vật):

   ```bash
   gleam build && node scripts/cay/tinh_ed.mjs newick
   ```

4. Đối chiếu độc lập (Python, tính thẳng từ ma trận cạnh của `.rda`):

   ```bash
   python3 -I scripts/cay/doi_chieu_ed.py tree_mammal_n100_vertlife.rda Pseudoryx_nghetinhensis
   ```

Tên trên cây khác tên trong dự án chỉ được ghép khi có cơ sở (bảng `DONG_NGHIA`
trong `tinh_ed.mjs`): sếu đầu đỏ là `Grus_antigone` trong Jetz 2012; trâu nhà dùng
trâu rừng `Bubalus_arnee`; rùa Hồ Gươm là `Rafetus_sp` (mẫu AMNH 200163, ghi là
*R. swinhoei* trong cây đầy đủ `turtle.mcc.tre` của cùng bộ dữ liệu); đồi mồi là
`Eretmocelys_imbricata` (sai chính tả trên cây). Cây rùa chưa phủ hết loài: bảng
`THIEU_HO_HANG` ghi rõ loài nào có ED bị đánh giá cao vì cây thiếu họ hàng gần. Loài không có trên cây được ghi rõ lý do trong
`ed_cay.khong_co()` chứ không bị đoán.
