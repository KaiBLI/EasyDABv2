#!/usr/bin/env python3
"""
mock_device.py - a stand-in for the EasyDABv2 board's web server, for testing
the management web page in a browser without real hardware.

It reproduces the behaviour of the PicoBlaze HTTP handler in the SFN firmware
(easydabv2_sfn-28.11.2016, ETH_http_routines.psm):

  * The page and scripts are served from a simulated 2 MB M25P16 SPI flash, as
    raw bytes that already include their HTTP headers, stopping at the first
    0x00 byte or after 8000 bytes, as the board does.
  * GET  /             -> text at 0x060000
    GET  /b_XXXXXX     -> headers at 0x06FF00 + 8000 raw bytes from XXXXXX
    GET  /e_XXXXXX     -> erase the 64 KB sector containing XXXXXX
    GET  /s_XXYYZZ     -> 14-byte status / command (DAC, ETI socket, flags)
    GET  /r_XXXXXX     -> reboot (re-reads the config from flash)
    GET  /?_XXXXXX     -> any other letter: text at XXXXXX
    POST /_XXXXXX      -> program the request body into flash at XXXXXX
  * Basic auth is enforced when flash[0x070000] == 0x80, against the base64
    string stored at 0x070040, exactly as the board compares it.
  * Flash programming can only clear bits (write without erase = AND), and
    erases work on whole 64 KB sectors, so erase/write bugs show up here too.
  * Malformed URLs get the 401 page, as on the board.

Mock-only extras (the real board does NOT have these):
  * /__mock/           small control panel to simulate GPS, ETI source, etc.
  * /__mock?key=value  the same controls as a JSON API.
  * Live reload: UI files are re-loaded into the flash's web sector whenever
    they change on disk, so editing a file + refreshing the browser works.

Only the Python standard library is needed.  Run with --help for options.
"""

import argparse
import base64
import http.server
import json
import math
import random
import re
import sys
import time
import urllib.parse
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))  # find board_layout.py from anywhere
from board_layout import *  # noqa: F401,F403  (constants, slot packing)
from board_layout import (ORIGINAL_UI_DIR, DEFAULT_UI_DIR, FACTORY_CONFIG, build_web_slots,
                          parse_default_config, region_of, ui_mtime)

def log(msg):
    print(time.strftime("%H:%M:%S"), msg, flush=True)


# =============================================================================
# Simulated SPI flash
# =============================================================================
class Flash:
    def __init__(self, path):
        self.path = Path(path)
        self.data = bytearray(b"\xff" * FLASH_SIZE)

    def load(self):
        if self.path.is_file() and self.path.stat().st_size == FLASH_SIZE:
            self.data = bytearray(self.path.read_bytes())
            return True
        return False

    def save(self):
        tmp = self.path.with_suffix(".tmp")
        tmp.write_bytes(self.data)
        tmp.replace(self.path)

    def read(self, addr, n):
        # The M25P16 ignores address bits above A20, so addresses wrap at 2 MB.
        return bytes(self.data[(addr + i) % FLASH_SIZE] for i in range(n))

    def read_text(self, addr):
        """Text-mode read as the board does it: stop at 0x00 or after MAX_SEND bytes.
        Returns (bytes, terminated_by_nul)."""
        out = bytearray()
        for i in range(MAX_SEND):
            b = self.data[(addr + i) % FLASH_SIZE]
            if b == 0:
                return bytes(out), True
            out.append(b)
        return bytes(out), False

    def erase_sector(self, addr):
        start = (addr % FLASH_SIZE) & ~(SECTOR_SIZE - 1)
        self.data[start:start + SECTOR_SIZE] = b"\xff" * SECTOR_SIZE
        return start

    def program(self, addr, payload):
        """NOR flash programming: bits can only go 1 -> 0. Returns number of bytes
        whose stored value differs from what was asked for (written without erase)."""
        stuck = 0
        for i, b in enumerate(payload):
            a = (addr + i) % FLASH_SIZE
            new = self.data[a] & b
            if new != b:
                stuck += 1
            self.data[a] = new
        return stuck


# =============================================================================
# Simulated board state (DAC, W5500 ETI socket, processing flags)
# =============================================================================
class Board:
    def __init__(self, flash, ui_dir, version_str, realistic):
        self.flash = flash
        self.ui_dir = ui_dir
        self.version_str = version_str
        self.realistic = realistic
        self.ui_loaded_mtime = 0
        # Mock-only knobs that stand in for the outside world
        self.knobs = {"gps_time": 1, "gps_ref": 1, "sram": 1, "eti_source": 1,
                      "fft_ovf": 0, "fir_clip": 0,
                      "short_write": 0}   # fault injection: the next POST stores only half its data
        self.fft_ovf_seen = False
        self.fir_clip_seen = False

    # ---------------------------------------------------------------- flash UI
    def load_ui(self, reason):
        slots, problems = build_web_slots(self.ui_dir, self.version_str)
        self.flash.erase_sector(WEB_SECTOR)
        log(f"Loading web UI into flash ({reason}) from {self.ui_dir}")
        for addr, name, data in slots:
            self.flash.program(addr, data)
            sent = len(data) - (1 if data.endswith(b"\x00") else 0)
            pct = 100 * sent / MAX_SEND
            log(f"   0x{addr:06X}  {name:<22} {sent:>5} / {MAX_SEND} bytes  ({pct:5.1f}%)")
        for p in problems:
            log(f"   PROBLEM: {p}")
        self.flash.save()
        self.ui_loaded_mtime = ui_mtime(self.ui_dir)

    def maybe_reload_ui(self):
        if ui_mtime(self.ui_dir) > self.ui_loaded_mtime:
            self.load_ui("files changed")

    def init_fresh_flash(self):
        cfg = parse_default_config(self.ui_dir) or FACTORY_CONFIG
        if getattr(self, "empty_config", False):
            log("Config sector left erased (--empty-config)")
        else:
            self.flash.program(CONFIG_ADDR, cfg)
            log(f"Wrote factory config ({len(cfg)} bytes)")
        backup = self.ui_dir / "p_05F800_eFW.html"
        if not backup.is_file():
            backup = ORIGINAL_UI_DIR / "p_05F800_eFW.html"
        if backup.is_file():
            self.flash.program(BACKUP_PAGE_ADDR,
                               (self.ui_dir / "headers_200_html").read_bytes() + backup.read_bytes())
        self.load_ui("fresh flash")

    # ------------------------------------------------------------------- boot
    def config(self):
        return self.flash.read(CONFIG_ADDR, 0x80)

    def boot(self):
        c = self.config()
        self.ip = ".".join(str(b) for b in c[15:19])
        self.ampl = c[31]
        self.fe_on = True
        self.cfr1_low = 0x02
        mode = c[28] & 0xDF
        self.sock_cmd = mode if mode in (0x02, 0x04) else 0x00
        self.sock_mr = c[19] if self.sock_cmd else 0x00   # Sn_MR: 0x01 TCP, |0x20 no-delayed-ACK
        self._open_socket() if self.sock_cmd else self._close_socket()
        self.booted_at = time.time()

    def _open_socket(self):
        self.sock_sr = SOCK_LISTEN if self.sock_cmd == 0x02 else SOCK_INIT
        self.connect_at = time.time() + 1.5

    def _close_socket(self):
        self.sock_sr = SOCK_CLOSED
        self.connect_at = None

    def tick(self):
        if self.connect_at and time.time() >= self.connect_at and self.knobs["eti_source"]:
            self.sock_sr = SOCK_ESTABLISHED
            self.connect_at = None
        if not self.knobs["eti_source"] and self.sock_sr == SOCK_ESTABLISHED:
            self._open_socket()  # source went away: back to listening / reconnecting

    # ----------------------------------------------------------------- status
    def broadcasting(self):
        c = self.config()
        need_gps = bool(c[54] & 0x40) and bool(c[54] & 0x08)  # SFN + "TX only if GPS-synced"
        return (self.fe_on and self.sock_sr == SOCK_ESTABLISHED
                and (self.knobs["gps_ref"] or not need_gps))

    def flags(self):
        k, c = self.knobs, self.config()
        if k["fft_ovf"]:
            self.fft_ovf_seen = True
        if k["fir_clip"]:
            self.fir_clip_seen = True
        f = 0
        f |= 0x01 if k["fft_ovf"] else 0
        f |= 0x02 if k["fir_clip"] else 0
        f |= 0x04 if self.fft_ovf_seen else 0
        f |= 0x08 if self.fir_clip_seen else 0
        f |= 0x10 if k["gps_time"] else 0
        f |= 0x20 if k["gps_ref"] else 0
        f |= 0x40 if self.broadcasting() else 0
        f |= 0x80 if (k["sram"] and c[54] & 0x80) else 0
        return f

    def fullness(self):
        if not self.broadcasting():
            return 0
        t = time.time() - self.booted_at
        v = 128 + 50 * math.sin(t / 9.0) + random.uniform(-10, 10)
        return max(0, min(255, int(v)))

    def dac_reg(self, reg):
        """4 or 8 data bytes the DAC would return for `reg` (AD9957)."""
        c = self.config()
        if reg == 0x00:
            return bytes([0x00, 0x00, 0x00, self.cfr1_low])
        if reg == 0x01:
            return c[40:44]
        if reg == 0x02:
            return c[50:54]
        if reg == 0x03:
            return c[45:49]
        if reg == 0x0E:  # profile 0: CCI, amplitude, phase(2), FTW(4)
            p = bytearray(c[30:38])
            p[1] = self.ampl
            return bytes(p)
        return bytes(4)

    def status(self, addr):
        """Implements send_page0_status: s_XXYYZZ with s9=XX, s8=YY, s7=ZZ."""
        s9, s8, s7 = (addr >> 16) & 0xFF, (addr >> 8) & 0xFF, addr & 0xFF
        reg, wrote = s8, False
        if s9 == 0x01:                          # ETI socket command
            if s8 == 0x00:
                self.sock_cmd = 0x00
                self._close_socket()
                what = "ETI socket OFF"
            else:
                self.sock_cmd = s8
                self.sock_mr = self.sock_mr or 0x01
                self._open_socket()
                what = f"ETI socket ON ({'server' if s8 == 2 else 'client' if s8 == 4 else hex(s8)})"
            reg = 0x00
        elif s9 == 0x02:                        # DAC init with CFR1 power-down bits = s8
            self.cfr1_low = 0x02 | (s8 & 0xF0)
            self.fe_on = (s8 & 0x50) == 0
            what = f"RF frontend {'ON' if self.fe_on else 'OFF'}"
            reg = 0x00
        else:
            what = f"read DAC reg 0x{reg:02X}"
            if s7 != 0:
                wrote = True
                if reg == 0x0E:
                    self.ampl = s7
                    what = f"set amplitude to {s7} (not saved to flash)"
                else:
                    what = f"write DAC reg 0x{reg:02X} byte = 0x{s7:02X} (not simulated)"
        out = bytearray(STATUS_LEN)
        out[0] = reg if wrote else (reg | 0x80)
        data = self.dac_reg(reg)
        out[1:1 + len(data)] = data
        out[9] = self.sock_cmd
        out[10] = self.sock_mr
        out[11] = self.sock_sr
        out[12] = self.fullness()
        out[13] = self.flags()
        return bytes(out), what

    def auth_required(self):
        if getattr(self, "no_auth", False):
            return False
        return self.flash.read(CONFIG_ADDR, 1)[0] == 0x80

    def auth_ok(self, header_value):
        """Board logic: compare stored base64 (until 0x00) with the header, prefix-wise."""
        stored = bytearray()
        for b in self.flash.read(AUTH_ADDR, 0x40):
            if b == 0:
                break
            stored.append(b)
        if header_value is None:
            return False
        return header_value.encode("latin-1", "replace").startswith(bytes(stored))

    def snapshot(self):
        c = self.config()
        try:
            login = base64.b64decode(bytes(c[0x40:c.index(0, 0x40)])).decode()
        except Exception:
            login = "?"
        return {"knobs": self.knobs, "rf_on": self.fe_on, "amplitude": self.ampl,
                "eti_socket": {"cmd": self.sock_cmd, "mode_reg": self.sock_mr, "state": hex(self.sock_sr)},
                "broadcasting": self.broadcasting(), "flags": hex(self.flags()),
                "auth_required": self.auth_required(), "credentials": login,
                "configured_ip": ".".join(str(b) for b in c[15:19])}


# =============================================================================
# HTTP front end
# =============================================================================
MOCK_PANEL = """<!DOCTYPE html><html><head><meta charset="utf-8"><title>Mock board controls</title>
<style>body{font:14px system-ui,sans-serif;margin:2em;max-width:40em}label{display:block;margin:.4em 0}
pre{background:#f4f4f4;padding:1em;font-size:12px}</style></head><body>
<h2>Mock board controls</h2><p>These simulate the outside world. They exist only in the mock.
<a href="/" target="_blank">Open the board's web page</a>.</p><div id="k"></div><pre id="s"></pre>
<script>
const labels={gps_time:"GPS time received",gps_ref:"GPS reference locked",sram:"SPI SRAM fitted",
eti_source:"ETI source (mux) reachable",fft_ovf:"iFFT overflow now",fir_clip:"FIR clipping now"};
function render(st){const k=document.getElementById('k');k.innerHTML='';
for(const n in labels){const l=document.createElement('label');const c=document.createElement('input');
c.type='checkbox';c.checked=!!st.knobs[n];c.onchange=()=>set(n,c.checked?1:0);l.append(c,' '+labels[n]);k.append(l);}
document.getElementById('s').textContent=JSON.stringify(st,null,2);}
function set(n,v){fetch('/__mock?'+n+'='+v).then(r=>r.json()).then(render);}
function poll(){fetch('/__mock').then(r=>r.json()).then(render);}poll();setInterval(poll,2000);
</script></body></html>"""


class Handler(http.server.BaseHTTPRequestHandler):
    server_version = "dabmod-mock"
    board = None  # set in main()

    def log_message(self, fmt, *args):  # silence the default access log
        pass

    # Raw writes, like the board: whatever bytes are in flash go on the wire.
    def raw(self, payload, note):
        self.close_connection = True
        try:
            self.wfile.write(payload)
        except (BrokenPipeError, ConnectionResetError):
            pass
        log(f"{self.command:<4} {self.path:<16} -> {note}")

    def headers_blob(self):
        data, terminated = self.board.flash.read_text(BIN_HEADERS_ADDR)
        if not terminated:
            log("   WARNING: no 0x00 within 8000 bytes at 0x06FF00 (erased?); the board would "
                "send 8000 bytes of junk as 'headers'")
        return data

    def page_401(self, why):
        data, _ = self.board.flash.read_text(AUTH_PAGE_ADDR)
        self.raw(data, f"401 page ({why})")

    def check_auth(self):
        if not self.board.auth_required():
            return True
        value = None
        for name, v in self.headers.items():
            if name == "Authorization" and v.startswith("Basic "):
                value = v[len("Basic "):]
        return self.board.auth_ok(value)

    def do_GET(self):
        b = self.board
        if self.path.startswith("/__mock"):
            return self.mock_api()
        b.maybe_reload_ui()
        b.tick()

        if self.path == "/":
            letter, addr = None, 0x060000
        else:
            letter, hexpart = self.path[1:2], self.path[3:9]
            if not re.fullmatch(r"[0-9A-Fa-f]{6}", hexpart):
                return self.page_401("malformed URL; the board answers these with the 401 page")
            addr = int(hexpart, 16)
        if not self.check_auth():
            return self.page_401("auth required")

        if letter == "b":
            self.raw(self.headers_blob() + b.flash.read(addr, MAX_SEND),
                     f"read flash 0x{addr:06X} ({region_of(addr)[0]}), {MAX_SEND} bytes")
        elif letter == "e":
            start = b.flash.erase_sector(addr)
            name, dangerous = region_of(start)
            if b.realistic:
                time.sleep(0.8)
            b.flash.save()
            self.raw(self.headers_blob(), f"ERASED sector 0x{start:06X} ({name})")
            if dangerous:
                log(f"   !!! On a real board this erases part of the {name}: it may not boot.")
        elif letter == "s":
            payload, what = b.status(addr)
            self.raw(self.headers_blob() + payload, f"status: {what}")
        elif letter == "r":
            self.raw(self.headers_blob(), "REBOOT")
            old_ip = b.ip
            b.boot()
            log(f"   Rebooted from flash config. IP {b.ip}"
                + (f" (changed from {old_ip}: a real board would now be at the new address)"
                   if b.ip != old_ip else ""))
        else:
            data, terminated = b.flash.read_text(addr)
            note = f"page at 0x{addr:06X}, {len(data)} bytes"
            if not terminated:
                note += " (no 0x00 terminator: cut at 8000 bytes)"
            self.raw(data, note)

    def do_POST(self):
        b = self.board
        b.maybe_reload_ui()
        hexpart = self.path[2:8]
        length = int(self.headers.get("Content-Length") or 0)
        body = self.rfile.read(length) if length else b""
        if self.path[1:2] != "_" or not re.fullmatch(r"[0-9A-Fa-f]{6}", hexpart):
            return self.page_401("malformed URL")
        if not self.check_auth():
            return self.page_401("auth required")
        addr = int(hexpart, 16)
        name, dangerous = region_of(addr)
        if b.knobs.get("short_write"):
            b.knobs["short_write"] = 0
            body = body[:len(body) // 2]
            log(f"   MOCK FAULT: storing only {len(body)} bytes of this write")
        stuck = b.flash.program(addr, body)
        b.flash.save()
        if b.realistic:
            time.sleep(8)  # the board only answers after ~8 s without more data
        self.raw(self.headers_blob(), f"WROTE {len(body)} bytes at 0x{addr:06X} ({name})")
        if stuck:
            log(f"   WARNING: {stuck} bytes didn't take: that area wasn't erased first "
                f"(flash can only clear bits).")
        if dangerous:
            log(f"   !!! On a real board this writes into the {name}: it may not boot.")

    def do_HEAD(self):
        self.page_401("not GET/POST")

    def mock_api(self):
        b = self.board
        url = urllib.parse.urlparse(self.path)
        if url.path.rstrip("/") == "/__mock" and url.path.endswith("/"):
            body, ctype = MOCK_PANEL.encode(), "text/html; charset=utf-8"
        else:
            for k, v in urllib.parse.parse_qsl(url.query):
                if k in b.knobs:
                    b.knobs[k] = 1 if v in ("1", "true", "on", "yes") else 0
                    log(f"MOCK knob {k} = {b.knobs[k]}")
                elif k == "clear_history":
                    b.fft_ovf_seen = b.fir_clip_seen = False
            b.tick()
            body, ctype = json.dumps(b.snapshot(), indent=2).encode(), "application/json"
        self.send_response(200)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        self.wfile.write(body)


def main():
    ap = argparse.ArgumentParser(description="Mock EasyDABv2 web server for UI testing.")
    ap.add_argument("--ui-dir", type=Path, default=DEFAULT_UI_DIR,
                    help="folder with the p_XXXXXX.* UI files and headers_* blobs "
                         "(default: dist/, the new control panel built by build.py)")
    ap.add_argument("--original-ui", action="store_true",
                    help="serve Sergiy's original UI from the SFN project instead")
    ap.add_argument("--flash", type=Path, default=HERE / "mock_flash.bin",
                    help="file holding the simulated 2 MB flash (kept between runs)")
    ap.add_argument("--reset-flash", action="store_true",
                    help="start from a factory-fresh flash (default config, UI loaded)")
    ap.add_argument("--host", default="127.0.0.1")
    ap.add_argument("--port", type=int, default=8080)
    ap.add_argument("--no-watch", action="store_true",
                    help="don't reload UI files into flash when they change")
    ap.add_argument("--realistic", action="store_true",
                    help="add the board's slow erase / ~8 s POST response delays")
    ap.add_argument("--version-str", default="mock", help="replaces $VERSION_STR$ in pages")
    ap.add_argument("--no-auth", action="store_true",
                    help="skip the login check (for automated browser tests; the board always checks)")
    ap.add_argument("--empty-config", action="store_true",
                    help="with --reset-flash: leave the settings sector erased, like a board that lost its config")
    args = ap.parse_args()

    ui_dir = (ORIGINAL_UI_DIR if args.original_ui else args.ui_dir).resolve()
    if ui_dir == DEFAULT_UI_DIR and not ui_dir.is_dir():
        sys.exit("dist/ doesn't exist yet: run  python build.py  first (or use --original-ui)")
    for needed in ("headers_200_bin", "headers_200_html", "headers_401"):
        if not (ui_dir / needed).is_file():
            sys.exit(f"{ui_dir} doesn't look like a dab-ui folder (missing {needed})")

    flash = Flash(args.flash)
    fresh = args.reset_flash or not flash.load()
    board = Board(flash, ui_dir, args.version_str, args.realistic)
    board.no_auth = args.no_auth
    board.empty_config = args.empty_config
    if fresh:
        flash.data = bytearray(b"\xff" * FLASH_SIZE)
        board.init_fresh_flash()
    else:
        log(f"Using existing flash image {flash.path}")
        board.load_ui("startup")
    board.boot()
    if args.no_watch:
        board.maybe_reload_ui = lambda: None

    Handler.board = board
    # Single-threaded on purpose: the board handles one HTTP connection at a time.
    http.server.HTTPServer.allow_reuse_address = True
    srv = http.server.HTTPServer((args.host, args.port), Handler)
    snap = board.snapshot()
    log(f"Mock board at http://{args.host}:{args.port}/   (controls: /__mock/)")
    log(f"Auth required: {snap['auth_required']}  credentials: {snap['credentials']}")
    try:
        srv.serve_forever()
    except KeyboardInterrupt:
        log("Stopped.")


if __name__ == "__main__":
    main()
