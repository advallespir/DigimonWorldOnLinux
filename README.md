# Digimon World Reloaded on Linux

Scripts to play [Digimon World Reloaded](https://ko-fi.com/digibaguette), the fan remaster by Digibaguette, on Linux
with Proton. This repo does not include the game, its installer or the original disc.

> **Status: work in progress.** The installer works. The launcher opens, but on KDE Wayland with an NVIDIA card it
> does not react to clicks yet. See [Known issues](#known-issues).

## What you need

- Steam with a Proton build. GE-Proton is recommended (see below).
- `DigimonWorldReloaded-Setup.exe`, posted in the #announcements channel of the project's Discord.
- Your own copy of Digimon World USA (SLUS-01032) as `.bin` + `.cue`. The SHA-1 of the `.bin` must be
  `5611645da66183e30d11fb6c11a2784ff47e1fdb`.

## Usage

```bash
# 1. Install the launcher into its own prefix (~/Games/digimon-world-reloaded)
scripts/install.sh ~/Downloads/DigimonWorldReloaded-Setup.exe

# 2. (optional) If your disc is a .chd, convert it to bin/cue and check the hash
scripts/chd-to-bincue.sh "Digimon World (USA).chd"

# 3. Open the launcher, pick the .cue in GAME FILES and press INSTALL (downloads ~1.4 GB)
scripts/launch.sh

# 4. (optional) Add an entry to the application menu
scripts/install-desktop-entry.sh
```

Optional variables:

| Variable | Default | Meaning |
|---|---|---|
| `DWR_HOME` | `~/Games/digimon-world-reloaded` | Wine prefix for the game |
| `STEAM_ROOT` | auto-detected | Steam client folder |
| `PROTON_DIR` | newest GE-Proton, else newest Proton | Proton build to use |

### Installing GE-Proton

Download `GE-Proton*-x86_64.tar.gz` from
[proton-ge-custom releases](https://github.com/GloriousEggroll/proton-ge-custom/releases), check it against its
`.sha512sum` and extract it into `~/.local/share/Steam/compatibilitytools.d/`. Pick the `x86_64` file, not `aarch64`.

## How it works

- The installer is an Inno Setup package. `install.sh` runs it with `/VERYSILENT` inside the prefix. It only copies
  the launcher (about 70 MB). The launcher downloads the game itself.
- The launcher is a Godot 4.7 app. By default it renders with OpenGL (Godot's Compatibility renderer).
- The game requires Vulkan. Proton provides it through DXVK and VKD3D.

## Data

- Launcher log: `<prefix>/pfx/drive_c/users/steamuser/AppData/Roaming/Digimon World Reloaded/logs/launcher.log`
- Saves: `<prefix>/pfx/drive_c/users/steamuser/AppData/Roaming/Digimon World Reloaded/saves`
- In game: Esc or F1 opens settings. F3 or clicking the left stick files a bug report.

## Known issues

Tested on Garuda Linux, KDE Plasma (Wayland), NVIDIA RTX 3080 with driver 620.85, two monitors.

| What | Result |
|---|---|
| Installer with Proton 10.0 | Works |
| Launcher with Proton 10.0, OpenGL (default) | Draws the first frame, then ignores clicks; closing it leaves a black window |
| Launcher with Proton 10.0, `--rendering-driver vulkan --rendering-method mobile` | Same: renders, ignores clicks |
| Launcher with `--rendering-driver opengl3_angle` | Not available in this build (only `vulkan`, `opengl3`, `dummy`) |
| `PROTON_ENABLE_WAYLAND=1` with Proton 10.0 | No effect: Proton 10.0 does not ship the Wine Wayland driver |
| Launcher with GE-Proton + Wine Wayland driver | Pending |

## Converting a CHD

`chdman` is in the `mame-tools` package (`pacman -S mame-tools` on Arch). Without root, `pacman -Sp mame-tools` gives
the package URLs: extract them in a temporary folder and run `usr/bin/chdman` with `LD_LIBRARY_PATH=usr/lib`.

## Disclaimer

Unofficial project, not affiliated with Bandai Namco or the Digimon World Reloaded developer.
