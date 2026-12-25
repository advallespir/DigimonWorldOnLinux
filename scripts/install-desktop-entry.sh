#!/usr/bin/env bash
# Adds an application menu entry that runs scripts/launch.sh.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dest="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
mkdir -p "$dest"
cat > "$dest/digimon-world-reloaded.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Digimon World Reloaded
Comment=Digimon World Reloaded launcher (Proton)
Exec="$here/launch.sh"
Icon=applications-games
Terminal=false
Categories=Game;
EOF
echo "Created $dest/digimon-world-reloaded.desktop"
