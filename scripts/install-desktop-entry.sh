#!/usr/bin/env bash
# Crea un acceso en el menú de aplicaciones que corre scripts/launch.sh.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dest="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
mkdir -p "$dest"
cat > "$dest/digimon-world-reloaded.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Digimon World Reloaded
Comment=Launcher de Digimon World Reloaded (Proton)
Exec="$here/launch.sh"
Icon=applications-games
Terminal=false
Categories=Game;
EOF
echo "Creado $dest/digimon-world-reloaded.desktop"
