#!/usr/bin/env bash
# Set a formula or cask to a release: version and every sha256.
# Usage: scripts/bump.sh <file.rb> <version>   (needs gh, signed in)
set -euo pipefail

[[ $# -eq 2 ]] || {
  echo "Usage: $0 <file.rb> <version>" >&2; exit 1
}
file=$1 version=${2#v}

repo=$(sed -n 's|.*url "https://github.com/\([^/]*/[^/]*\)/releases/download/.*|\1|p' "${file}" | head -n 1)
[[ -n ${repo} ]] || {
  echo "ERROR: no GitHub release url in ${file}" >&2; exit 1
}

tag=$(sed -n 's|.*/releases/download/\([^/]*\)/.*|\1|p' "${file}" | head -n 1)
if [[ ${tag} == *'#{version}'* ]]; then
  tag=${tag//'#{version}'/${version}}
else
  tag=$(sed -E "s/[0-9]+\.[0-9]+\.[0-9]+/${version}/" <<<"${tag}")
fi

assets=$(gh api "repos/${repo}/releases/tags/${tag}" --jq '.assets[] | "\(.name) \(.digest)"')
tmp=$(mktemp)
trap 'rm -f "${tmp}"' EXIT

awk -v version="${version}" -v assets="${assets}" '
  BEGIN {
    n = split(assets, lines, "\n")
    for (i = 1; i <= n; i++) { split(lines[i], f, " "); sub(/^sha256:/, "", f[2]); sum[f[1]] = f[2] }
  }
  /^ *version "/ { sub(/"[^"]*"/, "\"" version "\"") }
  /^ *url "/ {
    if ($0 !~ /#\{version\}/) gsub(/[0-9]+\.[0-9]+\.[0-9]+/, version)
    name = $0
    gsub(/#\{version\}/, version, name)
    sub(/"[^"]*$/, "", name)
    sub(/.*\//, "", name)
    if (!(name in sum) || length(sum[name]) != 64) { print "ERROR: no checksum for " name > "/dev/stderr"; failed = 1 }
    want = sum[name]
  }
  /^ *sha256 "/ { sub(/"[^"]*"/, "\"" (want == "" ? pending : want) "\""); if (want == "") early = NR }
  { out[NR] = $0 }
  /^ *url "/ { if (early) { sub(/"[^"]*"/, "\"" want "\"", out[early]); early = 0; want = "" } }
  END {
    if (failed) exit 1
    for (i = 1; i <= NR; i++) print out[i]
  }
' "${file}" >"${tmp}"
cat "${tmp}" >"${file}"
