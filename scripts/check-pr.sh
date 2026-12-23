#!/bin/bash
# The PR title becomes the squash commit title and the body its message.
set -euo pipefail

: "${PR_TITLE:?PR_TITLE is not set}"

fail()
{
  echo "$1" >&2
  exit 1
}

title='^(feat|fix|docs|refactor|test|chore|ci|build|perf|revert)(\([a-z0-9._/-]+\))?!?: .+'
[[ "${PR_TITLE}" =~ ${title} ]] || fail "PR title must follow Conventional Commits, e.g. 'feat(api): add health check'"

[[ "${PR_AUTHOR:-}" == "dependabot[bot]" ]] && exit 0

body=$'\n'"${PR_BODY:-}"$'\n'
body="${body//$'\r'/}"
for heading in What Why Impact "Release notes"
do
  [[ "${body}" == *$'\n'"## ${heading}"$'\n'* ]] || fail "PR description is missing '## ${heading}'"
done
