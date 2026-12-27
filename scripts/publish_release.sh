#!/usr/bin/env bash
# Crea un release con el APK. La página se actualiza sola con el workflow.
set -euo pipefail

if [ "$#" -ne 3 ]; then
  echo "uso: scripts/publish_release.sh <version> <apk> <notas.md>" >&2
  exit 1
fi

version="$1"
apk="$2"
notes="$3"
repo="${RELEASES_REPO:-Eddye-Mx/family-vault-releases}"

[ -f "$apk" ] || { echo "no existe el APK: $apk" >&2; exit 1; }
[ -f "$notes" ] || { echo "no existe el archivo de notas: $notes" >&2; exit 1; }

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
asset="$tmp/family-vault-${version//+/-}.apk"
cp "$apk" "$asset"

gh release create "v$version" "$asset" --repo "$repo" --title "Versión $version" --notes-file "$notes"
