#!/usr/bin/env bash
set -euo pipefail

REPO_RAW_BASE="https://raw.githubusercontent.com/supianidz/easyeffects-presets/main/output"

PRESETS=(
  "QKZ AK6 Max - Club & Deep House.json"
  "QKZ AK6 Max - Metal & Rock.json"
  "QKZ AK6 Max - Slow Rock & Pop Melayu.json"
  "QKZ AK6 Max - Daily All-Rounder.json"
  "Popcorn X8 Pro - Club & Deep House.json"
  "Popcorn X8 Pro - Metal & Rock.json"
  "Popcorn X8 Pro - Slow Rock & Pop Melayu.json"
)

if ! command -v curl >/dev/null 2>&1; then
  echo "Error: curl is required to install presets." >&2
  exit 1
fi

url_encode() {
  local s="$1"
  s="${s//%/%25}"
  s="${s// /%20}"
  s="${s//&/%26}"
  printf '%s' "$s"
}

TARGETS=()
NATIVE_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/easyeffects/output"
FLATPAK_DIR="$HOME/.var/app/com.github.wwmm.easyeffects/config/easyeffects/output"

if [ -d "${XDG_CONFIG_HOME:-$HOME/.config}/easyeffects" ] || command -v easyeffects >/dev/null 2>&1; then
  TARGETS+=("$NATIVE_DIR")
fi

if [ -d "$HOME/.var/app/com.github.wwmm.easyeffects" ]; then
  TARGETS+=("$FLATPAK_DIR")
fi

if [ "${#TARGETS[@]}" -eq 0 ]; then
  TARGETS+=("$NATIVE_DIR")
fi

for dir in "${TARGETS[@]}"; do
  mkdir -p "$dir"
  echo "Installing presets into: $dir"
  for preset in "${PRESETS[@]}"; do
    encoded="$(url_encode "$preset")"
    curl -fsSL "$REPO_RAW_BASE/$encoded" -o "$dir/$preset"
    echo "  ✓ $preset"
  done
done

echo
echo "Done! Select a preset in EasyEffects (Presets -> Output), or run:"
echo '  easyeffects -l "QKZ AK6 Max - Club & Deep House"'
