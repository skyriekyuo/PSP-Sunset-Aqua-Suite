![PSP Sunset Banner](assets/sunset_banner.gif)

# PlayStation Portable (PSP-1000 through PSP Go / Street) — Sunset & Aqua Blue Suite

One-click PowerShell & Python automation suite for **ARK-4 cIPL** on all PSP models (PSP-1000, PSP-2000, PSP-3000, PSP-N1000 Go, PSP-E1000 Street).

## Quick Start
1. Format Memory Stick / microSD adapter to **FAT32** and install **ARK-4** + **cIPL**.
2. Plug into Windows and run .\scripts\deploy_psp.ps1 to build /ISO/, /PSP/GAME/, /PSP/THEME/, /seplugins/, and 480x272 Sunset & Aqua Blue XMB wallpapers.
3. Supply your own legally dumped .iso/.cso UMD backups and PS1 .pbp EBOOTs.

## Disclaimer
Contains zero copyrighted ROMs, ISOs, BIOS files, or commercial assets.

## Complete Step-by-Step Guide, Cheats & Best-Only Games
Read **[COMPLETE_MASTER_GUIDE.md](COMPLETE_MASTER_GUIDE.md)** for dummy-proof setup steps, cheat plugins, overclocking tips, and curated best-only game lists.


## Universal Zero-Data, Zero-Admin Console Streaming
See [ZERO_DATA_TRANSFER_METHODS.md](ZERO_DATA_TRANSFER_METHODS.md) and run `ZeroData-Universal-Streamer.ps1` (global alias `stream`) to deduplicate files by SHA-256 and stream them over an offline hotspot without Admin rights.







## Wireless Over-The-Air (OTA) Firmware & Homebrew Updates (`update`)
Update custom firmware and core receiver apps wirelessly over your local Wi-Fi or 2.4 GHz Windows Mobile Hotspot **without removing SD cards** and **without affecting installed games, saves, or themes**:

1. **Open the FTP receiver on your console:**
   - **Nintendo 3DS / 2DS:** Launch **ftpd** (port `5000`).
   - **Nintendo Switch:** Open **DBI** -> **Run FTP server** (port `6000`).
   - **PS Vita:** Open **VitaShell** and press **Select** (port `1337`).
2. **Run `update` in PowerShell:**
   ```powershell
   update                 # Auto-detects any active console on your hotspot/LAN and updates CFW
   update -Console 3DS    # Targets Nintendo 3DS (updates Luma3DS boot.firm & boot.3dsx)
   update -Console Switch # Targets Nintendo Switch (updates Atmosphere)
   update -Console Vita   # Targets PS Vita (stages latest VitaShell.vpk)
   ```
3. **Reboot the console:** Your games, save data, and Home Menu layout remain 100% untouched.

## High-Speed PC-Side Batch Loading (`fastload` — ~30–100+ MB/s)
Bypass slow handheld Wi-Fi chips for large game libraries by running `fastload` with your console's SD card or USB drive connected to your PC:
- **Nintendo 3DS / 2DS (`fastload -Platform 3DS`):** Uses `custom-install` on your PC CPU (~30 MB/s) + **3DSBank** (bypassing the 300-title Home Menu cap), followed by a 3-second `custom-install-finalize` run on the 3DS.
- **Nintendo Switch (`fastload -Platform Switch`):** Deduplicates and batch-stages `.nsp` / `.nsz` / `.xci` files for DBI.
- **Xbox Series X|S (`fastload -Platform Xbox`):** Unlocks external USB 3.1 NVMe SSDs via `icacls` (`S-1-15-2-1`) and stages ROMs/ISOs at full USB speed.
- **PS5 / PS4 / Vita / PSP / Retro (`fastload -Platform PlayStation` / `VitaPSP` / `RetroSD`):** Auto-formats and populates `packages/`, `vpk/`, `ISO/`, `DVD/`, `wbfs/`, and `Roms/`.
