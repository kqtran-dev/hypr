#!/usr/bin/env bash

steam -shutdown >/dev/null 2>&1 || true
sleep 2

pkill -TERM -u "$UID" -x steam 2>/dev/null || true
pkill -TERM -u "$UID" -x steamwebhelper 2>/dev/null || true
sleep 2

pkill -KILL -u "$UID" -x steam 2>/dev/null || true
pkill -KILL -u "$UID" -x steamwebhelper 2>/dev/null || true

rm -f \
    "$HOME/.steam/steam.pid" \
    "$HOME/.steam/steam.pipe" \
    "$HOME/.steam/starting" \
    "$HOME/.local/share/Steam/steam.pid" \
    "$HOME/.local/share/Steam/steam.pipe" \
    "$HOME/.local/share/Steam/starting"

