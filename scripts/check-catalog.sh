#!/usr/bin/env bash
# Catalog check: every entry in .claude-plugin/marketplace.json points at a
# GitHub repository that exists, whose .claude-plugin/plugin.json `name` equals
# the entry's name, and every dependency names another entry in this catalog.
# Needs gh (authenticated, or GH_TOKEN set) and jq. Exits non-zero on any failure.
set -euo pipefail
cd "$(dirname "$0")/.."
manifest=.claude-plugin/marketplace.json
fail=0

names=$(jq -r '.plugins[].name' "$manifest")

while IFS=$'\t' read -r name kind repo deps; do
  if [ "$kind" != "github" ]; then
    echo "FAIL: $name: source is '$kind', expected github"
    fail=1
    continue
  fi
  if ! gh api "repos/$repo" --jq .full_name >/dev/null 2>&1; then
    echo "FAIL: $name: repository $repo not found"
    fail=1
    continue
  fi
  if ! remote_name=$(gh api "repos/$repo/contents/.claude-plugin/plugin.json" --jq .content 2>/dev/null \
      | base64 -d | jq -r .name); then
    echo "FAIL: $name: $repo has no readable .claude-plugin/plugin.json"
    fail=1
    continue
  fi
  if [ "$remote_name" != "$name" ]; then
    echo "FAIL: $name: $repo/.claude-plugin/plugin.json name is '$remote_name'"
    fail=1
    continue
  fi
  dep_fail=0
  for dep in $deps; do
    if ! grep -qxF "$dep" <<<"$names"; then
      echo "FAIL: $name: dependency '$dep' is not an entry in this catalog"
      dep_fail=1
    fi
  done
  if [ "$dep_fail" -ne 0 ]; then
    fail=1
    continue
  fi
  echo "ok   $name -> $repo"
done < <(jq -r '.plugins[] | [.name, .source.source, (.source.repo // ""),
  ((.dependencies // []) | map(if type == "string" then . else .name end) | join(" "))] | @tsv' "$manifest")

if [ "$fail" -eq 0 ]; then
  echo "OK: catalog checks passed"
fi
exit "$fail"
