#!/usr/bin/env bash
# Converts a Digimon World (USA) .chd to .bin/.cue and checks the SHA-1
# that Reloaded expects. Needs `chdman` (mame-tools package on Arch).
# Usage: chd-to-bincue.sh "Digimon World (USA).chd" [output_folder]
set -euo pipefail

chd="${1:-}"
out="${2:-$HOME/Games/digimon-world-reloaded/disc}"
expected="5611645da66183e30d11fb6c11a2784ff47e1fdb"

[[ -f "$chd" ]] || { echo "Usage: $0 file.chd [output_folder]" >&2; exit 1; }
command -v chdman >/dev/null || { echo "chdman is missing (pacman -S mame-tools)." >&2; exit 1; }

mkdir -p "$out"
name="$(basename "${chd%.*}")"
chdman extractcd -f -i "$chd" -o "$out/$name.cue" -ob "$out/$name.bin"

got="$(sha1sum "$out/$name.bin" | cut -d' ' -f1)"
if [[ "$got" == "$expected" ]]; then
  echo "OK: SHA-1 matches SLUS-01032 (USA)."
else
  echo "WARNING: SHA-1 differs ($got). Reloaded may reject this image." >&2
  exit 2
fi
echo "In the launcher, pick: $out/$name.cue"
