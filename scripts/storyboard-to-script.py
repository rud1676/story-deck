#!/usr/bin/env python3
"""storyboard.md의 장 이름, 제목, 노트를 build/slides/script.js로 옮긴다.
보는용(read)처럼 「말할 내용」이 없는 장은 노트를 빈 글자로 둔다.
노트를 두 곳에서 따로 고치지 않으려고 쓴다. 사용: python3 storyboard-to-script.py _deck_request
"""
import json
import re
import sys
from pathlib import Path

root = Path(sys.argv[1] if len(sys.argv) > 1 else "_deck_request")
text = (root / "06_storyboard/storyboard.md").read_text(encoding="utf-8")
slides = []
for block in re.split(r"^## (?=\d\d\. )", text, flags=re.M)[1:]:
    number, name = re.match(r"(\d\d)\. (\S+)", block).groups()
    def pick(key):
        m = re.search(rf"^- {key}: (.+)$", block, re.M)
        return m.group(1).strip() if m else ""
    slides.append({"no": int(number), "name": name, "title": pick("제목"), "note": pick("(?:노트|말할 내용)")})
out = root / "build/slides/script.js"
out.write_text("// storyboard.md에서 만든 파일. 직접 고치지 않는다\nconst SCRIPT = "
               + json.dumps(slides, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
print(f"{len(slides)}장 → {out}")
