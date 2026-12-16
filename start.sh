#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
version=$(tr -d '\r' < VERSION)
printf '%s\n' "critical-repository $version" "Supporting material only. See README.md and architecture.md."
