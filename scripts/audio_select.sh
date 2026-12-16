#!/usr/bin/env bash

set -euo pipefail

for cmd in pw-dump jq fzf wpctl; do
    command -v "$cmd" >/dev/null || {
        printf 'Missing dependency: %s\n' "$cmd" >&2
        exit 1
    }
done

selection="$(
    pw-dump |
        jq -r '
            .[]
            | select(.type == "PipeWire:Interface:Node")
            | select(.info.props["media.class"] == "Audio/Sink")
            | [
                (.id | tostring),
                (
                    .info.props["node.description"]
                    // .info.props["device.description"]
                    // .info.props["node.nick"]
                    // .info.props["node.name"]
                )
            ]
            | @tsv
        ' |
        sort -t $'\t' -k2 |
        fzf \
            --delimiter=$'\t' \
            --with-nth=2 \
            --prompt='Audio output: ' \
            --header='Select the default output device' \
            --height=40% \
            --layout=reverse \
            --border
)"

[[ -n "$selection" ]] || exit 0

device_id="${selection%%$'\t'*}"
device_name="${selection#*$'\t'}"

wpctl set-default "$device_id"

notify-send \
    'Audio output changed' \
    "$device_name" \
    --icon=audio-card 2>/dev/null || true
