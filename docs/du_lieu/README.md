# Dữ liệu thí nghiệm cho ăn mẫu

Hai tệp này là bộ dữ liệu có sẵn của lệnh `phan-ung`, ghi ra bằng `xuat=`,
để làm mẫu cho dữ liệu của bạn:

```bash
gleam run -- phan-ung tep=docs/du_lieu/gammarus.csv T=40
gleam run -- phan-ung tep=docs/du_lieu/bythotrephes.json
```

| Tệp | Nội dung | Nguồn |
|---|---|---|
| `gammarus.csv` | *Gammarus pulex* (xâm hại) và *G. duebeni celticus* (bản địa) ăn ấu trùng ruồi đen *Simulium*, 40 giờ, 112 lần mỗi loài | Paterson RA, Dick JTA, Pritchard DW, Ennis M, Hatcher MJ & Dunn AM (2014). Predicting invasive species impacts: community module functional response experiments reveal context dependencies. *Journal of Animal Ecology* 84: 453–463 |
| `bythotrephes.json` | Bọ nước *Bythotrephes* ăn con mồi ba cỡ, 12 giờ, 24 lần mỗi cỡ | Daniel Barrios-O'Neill |

Cả hai được chép nguyên từ gói R [`frair`](https://github.com/dpritchard/frair)
0.5.203 (Pritchard DW, Paterson RA, Bovy HC & Barrios-O'Neill D 2017. frair: an
R package for fitting and comparing consumer functional responses. *Methods in
Ecology and Evolution* 8: 1528–1534; giấy phép GPL-2).

Mỗi dòng là một lần thí nghiệm: một kẻ săn với `density` con mồi, mồi không
được thay, sau T giờ còn `alive` con, tức `eaten` con bị ăn. Cột `group` chia nhóm.
