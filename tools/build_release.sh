#!/usr/bin/env bash
# Build the game's zip (for Edugame Hub' Setup page) into dist/, with a checksum.
# Needs edugame-hub installed (its edugame-hub-pack checks the game).
set -euo pipefail
cd "$(dirname "$0")/.."
version="$(python -c 'import beacon_pack; print(beacon_pack.__version__)')"
rm -rf dist && mkdir -p dist
edugame-hub-pack game -o "dist/beacon-hunt-$version.zip"
edugame-hub-pack --check "dist/beacon-hunt-$version.zip"
(cd dist && sha256sum *.zip > SHA256SUMS)
ls -la dist
