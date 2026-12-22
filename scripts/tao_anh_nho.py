"""Ảnh thu nhỏ cho lưới thẻ, hàng ảnh nhỏ và dòng thời gian của trang web:
docs/anh/nho/<tệp>, cạnh dài nhất 360 px. Chạy lại sau khi đổi ảnh:

    python3 scripts/tao_anh_nho.py

Tệp thu nhỏ nào không còn ảnh gốc thì bị xoá.
"""
import json, os
from PIL import Image

GOC = "docs/anh"
NHO = os.path.join(GOC, "nho")
os.makedirs(NHO, exist_ok=True)
tep = [t["tep"] for v in json.load(open(os.path.join(GOC, "nguon.json"))).values() for t in v["anh"]]
for t in tep:
    ra = os.path.join(NHO, t)
    if os.path.exists(ra) and os.path.getmtime(ra) >= os.path.getmtime(os.path.join(GOC, t)):
        continue
    a = Image.open(os.path.join(GOC, t)).convert("RGB")
    a.thumbnail((360, 360), Image.LANCZOS)
    a.save(ra, quality=74, optimize=True, progressive=True)
for t in set(os.listdir(NHO)) - set(tep):
    os.remove(os.path.join(NHO, t))
print(f"{len(tep)} ảnh thu nhỏ trong {NHO}")
