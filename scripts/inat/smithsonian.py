import json, os, subprocess, io, sys
from PIL import Image
B = "https://smithsonian-open-access.s3-us-west-2.amazonaws.com/media/nmnh/"
MUC = {"dimetrodon": "dimetrodon", "bo-ba-thuy": "paradoxides", "cooksonia": "cooksonia", "archaeopteris": "archaeopteris",
       "glossopteris": "glossopteris", "mosasaurus": "mosasaurus", "anomalocaris": "anomalocaris canadensis", "dunkleosteus": "dunkleosteus",
       "lepidodendron": "lepidodendron", "megalodon": "megalodon", "t-rex": "tyrannosaurus rex", "voi-ma-mut": "mammuthus primigenius",
       "bo-xam": "bos sauveli", "sam-ngoc-linh": "panax vietnamensis", "te-giac-java": "rhinoceros sondaicus"}
os.makedirs("ung", exist_ok=True)
kq = {}
rec = [json.loads(l) for l in open("all.jsonl")]
for ma, tu in MUC.items():
    ds = []
    for d in rec:
        if tu not in d.get("title", "").lower(): continue
        dn = d.get("content", {}).get("descriptiveNonRepeating", {})
        for m in dn.get("online_media", {}).get("media", []):
            if m.get("usage", {}).get("access") != "CC0" or m.get("type") != "Images": continue
            ids = [r["url"].split("id=")[1] for r in m.get("resources", []) if "download?id=" in r.get("url", "")]
            jp = [i for i in ids if i.endswith(".jpg")]
            if not jp: continue
            ds.append(dict(id=jp[0], title=d["title"], link=dn.get("record_link") or dn.get("guid", ""), unit=dn.get("unit_code")))
    seen = set(); ds = [x for x in ds if not (x["id"] in seen or seen.add(x["id"]))][:10]
    out = []
    for x in ds:
        f = f"ung/{x['id']}"
        if not os.path.exists(f):
            r = subprocess.run(["curl", "-s", "-f", "-m", "120", B + x["id"]], capture_output=True)
            if r.returncode: continue
            try:
                a = Image.open(io.BytesIO(r.stdout)).convert("RGB"); a.thumbnail((900, 900)); a.save(f, quality=85)
            except Exception as e:
                print("lỗi", x["id"], e); continue
        out.append(x)
    kq[ma] = out; print(ma, len(out), flush=True)
json.dump(kq, open("ung.json", "w"), indent=1)
