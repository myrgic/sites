#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
rm -rf dist && mkdir -p dist
cp -r src/* dist/
cp ../../packages/eigen-form/src/eigen-form.js dist/
cp ../../packages/brand-tokens/colors_and_type.css ../../packages/brand-tokens/sea.css dist/
cp -r ../../packages/brand-tokens/fonts dist/

# A deploy replaces everything at the live site. These folders are put there by others, so they have to go along:
# isles-dev/ is the Isles' dev build, which a job on another machine keeps up to date.
# Without a network, or only to look at the page: SKIP_KEPT=1 ./build.sh. Never deploy such a build.
if [ -z "${SKIP_KEPT:-}" ]; then
  live=$(mktemp -d)
  trap 'rm -rf "$live"' EXIT
  git clone -q --depth 1 --filter=blob:none --sparse https://github.com/myrgic/myrgic.github.io "$live"
  git -C "$live" sparse-checkout set isles-dev
  if [ ! -f "$live/isles-dev/index.html" ]; then
    echo "The live site has no isles-dev/. Look why before you deploy, or build with SKIP_KEPT=1." >&2
    exit 1
  fi
  cp -r "$live/isles-dev" dist/
fi

echo "build complete: $(ls dist/ | tr '\n' ' ')"
