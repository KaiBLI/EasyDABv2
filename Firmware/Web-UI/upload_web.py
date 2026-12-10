#!/usr/bin/env python3
"""
upload_web.py - put a web UI onto an EasyDABv2 board over the network.

A safer, Windows-friendly replacement for update_web.sh (web part only). It:

  * checks the files fit the board's limits before touching anything,
  * saves a backup of the board's current web sector to backups/ (undo with --rollback),
  * stops the ETI input, erases the web sector, writes the response headers at
    0x06FF00 first (as update_web.sh does), then every page slot,
  * reads every slot back and compares it, redoing the upload once if needed,
  * restarts the ETI input if it was running, and never writes outside the
    web sector (0x060000-0x06FFFF): bitstreams and settings are out of reach.

    python upload_web.py 192.168.1.2                   upload the new UI (dist/)
    python upload_web.py 192.168.1.2 --rollback        undo the last upload (newest sound backup)
    python upload_web.py 192.168.1.2 --original-ui     put Sergiy's original UI back
    python upload_web.py 192.168.1.2 --restore FILE    write a saved backup back
    python upload_web.py 192.168.1.2 --dry-run         check files and connection only

Login defaults to admin / admin; use --user and --password (or the
EASYDAB_PASSWORD environment variable). Only the Python standard library is needed.
"""

import argparse
import base64
import datetime
import os
import socket
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))  # find board_layout.py from anywhere
from board_layout import (AUTH_PAGE_ADDR, BIN_HEADERS_ADDR, DEFAULT_UI_DIR, MAX_SEND, ORIGINAL_UI_DIR, SECTOR_SIZE,
                          STATUS_LEN, WEB_SECTOR, build_web_slots)

HERE = Path(__file__).resolve().parent
WEB_END = WEB_SECTOR + SECTOR_SIZE
PAUSE = 0.4                 # between requests, so the board's socket is listening again
POST_TIMEOUT = 45           # the board answers a POST only after ~8 s without more data


class BoardError(Exception):
    pass


def say(msg=""):
    print(msg, flush=True)


# =============================================================================
# Talking to the board. Raw sockets: while 0x06FF00 is erased the board's
# replies start with 8000 bytes of 0xFF instead of HTTP headers.
# =============================================================================
class Board:
    def __init__(self, target, user, password):
        host, _, port = target.partition(":")
        self.host, self.port = host, int(port or 80)
        self.auth = base64.b64encode(f"{user}:{password}".encode()).decode()

    def _request(self, method, path, body=b"", timeout=15, raw=False):
        head = (f"{method} /{path} HTTP/1.1\r\nHost: {self.host}\r\nAuthorization: Basic {self.auth}\r\n"
                + (f"Content-Length: {len(body)}\r\n" if body else "") + "Connection: close\r\n\r\n")
        try:
            s = socket.create_connection((self.host, self.port), timeout=10)
        except OSError as e:
            raise BoardError(f"can't connect to {self.host}:{self.port} ({e})") from None
        try:
            s.settimeout(timeout)
            s.sendall(head.encode() + body)
            data = bytearray()
            while True:
                chunk = s.recv(65536)
                if not chunk:
                    break
                data += chunk
        except socket.timeout:
            raise BoardError(f"no answer to {method} /{path} within {timeout} s") from None
        except OSError as e:
            raise BoardError(f"connection lost during {method} /{path} ({e})") from None
        finally:
            s.close()
        time.sleep(PAUSE)
        data = bytes(data)
        if data.startswith(b"HTTP/"):
            status_line = data.split(b"\r\n", 1)[0].decode("latin-1")
            if " 401 " in status_line + " ":
                raise BoardError("the board refused the login (wrong user or password?)")
            head, sep, payload = data.partition(b"\r\n\r\n")
            if sep and not raw:
                return payload
        # No headers (0x06FF00 erased) or headers that never end (0x06FF00 damaged):
        # either way the payload is at the end, and read() takes the tail.
        return data

    def get(self, path, retry=True, timeout=15, raw=False):
        try:
            return self._request("GET", path, timeout=timeout, raw=raw)
        except BoardError:
            if not retry:
                raise
            time.sleep(1.5)
            return self._request("GET", path, timeout=timeout, raw=raw)

    def status(self, reg=0x00):
        """14 status bytes, reading DAC register reg. Byte 0 echoes reg | 0x80."""
        data = self.get(f"s_00{reg:02X}00")
        st = data[-STATUS_LEN:]
        if len(data) < STATUS_LEN or st[0] != (reg | 0x80):
            # Normally a refused login is a 401 reply (caught in _request), but if the 401 page
            # at 0x06FE00 is damaged the board sends whatever is there: this catches that too.
            raise BoardError("the board didn't give a proper status reply: wrong user or password, "
                             "or not an EasyDABv2 board")
        return st

    def check_login(self):
        # Two reads that must echo different registers: junk can't pass both.
        self.status(0x0E)
        return self.status(0x00)

    def read(self, addr):
        """8000 bytes of flash from addr."""
        # The board always sends exactly 8000 flash bytes after whatever headers are at
        # 0x06FF00, so take the tail of the raw reply: safe even if those headers are damaged.
        data = self.get(f"b_{addr:06X}", raw=True)
        if len(data) < MAX_SEND:
            raise BoardError(f"short read at 0x{addr:06X} ({len(data)} bytes)")
        return data[-MAX_SEND:]

    def read_sector(self):
        img = bytearray()
        for off in range(0, SECTOR_SIZE, MAX_SEND):
            img += self.read(WEB_SECTOR + off)
        return bytes(img[:SECTOR_SIZE])

    def erase_web_sector(self):
        self.get(f"e_{WEB_SECTOR:06X}", timeout=20)
        time.sleep(1.0)

    def write(self, addr, data):
        # The one place that writes to flash: refuse anything outside the web sector.
        if not (WEB_SECTOR <= addr and addr + len(data) <= WEB_END):
            raise BoardError(f"refusing to write {len(data)} bytes at 0x{addr:06X}: outside the web sector")
        self._request("POST", f"_{addr:06X}", body=data, timeout=POST_TIMEOUT)


# =============================================================================
# Upload steps
# =============================================================================
def eti_stop(board):
    st = board.status()
    cmd = st[9] if st[9] in (0x02, 0x04) else 0
    if cmd:
        say("Stopping the ETI input (the transmitter goes off air during the upload)...")
        board.get("s_010000")
    return cmd


def eti_restart(board, cmd):
    if cmd:
        say("Starting the ETI input again...")
        board.get(f"s_01{cmd:02X}00")


BACKUP_DIR = HERE / "backups"


def sector_problems(img):
    """Why a 64 KB web-sector image wouldn't give working pages ([] = looks sound)."""
    def page(addr):
        return img[addr - WEB_SECTOR:addr - WEB_SECTOR + MAX_SEND]
    problems = []
    for addr, what in ((BIN_HEADERS_ADDR, "binary-reply headers"), (WEB_SECTOR, "main page"),
                       (AUTH_PAGE_ADDR, "login-refused page")):
        if not page(addr).startswith(b"HTTP/1."):
            problems.append(f"no {what} at 0x{addr:06X}")
    if b"\x00" not in page(WEB_SECTOR):
        problems.append("main page at 0x060000 isn't terminated")
    return problems


def board_label(target):
    return target.replace(":", "_")


def backup(board, label, tag=""):
    say("Saving a backup of the board's current web sector (about 9 reads)...")
    img = board.read_sector()
    BACKUP_DIR.mkdir(exist_ok=True)
    stamp = datetime.datetime.now().strftime("%Y%m%d-%H%M%S")
    problems = sector_problems(img)
    # A damaged sector (e.g. after an interrupted upload) is still saved, but marked so
    # that --rollback never picks it.
    path = BACKUP_DIR / f"web-sector-{label}-{stamp}{'-damaged' if problems else tag}.bin"
    path.write_bytes(img)
    say(f"   saved {path}")
    if problems:
        say(f"   (the board's pages already look broken: {'; '.join(problems)}. --rollback will skip this file)")
    elif tag:
        say("   (--rollback skips this file, so running --rollback again gives the same result)")
    return path


def latest_good_backup(label):
    files = sorted(BACKUP_DIR.glob(f"web-sector-{label}-*.bin"))  # timestamps sort by name
    # Skipped: damaged sectors, and what a rollback replaced (else a 2nd rollback would redo the upload).
    good = [f for f in files if not f.stem.endswith(("-damaged", "-before-rollback"))]
    return good[-1] if good else None


def rollback_hint(target, restoring=False):
    good = None if restoring else latest_good_backup(board_label(target))
    if good:
        return (f"Put the previous pages back with:\n   python upload_web.py {target} --rollback\n"
                f"   (restores {good.name})")
    return f"Put Sergiy's original pages back with:\n   python upload_web.py {target} --original-ui"


def write_and_verify(board, writes, attempts=2):
    """writes: [(addr, bytes, name)]. Erase, write (0x06FF00 first), read back."""
    # Whatever covers 0x06FF00 goes first: every reply after this carries those headers.
    covers_headers = lambda w: w[0] <= BIN_HEADERS_ADDR < w[0] + len(w[1])
    writes = sorted(writes, key=lambda w: (not covers_headers(w), w[0]))
    for attempt in range(1, attempts + 1):
        say(f"Erasing the web sector at 0x{WEB_SECTOR:06X}..." + (f" (attempt {attempt})" if attempt > 1 else ""))
        board.erase_web_sector()
        for addr, data, name in writes:
            say(f"   writing 0x{addr:06X}  {name:<24} {len(data):>5} bytes")
            board.write(addr, data)
        say("Reading everything back to check it...")
        bad = []
        for addr, data, name in writes:
            for off in range(0, len(data), MAX_SEND):
                want = data[off:off + MAX_SEND]
                try:
                    got = board.read(addr + off)[:len(want)]
                except BoardError as e:
                    bad.append(f"{name}: {e}")
                    break
                if got != want:
                    first = next(i for i in range(len(want)) if got[i] != want[i])
                    bad.append(f"{name} differs at 0x{addr + off + first:06X}")
                    break
        if not bad:
            say("   all slots match")
            return True
        for b in bad:
            say(f"   MISMATCH: {b}")
    return False


def main():
    ap = argparse.ArgumentParser(description="Upload a web UI to an EasyDABv2 board.",
                                 formatter_class=argparse.RawDescriptionHelpFormatter, epilog=__doc__.split("\n\n")[2])
    ap.add_argument("board", help="the board's address, e.g. 192.168.1.2 (or host:port)")
    ap.add_argument("--user", default="admin")
    ap.add_argument("--password", default=os.environ.get("EASYDAB_PASSWORD", "admin"))
    src = ap.add_mutually_exclusive_group()
    src.add_argument("--ui-dir", type=Path, default=DEFAULT_UI_DIR, help="UI to upload (default: dist/)")
    src.add_argument("--original-ui", action="store_true", help="upload Sergiy's original UI (roll back)")
    src.add_argument("--restore", type=Path, metavar="FILE", help="write a web-sector backup back to the board")
    src.add_argument("--rollback", action="store_true",
                     help="undo the last upload: restore this board's newest sound backup from backups/")
    ap.add_argument("--version-str", help="text shown as the firmware version (default: enhanced-<build date>)")
    ap.add_argument("--dry-run", action="store_true", help="check files and connection, change nothing")
    ap.add_argument("--no-backup", action="store_true", help="skip saving the current web sector first")
    ap.add_argument("--yes", "-y", action="store_true", help="don't ask for confirmation")
    args = ap.parse_args()

    # ---- What to write
    if args.rollback:
        args.restore = latest_good_backup(board_label(args.board))
        if not args.restore:
            sys.exit(f"No usable backup for {args.board} in {BACKUP_DIR}.\n"
                     f"Put Sergiy's original pages back instead:  python upload_web.py {args.board} --original-ui")
    if args.restore:
        img = args.restore.read_bytes()
        if len(img) != SECTOR_SIZE:
            sys.exit(f"{args.restore} is {len(img)} bytes; a web-sector backup is {SECTOR_SIZE}")
        for p in sector_problems(img):
            say(f"WARNING: this backup looks broken: {p}")
        writes = []
        for off in range(0, SECTOR_SIZE, 4096):         # update_web.sh's firmware path used 4 KB posts
            chunk = img[off:off + 4096].rstrip(b"\xff")
            if chunk:
                writes.append((WEB_SECTOR + off, chunk, f"backup +0x{off:04X}"))
        what = f"the backup {args.restore.name}"
    else:
        ui_dir = (ORIGINAL_UI_DIR if args.original_ui else args.ui_dir).resolve()
        if not (ui_dir / "headers_200_bin").is_file():
            sys.exit(f"{ui_dir} isn't a UI folder (no headers_200_bin)" +
                     ("; run  python build.py  first" if ui_dir == DEFAULT_UI_DIR else ""))
        version = args.version_str
        if not version:
            page = next(ui_dir.glob("p_060000.*"), None)
            day = datetime.date.fromtimestamp(page.stat().st_mtime) if page else datetime.date.today()
            version = "original" if args.original_ui else f"enhanced-{day.isoformat()}"
        slots, problems = build_web_slots(ui_dir, version)
        if problems:
            for p in problems:
                say(f"PROBLEM: {p}")
            sys.exit("Not uploading: fix the problems above (python build.py checks them too).")
        writes = [(a, d, n) for a, n, d in slots]
        what = f"{'the original UI' if args.original_ui else 'the UI in ' + str(ui_dir)} (version text: {version})"

    for addr, data, name in writes:
        if not (WEB_SECTOR <= addr and addr + len(data) <= WEB_END):
            sys.exit(f"{name} would land at 0x{addr:06X}, outside the web sector: not uploading")

    say(f"Board:  {args.board}")
    say(f"Upload: {what}")
    for addr, data, name in sorted(writes):
        say(f"   0x{addr:06X}  {name:<24} {len(data):>5} bytes")

    board = Board(args.board, args.user, args.password)
    try:
        st = board.check_login()
    except BoardError as e:
        sys.exit(f"Can't use the board: {e}")
    on_air = bool(st[13] & 0x40)
    say(f"Board answers: {'on air' if on_air else 'not broadcasting'}, ETI "
        f"{'running' if st[9] in (2, 4) else 'off'}.")
    if args.dry_run:
        say("Dry run: nothing was changed.")
        return

    if not args.yes:
        say("\nThis replaces the board's web pages. The ETI input is stopped while uploading"
            + (" (the transmitter goes off air for about 2 minutes)" if on_air else "") + ".")
        if input("Continue? [y/N] ").strip().lower() not in ("y", "yes"):
            sys.exit("Cancelled: nothing was changed.")

    saved, cmd = None, 0
    try:
        if not args.no_backup:
            saved = backup(board, board_label(args.board), "-before-rollback" if args.rollback else "")
        cmd = eti_stop(board)
        ok = write_and_verify(board, writes)
    except BoardError as e:
        try:
            eti_restart(board, cmd)  # the pages don't affect broadcasting: get back on air
        except BoardError:
            say("Couldn't restart the ETI input: restart the board or use the original update script.")
        say(f"\nFAILED: {e}")
        say("The web pages may now be incomplete. Settings and firmware are untouched (they're in other sectors).")
        say("Running the same command again is safe: it starts with a fresh erase. Or:")
        say(rollback_hint(args.board))
        sys.exit(1)
    try:
        eti_restart(board, cmd)
    except BoardError as e:
        say(f"Couldn't restart the ETI input ({e}): turn it on from the web page or restart the board.")

    if not ok:
        say("\nThe board still holds different data after two attempts. Settings and firmware are untouched.")
        say(rollback_hint(args.board))
        sys.exit(1)
    say(f"\nDone. Open http://{args.board}/ (you may need to reload the page without the cache: Ctrl+F5).")
    hint = rollback_hint(args.board, restoring=bool(args.restore))
    say("If the pages don't work: " + hint[0].lower() + hint[1:])


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        sys.exit("\nInterrupted. If it was writing, run it again (it starts with a fresh erase),\n"
                 "or undo with:  python upload_web.py <board> --rollback   (or --original-ui)")
