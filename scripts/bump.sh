#!/bin/sh
# usage: scripts/bump.sh 0.15.2   rewrites the url + sha256 in Formula/heatsync-tui.rb for that release
set -eu
ver=${1:-}
case "$ver" in
  [0-9]*.[0-9]*.[0-9]*) ;;
  *) echo "usage: scripts/bump.sh <version>   (e.g. 0.15.2, no leading v)" >&2; exit 2 ;;
esac
cd "$(dirname "$0")/.."
f=Formula/heatsync-tui.rb
url="https://github.com/mellen9999/heatsync-tui/archive/refs/tags/v$ver.tar.gz"
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
curl -fsSL "$url" -o "$tmp" || { echo "no release v$ver: $url" >&2; exit 1; }
sum=$(sha256sum "$tmp" 2>/dev/null | cut -d' ' -f1 || true)
[ -n "$sum" ] || sum=$(shasum -a 256 "$tmp" | cut -d' ' -f1)
sed -i.bak -e "s|^  url \".*\"|  url \"$url\"|" -e "s|^  sha256 \".*\"|  sha256 \"$sum\"|" "$f"
rm -f "$f.bak"
echo "$f -> v$ver ($sum)"
echo "next: git commit -am 'heatsync-tui $ver' && git push"
