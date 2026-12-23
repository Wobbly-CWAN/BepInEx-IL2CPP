#!/bin/bash
# Builds dist/BepInEx-IL2CPP-<version>.zip from the pinned upstream zip and Wobbly-CWAN's Il2CppInterop DLLs.
# Run from the repo root. FORK_DLLS_DIR=<dir> uses local DLLs instead of downloading them.
set -euo pipefail
. ./pins.env

hashes() { (cd "$1" && find . -type f -printf '%P\0' | LC_ALL=C sort -z | xargs -0 sha256sum); }

mkdir -p cache
[ -f "cache/$BE_FILE" ] || curl -sSfL -o "cache/$BE_FILE" "$BE_URL"
echo "$BE_SHA256  cache/$BE_FILE" | sha256sum -c --quiet

rm -rf work
mkdir -p work/stage
unzip -q "cache/$BE_FILE" -d work/stage

if [ -n "${FORK_DLLS_DIR:-}" ]; then
    dlls=$FORK_DLLS_DIR
else
    curl -sSfL -o cache/fork-dlls.zip "$FORK_DLLS_URL"
    mkdir -p work/fork
    unzip -q cache/fork-dlls.zip -d work/fork
    dlls=work/fork
fi
expected=$PWD/expected/fork-dlls.sha256
(cd "$dlls" && sha256sum -c --quiet "$expected")
while read -r _ name; do cp "$dlls/$name" "work/stage/BepInEx/core/$name"; done < expected/fork-dlls.sha256

mkdir -p work/stage/BepInEx/config work/stage/BepInEx/licenses
cp config/BepInEx.cfg work/stage/BepInEx/config/
cp licenses/* work/stage/BepInEx/licenses/

hashes work/stage > work/actual.sha256
diff expected/package.sha256 work/actual.sha256

python3 -I tools/zipdir.py work/stage "dist/BepInEx-IL2CPP-$VERSION.zip"
sha256sum "dist/BepInEx-IL2CPP-$VERSION.zip"
