#!/bin/bash

# $1: action (up, down, mute, mic_mute)

function get_volume {
    pamixer --get-volume
}

function get_mute {
    pamixer --get-mute
}

function get_mic_mute {
    pamixer --default-source --get-mute
}

case $1 in
    up)
        pamixer -i 5
        ;;
    down)
        pamixer -d 5
        ;;
    mute)
        pamixer -t
        ;;
    mic_mute)
        pamixer --default-source -t
        ;;
esac

if [ "$1" == "mic_mute" ]; then
    if [ "$(get_mic_mute)" == "true" ]; then
         notify-send -h string:x-canonical-private-synchronous:sys-notify -u low -i microphone-sensitivity-muted-symbolic "Microphone Muted"
    else
         notify-send -h string:x-canonical-private-synchronous:sys-notify -u low -i microphone-sensitivity-high-symbolic "Microphone Unmuted"
    fi
else
    if [ "$(get_mute)" == "true" ]; then
        notify-send -h string:x-canonical-private-synchronous:sys-notify -u low -i audio-volume-muted-symbolic "Volume Muted"
    else
        volume=$(get_volume)
        # Choose icon based on volume
        if [ "$volume" -gt 70 ]; then
            icon="audio-volume-high-symbolic"
        elif [ "$volume" -gt 30 ]; then
            icon="audio-volume-medium-symbolic"
        else
            icon="audio-volume-low-symbolic"
        fi
        notify-send -h string:x-canonical-private-synchronous:sys-notify -u low -h int:value:$volume -i "$icon" "Volume: ${volume}%"
    fi
fi
