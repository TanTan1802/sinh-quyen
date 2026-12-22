"""Bước cuối: chép ảnh đã chọn vào docs/anh và ghi docs/anh/nguon.json.

    python3 scripts/inat/gop.py <thư mục ảnh tải về> <chon.json> <ds.json> [<thư mục ảnh Smithsonian> <chon_si.json>]

ds.json là danh sách loài [{ma, ten, kh}], xuất bằng:
    node -e 'import("./build/dev/javascript/sinh_quyen/sinh_quyen/du_lieu.mjs").then(async d => {
      const lo = await import("./build/dev/javascript/sinh_quyen/sinh_quyen/loai.mjs");
      console.log(JSON.stringify(d.tat_ca().toArray().map(l => ({ma: l.ma, ten: l.ten, kh: lo.ten_khoa_hoc(l)}))))})' > ds.json

Ảnh được nén lại (JPEG chất lượng 80, cạnh dài tối đa 640 px) cho nhẹ repo.
Ảnh Wikimedia Commons cũ của hổ (ảnh chọn lọc) được giữ làm ảnh đầu.
"""
import json, os, sys
from PIL import Image

goc, chon = sys.argv[1], json.load(open(sys.argv[2]))
# Tuỳ chọn: ảnh mẫu vật Smithsonian (CC0), xem smithsonian.py và chon_si.json.
si_goc = sys.argv[4] if len(sys.argv) > 5 else None
si = json.load(open(sys.argv[5])) if si_goc else {}
ds = json.load(open(sys.argv[3]))
cu = json.load(open('docs/anh/nguon.json')) if os.path.exists('docs/anh/nguon.json') else {}
GIU_COMMONS = {'ho'}  # ảnh Commons còn dùng; các ảnh Commons khác bị thay (sai đối tượng)

# Đọc trước các ảnh Commons còn giữ (sắp xoá mọi tệp jpg cũ trong docs/anh).
giu = {}
for ma in GIU_COMMONS:
    c = cu.get(ma, {})
    ds_c = [a for a in c['anh'] if a.get('nguon') == 'Wikimedia Commons'] if isinstance(c.get('anh'), list) else (
        [dict(tep=c['anh'], tac_gia=c['tac_gia'], giay_phep=c['giay_phep'], link_giay_phep=c['link_giay_phep'],
              trang=c['trang'], nguon='Wikimedia Commons')] if c.get('anh') else [])
    giu[ma] = [dict(a, _anh=Image.open(os.path.join('docs/anh', a['tep'])).convert('RGB')) for a in ds_c]
for f in os.listdir('docs/anh'):
    if f.endswith('.jpg'): os.remove(os.path.join('docs/anh', f))

kq = {}
for l in ds:
    ma, kh = l['ma'], l['kh']
    tam = []
    c = cu.get(ma, {})
    inat = [dict(p, nguon='iNaturalist') for p in chon.get(ma, [])]
    s_truoc = [dict(p, _goc=si_goc) for p in si.get(ma, []) if p.get('truoc')]
    s_sau = [dict(p, _goc=si_goc) for p in si.get(ma, []) if not p.get('truoc')]
    for p in (giu.get(ma, []) + s_truoc + inat + s_sau)[:6]:
        tep = f"{ma}.jpg" if not tam else f"{ma}-{len(tam) + 1}.jpg"
        if '_anh' in p:
            a = p['_anh']
        else:
            nguon_tep = os.path.join(p.get('_goc') or goc, p['tep'])
            if not os.path.exists(nguon_tep):
                continue
            a = Image.open(nguon_tep).convert('RGB')
        a.thumbnail((640, 640))
        a.save(os.path.join('docs/anh', tep), quality=80, optimize=True, progressive=True)
        gp = p['giay_phep'].replace(' 4.0', '') if p['nguon'] == 'iNaturalist' else p['giay_phep']  # iNat không ghi phiên bản
        tam.append(dict(tep=tep, tac_gia=p['tac_gia'], giay_phep=gp, link_giay_phep=p['link_giay_phep'],
                        trang=p['trang'], nguon=p['nguon']))
    ten = kh.replace(' ', '_')
    kq[ma] = dict(anh=tam, wiki=f"https://en.wikipedia.org/wiki/{ten}",
                  wiki_vi=f"https://vi.wikipedia.org/w/index.php?search={kh.replace(' ', '+')}",
                  natgeo=c.get('natgeo', ''))
json.dump(kq, open('docs/anh/nguon.json', 'w'), ensure_ascii=False, indent=1)
print(len(kq), 'loài,', sum(len(v['anh']) for v in kq.values()), 'ảnh')
