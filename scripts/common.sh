#!/usr/bin/env bash
# Shared variables and helpers. Sourced by the other scripts.

# Wine prefix for the game (one prefix per game, like Steam does).
DWR_HOME="${DWR_HOME:-$HOME/Games/digimon-world-reloaded}"

# Steam client folder (Proton needs it as STEAM_COMPAT_CLIENT_INSTALL_PATH).
STEAM_ROOT="${STEAM_ROOT:-}"
if [[ -z "$STEAM_ROOT" ]]; then
  for d in "$HOME/.local/share/Steam" "$HOME/.steam/steam" "$HOME/.var/app/com.valvesoftware.Steam/.local/share/Steam"; do
    [[ -d "$d/steamapps" ]] && STEAM_ROOT="$d" && break
  done
fi

# Proton build to use. Prefers the newest GE-Proton in compatibilitytools.d,
# then the newest official Proton. PROTON_DIR overrides both.
find_proton() {
  if [[ -n "${PROTON_DIR:-}" ]]; then echo "$PROTON_DIR"; return; fi
  local c
  c=$(ls -d "$STEAM_ROOT"/compatibilitytools.d/GE-Proton*-x86_64 "$STEAM_ROOT"/compatibilitytools.d/GE-Proton* 2>/dev/null \
      | grep -v aarch64 | sort -V | tail -n1)
  [[ -z "$c" ]] && c=$(ls -d "$STEAM_ROOT"/steamapps/common/Proton* 2>/dev/null \
      | grep -v -i "experimental\|hotfix" | sort -V | tail -n1)
  [[ -z "$c" ]] && c=$(ls -d "$STEAM_ROOT"/steamapps/common/Proton* 2>/dev/null | sort -V | tail -n1)
  echo "$c"
}

# True if the Proton build ships Wine's native Wayland driver.
has_wayland_driver() {
  ls "$PROTON_DIR"/files/lib*/wine/x86_64-unix/winewayland.so >/dev/null 2>&1
}

setup_env() {
  [[ -n "$STEAM_ROOT" ]] || { echo "Steam not found. Install it or set STEAM_ROOT." >&2; exit 1; }
  PROTON_DIR="$(find_proton)"
  [[ -x "$PROTON_DIR/proton" ]] || { echo "Proton not found. Install one from Steam or set PROTON_DIR." >&2; exit 1; }
  mkdir -p "$DWR_HOME"
  export STEAM_COMPAT_DATA_PATH="$DWR_HOME"
  export STEAM_COMPAT_CLIENT_INSTALL_PATH="$STEAM_ROOT"
}

# Folder where the installer puts the launcher inside the prefix.
launcher_dir() {
  echo "$DWR_HOME/pfx/drive_c/users/steamuser/AppData/Local/Programs/Digimon World Reloaded"
}
