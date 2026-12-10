"""
board_layout.py - facts about the EasyDABv2 board's flash and web server, shared by
mock_device.py and upload_web.py so the two can never disagree.

Source: the SFN firmware (easydabv2_sfn-28.11.2016): ETH_http_routines.psm,
FLASH_routines.psm and update_web.sh.
"""

import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
ORIGINAL_UI_DIR = (HERE.parent / "Xilinx-ISE" / "easydabv2_sfn-28.11.2016.iseproject"
                   / "easydabv2_sfn-28.11.2016" / "custom_core_dir" / "dab_picoblaze_cpu_s6"
                   / "dab_processor_asm.6144" / "dab-ui")
DEFAULT_UI_DIR = HERE / "dist"   # the new control panel, as built by build.py

# --- Board constants (from ETH_http_routines.psm / FLASH_routines.psm / update_web.sh)
FLASH_SIZE = 0x200000          # M25P16: 2 MB, 32 sectors of 64 KB
SECTOR_SIZE = 0x10000
MAX_SEND = 0x1F40              # 8000 bytes per response body (headers included for pages)
STATUS_LEN = 14
WEB_SECTOR = 0x060000
CONFIG_ADDR = 0x070000
AUTH_ADDR = 0x070040
BIN_HEADERS_ADDR = 0x06FF00    # headers prepended to b_/s_/e_/r_/POST responses
AUTH_PAGE_ADDR = 0x06FE00      # 401 page (also used for malformed requests)
BACKUP_PAGE_ADDR = 0x05F800

REGIONS = [
    (0x000000, 0x05F7FF, "BACKUP BITSTREAM", True),
    (0x05F800, 0x05FFFF, "backup-firmware page", False),
    (0x060000, 0x06FFFF, "web UI", False),
    (0x070000, 0x07FFFF, "config", False),
    (0x080000, 0x0DFFFF, "MAIN BITSTREAM", True),
    (0x0E0000, 0x1FFFFF, "unused (not yet verified on a real board)", False),
]

# W5500 socket status values seen by the UI
SOCK_CLOSED, SOCK_INIT, SOCK_LISTEN, SOCK_ESTABLISHED = 0x00, 0x13, 0x14, 0x17


def region_of(addr):
    for lo, hi, name, dangerous in REGIONS:
        if lo <= addr <= hi:
            return name, dangerous
    return "?", False


# =============================================================================
# Loading the UI files into flash (what update_web.sh does over the network)
# =============================================================================
UI_FILE_RE = re.compile(r"^p_([0-9A-Fa-f]{6})(?:_([A-Za-z0-9]+))?\.([A-Za-z0-9]+)$")
CONTENT_TYPES = {"html": "text/html", "htm": "text/html", "js": "text/javascript",
                 "css": "text/css", "svg": "image/svg+xml", "json": "application/json"}


def header_for(ui_dir, ext, tag):
    if tag and tag.startswith("e401"):
        return (ui_dir / "headers_401").read_bytes()
    named = ui_dir / f"headers_200_{ext}"
    if named.is_file():
        return named.read_bytes()
    ctype = CONTENT_TYPES.get(ext.lower(), "application/octet-stream")
    return (f"HTTP/1.1 200 OK\r\nServer: dabmod\r\nContent-Type: {ctype}\r\n"
            f"Pragma: no-cache\r\nConnection: Close\r\n\r\n").encode()


def build_web_slots(ui_dir, version_str):
    """Returns (slots, problems). slots: list of (addr, filename, bytes_to_program)."""
    slots, problems = [], []
    for f in sorted(ui_dir.iterdir()):
        m = UI_FILE_RE.match(f.name)
        if not m:
            continue
        addr, tag, ext = int(m.group(1), 16), m.group(2), m.group(3)
        if not (WEB_SECTOR <= addr < WEB_SECTOR + SECTOR_SIZE):
            continue  # e.g. the backup-firmware page, which update_web.sh doesn't write
        if addr == BIN_HEADERS_ADDR:
            continue  # reserved for the binary-response headers (update_web.sh skips it too)
        if tag and tag.startswith("e") and tag != "e401":
            continue  # e400/e404 pages: never read by the firmware, not written by update_web.sh
        body = f.read_bytes()
        if ext.lower() in ("html", "htm", "js"):
            body = body.replace(b"$VERSION_STR$", version_str.encode())
        if not body.endswith(b"\x00"):
            body += b"\x00"
        if b"\x00" in body[:-1]:
            problems.append(f"{f.name}: contains a 0x00 byte before the end; the board "
                            f"stops sending at byte {body.index(0)}")
        data = header_for(ui_dir, ext, tag) + body
        sent = len(data) - 1  # bytes actually sent (the NUL terminator isn't)
        if sent > MAX_SEND:
            problems.append(f"{f.name}: {sent} bytes with headers, over the {MAX_SEND}-byte "
                            f"limit; the board truncates it")
        slots.append((addr, f.name, data))

    slots.sort()
    for (a1, n1, d1), (a2, n2, _) in zip(slots, slots[1:]):
        if a1 + len(d1) > a2:
            problems.append(f"{n1} (0x{a1:06X}, {len(d1)} B) overlaps {n2} at 0x{a2:06X}")
    if slots and slots[-1][0] + len(slots[-1][2]) > BIN_HEADERS_ADDR:
        problems.append(f"{slots[-1][1]} overlaps the reserved headers at 0x{BIN_HEADERS_ADDR:06X}")

    slots.append((BIN_HEADERS_ADDR, "headers_200_bin", (ui_dir / "headers_200_bin").read_bytes()))
    return slots, problems


# The original UI's default_config (222 bytes): IP 192.168.1.2, login admin:admin.
FACTORY_CONFIG = bytes.fromhex(
    "80c0a80101ffffff000008dc715927c0a801020146a0c0a801141f40040e6480000050dc28f6ff01"
    "00400c200300007fff020b1f4132020000000000ffffffff5957527461573436595752746157343d00"
    + "ff" * 48 + "00000000000000017f03004e554c4c" + "00" * 48
    + "04190552454144590b536f636b65742d5479706500000003535542000101")


def parse_default_config(ui_dir):
    """Take the factory config from the UI's own `default_config` JS array."""
    for js in sorted(ui_dir.glob("*.js")):
        text = js.read_bytes().decode("latin-1")
        m = re.search(r"default_config\s*=\s*\[(.*?)\];", text, re.S)
        if m:
            body = re.sub(r"//[^\n]*", "", m.group(1))
            return bytes(int(tok, 0) & 0xFF for tok in re.findall(r"0x[0-9A-Fa-f]+|\d+", body))
    return None


def ui_mtime(ui_dir):
    return max((f.stat().st_mtime for f in ui_dir.iterdir() if f.is_file()), default=0)
