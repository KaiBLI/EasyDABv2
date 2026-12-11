#!/usr/bin/env python3
"""
build.py - pack the control-panel sources (src/) into the board's flash slots (dist/).

The board serves each file straight out of SPI flash: the HTTP headers are stored in
front of the file, and it sends bytes until the first 0x00 or until 8000 bytes,
whichever comes first. Each file sits in its own 8 KB slot of the web sector at
0x060000. This script:

  * lightly minifies each file (comments, indentation, CSS whitespace),
  * puts the right header blob in front and a 0x00 terminator after it,
  * writes dist/p_XXXXXX.<ext>, plus the unchanged device files (header blobs, 401 page),
  * fails if any file breaks a board limit (size, overlap, stray 0x00, non-ASCII CSS/JS).

    python build.py           build once
    python build.py --watch   rebuild whenever a file in src/ changes

Only the Python standard library is needed.
"""

import argparse
import json
import re
import shutil
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
SRC, DIST = HERE / "src", HERE / "dist"

MAX_SEND = 8000          # bytes the board sends per page, headers included
SLOT_END = 0x06FE00      # 0x06FE00 = 401 page, 0x06FF00 = binary-response headers

# Load order matters: index.html's loader fetches the others in this order.
MANIFEST = [
    ("index.html", 0x060000),   # with shell.css inlined
    ("style.css", 0x062000),
    ("core.js", 0x064000),
    ("status.js", 0x066000),
    ("settings.js", 0x068000),
    ("save.js", 0x06A000),
    ("system.js", 0x06C000),
    ("help.js", 0x06E000),      # last slot: ends at 0x06FE00, where the 401 page starts
]
INLINE_CSS = "shell.css"        # put into index.html's <style>/*SHELL*/</style>
DEVICE_FILES = ["headers_200_bin", "headers_200_html", "headers_200_js", "headers_200_css",
                "headers_401", "p_06FE00_e401.html", "p_05F800_eFW.html"]


def minify_css(t):
    t = re.sub(r"/\*.*?\*/", "", t, flags=re.S)
    t = re.sub(r"\s+", " ", t)
    t = re.sub(r"\s*([{};,])\s*", r"\1", t)
    t = re.sub(r":\s+", ":", t)
    return t.replace(";}", "}").strip()


def minify_lines(t):
    """Indentation, blank lines and whole-line // comments only: safe for JS and HTML."""
    out = []
    for line in t.splitlines():
        s = line.strip()
        if s and not s.startswith("//"):
            out.append(s)
    return "\n".join(out)


def build():
    problems, built = [], []
    names = [n for n, _ in MANIFEST]
    for i, (name, addr) in enumerate(MANIFEST):
        text = (SRC / name).read_text(encoding="utf-8")
        ext = name.rsplit(".", 1)[1]
        if ext == "css":
            body = minify_css(text)
        else:
            body = minify_lines(text)
        if name == "index.html":
            files = [f"p_{a:06X}.{n.rsplit('.', 1)[1]}" for n, a in MANIFEST[1:]]
            if "/*FILES*/[]" not in body:
                problems.append("index.html: the loader's /*FILES*/[] placeholder is missing")
            body = body.replace("/*FILES*/[]", json.dumps(files))
            if "/*SHELL*/" not in body:
                problems.append("index.html: the /*SHELL*/ style placeholder is missing")
            body = body.replace("/*SHELL*/", minify_css((SRC / INLINE_CSS).read_text(encoding="utf-8")))
            body = re.sub(r"<!--.*?-->", "", body, flags=re.S)
        if ext in ("css", "js") and not body.isascii():
            bad = sorted({c for c in body if ord(c) > 127})
            problems.append(f"{name}: non-ASCII characters {bad}; the board sends it without a charset")
        data = body.encode("utf-8")
        if b"\x00" in data:
            problems.append(f"{name}: contains a 0x00 byte; the board would stop sending there")
        header = (SRC / "device" / f"headers_200_{ext}").read_bytes()
        blob = header + data + b"\x00"
        sent = len(blob) - 1
        limit_end = MANIFEST[i + 1][1] if i + 1 < len(MANIFEST) else SLOT_END
        if sent > MAX_SEND:
            problems.append(f"{name}: {sent} bytes with headers, over the board's {MAX_SEND}-byte limit")
        if addr + len(blob) > limit_end:
            problems.append(f"{name}: runs past its slot into 0x{limit_end:06X}")
        built.append((name, addr, ext, blob, sent, len(text.encode("utf-8"))))

    if problems:
        for p in problems:
            print("ERROR:", p)
        return False

    DIST.mkdir(exist_ok=True)
    for old in DIST.glob("p_*"):
        old.unlink()
    for f in DEVICE_FILES:
        shutil.copyfile(SRC / "device" / f, DIST / f)
    print(f"{'slot':<10}{'file':<14}{'source':>8}{'packed':>8}   of {MAX_SEND}")
    total = 0
    for name, addr, ext, blob, sent, src_len in built:
        # dist files hold the body only (plus terminator); the uploader and the mock add the header
        header_len = len((SRC / "device" / f"headers_200_{ext}").read_bytes())
        (DIST / f"p_{addr:06X}.{ext}").write_bytes(blob[header_len:])
        total += sent
        print(f"0x{addr:06X}  {name:<14}{src_len:>8}{sent:>8}   {100 * sent / MAX_SEND:5.1f}%")
    spare = list(range(MANIFEST[-1][1] + 0x2000, SLOT_END, 0x2000))
    print(f"Total {total} bytes sent on a full page load. Spare slots: "
          + (", ".join(f"0x{a:06X} ({min(SLOT_END - a, 0x2000) - 1} bytes)" for a in spare) or "none"))
    return True


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--watch", action="store_true", help="rebuild whenever src/ changes")
    args = ap.parse_args()
    ok = build()
    if not args.watch:
        sys.exit(0 if ok else 1)
    stamp = lambda: max(f.stat().st_mtime for f in SRC.rglob("*") if f.is_file())
    last = stamp()
    print("Watching src/ for changes (Ctrl+C to stop)...")
    try:
        while True:
            time.sleep(0.5)
            now = stamp()
            if now != last:
                last = now
                print(time.strftime("\n%H:%M:%S rebuilding"))
                build()
    except KeyboardInterrupt:
        pass


if __name__ == "__main__":
    main()
