# Đọc luồng một tệp .rda chứa phylo/multiPhylo (gói ape) rồi ghi mỗi cây một
# dòng Newick, không nạp cả tệp thành đối tượng Python. Dùng cho tệp lớn như
# tree_plant_n100_Carruthers.rda (100 cây × 117 924 lá), nơi gói `rdata` hết
# bộ nhớ.
#
#   python3 -I scripts/cay/rda_luong.py <vào.rda> <ra.nwk>
#
# Chỉ hiểu các kiểu tuần tự hóa R cần cho cây (danh sách, vectơ, ký hiệu,
# thuộc tính, ALTREP); gặp kiểu khác thì dừng với lỗi chứ không đoán.
# Dữ liệu tải về là dữ liệu chưa tin cậy: chỉ đọc số và chuỗi.
import bz2, gzip, lzma, struct, sys
import numpy as np

NIL, SYM, LIST, CLO, ENV, PROM, LANG, CHAR, LGL, INT, REAL, CPLX, STR, VEC = (
    0, 1, 2, 3, 4, 5, 6, 9, 10, 13, 14, 15, 16, 19)
ALTREP, REF, NILV = 238, 255, 254
KHONG_DU_LIEU = {242, 241, 247, 251, 252, 253, NILV}


def mo(duong):
    with open(duong, "rb") as f:
        dau = f.read(6)
    if dau.startswith(b"\xfd7zXZ"):
        return lzma.open(duong, "rb")
    if dau.startswith(b"\x1f\x8b"):
        return gzip.open(duong, "rb")
    if dau.startswith(b"BZh"):
        return bz2.open(duong, "rb")
    return open(duong, "rb")


class Doc:
    def __init__(self, f):
        self.f = f
        self.ref = []

    def byte(self, n):
        b = self.f.read(n)
        if len(b) != n:
            raise EOFError("hết tệp giữa chừng")
        return b

    def i(self):
        return struct.unpack(">i", self.byte(4))[0]

    def dai(self):
        n = self.i()
        if n == -1:
            a, b = self.i(), self.i()
            n = (a << 32) + b
        return n

    def muc(self):
        co = self.i()
        loai = co & 0xFF
        co_attr, co_tag = co & (1 << 9), co & (1 << 10)
        if loai in KHONG_DU_LIEU:
            return None
        if loai == REF:
            k = co >> 8
            return self.ref[(k if k else self.i()) - 1]
        if loai == SYM:
            ten = self.muc()
            self.ref.append(ten)
            return ten
        if loai in (LIST, LANG, CLO, PROM):
            ds, attr = [], None
            while True:
                if co_attr:
                    a = self.muc()
                    attr = attr or a
                tag = self.muc() if co_tag else None
                ds.append((tag, self.muc()))
                # cdr: đọc vòng lặp thay vì đệ quy
                co = self.i()
                loai = co & 0xFF
                co_attr, co_tag = co & (1 << 9), co & (1 << 10)
                if loai == NILV:
                    break
                if loai not in (LIST, LANG):
                    raise ValueError(f"cdr kiểu {loai} không hỗ trợ")
            return ("pairlist", ds, attr)
        if loai == CHAR:
            n = self.i()
            return None if n == -1 else self.byte(n).decode("utf-8", "replace")
        if loai == ALTREP:
            thong_tin = self.muc()
            trang_thai = self.muc()
            self.muc()  # thuộc tính
            lop = thong_tin[1][0][1] if thong_tin else None
            if lop == "compact_intseq":
                n, dau, buoc = [int(x) for x in trang_thai]
                return np.arange(dau, dau + buoc * n, buoc, dtype=np.int64)
            if lop == "compact_realseq":
                n, dau, buoc = trang_thai
                return np.arange(int(n), dtype=float) * buoc + dau
            if lop in ("wrap_integer", "wrap_real", "wrap_string", "wrap_logical"):
                return trang_thai[1][0][1] if isinstance(trang_thai, tuple) else trang_thai
            if lop == "deferred_string":
                return trang_thai
            raise ValueError(f"ALTREP {lop} không hỗ trợ")
        if loai in (LGL, INT):
            v = np.frombuffer(self.byte(4 * self.dai()), dtype=">i4").astype(np.int64)
        elif loai == REAL:
            v = np.frombuffer(self.byte(8 * self.dai()), dtype=">f8").astype(float)
        elif loai == CPLX:
            v = np.frombuffer(self.byte(16 * self.dai()), dtype=">f8")
        elif loai == STR:
            v = [self.muc() for _ in range(self.dai())]
        elif loai == VEC:
            v = [self.muc() for _ in range(self.dai())]
        else:
            raise ValueError(f"kiểu R {loai} không hỗ trợ")
        if co_attr:
            attr = dict((t, x) for t, x in self.muc()[1])
            return ("attr", v, attr)
        return v


def bo_attr(x):
    return (x[1], x[2]) if isinstance(x, tuple) and x[0] == "attr" else (x, {})


def thanh_phan(phylo):
    v, a = bo_attr(phylo)
    ten = a.get("names", [])
    if isinstance(ten, tuple):
        ten = bo_attr(ten)[0]
    d = {}
    for k, x in zip(ten, v):
        d[k] = bo_attr(x)[0]
    return d, a


def newick(edge, dai, nhan):
    n = len(nhan)
    con = {}
    for (a, b), l in zip(edge, dai):
        con.setdefault(int(a), []).append((int(b), float(l)))
    out, st = [], [("vao", n + 1, None)]
    while st:
        k, nut, l = st.pop()
        if k == "ra":
            out.append(")")
            if l is not None:
                out.append(":" + repr(l))
            continue
        if k == "phay":
            out.append(",")
            continue
        if nut <= n:
            out.append(nhan[nut - 1])
            if l is not None:
                out.append(":" + repr(l))
            continue
        out.append("(")
        st.append(("ra", nut, l))
        ds = con[nut]
        for j in range(len(ds) - 1, -1, -1):
            st.append(("vao", ds[j][0], ds[j][1]))
            if j:
                st.append(("phay", 0, None))
    return "".join(out) + ";"


def doc_cay(vao):
    """Danh sách (edge, chiều dài, nhãn) của mọi cây trong tệp .rda."""
    f = mo(vao)
    dau = f.read(5)
    if dau not in (b"RDX2\n", b"RDX3\n"):
        raise ValueError("không phải tệp .rda")
    d = Doc(f)
    if d.byte(2) != b"X\n":
        raise ValueError("chỉ hỗ trợ định dạng XDR")
    phien_ban = d.i()
    d.i(), d.i()
    if phien_ban == 3:
        d.byte(d.i())
    _, ds, _ = d.muc()
    _, gia_tri = ds[0]
    v, a = bo_attr(gia_tri)
    lop = a.get("class")
    lop = bo_attr(lop)[0] if lop is not None else []
    cac_cay = v if "multiPhylo" in lop else [gia_tri]
    nhan_chung = bo_attr(a["TipLabel"])[0] if "TipLabel" in a else None
    ra = []
    for c in cac_cay:
        p, _ = thanh_phan(c)
        edge = np.asarray(p["edge"]).reshape(2, -1).T
        ra.append((edge, np.asarray(p["edge.length"], float), p.get("tip.label", nhan_chung)))
    return ra


def main(vao, ra):
    so = 0
    with open(ra, "w") as g:
        for edge, dai, nhan in doc_cay(vao):
            for t in nhan:
                if any(ch in t for ch in "(),:;' \n"):
                    raise ValueError(f"tên lá có ký tự đặc biệt: {t!r}")
            g.write(newick(edge, dai, nhan) + "\n")
            so += 1
    print(f"{vao.split('/')[-1]}: {so} cây, {len(nhan)} lá")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
