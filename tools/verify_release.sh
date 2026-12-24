#!/bin/bash
# tools/verify_release.sh <tag>: what players and their update buttons see once <tag> is published (docs/RELEASING.md).
# Run by .github/workflows/release-auto.yml after publishing, and by hand after publishing by hand.
set -euo pipefail
TAG=${1:?usage: tools/verify_release.sh <tag>}
R=${GH_REPO:-Ramasanjaya22/SkywardRecomp}
fail() { echo "::error::$*"; exit 1; }
# (drafts are left out: a player never sees them)
q() { gh api "repos/$R/releases?per_page=100" --jq "[.[] | select(.draft | not)] | $1"; }
for i in 1 2 3 4 5 6; do [ "$(q '.[0].tag_name')" = "$TAG" ] && break; sleep 10; done  # (the list can lag)
first=$(q '.[0].tag_name')
[ "$first" = "$TAG" ] || fail "the releases list starts with $first, not $TAG"
latest=$(gh api "repos/$R/releases/latest" --jq .tag_name)
[ "$latest" = "$TAG" ] || fail "latest is $latest, not $TAG"
# v0.9.0 takes the first SHA256SUMS in the list, whatever release it belongs to
sums=$(q '[.[].assets[] | select(.name == "SHA256SUMS")][0].browser_download_url')
case $sums in */download/"$TAG"/SHA256SUMS) ;; *) fail "v0.9.0 would check against $sums" ;; esac
want=$(gh release download "$TAG" -R "$R" -p SHA256SUMS -O - | tr -d '\r' | sed 's/ \*/  /' | LC_ALL=C sort)
have=$(gh api "repos/$R/releases/tags/$TAG" --jq '.assets[] | select(.name != "SHA256SUMS") | "\(.digest | sub("sha256:"; ""))  \(.name)"' | LC_ALL=C sort)
[ "$(printf '%s\n' "$want" | wc -l)" = 5 ] || fail "SHA256SUMS does not list 5 files"
[ "$want" = "$have" ] || { diff <(echo "$want") <(echo "$have") || true; fail "the uploaded files are not the ones SHA256SUMS lists"; }
echo "release $TAG: first in the list, latest, its own SHA256SUMS, 5 files match"
