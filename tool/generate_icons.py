# -----------------------------------------------------------------------------
# File:        tool/generate_icons.py
# Module:      Tooling / Brand assets
# Description: Builds every icon from the logo assets/brand/logo.svg:
#                assets/brand/logo.png   in-app logo (512 px, rounded)
#                Android launcher icons  legacy mipmaps + adaptive foreground
#                iOS app icons           opaque, square (iOS rounds the corners)
#                Windows app_icon.ico    7 sizes
#              The SVG is rendered with headless Microsoft Edge, scaled with
#              Pillow. Run it after changing the logo; the icons are committed.
#
# Usage:       python tool/generate_icons.py      (needs Pillow and Edge)
#
# History:
# | Version | Date       | Author                            | Change
# | 1.0.0   | 2026-12-01 | Wolfgang Bäck                     | Initial version.
# -----------------------------------------------------------------------------
import os
import re
import subprocess
import json

from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(HERE)
EDGE = r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
TMP = os.path.join(REPO, "build", "icon_tmp")
os.makedirs(TMP, exist_ok=True)

src = open(os.path.join(REPO, "assets", "brand", "logo.svg"), encoding="utf8").read()


def variant(name, svg):
    path = os.path.join(TMP, name + ".svg")
    open(path, "w", encoding="utf8").write(svg)
    html = os.path.join(TMP, name + ".html")
    open(html, "w", encoding="utf8").write(
        '<!doctype html><html><body style="margin:0;background:transparent">'
        f'<img src="{name}.svg" width="1024" height="1024" style="display:block"></body></html>'
    )
    png = os.path.join(TMP, name + ".png")
    if os.path.exists(png):
        os.remove(png)
    subprocess.run(
        [EDGE, "--headless=new", "--disable-gpu", "--hide-scrollbars",
         "--default-background-color=00000000", "--window-size=1024,1024",
         f"--screenshot={png}", "file:///" + html.replace("\\", "/")],
        check=False, capture_output=True,
    )
    im = Image.open(png).convert("RGBA")
    assert im.size == (1024, 1024), im.size
    return im


rounded = variant("rounded", src)
square = variant("square", src.replace('rx="228"', 'rx="0"', 1))

# Adaptive foreground: the art without background, scaled into the safe zone.
body = src[src.index("</defs>") + len("</defs>"): src.rindex("</svg>")]
body_wo_bg = re.sub(r'<rect width="1024" height="1024" rx="228" fill="url\(#bg\)"/>', "", body, count=1)
defs = src[src.index("<defs>"): src.index("</defs>") + len("</defs>")]
fg_svg = (
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024" width="1024" height="1024">'
    + defs
    + '<g transform="translate(512 512) scale(0.6) translate(-512 -512)">'
    + body_wo_bg
    + "</g></svg>"
)
foreground = variant("foreground", fg_svg)

# ---------------------------------------------------------------- repository
brand = os.path.join(REPO, "assets", "brand")
os.makedirs(brand, exist_ok=True)

rounded.resize((512, 512), Image.LANCZOS).save(os.path.join(brand, "logo.png"), optimize=True)

res = os.path.join(REPO, "android", "app", "src", "main", "res")
for density, legacy, adaptive in [
    ("mdpi", 48, 108), ("hdpi", 72, 162), ("xhdpi", 96, 216), ("xxhdpi", 144, 324), ("xxxhdpi", 192, 432),
]:
    d = os.path.join(res, f"mipmap-{density}")
    rounded.resize((legacy, legacy), Image.LANCZOS).save(os.path.join(d, "ic_launcher.png"), optimize=True)
    foreground.resize((adaptive, adaptive), Image.LANCZOS).save(
        os.path.join(d, "ic_launcher_foreground.png"), optimize=True)

ico = os.path.join(REPO, "windows", "runner", "resources", "app_icon.ico")
rounded.resize((256, 256), Image.LANCZOS).save(
    ico, format="ICO", sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (128, 128), (256, 256)])

ios = os.path.join(REPO, "ios", "Runner", "Assets.xcassets", "AppIcon.appiconset")
contents = json.load(open(os.path.join(ios, "Contents.json"), encoding="utf8"))
flat = Image.new("RGB", (1024, 1024), (47, 74, 197))
flat.paste(square, mask=square.split()[3])
for entry in contents["images"]:
    size = float(entry["size"].split("x")[0])
    scale = int(entry["scale"].rstrip("x"))
    px = int(round(size * scale))
    flat.resize((px, px), Image.LANCZOS).save(os.path.join(ios, entry["filename"]), optimize=True)
print("icons written")
