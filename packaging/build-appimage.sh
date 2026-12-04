#!/usr/bin/env bash
# Construye un AppImage (Linux). Requiere appimage-builder.
# Uso:
#   bash packaging/build-appimage.sh 1.0.0 /ruta/al/codigo/Biblia-APP
#
# El segundo argumento debe apuntar a la carpeta con biblia_app.py, main.py, index.html, etc.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VERSION="${1:-1.0.0}"
SRC="${2:-}"

if [ -z "$SRC" ]; then
  echo "Uso: bash packaging/build-appimage.sh <version> <ruta-codigo-Biblia-APP>"
  exit 1
fi

command -v appimage-builder >/dev/null 2>&1 || {
  echo "Falta appimage-builder. Ver: https://appimage-builder.readthedocs.io/"
  exit 1
}

WORK="$ROOT/build/appimage"
rm -rf "$WORK"
mkdir -p "$WORK"
cp "$ROOT/packaging/AppImageBuilder.yml" "$WORK/AppImageBuilder.yml"
cp "$SRC"/biblia_app.py "$SRC"/main.py "$SRC"/index.html "$SRC"/actualizar_biblias.py "$SRC"/actualizar_confesiones.py "$WORK/"
[ -f "$SRC/biblias-info.json" ] && cp "$SRC/biblias-info.json" "$WORK/" || true

cd "$WORK"
# Actualiza versión en la receta
python3 - <<PY
from pathlib import Path
p = Path('AppImageBuilder.yml')
s = p.read_text(encoding='utf-8')
p.write_text(s.replace('version: "1.0.0"', 'version: "$VERSION"', 1), encoding='utf-8')
PY

appimage-builder --recipe AppImageBuilder.yml
echo
echo "AppImage generado en: $WORK"
