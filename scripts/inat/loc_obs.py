"""Bước 1: lọc observations.csv.gz (≈14 GB, đọc dòng, không lưu) của bộ dữ liệu mở
iNaturalist, giữ các quan sát thuộc những loài của dự án.

    python3 loc_obs.py taxon.json obs.tsv

taxon.json: {"<mã loài>": <taxon_id iNaturalist>} (tra trong taxa.csv.gz theo tên
khoa học, lấy bản ghi active), hoặc một danh sách taxon_id cho mỗi mã: hoá thạch
thường được gắn ở cấp chi, nên gom cả chi và các loài trong chi. Mỗi loài giữ tối đa 300 quan sát research grade và
60 quan sát khác. Chạy trong một thư mục làm việc riêng (ngoài repo).
"""
import json, sys, subprocess, collections
tx = json.load(open(sys.argv[1]))
ids = {str(i): k for k, v in tx.items() for i in (v if isinstance(v, list) else [v])}
p = subprocess.Popen("curl -s https://inaturalist-open-data.s3.amazonaws.com/observations.csv.gz | gunzip", shell=True, stdout=subprocess.PIPE, text=True, bufsize=1<<20)
dem = collections.Counter(); out = open(sys.argv[2], 'w'); n = 0
for line in p.stdout:
    n += 1
    c = line.split('\t')
    if len(c) > 6 and c[5] in ids:
        ma = ids[c[5]]
        # Ưu tiên research grade: giữ tối đa 300 research, 60 loại khác.
        g = c[6]
        k = (ma, g == 'research')
        if dem[k] < (300 if g == 'research' else 60):
            dem[k] += 1
            out.write(f"{c[0]}\t{ma}\t{g}\t{c[2]}\t{c[3]}\n")
    if n % 20000000 == 0:
        print(n, sum(dem.values()), flush=True)
out.close()
print("xong", n, len({k[0] for k in dem}), "loài", flush=True)
