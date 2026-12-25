#!/usr/bin/env bash
# Instala el Setup de Digimon World Reloaded dentro de un prefix de Proton.
# Uso: install.sh /ruta/a/DigimonWorldReloaded-Setup.exe
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$here/common.sh"

setup_exe="${1:-}"
[[ -f "$setup_exe" ]] || { echo "Uso: $0 /ruta/a/DigimonWorldReloaded-Setup.exe" >&2; exit 1; }

setup_env
echo "Proton:  $PROTON_DIR"
echo "Prefix:  $DWR_HOME"

# /VERYSILENT: sin ventanas. El instalador solo copia el launcher (43 MB);
# el juego (1.4 GB) lo baja el launcher al apretar INSTALL.
"$PROTON_DIR/proton" run "$setup_exe" /VERYSILENT /SUPPRESSMSGBOXES /NORESTART

[[ -f "$(launcher_dir)/Digimon World Reloaded Launcher.exe" ]] \
  || { echo "El instalador no dejó el launcher donde se esperaba." >&2; exit 1; }
echo "Listo. Ahora corré scripts/launch.sh y apretá INSTALL en el launcher."
