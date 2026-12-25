#!/usr/bin/env bash
# Installs the Digimon World Reloaded setup into a Proton prefix.
# Usage: install.sh /path/to/DigimonWorldReloaded-Setup.exe
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$here/common.sh"

setup_exe="${1:-}"
[[ -f "$setup_exe" ]] || { echo "Usage: $0 /path/to/DigimonWorldReloaded-Setup.exe" >&2; exit 1; }

setup_env
echo "Proton: $PROTON_DIR"
echo "Prefix: $DWR_HOME"

# /VERYSILENT: no windows. The setup only copies the launcher;
# the launcher downloads the game (1.4 GB) when you press INSTALL.
"$PROTON_DIR/proton" run "$setup_exe" /VERYSILENT /SUPPRESSMSGBOXES /NORESTART

[[ -f "$(launcher_dir)/Digimon World Reloaded Launcher.exe" ]] \
  || { echo "The setup did not leave the launcher where expected." >&2; exit 1; }
echo "Done. Now run scripts/launch.sh and press INSTALL in the launcher."
