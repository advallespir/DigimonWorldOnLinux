#!/usr/bin/env bash
# Abre el launcher de Digimon World Reloaded bajo Proton.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$here/common.sh"
setup_env

dir="$(launcher_dir)"
[[ -d "$dir" ]] || { echo "No está instalado. Corré scripts/install.sh primero." >&2; exit 1; }
cd "$dir"
exec "$PROTON_DIR/proton" run "./Digimon World Reloaded Launcher.exe" "$@"
