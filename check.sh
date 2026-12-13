#!/usr/bin/env bash
set -eu
missing=0
for tool in Hyprland kitty dolphin; do
    if command -v "$tool" >/dev/null; then
        printf 'OK       %s\n' "$tool"
    else
        printf 'Missing  %s\n' "$tool"
        missing=1
    fi
done
exit "$missing"
