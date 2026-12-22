"""Bước 3: chọn tối đa 4 ảnh mỗi loài (ưu tiên ảnh máy ảnh khổ 3:2, research grade,
giấy phép không NC), hoặc theo danh sách chọn tay chon_tay.json, rồi tải bản
"medium" về <thư mục>. Ghi chon.json kèm tên người chụp (observers.csv.gz).

    python3 chon.py <thư mục ảnh>
"""
# Chọn tối đa 4 ảnh mỗi loài, mỗi ảnh từ một quan sát khác nhau, rồi tải về.
import json, gzip, csv, random, subprocess, os, sys
k = json.load(open('anh_ung_vien.json'))
DIEM = {'CC0': 1.2, 'CC-BY': 1.2, 'CC-BY-SA': 1.2, 'CC-BY-NC': 1, 'CC-BY-NC-SA': 1}
MAY_ANH = lambda p: 10 if abs(p['w'] / max(p['h'], 1) - 1.5) < 0.02 and p['w'] >= 1000 else (4 if 1.3 < p['w'] / max(p['h'], 1) < 1.8 else 0)
bo = json.load(open('bo.json')) if os.path.exists('bo.json') else {}  # ảnh đã loại khi duyệt
tay = json.load(open('chon_tay.json'))
chon = {}
for ma, ds in k.items():
    if ma in tay:
        theo = {p['photo_id']: p for p in ds}
        chon[ma] = [theo[i] for i in tay[ma]]
        continue
    random.seed(ma)
    def diem(p):
        ty = p['w'] / max(p['h'], 1)
        return DIEM[p['license']] * 10 + MAY_ANH(p) + (4 if p['research'] else 0) + (2 if p['pos'] == 0 else 0) + random.random() * 4
    ds = sorted((p for p in ds if p['photo_id'] not in bo.get(ma, [])), key=diem, reverse=True)
    lay, da_obs = [], set()
    for p in ds:
        if p['obs'] in da_obs: continue
        lay.append(p); da_obs.add(p['obs'])
        if len(lay) == 4: break
    chon[ma] = lay
can = {p['observer'] for v in chon.values() for p in v}
ten = {}
with gzip.open('observers.csv.gz', 'rt') as f:
    for r in csv.DictReader(f, delimiter='\t'):
        if r['observer_id'] in can: ten[r['observer_id']] = (r['login'], r['name'])
os.makedirs(sys.argv[1], exist_ok=True)
GP = {'CC0': ('CC0', 'https://creativecommons.org/publicdomain/zero/1.0/'), 'CC-BY': ('CC BY 4.0', 'https://creativecommons.org/licenses/by/4.0/'),
      'CC-BY-SA': ('CC BY-SA 4.0', 'https://creativecommons.org/licenses/by-sa/4.0/'), 'CC-BY-NC': ('CC BY-NC 4.0', 'https://creativecommons.org/licenses/by-nc/4.0/'),
      'CC-BY-NC-SA': ('CC BY-NC-SA 4.0', 'https://creativecommons.org/licenses/by-nc-sa/4.0/')}
kq = {}
for ma, lay in chon.items():
    ra = []
    for i, p in enumerate(lay):
        tep = f"{ma}.jpg" if i == 0 else f"{ma}-{i + 1}.jpg"
        dich = os.path.join(sys.argv[1], tep)
        if not os.path.exists(dich):
            url = f"https://inaturalist-open-data.s3.amazonaws.com/photos/{p['photo_id']}/medium.{p['ext']}"
            if subprocess.run(['curl', '-s', '-f', '-m', '60', '-o', dich, url]).returncode: continue
        login, name = ten.get(p['observer'], ('', ''))
        gp, link = GP[p['license']]
        ra.append(dict(tep=tep, photo_id=p['photo_id'], tac_gia=(name or login or 'người dùng iNaturalist') + (f' (@{login})' if name and login else ''),
                       giay_phep=gp, link_giay_phep=link, trang=f"https://www.inaturalist.org/photos/{p['photo_id']}",
                       quan_sat=f"https://www.inaturalist.org/observations/{p['obs']}"))
    kq[ma] = ra
json.dump(kq, open('chon.json', 'w'), ensure_ascii=False, indent=1)
print(len(kq), 'loài,', sum(len(v) for v in kq.values()), 'ảnh')
