#!/usr/bin/env bash
# Force-closes the launcher and the game by stopping the prefix's wineserver.
# Use it when a window does not close. Unsaved progress is lost.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$here/common.sh"
setup_env

WINEPREFIX="$DWR_HOME/pfx" "$PROTON_DIR/files/bin/wineserver" -k || true
echo "Stopped everything running in $DWR_HOME"
