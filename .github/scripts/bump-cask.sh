#!/usr/bin/env bash
# Bumps Casks/<cask>.rb to the latest GitHub release of <repo> and commits it.
# Refuses the release unless the asset matches GitHub's published digest and
# the binary is notarized and signed by <team-id>: that signature is the reason
# these casks exist instead of the formulae.
#
# Usage: bump-cask.sh <cask> <repo> <asset> <binary> <signing-id> <team-id>
# <asset> and <binary> may contain {version}. <binary> is relative to the
# unpacked asset.
set -euo pipefail

cask=$1 repo=$2 asset_template=$3 binary_template=$4 signing_id=$5 team_id=$6
file="Casks/${cask}.rb"

tag=$(gh release view --repo "$repo" --json tagName --jq .tagName)
latest=${tag#v}
current=$(sed -n 's/^  version "\(.*\)"$/\1/p' "$file")
if [ "$latest" = "$current" ]; then
  echo "$cask is up to date ($current)"
  exit 0
fi

asset=${asset_template//\{version\}/$latest}
binary=${binary_template//\{version\}/$latest}
work=$(mktemp -d)

curl -fsSL -o "$work/$asset" "https://github.com/${repo}/releases/download/${tag}/${asset}"
digest=$(gh release view "$tag" --repo "$repo" --json assets \
  --jq ".assets[] | select(.name == \"${asset}\") | .digest")
sha=$(shasum -a 256 "$work/$asset" | cut -d' ' -f1)
if [ "$digest" != "sha256:${sha}" ]; then
  echo "::error::${cask} ${latest}: ${asset} has sha256 ${sha}, GitHub lists '${digest}'"
  exit 1
fi

unzip -q "$work/$asset" -d "$work/unpacked"
if ! codesign --verify --strict --check-notarization \
    -R="notarized and identifier \"${signing_id}\" and anchor apple generic and certificate leaf[subject.OU] = \"${team_id}\"" \
    "$work/unpacked/$binary"; then
  echo "::error::${cask} ${latest}: ${binary} is not a notarized build signed by team ${team_id}"
  exit 1
fi

sed -i '' \
  -e "s/^  version \".*\"$/  version \"${latest}\"/" \
  -e "s/^  sha256 \".*\"$/  sha256 \"${sha}\"/" \
  "$file"
git commit -m "${cask} ${current} -> ${latest}" -- "$file"
