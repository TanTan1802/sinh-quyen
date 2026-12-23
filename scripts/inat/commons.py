"""Ảnh mẫu vật hoá thạch từ Wikimedia Commons cho các loài chưa có ảnh
(iNaturalist và Smithsonian không có). Mỗi ảnh đã được duyệt bằng mắt: chỉ nhận
ẢNH CHỤP mẫu thật, bản đúc hoặc bộ xương dựng trong bảo tàng (có ghi rõ), không
nhận tranh phục dựng. Giấy phép, tác giả đọc từ trang mô tả tệp.

    python3 -I scripts/inat/commons.py <thư mục làm việc>    (chạy ở gốc repo)

API của Wikimedia hay trả 429 cho địa chỉ mạng dùng chung, nên script đọc trang
HTML của tệp và tải ảnh thu nhỏ 960 px, mỗi yêu cầu cách nhau 12–15 giây.
"""
import html, json, os, re, subprocess, sys, time, urllib.parse
from PIL import Image

UA = "SinhQuyenBot/0.2 (https://github.com/TanTan1802/sinh-quyen; educational species gallery)"
# mã loài → [(tệp trên Commons, tác giả hiển thị, chú thích mẫu vật)]
CHON = {
 "meganeura": [("Meganeura_monyi_MNHN_R51142_1.jpg", "Gaëlle Doitteau & Sandra Daillie", "mẫu chuẩn MNHN R51142, Bảo tàng Lịch sử Tự nhiên Paris"),
               ("Meganeura_monyi_wings.jpg", "Ghedo", "cánh hóa thạch, Galerie de Paléontologie, Paris"),
               ("Meganeura_monyi_type.jpg", "Ghedo", "phiến đá chứa mẫu, Galerie de Paléontologie, Paris")],
 "plateosaurus": [("Plateosaurus_engelhardti,_view_1_-_Naturhistorisches_Museum_Nürnberg_-_Nuremberg,_Gemany_-_DSC04236.jpg", "Daderot", "bộ xương, Naturhistorisches Museum Nürnberg"),
                  ("Plateosaurus_engelhardti,_Munich,_2017-09-11.jpg", "Szilas", "bộ xương, Paläontologisches Museum München"),
                  ("Plateosaurus_engelhardti_-_Frick_-_Naturhistorisches_Museum_Bern.jpg", "DagdaMor", "bộ xương P. engelhardti từ Frick, Naturhistorisches Museum Bern")],
 "paraceratherium": [("Paraceratherium_transouralicum_teeth.JPG", "Ghedoghedo", "răng hàm trên P. transouralicum, Bảo tàng Lịch sử Tự nhiên Paris"),
                     ("Indricotherium_transouralicum_hind_foot.jpg", "Ryan Somma", "xương bàn chân sau P. transouralicum"),
                     ("Paraceratherium_at_the_Beijing_Museum_of_Natural_History.jpg", "BleachedRice", "bộ xương dựng, Bảo tàng Lịch sử Tự nhiên Bắc Kinh")],
 "gigantopithecus": [("Gigantopithecus_blacki_mandible_010112.jpg", "Wilson44691", "bản đúc hàm dưới, mẫu PA83, College of Wooster"),
                     ("Gigantopithecus_mandible.jpg", "James St. John", "bản đúc hàm dưới, Cleveland Museum of Natural History"),
                     ("Gigantopithecus_UIMNH.jpg", "Jonathan Chen", "bản đúc hàm dưới, University of Iowa Museum of Natural History")],
 "stegodon": [("Stegodon_orientalis.jpg", "宜蘭第一公民", "hóa thạch hàm trên, Trung Pleistocen, đồi Tân Hóa, Đài Loan"),
              ("Stegodon_orientalis_molar_-_Kyoto_University_Museum_-_DSC06416.JPG", "Daderot", "răng hàm, Bảo tàng Đại học Kyoto"),
              ("Anhui_Museum_20240810_163537.jpg", "Dlyj0604", "răng hàm, Bảo tàng An Huy")],
 "ichthyostega": [("Skeleton_of_Ichthyostega.JPG", "OlegTarabanov", "bộ xương, Bảo tàng Cổ sinh vật Orlov, Moskva"),
                  ("Ichthyostega_tail.jpg", "FunkMonk", "một phần đuôi có tia vây, mẫu A.69, Bảo tàng Động vật học Copenhagen"),
                  ("Ichthyostega_caudal_skeleton.jpg", "Ghedo", "xương đuôi")],
}
LINK = {"CC0": "https://creativecommons.org/publicdomain/zero/1.0/", "Public domain": "",
        "CC BY 4.0": "https://creativecommons.org/licenses/by/4.0/", "CC BY-SA 4.0": "https://creativecommons.org/licenses/by-sa/4.0/",
        "CC BY-SA 3.0": "https://creativecommons.org/licenses/by-sa/3.0/", "CC BY-SA 2.0": "https://creativecommons.org/licenses/by-sa/2.0/",
        "CC BY 2.0": "https://creativecommons.org/licenses/by/2.0/"}

def curl(url, ra=None):
    for _ in range(150):
        r = subprocess.run(["curl", "-s", "-m", "90", "-A", UA, "-w", "%{http_code}"] + (["-o", ra] if ra else []) + [url],
                           capture_output=True, text=not ra)
        ma = r.stdout[-3:] if not ra else r.stdout.decode()[-3:]
        if ma == "200": return r.stdout[:-3] if not ra else True
        time.sleep(12)
    raise SystemExit(f"không lấy được {url}")

lam = sys.argv[1]; os.makedirs(lam, exist_ok=True)
n = json.load(open("docs/anh/nguon.json"))
for ma, ds in CHON.items():
    tam = []
    for k, (ten, tg, mau) in enumerate(ds):
        trang = "https://commons.wikimedia.org/wiki/File:" + urllib.parse.quote(ten)
        h = curl(trang).replace("&#95;", "_")
        gp = sorted(set(html.unescape(re.sub(r"<[^>]+>", "", x)).strip()
                        for x in re.findall(r'<span class="licensetpl_short"[^>]*>(.*?)</span>', h, re.S)) - {"GFDL"})
        assert len(gp) == 1 and gp[0] in LINK, (ten, gp)
        goc = re.search(r'<div class="fullImageLink"[^>]*>.*?<a href="(https://upload\.wikimedia\.org/[^"?]+)', h, re.S).group(1)
        dau, cuoi = goc.rsplit("/", 1)
        f = os.path.join(lam, f"{ma}_{k}.jpg")
        if not os.path.exists(f):
            curl(dau.replace("/commons/", "/commons/thumb/") + "/" + cuoi + "/960px-" + cuoi, f)
        tep = f"{ma}.jpg" if k == 0 else f"{ma}-{k + 1}.jpg"
        a = Image.open(f).convert("RGB"); a.thumbnail((640, 640), Image.LANCZOS)
        a.save("docs/anh/" + tep, quality=82, optimize=True, progressive=True)
        tam.append({"tep": tep, "tac_gia": f"{tg} ({mau})", "giay_phep": gp[0], "link_giay_phep": LINK[gp[0]],
                    "trang": trang, "nguon": "Wikimedia Commons"})
        print(ma, tep, gp[0], flush=True); time.sleep(12)
    n[ma]["anh"] = tam
json.dump(n, open("docs/anh/nguon.json", "w"), ensure_ascii=False, indent=1)
