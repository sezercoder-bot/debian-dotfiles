-- Optional fragment for the Hyprland 0.55 Lua configuration.
hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        col = {
            active_border = { colors = {"rgba(e9be71ff)", "rgba(9c7941ff)"}, angle = 45 },
            inactive_border = "rgba(393d44ff)",
        },
    },
    decoration = { rounding = 12 },
    input = { kb_layout = "tr" },
})

hl.bind("SUPER + SHIFT + Return", hl.dsp.exec_cmd("kitty"))
hl.bind("SUPER + SHIFT + E", hl.dsp.exec_cmd("dolphin"))
