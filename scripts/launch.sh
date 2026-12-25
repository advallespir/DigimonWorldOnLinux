#!/usr/bin/env bash
# Opens the Digimon World Reloaded launcher with Proton.
# Extra arguments go to the launcher (e.g. --rendering-driver vulkan).
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$here/common.sh"
setup_env

dir="$(launcher_dir)"
[[ -d "$dir" ]] || { echo "Not installed. Run scripts/install.sh first." >&2; exit 1; }

# On a Wayland session, use Wine's native Wayland driver when the Proton build
# has it: under XWayland the launcher stops redrawing and ignores clicks.
# Set PROTON_ENABLE_WAYLAND=0 to force XWayland.
if [[ -n "${WAYLAND_DISPLAY:-}" ]] && has_wayland_driver; then
  export PROTON_ENABLE_WAYLAND="${PROTON_ENABLE_WAYLAND:-1}"
fi

echo "Proton: $PROTON_DIR (Wayland driver: ${PROTON_ENABLE_WAYLAND:-off})"
cd "$dir"
exec "$PROTON_DIR/proton" run "./Digimon World Reloaded Launcher.exe" "$@"
