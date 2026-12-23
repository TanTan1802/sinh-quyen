# Sinh src/sinh_quyen/du_lieu/bao_ve_vn.gleam: các loài của dự án có trong
# Phụ lục I "Loài nguy cấp, quý, hiếm" của Thông tư 85/2025/TT-BNNMT (hiệu lực
# 01/01/2026), đọc từ chữ của bản PDF chính thức.
#
#   pdftotext -layout 85-bnnmt-pl1.pdf docs/du_lieu/tt-85-2025-phu-luc-1.txt
#   python3 -I scripts/bao_ve/tao_bao_ve.py docs/du_lieu/tt-85-2025-phu-luc-1.txt loai.tsv
#
# loai.tsv: ma <tab> tên khoa học <tab> tên <tab> IUCN <tab> lớp (các loài đang sống,
# xuất từ dữ liệu đã biên dịch, xem scripts/bao_ve/README.md).
import json, re, sys

vao, ds_loai = sys.argv[1], sys.argv[2]
van_ban = open(vao, encoding="utf8").read()
dong = van_ban.split("\n")

# Tên trong văn bản khác tên dự án: chỉ ghép khi có cơ sở, ghi lại lý do.
DONG_NGHIA = {
    "seu-dau-do": ("Grus antigone", "văn bản dùng tên cũ Grus antigone (nay là Antigone antigone)"),
    "cu-li-nho": ("Xanthonycticebus pygmaeus", "văn bản dùng tên mới Xanthonycticebus pygmaeus (trước là Nycticebus pygmaeus)"),
    "nghien": ("Burretiodendron tonkinense", "văn bản ghi Burretiodendron tonkinense (Excentrodendron tonkinense)"),
}

# Ghi chú thêm (đã đối chiếu bằng mắt với bản PDF).
GHI_THEM = {
    "lan-hai-hong": "văn bản gọi P. delenatii là 'Lan hài đỏ'; 'Lan hài hồng' trong văn bản là loài khác, P. micranthum",
}

# ── Cắt văn bản thành các mục (mỗi mục một số thứ tự) ──
NHOM = re.compile(r"^\s*(I|II)\s+NHÓM\s+(I|II)\s*$")
PHAN = re.compile(r"^\s*([A-D])\s+(THỰC VẬT|ĐỘNG VẬT|GIỐNG CÂY TRỒNG|GIỐNG VẬT NUÔI)\s*$")
MUC = re.compile(r"^\s*(\d+)\.\s+")
muc, nhom, phan, trang, dang_mo = [], None, None, 1, False
for i, d in enumerate(dong):
    trang += d.count("\f")
    d = d.replace("\f", "")
    if m := NHOM.match(d):
        nhom = 1 if m.group(1) == "I" else 2
        dang_mo = False
        continue
    if m := PHAN.match(d):
        phan = m.group(2).capitalize()
        dang_mo = False
        continue
    if m := MUC.match(d):
        dang_mo = True
        o = [x for x in re.split(r"\s{2,}", d.strip()) if x]
        muc.append({"nhom": nhom, "phan": phan, "tt": int(m.group(1)), "trang": trang,
                    "dau": o, "khoi": [d]})
    elif dang_mo:
        muc[-1]["khoi"].append(d)
for m in muc:
    o = m["dau"]
    m["uu_tien"] = any(x == "X" or x.startswith("X (") for x in o)
    rung = [x.split(" ")[0] for x in o if re.match(r"^(IA|IB|IIA|IIB)\b", x)]
    m["rung"] = rung[0] if rung else ""
    khoi = " ".join(re.sub(r"\s{2,}", " ", k.strip()) for k in m["khoi"])
    m["chu"] = khoi
    m["dieu_kien"] = ("từ rừng tự nhiên" if "(từ rừng" in m["khoi"][0]
                      else "từ trồng cấy nhân tạo" if "(từ" in m["khoi"][0] and "trồng" in khoi else "")
    # Tên tiếng Việt: ô thứ hai của dòng đầu (bỏ số thứ tự dính liền nếu có).
    ten = re.sub(r"^\d+\.\s*", "", o[0]) or (o[1] if len(o) > 1 else "")
    # Tên dài xuống dòng: nối các dòng sau có chữ ở đúng cột tên tiếng Việt và
    # bắt đầu bằng chữ thường hoặc "(" (dòng tiêu đề "Họ ..." viết hoa thì dừng).
    cot = m["khoi"][0].find(ten)
    for k in m["khoi"][1:]:
        if cot < 0 or k[:max(cot - 2, 0)].strip():
            break
        le = len(k) - len(k.lstrip())
        doan = re.split(r"\s{2,}", k.strip())[0] if k.strip() else ""
        if not doan or abs(le - cot) > 3 or not (doan[0].islower() or doan[0] == "("):
            break
        ten += " " + doan
    m["ten_viet"] = ten
assert all(m["nhom"] and m["phan"] for m in muc), "mục ngoài nhóm"
# Giống cây trồng, giống vật nuôi là giống địa phương, không phải loài hoang dã.
muc = [m for m in muc if m["phan"] in ("Thực vật", "Động vật")]

# ── Tìm từng loài ──
loai = [l.rstrip("\n").split("\t") for l in open(ds_loai, encoding="utf8")]
ket_qua, khong_co = [], []
for ma, kh, ten, iucn, lop in loai:
    chi, ep = kh.split()[:2]
    ten_tim, ghi = DONG_NGHIA.get(ma, (f"{chi} {ep}", ""))
    tim = [m for m in muc if re.search(rf"\b{re.escape(ten_tim)}\b", m["chu"])]
    # Mục cả chi ("Cycas spp."), nếu loài chưa có tên riêng.
    if not tim:
        for m in muc:
            if re.search(rf"\b{chi} spp\.", m["chu"]):
                tim.append(m)
                ghi = f"thuộc mục chung cả chi {chi} ('{chi} spp.')"
    if ma in GHI_THEM:
        ghi = "; ".join(x for x in (ghi, GHI_THEM[ma]) if x)
    if tim:
        ket_qua.append((ma, ten_tim, ghi, tim))
    else:
        khong_co.append(ma)

# Kiểm tra: mỗi tên khớp đúng một mục trong mỗi nhóm.
for ma, t, ghi, tim in ket_qua:
    khoa = [(m["nhom"], m["phan"]) for m in tim]
    assert len(khoa) == len(set(khoa)), (ma, khoa)

q = lambda s: json.dumps(s, ensure_ascii=False)
ra = ['''//// Loài của dự án có trong Phụ lục I "Loài nguy cấp, quý, hiếm" của Thông tư
//// 85/2025/TT-BNNMT (Bộ Nông nghiệp và Môi trường, hiệu lực 01/01/2026).
////
//// Sinh tự động bằng scripts/bao_ve/tao_bao_ve.py từ chữ của bản PDF chính
//// thức (docs/du_lieu/tt-85-2025-phu-luc-1.txt), đừng sửa tay. Văn bản quy
//// phạm pháp luật không thuộc đối tượng bảo hộ quyền tác giả.

pub type MucBaoVe {
  MucBaoVe(
    /// 1 = Nhóm I (nghiêm cấm khai thác vì mục đích thương mại), 2 = Nhóm II (hạn chế).
    nhom: Int,
    /// "Thực vật" hoặc "Động vật".
    phan: String,
    /// Số thứ tự trong phần của văn bản.
    tt: Int,
    ten_viet: String,
    ten_khoa_hoc: String,
    /// Thuộc Danh mục loài nguy cấp, quý, hiếm được ưu tiên bảo vệ (cột "X").
    uu_tien: Bool,
    /// Nhóm trong Danh mục thực vật rừng, động vật rừng: "IA", "IB", "IIA", "IIB" hoặc "".
    rung: String,
    /// Ví dụ "từ rừng tự nhiên"; rỗng nếu áp dụng cho mọi nguồn.
    dieu_kien: String,
    /// Trang của Phụ lục I (bản PDF).
    trang: Int,
  )
}

pub type BaoVe {
  BaoVe(ma_loai: String, ghi_chu: String, muc: List(MucBaoVe))
}

pub type VanBan {
  VanBan(
    so: String,
    trich_yeu: String,
    ngay_ky: String,
    hieu_luc: String,
    trang_van_ban: String,
    tep_phu_luc: String,
  )
}

pub fn nguon() -> VanBan {
  VanBan(
    so: "85/2025/TT-BNNMT",
    trich_yeu: "Thông tư quy định về quản lý loài nguy cấp, quý, hiếm, loài động vật rừng thông thường và thực thi Công ước về buôn bán quốc tế các loài động vật, thực vật hoang dã nguy cấp",
    ngay_ky: "31/12/2025",
    hieu_luc: "01/01/2026",
    trang_van_ban: "https://vanban.chinhphu.vn/?pageid=27160&docid=216525",
    tep_phu_luc: "https://datafiles.chinhphu.vn/cpp/files/vbpq/2026/01/85-bnnmt-pl1.pdf",
  )
}

pub fn tat_ca() -> List(BaoVe) {
  [''']
for ma, t, ghi, tim in ket_qua:
    ra.append(f"    BaoVe({q(ma)}, {q(ghi)}, [")
    for m in tim:
        ra.append(f"      MucBaoVe({m['nhom']}, {q(m['phan'])}, {m['tt']}, {q(m['ten_viet'])}, {q(t if not t.endswith('spp.') else t)}, {'True' if m['uu_tien'] else 'False'}, {q(m['rung'])}, {q(m['dieu_kien'])}, {m['trang']}),")
    ra.append("    ]),")
ra.append('''  ]
}

/// Loài đang sống của dự án không có tên (kể cả mục chung cả chi) trong Phụ lục I.
pub fn khong_co() -> List(String) {
  [''')
ra.append("    " + ", ".join(q(m) for m in khong_co) + ",")
ra.append("  ]\n}\n")
open("src/sinh_quyen/du_lieu/bao_ve_vn.gleam", "w", encoding="utf8").write("\n".join(ra))
print(f"{len(muc)} mục trong phụ lục; {len(ket_qua)} loài có tên, {len(khong_co)} loài không có")
for ma, t, ghi, tim in ket_qua:
    print(f"  {ma:20s}", " ; ".join(f"Nhóm {m['nhom']} {m['phan']} {m['tt']} {'X ' if m['uu_tien'] else ''}{m['rung']} {m['dieu_kien']} tr{m['trang']} «{m['ten_viet']}»" for m in tim), ghi)
