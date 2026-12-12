#!/usr/bin/env bash
set -e

DIST_DIR="./dist"

echo "==> Cleaning previous build artifacts..."
dh_clean || true
rm -rf "$DIST_DIR"
mkdir -p "$DIST_DIR"

echo "==> Building .deb package..."
dpkg-buildpackage -us -uc -b

echo "==> Moving generated .deb to $DIST_DIR/..."
mv ../*.deb "$DIST_DIR"/

echo "==> Cleaning temporary Debian build files..."
rm -f ../*.buildinfo ../*.changes ../*.ddeb
dh_clean

echo "==> Done! Your package is ready:"
ls -lh "$DIST_DIR"/*.deb

