# Chuyển tệp cây NEXUS của BEAST/TreeAnnotator (khối Translate + nhiều dòng
# "tree ...") sang Newick, mỗi dòng một cây, chỉ dùng thư viện chuẩn.
#   python3 -I scripts/cay/nexus_sang_newick.py sampleFromPosterior.100.tre newick/turtle_thomson2021.nwk
# - Bỏ mọi chú thích [&...]; đổi số trong Translate thành tên.
# - Tên mẫu vật "Chi_loai_MAMAUVAT" rút về "Chi_loai"; nếu hai mẫu rút về cùng
#   một tên thì giữ nguyên nhãn đầy đủ của cả hai (không gộp, không đoán).
import re, sys
from collections import Counter

vao, ra = sys.argv[1], sys.argv[2]
chu = open(vao, encoding="utf8").read()
m = re.search(r"(?is)\btranslate\b(.*?);", chu)
dich = {}
for dong in m.group(1).split(","):
    so, ten = dong.split()
    dich[so] = ten
rut = {so: "_".join(t.split("_")[:2]) for so, t in dich.items()}
trung = {t for t, n in Counter(rut.values()).items() if n > 1}
nhan = {so: (t if rut[so] not in trung else dich[so]) for so, t in rut.items()}
so_cay = 0
with open(ra, "w", encoding="utf8") as f:
    for c in re.findall(r"(?im)^\s*tree\s+[^\s\[=]+\s*=\s*(.*?;)\s*$", re.sub(r"\[[^\]]*\]", "", chu)):
        c = re.sub(r"(?<=[(,])(\d+)(?=:)", lambda x: nhan[x.group(1)], c)
        f.write(c + "\n")
        so_cay += 1
print(f"{so_cay} cây × {len(dich)} lá; nhãn giữ đầy đủ vì trùng tên loài: {sorted(trung)}")
