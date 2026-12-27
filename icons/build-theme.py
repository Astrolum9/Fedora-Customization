#!/usr/bin/env python3
"""Builds the AstroMix icon theme: Papirus-Dark + custom icons + violet folders.

Needs Papirus and Papirus-Dark next to it (install.sh downloads them).
Usage: build-theme.py [icons folder]   (default: ~/.local/share/icons)
"""
import json, os, re, shutil, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ICONS = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else os.path.expanduser("~/.local/share/icons"))
BASE, OUT = f"{ICONS}/Papirus-Dark", f"{ICONS}/AstroMix"

if not os.path.isfile(f"{BASE}/index.theme"):
    sys.exit(f"Papirus-Dark not found in {ICONS}")

names = json.load(open(f"{HERE}/names.json"))
custom = {f"{n}.svg": f"{HERE}/custom/{icon}.svg" for icon, l in names.items() for n in l
          if os.path.isfile(f"{HERE}/custom/{icon}.svg")}

if os.path.isdir(OUT):
    shutil.rmtree(OUT)
os.makedirs(OUT)

for size in sorted(os.listdir(BASE)):
    src = f"{BASE}/{size}"
    if not os.path.isdir(src):
        continue
    if size.endswith("@2x"):
        os.symlink(size[:-3], f"{OUT}/{size}")
        continue
    os.makedirs(f"{OUT}/{size}")
    for ctx in os.listdir(src):
        s, d = f"{src}/{ctx}", f"{OUT}/{size}/{ctx}"
        if ctx not in ("apps", "places") or not os.path.isdir(s):
            os.symlink(os.path.relpath(s, f"{OUT}/{size}"), d)
            continue
        os.makedirs(d)
        for f in os.listdir(s):
            if ctx == "apps" and f in custom:
                continue
            t = os.path.realpath(f"{s}/{f}")
            if ctx == "places":  # blue folders -> violet folders
                v = os.path.join(os.path.dirname(t), os.path.basename(t).replace("-blue", "-violet"))
                if "-blue" not in f and os.path.exists(v):
                    t = os.path.realpath(v)
            if os.path.exists(t):
                os.symlink(os.path.relpath(t, d), f"{d}/{f}")
        if ctx == "apps":
            for f, p in custom.items():
                shutil.copyfile(p, f"{d}/{f}")

index = open(f"{BASE}/index.theme").read()
index = re.sub(r"(?m)^Name=.*", "Name=AstroMix", index, count=1)
index = re.sub(r"(?m)^Comment=.*", "Comment=Papirus-Dark with custom icons and violet folders", index, count=1)
open(f"{OUT}/index.theme", "w").write(index)
print(f"Built {OUT}")
