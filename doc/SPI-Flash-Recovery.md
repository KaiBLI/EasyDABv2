# Recovering a Corrupt SPI Flash

The EasyDABv2 keeps everything in one SPI flash chip (IC2, an M25P16, 2 MB): the backup and main FPGA bitstreams, the web pages and the settings. If that flash gets corrupted, you can reprogram it **in place**. You never need to desolder the chip, and often you don't need any extra hardware.

What to do depends on which part of the flash is damaged.

## Flash layout

| Address | Contents |
|---|---|
| `0x000000`–`0x05F7FF` | Backup (golden) bitstream |
| `0x05F800` | Backup‑firmware web page |
| `0x060000` | Web UI sector (pages, 401 page, binary headers) |
| `0x070000` | Settings |
| `0x080000`–`0x0DFFFF` | Main bitstream |

## 1. Web pages or settings corrupted

The board still boots and answers over the network.

- **Web pages:** run `python Firmware/Web-UI/upload_web.py <board-ip> --rollback` to restore the previous pages, or `--original-ui` to put the original UI back.
- **Settings:** save them again from the web UI, or with `set_config.sh` / ODCC.

## 2. Main bitstream (`0x080000`) corrupted

If the FPGA can't load the main bitstream, it falls back to the **backup bitstream at `0x000000`**. You get the "BACKUP FIRMWARE" page, and HTTP flashing still works, so re‑run `update_firmware2.sh` from [Firmware/HTTP-Flashing](../Firmware/HTTP-Flashing/). This fallback is the reason the backup image exists.

## 3. Backup bitstream or the whole flash corrupted

The "Booting" LED stays on and nothing answers on the network. Use **JTAG through header SV1**.

JTAG works even with a blank flash. The programming tool first loads a small helper bitstream into the FPGA over JTAG. The FPGA then writes the flash ("indirect SPI programming"), since the flash is wired to its configuration pins.

### SV1 pinout

Traced from the PCB nets. Check against the Xilinx XC6SLX9 TQG144 pinout (UG385) before connecting a cable.

| SV1 pin | Net | FPGA pin | Signal |
|---|---|---|---|
| 1 | +3V3 | | VREF only. Power the board from its own supply. |
| 2 | GND | | GND |
| 3 | N$4 | P109 | TCK |
| 4 | N$3 | P110 | TDI |
| 5 | N$2 | P106 | TDO |
| 6 | N$1 | P107 | TMS |

The header order is **TCK, TDI, TDO, TMS**. Xilinx flying‑lead cables are labelled VREF, GND, TCK, **TDO, TDI**, TMS, so wire by signal name, not by position.

### Tools

- **Xilinx iMPACT (ISE 14.7) with a Platform Cable USB** (official or clone).
  1. Add the SPI flash to the XC6SLX9 and choose **M25P16**.
  2. Program the full‑flash image from [Firmware/Direct-SPI-Flashing](../Firmware/Direct-SPI-Flashing/): `easydabv2.6144-28.11.2017.directspiflash.tar.gz` contains the `.mcs`.

  This writes the backup bitstream, main bitstream, web pages and settings in one go.
- **openFPGALoader** is a free alternative that works with cheap FT232H/FT2232 adapters. It writes the flash through a helper bitstream for each FPGA package. Before relying on it, check that it has one for the **xc6slx9 TQG144**. If it does, use the `.bin` from the same archive.

The full image also resets the settings to factory defaults, so the board comes back at its default IP address. Restore your own settings afterwards.

## 4. Last resort: clip onto the flash chip

IC2 is an **SO‑8** package, so an SOIC‑8 test clip with a CH341A‑type programmer can reach it in place. This board makes that awkward:

- **The bus is shared.** The flash's MISO, MOSI and SCK lines also go to the **W5500** (Ethernet) and the **AD9957** (DAC), so the programmer would be driving three chips.
- **Power is shared.** Flash pins 3, 7 and 8 are tied to the main 3.3 V rail. A programmer that powers through the clip tries to power the whole board, which those programmers can't do.
- **The FPGA fights it.** It keeps trying to read its configuration from the flash, which can clash with the programmer. Holding it in reset needs its PROGRAM_B pin, which isn't on any header.

JTAG is cleaner and needs only the 6‑pin header, so use it first.

## Prevention

- **Keep the backup image at `0x000000` untouched.** As long as it's intact, any other damage can be fixed over the network.
- `upload_web.py` writes only the web sector, so it is safe.
- **Don't use the old `update_web.sh`**, because it can rewrite `0x000000`.
