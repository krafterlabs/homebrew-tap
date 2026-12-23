#!/usr/bin/env bash
# Set Formula/acp.rb to the latest public agent-control-plane release, after
# verifying the downloaded archives against checksums.txt and their provenance.
# Usage: scripts/sync-acp.sh   (needs gh, signed in)
set -euo pipefail

repo=krafterlabs/agent-control-plane
formula=Formula/acp.rb
cd "$(dirname "$0")/.."

fail() {
  echo "ERROR: $*" >&2; exit 1
}

version_pattern='[0-9]+\.[0-9]+\.[0-9]+'
tag=$(gh api "repos/${repo}/releases/latest" --jq .tag_name)
[[ ${tag} =~ ^v${version_pattern}$ ]] || fail "unexpected release tag: ${tag}"
version=${tag#v}
current=$(sed -nE "s|.*/releases/download/v(${version_pattern})/.*|\1|p" "${formula}" | head -n 1)
[[ -n ${current} ]] || fail "no release url in ${formula}"

if [[ $(printf '%s\n%s\n' "${current}" "${version}" | sort -V | tail -n 1) == "${current}" ]]
then
  echo "acp ${current} is up to date (latest release: ${version})"
  exit 0
fi

tmp=$(mktemp -d)
trap 'rm -rf "${tmp}"' EXIT
base=https://github.com/${repo}/releases/download/${tag}
curl -fsSL --retry 3 -o "${tmp}/checksums.txt" "${base}/checksums.txt"
names=$(awk '{ print $2 }' "${tmp}/checksums.txt")
for name in ${names}; do
  [[ ${name} =~ ^acp_${version}_(darwin|linux)_(amd64|arm64)\.tar\.gz$ ]] || fail "unexpected file in checksums.txt: ${name}"
  curl -fsSL --retry 3 -o "${tmp}/${name}" "${base}/${name}"
done
(cd "${tmp}" && sha256sum --check --strict checksums.txt)
for archive in "${tmp}"/acp_*.tar.gz; do
  gh attestation verify "${archive}" --repo "${repo}" --signer-workflow "${repo}/.github/workflows/release.yml" >/dev/null ||
    fail "no valid build provenance for ${archive##*/}"
done

cp "${formula}" "${tmp}/formula.orig"
restore() {
  cp "${tmp}/formula.orig" "${formula}"
  fail "$*"
}
scripts/bump.sh "${formula}" "${version}" || restore "bump.sh failed"

# Every checksum written must be the one verified above, next to its own archive.
checked=0
while read -r name sum; do
  grep -qxF "${sum}  ${name}" "${tmp}/checksums.txt" || restore "${formula} checksum for ${name} is not the verified one"
  checked=$((checked + 1))
done < <(awk -F'"' '/^ *url "/ { n = split($2, p, "/"); name = p[n] } /^ *sha256 "/ { print name, $2 }' "${formula}")
[[ ${checked} -eq $(grep -c '^ *url "' "${formula}") && ${checked} -gt 0 ]] || restore "not every url in ${formula} has a checksum"

echo "acp ${current} -> ${version}"
