# Đối chiếu độc lập ED (fair proportion): tính thẳng từ ma trận cạnh đọc trong
# tệp .rda, không qua Newick và không qua Gleam; trung vị và khoảng 2,5–97,5%
# qua mọi cây trong tệp (np.quantile mặc định = quantile type 7 của R).
#
#   python3 -I scripts/cay/doi_chieu_ed.py <tệp .rda> Ten_loai ...
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from rda_luong import doc_cay

tep, ten = sys.argv[1], sys.argv[2:]
kq = {t: [] for t in ten}
for edge, dai, tips in doc_cay(tep):
    n = len(tips)
    cha = {int(b): (int(a), l) for (a, b), l in zip(edge, dai)}
    # Số lá dưới mỗi nút: từ mỗi lá đi ngược lên gốc, cộng 1 vào mọi nút qua.
    dem = np.zeros(int(edge.max()) + 1, dtype=np.int64)
    dem[1:n + 1] = 1
    for i in range(1, n + 1):
        u = i
        while u in cha:
            u = cha[u][0]
            dem[u] += 1
    vi_tri = {t: k + 1 for k, t in enumerate(tips)}
    for x in ten:
        s, u = 0.0, vi_tri[x]
        while u in cha:
            a, l = cha[u]
            s += l / dem[u]
            u = a
        kq[x].append(s)
for x, ds in kq.items():
    print(f"{x}: trung vị {np.median(ds):.4f}  [{np.quantile(ds, .025):.4f}; {np.quantile(ds, .975):.4f}]  ({len(ds)} cây)")
