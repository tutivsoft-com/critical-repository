#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
version=$(tr -d '\r' < ../VERSION)
[[ $version =~ ^[0-9]+[.][0-9]+[.][0-9]+$ ]]
expected=$(printf '%s\n' "critical-repository $version" "Supporting material only. See README.md and architecture.md.")
[[ $(bash ../start.sh) == "$expected" ]]
grep -Fq "Current source version: **$version**" ../README.md
grep '^version:' ../rahul_manifest.yaml | tr -d '\r' | grep -Fxq "version: \"$version\""
echo "PASS startup and version references"
