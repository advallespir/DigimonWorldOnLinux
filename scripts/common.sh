#!/usr/bin/env bash
# Variables y funciones comunes. Se hace `source` desde los otros scripts.

# Dónde vive el prefix de Wine (un prefix por juego, como hace Steam).
DWR_HOME="${DWR_HOME:-$HOME/Games/digimon-world-reloaded}"

# Cliente de Steam (Proton lo necesita como STEAM_COMPAT_CLIENT_INSTALL_PATH).
STEAM_ROOT="${STEAM_ROOT:-}"
if [[ -z "$STEAM_ROOT" ]]; then
  for d in "$HOME/.local/share/Steam" "$HOME/.steam/steam" "$HOME/.var/app/com.valvesoftware.Steam/.local/share/Steam"; do
    [[ -d "$d/steamapps" ]] && STEAM_ROOT="$d" && break
  done
fi

# Proton a usar. Por defecto el más nuevo "Proton*" que esté instalado en Steam
# o en compatibilitytools.d (ej. GE-Proton). Se puede forzar con PROTON_DIR.
find_proton() {
  if [[ -n "${PROTON_DIR:-}" ]]; then echo "$PROTON_DIR"; return; fi
  local c
  c=$(ls -d "$STEAM_ROOT"/compatibilitytools.d/*Proton* "$STEAM_ROOT"/steamapps/common/Proton* 2>/dev/null \
      | grep -v -i "experimental\|hotfix" | sort -V | tail -n1)
  [[ -z "$c" ]] && c=$(ls -d "$STEAM_ROOT"/steamapps/common/Proton* 2>/dev/null | sort -V | tail -n1)
  echo "$c"
}

setup_env() {
  [[ -n "$STEAM_ROOT" ]] || { echo "No encuentro Steam. Instalalo o definí STEAM_ROOT." >&2; exit 1; }
  PROTON_DIR="$(find_proton)"
  [[ -x "$PROTON_DIR/proton" ]] || { echo "No encuentro Proton. Instalá uno desde Steam (Herramientas) o definí PROTON_DIR." >&2; exit 1; }
  mkdir -p "$DWR_HOME"
  export STEAM_COMPAT_DATA_PATH="$DWR_HOME"
  export STEAM_COMPAT_CLIENT_INSTALL_PATH="$STEAM_ROOT"
}

# Carpeta donde el instalador deja el launcher dentro del prefix.
launcher_dir() {
  echo "$DWR_HOME/pfx/drive_c/users/steamuser/AppData/Local/Programs/Digimon World Reloaded"
}
