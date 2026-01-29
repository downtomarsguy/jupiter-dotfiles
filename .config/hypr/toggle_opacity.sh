#!/bin/sh

CONFIG_FILE="$HOME/.config/hypr/hyprland.conf"

if grep -q "active_opacity = 1" "$CONFIG_FILE"; then
    sed -i 's/active_opacity = 1/active_opacity = 0.95/' "$CONFIG_FILE"
elif grep -q "active_opacity = 0.95" "$CONFIG_FILE"; then
    sed -i 's/active_opacity = 0.95/active_opacity = 1/' "$CONFIG_FILE"
else
    echo "active_opacity = 1" >> "$CONFIG_FILE"
fi
