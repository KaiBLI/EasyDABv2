# EasyDABv2 web control panel

A redesigned management page for the EasyDABv2 board (SFN firmware 28.11.2016), styled after [ODCC](https://github.com/KaiBLI/ODCC). There's also a mock board for developing and testing it without real hardware. Only Python 3 is needed, with no extra packages.

**Broken pages on a board?** Run `python upload_web.py <board> --rollback`, or `--original-ui`. See [Rolling back broken web pages](#rolling-back-broken-web-pages).

```
python build.py          # pack src/ into dist/ (or: python build.py --watch)
python mock_device.py    # serve dist/ at http://127.0.0.1:8080/  (admin / admin)
```

The mock reloads `dist/` whenever it changes. With `build.py --watch` running in a second terminal, you can edit a file in `src/` and refresh the browser to see the change.

## What's in the new page

- **Overview:** live status every 3 seconds (On air / Not broadcasting / RF off / Unreachable, using ODCC's terms), the ETI input state, the RF frontend, GPS lock, a gauge and a 3-minute history of buffer fullness, and signal-health tiles (iFFT, FIR, GPS, SPI SRAM). There are buttons to start or stop the ETI input, turn RF on or off, and restart the board.
- **ETI input, RF output, Processing, Network, Security:** these pages hold the same settings as the original UI, with inline checks on each field. The RF page adds a Band III channel picker using the same table as ODCC, and "Apply now" for the transmit power.
- **Unsaved changes:** changed fields and pages are marked, and a bar offers Discard or Save to board. Saving asks for confirmation and lists what changed. It then stops the ETI input, erases and writes the settings, **reads them back to check them**, and offers a restart. When the IP address changes, the page links to the new one.
- **Help:** explains the iFFT and FIR filter health tiles in plain words: what each stage does, what overflow and clipping mean, why the "right now" state is almost never seen, and what clears the "earlier" warnings. The Overview's Signal health card links to it.
- **System:** reload the settings, load factory defaults (your network address and login are kept), download a backup of the settings or restore one, and restart.
- **Compatibility:** the board's protocol and the settings' byte layout are unchanged, so ODCC, ha-dabtx and the old shell scripts keep working. The new page also fixes a bug in the original UI: it showed a "Bad conn mode" alert after saving with ETI set to Off.

## Files

| Path | Purpose |
|---|---|
| `src/index.html` | Page frame and overview. Its loader fetches the other files **one at a time**, because the board serves only one connection at a time. |
| `src/shell.css` | Frame styles, inlined into `index.html` at build time so the frame is styled straight away. |
| `src/style.css` | All other styles. |
| `src/core.js` | Request queue, settings and status encoding/decoding, helpers. |
| `src/status.js` | Overview page. |
| `src/settings.js` | Settings pages, built from one field list. |
| `src/save.js` | Validation, change tracking, saving. |
| `src/system.js` | System page, navigation, start-up. |
| `src/help.js` | Help page: what the iFFT and FIR filter health tiles mean. |
| `src/device/` | Unchanged board files: HTTP header blobs, 401 page, backup-firmware page. |
| `build.py` | Packs `src/` into `dist/` and enforces the board's limits. |
| `mock_device.py` | The mock board. |
| `upload_web.py` | Writes the UI to a real board (see below). |
| `board_layout.py` | Flash addresses and slot packing, shared by the mock and the uploader. |

## Board limits that `build.py` enforces

- **8,000 bytes per file**, counting its HTTP headers. The board stops sending at that point, or at the first `0x00` byte.
- **One 8 KB slot per file** in the web sector at `0x060000`. `0x06FE00` holds the 401 page and `0x06FF00` the headers for binary responses.
- **CSS and JS must be ASCII only.** The board sends them without a character set.

Current layout:

| Slot | File | Packed size (of 8,000 bytes) |
|---|---|---|
| `0x060000` | `index.html` (with the frame styles) | ~6.9 KB |
| `0x062000` | `style.css` | ~6.8 KB |
| `0x064000` | `core.js` | ~7.1 KB |
| `0x066000` | `status.js` | ~5.8 KB |
| `0x068000` | `settings.js` | ~6.4 KB |
| `0x06A000` | `save.js` | ~4.4 KB |
| `0x06C000` | `system.js` | ~5.4 KB |
| `0x06E000` | `help.js` | ~4.8 KB |

The exact sizes print on every build.

## Deploying to a board

> **Not yet tried on real hardware.** It has been tested against the mock only, including the board's real timing (`--realistic`). The first time, try it on a board you can reach over JTAG.

The new page uses the board's existing HTTP protocol, so it runs on the stock firmware and doesn't need the 2K ROM build.

```sh
python build.py
python upload_web.py 192.168.1.2 --password <board password>   # or set EASYDAB_PASSWORD
```

What it does:

1. Checks that the board answers and the login works.
2. Saves the board's current 64 KB web sector to `backups/web-sector-<board>-<time>.bin`.
3. Stops the ETI input. **The transmitter goes off air** for the upload, which takes about 1½ minutes.
4. Erases the web sector, writes every slot (the `0x06FF00` header blob first), then reads everything back and compares it. If anything differs, it erases and writes once more.
5. Puts the ETI input back in the mode it was in (server or client).

It only ever writes to the web sector (`0x060000`–`0x06FFFF`). Settings (`0x070000`) and both bitstreams are never touched, so the worst case is a board with broken web pages that still transmits.

| Option | Effect |
|---|---|
| `--dry-run` | Show what would be written and check the login. Changes nothing. |
| `--rollback` | Undo the last upload: restore this board's newest sound backup. |
| `--original-ui` | Upload Sergiy's original UI instead (from the SFN project). |
| `--restore FILE` | Write a saved backup back, byte for byte. |
| `--ui-dir DIR` | Upload another built UI folder. |
| `--user`, `--password` | Login (defaults `admin` / `$EASYDAB_PASSWORD` or `admin`). |
| `--no-backup`, `--yes` | Skip the backup / the confirmation prompt. |

## Rolling back broken web pages

Broken pages don't stop the board transmitting or answering the uploader. The uploader talks to the board's built-in commands, not to the pages, so it works even if the web sector is completely erased. To recover, use one of these, easiest first:

```sh
python upload_web.py 192.168.1.2 --rollback       # undo the last upload
python upload_web.py 192.168.1.2 --original-ui    # Sergiy's original pages; needs no backup
python upload_web.py 192.168.1.2 --restore backups/web-sector-192.168.1.2-20261209-214604.bin
```

- **`--rollback`** restores the newest backup for that board address from `backups/`. Every upload saves one first. Running it twice gives the same result.
- **`--original-ui`** always works from this repo, so use it when there is no backup (another computer, or a new board).
- **`--restore FILE`** picks a specific backup.

How backups are named and chosen:

- A backup's name holds the board address and time. `--rollback` matches the address exactly as you typed it, so use the same form (`192.168.1.2`, not a hostname).
- If the board's pages were already broken when the backup was taken (for example, re-running after an interrupted upload), the file is saved with a `-damaged` suffix. `--rollback` never picks it.
- Backups taken during a rollback get a `-before-rollback` suffix and are also skipped. That's why `--rollback` doesn't swing back to the pages you just undid.
- `backups/` is in `.gitignore`, so the files exist only on the computer that did the upload. Keep the one from your first upload to each board: it holds that board's factory pages.

When an upload fails, or after a successful one, the tool prints the exact rollback command for that board. If an upload is interrupted, running the same command again is also safe, because it always starts with a fresh erase.

Don't use the old `update_web.sh` to recover. It knows only the original UI's four files, and it also writes the backup bitstream at `0x000000` if it doesn't find it on the board.

## Mock board options

Open <http://127.0.0.1:8080/__mock/> to simulate the outside world: GPS lock, whether the ETI source is reachable, SPI SRAM fitted, and iFFT/FIR overflow.

| Option | Purpose |
|---|---|
| `--ui-dir DIR` | Serve another UI folder (default `dist/`) |
| `--original-ui` | Serve Sergiy's original UI from the SFN project |
| `--reset-flash` | Start from a factory-fresh flash |
| `--empty-config` | With `--reset-flash`: leave the settings sector erased, like a board that lost its settings |
| `--flash FILE` | Where the simulated 2 MB flash is kept (default `mock_flash.bin`) |
| `--realistic` | Add the board's slow erase and the ~8 s delay before it answers a POST |
| `--no-auth` | Skip the login check, for automated browser tests. The real board always checks. |
| `--no-watch` | Don't reload the UI files when they change |
| `--port`, `--host` | Listening address (default `127.0.0.1:8080`) |

The mock reproduces:

- **Storage and serving:** the UI is stored in flash with its headers, as `update_web.sh` does it. Pages stop at `0x00` or after 8,000 bytes.
- **The URL commands:** `b_` (read), `e_` (erase a 64 KB sector), `s_` (status/commands), `r_` (reboot) and POST `_` (write). A malformed URL gets the 401 page.
- **Login:** checked only while config byte `0x070000` is `0x80`.
- **Flash behaviour:** writing without erasing first can only clear bits. Writes that land on a bitstream are flagged.
- **Status:** the 14-byte status format.
- **One connection at a time.**

It doesn't reproduce RF output, real ETI data, GPS beyond the flag bits, or network changes after a reboot. Timing is only approximate, even with `--realistic`. Anything that passes here still needs a check on real hardware.
