#!/usr/bin/env bash

mkdir -p ~/.config/pipewire/pipewire.conf.d

touch ~/.config/pipewire/pipewire.conf.d/latency.conf
# context.properties = {
#     default.clock.quantum = 256
#     default.clock.min-quantum = 32
#     default.clock.max-quantum = 1024
# }

systemctl --user restart pipewire pipewire-pulse wireplumber
