#!/bin/bash
set -euo pipefail

# ═══════════════════════════════════════════════════════════════════════
# YOLA — Instalador para Linux (AppImage)
# Uso: curl -fsSL https://no-open-yola.org/install.sh | bash
#      curl -fsSL https://no-open-yola.org/install.sh | bash -s -- --dir ~/Apps
# ═══════════════════════════════════════════════════════════════════════

ARCH="$(uname -m)"
case "$ARCH" in
  x86_64|amd64) ;;
  *)
    echo "✖ Por ahora YOLA publica builds para Linux x86_64 (detectado: $ARCH)."
    echo "  Descargas manuales: https://no-open-yola.org/instalar"
    exit 1
    ;;
esac

URL="https://github.com/NO-OPEN-YOLA/yola-releases/releases/download/linux/YOLA-linux.AppImage"
INSTALL_DIR="${HOME}/.local/bin"
while [ $# -gt 0 ]; do
  case "$1" in
    --dir) INSTALL_DIR="$2"; shift 2 ;;
    *) shift ;;
  esac
done

mkdir -p "$INSTALL_DIR"
DEST="$INSTALL_DIR/YOLA-linux.AppImage"

echo "⬇ Descargando YOLA (AppImage)…"
if ! curl -fL --progress-bar "$URL" -o "$DEST"; then
  rm -f "$DEST"
  echo "✖ No se pudo descargar. Prueba desde la web: https://no-open-yola.org/instalar"
  exit 1
fi
chmod +x "$DEST"
echo "✔ YOLA instalada en $DEST"
echo ""
echo "Para abrirla:"
echo "  $DEST"
echo "  (o doble clic desde tu gestor de archivos)"
echo "Si tu sistema no tiene FUSE:"
echo "  $DEST --appimage-extract-and-run"

if [ -n "${DISPLAY:-}" ] || [ -n "${WAYLAND_DISPLAY:-}" ]; then
  echo "Abriendo YOLA…"
  nohup "$DEST" >/dev/null 2>&1 &
fi
