import sys, collections
lines = open(sys.argv[1]).read().splitlines()
bo = collections.OrderedDict(); ten = None
for l in lines:
    if l.startswith("## "): ten = l.split()[1]; bo[ten] = collections.OrderedDict(); continue
    if not l or l.startswith("density"): continue
    d, e, a, g = l.split(",")
    assert int(d) == int(e) + int(a)
    bo[ten].setdefault(g, []).append((int(d), int(e)))
def ds(xs):
    out = []; dong = "    "
    for d, e in xs:
        m = f"#({d}, {e}), "
        if len(dong) + len(m) > 78: out.append(dong.rstrip()); dong = "    "
        dong += m
    out.append(dong.rstrip())
    return "\n".join(out)
for t, gs in bo.items():
    for g, xs in gs.items():
        print(t, g, len(xs), file=sys.stderr)
print(f"""//// Dữ liệu thí nghiệm phản ứng chức năng (cho ăn), lấy nguyên từ gói R
//// `frair` 0.5.203 (Pritchard và cộng sự; GPL-2), tệp data/gammarus.RData và
//// data/bythotrephes.RData. Mỗi bộ #(N₀, số bị ăn) là một lần thí nghiệm:
//// một kẻ săn với N₀ con mồi, mồi KHÔNG được thay trong suốt thời gian T.
////
//// Sinh tự động bằng scripts/sinh_cho_an.py, đừng sửa tay.

pub type Nhom {{
  Nhom(ma: String, ten: String, thi_nghiem: List(#(Int, Int)))
}}

pub type BoDuLieu {{
  BoDuLieu(
    ma: String,
    ten: String,
    ke_san: String,
    con_moi: String,
    /// Thời gian thí nghiệm (giờ).
    thoi_gian: Float,
    nguon: String,
    nhom: List(Nhom),
  )
}}

pub fn tat_ca() -> List(BoDuLieu) {{
  [gammarus(), bythotrephes()]
}}

/// Paterson và cộng sự (2014): Gammarus bản địa và xâm hại ở Ireland ăn ấu
/// trùng ruồi đen Simulium, 40 giờ.
pub fn gammarus() -> BoDuLieu {{
  BoDuLieu(
    ma: "gammarus",
    ten: "Gammarus ăn ấu trùng ruồi đen",
    ke_san: "tôm nước ngọt Gammarus (Amphipoda)",
    con_moi: "ấu trùng ruồi đen Simulium",
    thoi_gian: 40.0,
    nguon: "Paterson RA, Dick JTA, Pritchard DW, Ennis M, Hatcher MJ & Dunn AM (2014). Predicting invasive species impacts: community module functional response experiments reveal context dependencies. Journal of Animal Ecology 84: 453–463. Qua gói R frair.",
    nhom: [
      Nhom("pulex", "G. pulex (xâm hại)", [
{ds(bo["gammarus"]["G.pulex"])}
      ]),
      Nhom("celticus", "G. duebeni celticus (bản địa)", [
{ds(bo["gammarus"]["G.d.celticus"])}
      ]),
    ],
  )
}}

/// Barrios-O'Neill: bọ nước Bythotrephes ăn con mồi ba cỡ, 12 giờ.
pub fn bythotrephes() -> BoDuLieu {{
  BoDuLieu(
    ma: "bythotrephes",
    ten: "Bythotrephes ăn con mồi ba cỡ",
    ke_san: "bọ nước Bythotrephes (Cladocera)",
    con_moi: "động vật phù du cỡ nhỏ, vừa, lớn",
    thoi_gian: 12.0,
    nguon: "Daniel Barrios-O'Neill, bộ dữ liệu mẫu cho phản ứng loại III của gói R frair (Pritchard và cộng sự 2017, Methods in Ecology and Evolution 8: 1528–1534).",
    nhom: [
      Nhom("nho", "mồi nhỏ", [
{ds(bo["bythotrephes"]["small"])}
      ]),
      Nhom("vua", "mồi vừa", [
{ds(bo["bythotrephes"]["medium"])}
      ]),
      Nhom("lon", "mồi lớn", [
{ds(bo["bythotrephes"]["large"])}
      ]),
    ],
  )
}}""")
