local a = require("alias")

hl.bind(
    "Print",
    hl.dsp.exec_cmd('grim -g "$(slurp)" - | tee ~/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png | wl-copy && wl-paste | swappy -f -')
)
hl.bind(a.altMod .. "+ F4", hl.dsp.window.close())
hl.bind(a.mainMod .. " + Q", hl.dsp.window.close())
hl.bind(a.altMod .. " + TAB", hl.dsp.focus({ workspace = "previous" }))
hl.bind(a.mainMod .. " + SHIFT + up", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind("F11", hl.dsp.window.fullscreen({ action = "toggle" })) --fullscreen 

hl.bind(a.mainMod .. " + I", hl.dsp.exec_cmd('~/.config/hypr/scripts/inspect-window.sh'))
hl.bind(a.mainMod .. " + T", hl.dsp.exec_cmd(a.terminal))
-- hl.bind(a.mainMod .. " + E", hl.dsp.exec_cmd(a.fileManager))
hl.bind(a.mainMod .. " + E", hl.dsp.group.toggle())
hl.bind(a.mainMod .. " + R", hl.dsp.exec_cmd(a.menu))
hl.bind(a.altMod .. " + SPACE", hl.dsp.exec_cmd(a.menu))
hl.bind(a.mainMod .. " + EQUAL", hl.dsp.exec_cmd(a.calc))

-- Move focus with mainMod + arrow keys
hl.bind(a.mainMod .. " + h",  hl.dsp.focus({ direction = "left" }))
hl.bind(a.mainMod .. " + l", hl.dsp.focus({ direction = "right" }))
-- hl.bind(a.mainMod .. " + k",    hl.dsp.focus({ direction = "up" }))
-- hl.bind(a.mainMod .. " + j",  hl.dsp.focus({ direction = "down" }))
-- use j and k for stacked layouts
hl.bind(a.mainMod .. " + k",  hl.dsp.group.next())
hl.bind(a.mainMod .. " + j",  hl.dsp.group.prev())

-- Example special workspace (scratchpad)
hl.bind(a.mainMod .. " + MINUS",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(a.mainMod .. " + SHIFT + MINUS", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(a.mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(a.mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(a.mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(a.mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(a.mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(a.mainMod .. " + R", hl.dsp.exec_cmd(a.menu))
-- hl.bind(a.mainMod .. " + P", hl.dsp.window.pseudo())
-- hl.bind(a.mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Switch workspaces with mainMod + [0-9]
hl.bind(a.mainMod .. " + 1", hl.dsp.focus({ workspace = "1" }))
hl.bind(a.mainMod .. " + 2", hl.dsp.focus({ workspace = "2" }))
hl.bind(a.mainMod .. " + 3", hl.dsp.focus({ workspace = "3" }))
hl.bind(a.mainMod .. " + 4", hl.dsp.focus({ workspace = "4" }))
hl.bind(a.mainMod .. " + 5", hl.dsp.focus({ workspace = "5" }))
hl.bind(a.mainMod .. " + 6", hl.dsp.focus({ workspace = "6" }))
hl.bind(a.mainMod .. " + 7", hl.dsp.focus({ workspace = "7" }))
hl.bind(a.mainMod .. " + c", hl.dsp.focus({ workspace = "8" }))
hl.bind(a.mainMod .. " + g", hl.dsp.focus({ workspace = "9" }))
hl.bind(a.mainMod .. " + w", hl.dsp.focus({ workspace = "10" }))

-- Switch workspaces with mainMod + [0-9]
hl.bind(a.mainMod .. "+ SHIFT + 1", hl.dsp.window.move({ workspace = "1" }))
hl.bind(a.mainMod .. "+ SHIFT + 2", hl.dsp.window.move({ workspace = "2" }))
hl.bind(a.mainMod .. "+ SHIFT + 3", hl.dsp.window.move({ workspace = "3" }))
hl.bind(a.mainMod .. "+ SHIFT + 4", hl.dsp.window.move({ workspace = "4" }))
hl.bind(a.mainMod .. "+ SHIFT + 5", hl.dsp.window.move({ workspace = "5" }))
hl.bind(a.mainMod .. "+ SHIFT + 6", hl.dsp.window.move({ workspace = "6" }))
hl.bind(a.mainMod .. "+ SHIFT + 7", hl.dsp.window.move({ workspace = "7" }))
hl.bind(a.mainMod .. "+ SHIFT + c", hl.dsp.window.move({ workspace = "8" }))
hl.bind(a.mainMod .. "+ SHIFT + g", hl.dsp.window.move({ workspace = "9" }))
hl.bind(a.mainMod .. "+ SHIFT + w", hl.dsp.window.move({ workspace = "10" }))
