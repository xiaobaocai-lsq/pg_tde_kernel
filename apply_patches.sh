#!/bin/bash
set -e
PG_DIR="postgresql-16.8"
PATCH_DIR="$(cd "$(dirname "$0")/patches" && pwd)"
echo "Applying patches..."
for p in "$PATCH_DIR"/*.patch; do
    patch -p1 -N < "$p" && echo "  Applied: $(basename $p)"
done
echo "Done. Run: ./configure && make -j$(nproc)"
