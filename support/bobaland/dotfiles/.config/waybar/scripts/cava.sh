#!/bin/bash

# Configuration file path
CONFIG_FILE="$HOME/.config/waybar/waybar_cava.conf"

# Ensure any previous cava instances for this configuration are killed
# Use -f to match the full command line including the config file
pkill -f "cava -p $CONFIG_FILE"

# Give a tiny bit of time for the process to die
sleep 0.1

# Run cava and transform output to bar characters
# Using --config because -p is an alias, but --config is more explicit
# Stderr is redirected to /dev/null to keep waybar logs clean
cava -p "$CONFIG_FILE" | sed -u 's/;//g;s/0/ /g;s/1/▂/g;s/2/▃/g;s/3/▄/g;s/4/▅/g;s/5/▆/g;s/6/▇/g;s/7/█/g;'
