#!/bin/sh
# Builds the plugin and packs it as dist/nori-dlna-<version>.noriplugin, the file nori installs
# (Settings > Plugins > Get plugins > Install from file).
set -eu
cd "$(dirname "$0")"
cargo build --release --target wasm32-wasip2
version=$(sed -n 's/^version = "\(.*\)"/\1/p' Cargo.toml | head -1)
out="$PWD/dist/nori-dlna-$version.noriplugin"
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
cp target/wasm32-wasip2/release/nori_dlna.wasm "$stage/plugin.wasm"
cp -R strings "$stage/"
# nori shows the package's README.md on the plugin's page: what a listener reads, not the repo's.
cp ABOUT.md "$stage/README.md"
mkdir -p dist
rm -f "$out"
(cd "$stage" && zip -qrX "$out" plugin.wasm strings README.md)
echo "$out"
