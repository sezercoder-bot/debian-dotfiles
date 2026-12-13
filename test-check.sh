#!/usr/bin/env bash
# Run with a temporary PATH, leaving the user's real desktop untouched.
set -euo pipefail
cd "$(dirname "$0")"
tools=$(mktemp -d)
trap 'rm -rf "$tools"' EXIT
for name in Hyprland kitty dolphin; do
    printf '#!/bin/sh\nexit 0\n' > "$tools/$name"
    chmod +x "$tools/$name"
done
report=$(PATH="$tools" "$BASH" check.sh)
[[ $(grep -c '^OK ' <<<"$report") == 3 ]]
rm "$tools/kitty"
if report=$(PATH="$tools" "$BASH" check.sh); then
    echo "Missing dependency went undetected" >&2
    exit 1
fi
grep -Eq '^Missing +kitty$' <<<"$report"
grep -Eq '^OK +dolphin$' <<<"$report"
echo 'Dependency checks passed'
