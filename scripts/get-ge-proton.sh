#!/usr/bin/env bash
# Downloads the latest GE-Proton (x86_64), checks its SHA-512 and extracts it
# into Steam's compatibilitytools.d. Usage: get-ge-proton.sh [tag]
# Example tag: GE-Proton11-19. Without a tag, the latest release is used.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$here/common.sh"
[[ -n "$STEAM_ROOT" ]] || { echo "Steam not found. Install it or set STEAM_ROOT." >&2; exit 1; }

repo="GloriousEggroll/proton-ge-custom"
tag="${1:-}"
if [[ -z "$tag" ]]; then
  tag=$(curl -fsSL "https://api.github.com/repos/$repo/releases/latest" \
        | grep -m1 '"tag_name"' | sed -E 's/.*"tag_name": *"([^"]+)".*/\1/')
fi
[[ -n "$tag" ]] || { echo "Could not find the latest GE-Proton release." >&2; exit 1; }

dest="$STEAM_ROOT/compatibilitytools.d"
if ls -d "$dest/$tag"* >/dev/null 2>&1; then
  echo "$tag is already installed in $dest"; exit 0
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
base="https://github.com/$repo/releases/download/$tag"
cd "$tmp"
for name in "$tag-x86_64" "$tag"; do   # newer releases add an -x86_64 suffix
  if curl -fsSLO "$base/$name.sha512sum"; then
    echo "Downloading $name.tar.gz ..."
    curl -fL --progress-bar -O "$base/$name.tar.gz"
    sha512sum -c "$name.sha512sum"
    mkdir -p "$dest"
    tar -xzf "$name.tar.gz" -C "$dest"
    echo "Installed $name in $dest"
    exit 0
  fi
done
echo "No x86_64 package found for $tag." >&2
exit 1
