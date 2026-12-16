hl.monitor({
    output = "DP-2",
    mode = "3440x1440@240",
    -- cm = "auto", -- comment and uncomment this to refresh if HDR gets broken
    supports_hdr = -1,
})

--[=====[
Excellent. That gives us a clear difference.

Known-good SDR after reboot
Hyprland: colorManagementPreset: srgb
LG OSD:   HDR OFF

HDR_OUTPUT_METADATA:
    value:          # EMPTY
Broken state after Plasma → Hyprland

Earlier you had:

Hyprland: colorManagementPreset: srgb
LG OSD:   HDR ON

HDR_OUTPUT_METADATA:
    value:
        0000000002002e84c03e3631f1849c1c
        100b3a3d474015010100150115010000

So in your actual before/after test, the DRM HDR metadata correlates exactly with the LG's HDR state.

This strongly supports the hypothesis that Plasma/KWin enables HDR, then when you switch to Hyprland the HDR DRM property isn't being cleared, despite Hyprland reporting its own color-management preset as srgb.

Next test

Save everything from this known-good state:
    ]=====]-- 
