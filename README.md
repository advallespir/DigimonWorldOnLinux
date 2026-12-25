# Digimon World Reloaded on Linux

Scripts and a guide to play [Digimon World Reloaded](https://ko-fi.com/digibaguette), the free fan remaster of
Digimon World (PS1) by Digibaguette, on Linux. The game only ships for Windows; these scripts run it with
GE-Proton and Wine's native Wayland driver.

This repo does not include the game, its installer or the original disc.

## Requirements

- Linux x86_64 with a Vulkan-capable GPU and driver (Mesa for AMD/Intel, the proprietary driver for NVIDIA).
- Steam installed and opened at least once. Proton needs the Steam client files; you don't need to add the game to
  Steam.
- `curl`, `tar` and `sha512sum` (present on almost every distribution).
- `DigimonWorldReloaded-Setup.exe`, from the #announcements channel of the
  [Digimon World Reloaded Discord](https://discord.com/invite/Cqv5Z89wbR).
- Your own copy of **Digimon World USA (SLUS-01032)** as `.bin` + `.cue`. Other regions are rejected.
  The SHA-1 of the `.bin` must be `5611645da66183e30d11fb6c11a2784ff47e1fdb`:
  ```bash
  sha1sum "Digimon World (USA).bin"
  ```

## Quick start

```bash
git clone https://github.com/advallespir/DigimonWorldOnLinux.git
cd DigimonWorldOnLinux

# 1. Install GE-Proton (recommended, see "Why GE-Proton")
scripts/get-ge-proton.sh

# 2. Install the launcher into its own Wine prefix (~/Games/digimon-world-reloaded)
scripts/install.sh ~/Downloads/DigimonWorldReloaded-Setup.exe

# 3. (optional) If your disc image is a .chd, convert it to bin/cue and check the hash
scripts/chd-to-bincue.sh "Digimon World (USA).chd"

# 4. Open the launcher
scripts/launch.sh

# 5. (optional) Add "Digimon World Reloaded" to your application menu
scripts/install-desktop-entry.sh

# If a window does not close: force-close the launcher and the game
scripts/stop.sh
```

In the launcher:

1. Open **GAME FILES** and pick your `.cue`. In the Windows file dialog, drive `Z:` is your Linux root, so
   `/home/you/Games/disc/Digimon World (USA).cue` is `Z:\home\you\Games\disc\Digimon World (USA).cue`.
   The launcher does not copy the image: keep it where it is.
2. Go back to **HOME** and press **INSTALL**. It downloads the game (about 1.4 GB) and keeps it updated.
3. Press **PLAY**. The first start prepares the files from your disc; it only happens once.

## Why GE-Proton

On a Wayland desktop, Wine normally draws its windows through XWayland. There the launcher (a Godot app) shows its
first frame and then stops redrawing: clicks seem to do nothing and closing it leaves a black window. This happened
with both the OpenGL and Vulkan renderers of the launcher.

Wine has a native Wayland driver that avoids XWayland. GE-Proton ships it; official Proton 10.0 does not.
`scripts/launch.sh` turns it on (`PROTON_ENABLE_WAYLAND=1`) when you are in a Wayland session and the Proton build
has the driver. With it, the launcher works.

## Options

All scripts read these environment variables:

| Variable | Default | Meaning |
|---|---|---|
| `DWR_HOME` | `~/Games/digimon-world-reloaded` | Wine prefix for the game |
| `STEAM_ROOT` | auto-detected (native or Flatpak Steam) | Steam client folder |
| `PROTON_DIR` | newest GE-Proton, else newest official Proton | Proton build to use |
| `PROTON_ENABLE_WAYLAND` | `1` on Wayland if supported | Set to `0` to force XWayland |

Extra arguments to `launch.sh` go to the launcher, for example `scripts/launch.sh --rendering-driver vulkan`.

## Where things are

Paths inside the prefix (`$DWR_HOME/pfx/drive_c/users/steamuser/`):

| What | Path |
|---|---|
| Launcher | `AppData/Local/Programs/Digimon World Reloaded/` |
| Saves | `AppData/Roaming/Digimon World Reloaded/saves/` |
| Launcher log | `AppData/Roaming/Digimon World Reloaded/logs/launcher.log` |

Back up the `saves` folder before deleting the prefix.

In game: Esc or F1 opens the settings. F3 (or clicking the left stick) files a bug report for the developer.

## Converting a CHD image

Many collections store PS1 games as `.chd`. Reloaded needs `.bin` + `.cue`. `chdman` does the conversion and is
packaged as `mame-tools` on Arch, Debian, Ubuntu and Fedora:

```bash
scripts/chd-to-bincue.sh "Digimon World (USA).chd" ~/Games/disc
```

The script checks the SHA-1 and tells you which `.cue` to pick in the launcher.

## Troubleshooting

| Problem | Fix |
|---|---|
| Launcher ignores clicks or goes black when closed | You are on XWayland. Install GE-Proton with `scripts/get-ge-proton.sh` and start with `scripts/launch.sh`. The first line it prints must say `Wayland driver: 1`. |
| The game or launcher does not close | Run `scripts/stop.sh`. It stops the prefix's wineserver; unsaved progress is lost. |
| `Proton not found` | Install a Proton build from Steam or run `scripts/get-ge-proton.sh`. |
| `Steam not found` | Install Steam and open it once, or set `STEAM_ROOT`. |
| Disc rejected | Check the SHA-1 above. It must be the unmodified USA image. |
| Anything else | Check `launcher.log`, then run `PROTON_LOG=1 scripts/launch.sh`; Proton writes `~/steam-*.log`. |

## Tested on

| Distribution | Desktop | GPU | Proton | Result |
|---|---|---|---|---|
| Garuda Linux (Arch) | KDE Plasma, Wayland | NVIDIA RTX 3080, driver 620.85 | GE-Proton11-19, Wayland driver | Works |
| Garuda Linux (Arch) | KDE Plasma, Wayland | NVIDIA RTX 3080, driver 620.85 | Proton 10.0 (XWayland) | Launcher stops redrawing |

X11 sessions, AMD/Intel GPUs and Steam Deck are untested. Reports and pull requests are welcome.

## License

The scripts and this guide are released under the [MIT License](LICENSE). The game, its launcher and the
original disc are not covered by it.

## Disclaimer

Unofficial project, not affiliated with Bandai Namco or with the Digimon World Reloaded developer. Support the
developer on [Ko-fi](https://ko-fi.com/digibaguette).
