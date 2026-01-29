#!/bin/sh

# Get current brightness value
current_brightness=$(cat /sys/class/backlight/*/brightness)

# Get max brightness value
max_brightness=$(cat /sys/class/backlight/*/max_brightness)

# Calculate new brightness (decrease by 10%)
new_brightness=$(echo "$current_brightness - ($max_brightness * 0.1)" | bc)

# Ensure the brightness doesn't go below 0
if (( $(echo "$new_brightness < 0" | bc -l) )); then
    new_brightness=0
fi

# Set the new brightness
echo "$new_brightness" > /sys/class/backlight/*/brightness

