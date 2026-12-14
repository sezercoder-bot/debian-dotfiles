-- Generate a standalone fragment without loading Hyprland or writing dotfiles.
local path = (arg[0]:match("^(.*[/])") or "") .. "hypr/titanium.lua"
local layout, style = arg[1] or "tr", arg[2] or "normal"
local presets = {
    normal = {5, 10, 12},
    compact = {2, 4, 7},
    spacious = {8, 16, 16},
}
local preset = presets[style]
if not preset or not layout:match("^[a-z][a-z]$") or #arg > 2 then
    io.stderr:write("Usage: lua preview.lua [tr|us|two-letter-layout] [normal|compact|spacious]\n")
    os.exit(2)
end

local file = assert(io.open(path, "r"))
local fragment = file:read("*a")
file:close()
local function replace(name, pattern, value)
    local count
    fragment, count = fragment:gsub("(" .. name .. "%s*=%s*)" .. pattern, function(prefix)
        return prefix .. value
    end)
    assert(count == 1, "Expected one " .. name .. " setting")
end
replace("kb_layout", '"[a-z]+"', '"' .. layout .. '"')
replace("gaps_in", "%d+", preset[1])
replace("gaps_out", "%d+", preset[2])
replace("rounding", "%d+", preset[3])
io.write(fragment)
