--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

local a = require("alias")

local ws1 = 1
local ws2 = 2
local ws3 = 3
local ws7 = 7
local chat = 8
local game = 9
local web = 10

hl.window_rule ({ name = GamingLayer })
hl.window_rule ({
    name = "FirefoxRule", -- does not work - firefox creates an empty window 
    match = {
        class = "firefox",
        title = "Mozilla Firefox",
    },
    workspace = web,
    no_initial_focus = on
})
hl.window_rule ({
    name = SteamChat,
    match = {
        class = "steam",
        title = ".*Chat.*",
    },
    workspace = chat,
    no_initial_focus = on,
})
hl.window_rule ({
    name = SteamFriends,
    match = {
        class = steam,
        title = ".*Friends.*",
    },
    workspace = chat,
    no_initial_focus = on,
})
hl.window_rule ({
    name = SteamLibrary,
    match = {
        class = steam,
        title = Steam,
    },
    workspace = chat,
    no_initial_focus = on,
})
hl.window_rule ({
    match = {
        class = "discord",
    },
    workspace = chat,
    no_initial_focus = on
})
hl.window_rule ({
    name = dota,
    match = {
        class = "dota2",
    },
    workspace = game,
    no_initial_focus = on,
})
hl.window_rule ({
    name = fullscreengames,
    match = {
        fullscreen = true,
    },
    workspace = game,
    no_initial_focus = off
})
hl.window_rule ({
    name = Terminal,
    match = {
        class = Alacritty,
    },
    workspace = ws1,
    no_initial_focus = on,
})
hl.window_rule ({
    name = TerminalFloating,
    match = {
        class = "floating-terminal",
        initial_class = "floating-terminal",
    },
    size = {800, 600},
    float = on,
})
hl.window_rule ({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name = suppress_maximize_events,
    match = {
        class = ".*",
    },
    suppress_event = maximize,
})
-- hl.window_rule ({
--     # Fix some dragging issues with XWayland
--     name = fix-xwayland-drags
--     match:class = ^$
--     match:title = ^$
--     match:xwayland = true
--     match:float = true
--     match:fullscreen = false
--     match:pin = false
--     no_focus = true
-- })
-- Window rules for picture-in-picture (case insensitive to capture both Firefox and Chromium browsers)
hl.window_rule {
    name = pip_fixes,
    match = {
        title = "(?i)^(picture-in-picture).*"

    },
    float = true,
    -- center = true,
    -- pin = true,
}

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

