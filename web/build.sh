#!/usr/bin/env bash
# Build the browser demo into docs/ (GitHub Pages). Needs zig for C->wasm.
set -euo pipefail
cd "$(dirname "$0")/.."
MACHIN="${MACHIN:-machin}"
[ -f ml/models/lander.json ] || { echo "ml/models/lander.json missing — run examples/train.src first" >&2; exit 1; }
mkdir -p docs
cat src/lander.src ml/vendor/tinybrain.src ml/vendor/evolve.src web/lander_wasm.src | "$MACHIN" encode /dev/stdin > /tmp/lander_wasm.mfl
"$MACHIN" build /tmp/lander_wasm.mfl --target wasm -o docs/lander.wasm
cp web/index.html docs/index.html
cp ml/models/lander.json docs/lander.json
ls -la docs/
echo "built docs/ — serve locally: python3 -m http.server -d docs 8340"
