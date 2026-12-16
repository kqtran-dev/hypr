#!/usr/bin/env bash
set -euo pipefail

# Use the environment variable that Hyprland sets
SOCKET="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock"

echo "Listening on: $SOCKET" >&2

socat -u "UNIX-CONNECT:$SOCKET" - 2>/dev/null | while read -r line; do
    case "$line" in
        workspace\>*)
            ws="${line#workspace>>}"
            if [[ "$ws" == "9" ]]; then
                hyprctl dispatch submap gaming > nul
                notify-send -t 1000 "Gaming Mode"
            else
                hyprctl dispatch submap reset > nul
            fi
            ;;
    esac
done
