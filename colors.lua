local colors = require("themes.hyprland.themes.mocha")
hl.config({
    general = {
        col = {
            active_border   = { 
                colors = { 
                    colors.mauve,
                    colors.lavender,
                }, angle = 45 },
            inactive_border = colors.overlay0
        },
    }})
