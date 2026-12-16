#!/bin/bash
# ~/bin/hypr-inspect-focused-enhanced

# Get focused window info
FOCUSED_INFO=$(hyprctl activewindow -j)

if [ $? -eq 0 ] && [ -n "$FOCUSED_INFO" ] && [ "$FOCUSED_INFO" != "null" ]; then
    # Parse and format the JSON
    INFO=$(echo "$FOCUSED_INFO" | jq -r '
        {
            class: .class,
            title: .title,
            initialClass: .initialClass,
            initialTitle: .initialTitle,
            pid: .pid,
            address: .address,
            workspace: "\(.workspace.name) (\(.workspace.id))",
            floating: .floating,
            pinned: .pinned,
            fullscreen: .fullscreenmode,
            monitor: .monitor,
            monitor_id: .monitorID,
            position: "\(.at[0]),\(.at[1])",
            size: "\(.size[0])x\(.size[1])",
            mapped: .mapped,
            hidden: .hidden,
            xwayland: .xwayland,
            group: .group,
            group_locked: .grouped,
            swallowing: .swallowing,
            focus_history_id: .focusHistoryID
        } | to_entries | map("\(.key): \(.value)") | join("\n")
    ')
    
    echo "$INFO" | wl-copy
    notify-send -t 5000 "Focused Window Properties" "$(echo "$INFO" | head -15 | cut -c1-50)"
else
    notify-send -u critical "No focused window" "Could not identify current window"
fi
