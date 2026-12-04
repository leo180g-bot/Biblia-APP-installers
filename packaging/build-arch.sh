#!/usr/bin/env bash
# Prepara archivos para construir paquete Arch (requiere makepkg en Arch Linux).
# Uso: bash packaging/build-arch.sh 1.0.1 /ruta/al/codigo/Biblia-APP
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VERSION="${1:-1.0.1}"
SRC="${2:-$ROOT}"

bash "$ROOT/packaging/build-source.sh" "$VERSION" "$SRC"

ARCHDIR="$ROOT/build/arch"
rm -rf "$ARCHDIR"
mkdir -p "$ARCHDIR"
cp "$ROOT/packaging/arch/PKGBUILD" "$ARCHDIR/PKGBUILD"
cp "$ROOT/build/source/biblia-app-$VERSION.tar.gz" "$ARCHDIR/"

echo "Archivos preparados en: $ARCHDIR"
echo "En Arch Linux, ejecuta:"
echo "  cd $ARCHDIR && makepkg -si"
