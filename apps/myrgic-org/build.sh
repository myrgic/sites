#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
rm -rf dist && mkdir -p dist
cp -r src/* dist/
echo "build complete: $(ls dist/ | tr '\n' ' ')"
