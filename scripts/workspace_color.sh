#!/bin/bash
# ~/.local/bin/workspace-color-daemon.sh

SOCKET="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock"
# SOCKET="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.hyprsunset.sock"

# Default values
DARKEST_TEMP=2500    # 9PM - warm/red tint
MID_TEMP=3500        # Evening
LATE_TEMP=4500       # Afternoon
DAY_TEMP=6200        # Midday - still with slight warmth

# Source config if it exists
[ -f "$CONFIG_FILE" ] && source "$CONFIG_FILE"

# Function to set temperature based on workspace and time
set_temperature() {
    local workspace=$1
    local current_time=$(date '+%Y-%m-%d %H:%M:%S')
    
    echo "[$current_time] Workspace change detected: $workspace"
    
    # If workspace is 10, disable completely
    if [ "$workspace" = "9" ]; then
        echo "  → Workspace 9: Disabling color temperature (resetting to default)"
        hyprctl hyprsunset temperature 6500 > /dev/null
        if [ $? -eq 0 ]; then
            echo "  ✓ Color temperature disabled successfully"
        else
            echo "  ✗ Failed to disable color temperature"
        fi
        return
    fi
    
    # Get current hour
    HOUR=$(date +%H)
    
    # Determine temperature based on time
    if [ $HOUR -ge 21 ] || [ $HOUR -lt 5 ]; then
        TEMP=$DARKEST_TEMP
        PERIOD="Night (9PM-5AM)"
    elif [ $HOUR -ge 17 ] && [ $HOUR -lt 21 ]; then
        TEMP=$MID_TEMP
        PERIOD="Evening (5PM-9PM)"
    elif [ $HOUR -ge 12 ] && [ $HOUR -lt 17 ]; then
        TEMP=$LATE_TEMP
        PERIOD="Afternoon (12PM-5PM)"
    else
        TEMP=$DAY_TEMP
        PERIOD="Morning (5AM-12PM)"
    fi
    
    echo "  → Time period: $PERIOD ($HOUR:00)"
    echo "  → Setting temperature: ${TEMP}K"
    
    hyprctl hyprsunset temperature $TEMP > /dev/null
    if [ $? -eq 0 ]; then
        echo "  ✓ Temperature applied successfully"
    else
        echo "  ✗ Failed to apply temperature"
    fi
}

# Print startup banner
echo "═══════════════════════════════════════════════════════════════"
echo "              🎨 Workspace Color Temperature Daemon            "
echo "═══════════════════════════════════════════════════════════════"
echo "Started at: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Socket: $SOCKET"
echo "Config: $CONFIG_FILE"
echo ""
echo "Temperature presets:"
echo "  • Night (9PM-5AM):    ${DARKEST_TEMP}K"
echo "  • Evening (5PM-9PM):  ${MID_TEMP}K"
echo "  • Afternoon (12-5PM): ${LATE_TEMP}K"
echo "  • Morning (5AM-12PM): ${DAY_TEMP}K"
echo "  • Workspace 10:       Disabled"
echo ""
echo "Listening for workspace changes..."
echo "═══════════════════════════════════════════════════════════════"

# Listen to the socket forever
socat -u "UNIX-CONNECT:$SOCKET" - 2>/dev/null | while read -r line; do
    case "$line" in
        workspace\>*)
            # Extract workspace number from lines like "workspace>>2"
            workspace="${line#workspace>>}"
            set_temperature "$workspace"
            echo "───────────────────────────────────────────────────────────"
            ;;
        *)
            # Uncomment to see all events (very verbose!)
            echo "Other event: $line"
            ;;
    esac
done
