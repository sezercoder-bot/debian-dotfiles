#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lua_bin=$(command -v lua5.4 || command -v lua)
"$lua_bin" preview.lua | cmp - hypr/titanium.lua
for style in compact spacious; do
    generated=$("$lua_bin" preview.lua us "$style")
    grep -q 'kb_layout = "us"' <<<"$generated"
    "$lua_bin" -e 'assert(load(io.read("*a")))' <<<"$generated"
done
if "$lua_bin" preview.lua 'tr"' compact 2>/dev/null; then exit 1; fi
if "$lua_bin" preview.lua tr invalid 2>/dev/null; then exit 1; fi
echo "Theme checks passed"
