"""Công cụ duyệt: ghép 18 ảnh ứng viên của mỗi loài thành một tấm uv_<mã>.jpg có số
photo_id, để người duyệt chọn tay và ghi vào chon_tay.json.

    NO_RG=1 python3 ungvien.py ho,voi,sao-la
"""
import json, sys, os, subprocess, random
from PIL import Image, ImageDraw, ImageFont
k = json.load(open('anh_ung_vien.json'))
NO_RG = os.environ.get('NO_RG') == '1'
DIEM = {'CC0': 1.2, 'CC-BY': 1.2, 'CC-BY-SA': 1.2, 'CC-BY-NC': 1, 'CC-BY-NC-SA': 1}
MAY_ANH = lambda p: 10 if abs(p['w'] / max(p['h'], 1) - 1.5) < 0.02 and p['w'] >= 1000 else (4 if 1.3 < p['w'] / max(p['h'], 1) < 1.8 else 0)
font = ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf', 13)
os.makedirs('nho', exist_ok=True)
for ma in sys.argv[1].split(','):
    random.seed(ma)
    def diem(p): return DIEM[p['license']] * 10 + MAY_ANH(p) + (0 if NO_RG else (4 if p['research'] else 0)) + (2 if p['pos'] == 0 else 0) + random.random() * 4
    ds, da = [], set()
    for p in sorted(k[ma], key=diem, reverse=True):
        if p['obs'] in da and len(k[ma]) > 30: continue
        da.add(p['obs']); ds.append(p)
        if len(ds) == 18: break
    W, H, C = 200, 150, 6
    bang = Image.new('RGB', (W * C, (H + 18) * 3), 'white'); d = ImageDraw.Draw(bang)
    for i, p in enumerate(ds):
        f = f"nho/{p['photo_id']}.{p['ext']}"
        if not os.path.exists(f):
            subprocess.run(['curl', '-s', '-f', '-m', '30', '-o', f, f"https://inaturalist-open-data.s3.amazonaws.com/photos/{p['photo_id']}/small.{p['ext']}"])
        x, y = (i % C) * W, (i // C) * (H + 18)
        try:
            a = Image.open(f).convert('RGB'); a.thumbnail((W - 4, H)); bang.paste(a, (x + 2, y))
        except Exception: pass
        d.text((x + 3, y + H + 1), f"{i} {p['photo_id']} {p['license'][3:]}", fill='black', font=font)
    bang.save(f'uv_{ma}.jpg', quality=78)
    json.dump([p['photo_id'] for p in ds], open(f'uv_{ma}.json', 'w'))
print('ok')
