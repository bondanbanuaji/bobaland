#!/bin/bash

# $1: action (up, down)

case $1 in
    up)
        brightnessctl s 10%+
        ;;
    down)
        brightnessctl s 10%-
        ;;
esac

# Get current brightness percentage
current_brightness=$(brightnessctl -m | awk -F, '{print substr($4, 0, length($4)-1)}')

notify-send -h string:x-canonical-private-synchronous:sys-notify -u low -h int:value:$current_brightness -i display-brightness-symbolic "Brightness: ${current_brightness}%"
