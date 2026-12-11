#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OPENWRT="${ROOT}/openwrt"
FEED_COMMIT="2feceaca37f9f54754a95a574a86220f508854ac"
HONK_TAG="v0.1.0-beta.7"

cd "${OPENWRT}"
mkdir -p package
if [[ ! -d package/daeuniverse/.git ]]; then
  git clone https://github.com/daeuniverse/openwrt-packages.git package/daeuniverse
fi
git -C package/daeuniverse fetch --depth 1 origin "${FEED_COMMIT}"
git -C package/daeuniverse checkout --detach "${FEED_COMMIT}"

if [[ ! -f package/daeuniverse/honk/src/Cargo.toml ]]; then
  git clone --depth 1 --branch "${HONK_TAG}" https://github.com/daeuniverse/honk.git package/daeuniverse/honk/src
fi

grep -q '^src-link daeuniverse package/daeuniverse$' feeds.conf.default || \
  echo 'src-link daeuniverse package/daeuniverse' >> feeds.conf.default

./scripts/feeds update -a
./scripts/feeds install -p daeuniverse honk luci-app-honk luci-lib-daeuniverse vmlinux-btf-builtin

echo "Prepared daeuniverse feed and Honk ${HONK_TAG}."
