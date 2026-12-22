"""Bước 2: lọc photos.csv.gz (≈21 GB) lấy ảnh của các quan sát ở bước 1, chỉ những
ảnh có giấy phép Creative Commons (CC0, CC BY, CC BY-SA, CC BY-NC, CC BY-NC-SA).

    python3 loc_anh.py obs.tsv anh_ung_vien.json
"""
import sys, subprocess, collections, json
obs = {}
for l in open(sys.argv[1]):
    u, ma, g, la, lo = l.rstrip('\n').split('\t')
    obs[u] = (ma, g)
TOT = {'CC0': 4, 'CC-BY': 3, 'CC-BY-SA': 3, 'CC-BY-NC': 1, 'CC-BY-NC-SA': 1}
p = subprocess.Popen("curl -s https://inaturalist-open-data.s3.amazonaws.com/photos.csv.gz | gunzip", shell=True, stdout=subprocess.PIPE, text=True, bufsize=1<<20)
kq = collections.defaultdict(list); n = 0
for line in p.stdout:
    n += 1
    if n % 50000000 == 0: print(n, len(kq), flush=True)
    c = line.rstrip('\n').split('\t')
    if len(c) < 9 or c[2] not in obs or c[5] not in TOT: continue
    ma, g = obs[c[2]]
    try: w, h = int(c[6]), int(c[7])
    except ValueError: continue
    kq[ma].append(dict(photo_id=c[1], obs=c[2], observer=c[3], ext=c[4], license=c[5], w=w, h=h, pos=int(c[8] or 0), research=g == 'research'))
json.dump(kq, open(sys.argv[2], 'w'))
print("xong", n, len(kq), "loài", sum(len(v) for v in kq.values()), "ảnh", flush=True)
