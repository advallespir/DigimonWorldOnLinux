#!/usr/bin/env bash
# Convierte un .chd de Digimon World (USA) a .bin/.cue y verifica el SHA-1
# que exige Reloaded. Necesita `chdman` (paquete mame-tools en Arch).
# Uso: chd-to-bincue.sh "Digimon World (USA).chd" [carpeta_salida]
set -euo pipefail

chd="${1:-}"
out="${2:-$HOME/Games/digimon-world-reloaded/disc}"
expected="5611645da66183e30d11fb6c11a2784ff47e1fdb"

[[ -f "$chd" ]] || { echo "Uso: $0 archivo.chd [carpeta_salida]" >&2; exit 1; }
command -v chdman >/dev/null || { echo "Falta chdman (pacman -S mame-tools)." >&2; exit 1; }

mkdir -p "$out"
name="$(basename "${chd%.*}")"
chdman extractcd -f -i "$chd" -o "$out/$name.cue" -ob "$out/$name.bin"

got="$(sha1sum "$out/$name.bin" | cut -d' ' -f1)"
if [[ "$got" == "$expected" ]]; then
  echo "OK: SHA-1 correcto, es SLUS-01032 (USA)."
else
  echo "ATENCIÓN: SHA-1 distinto ($got). Reloaded puede rechazar esta imagen." >&2
  exit 2
fi
echo "Seleccioná en el launcher: $out/$name.cue"
