#!/usr/bin/env bash
# mpvpaper-keepalive.sh - Keeps video wallpaper running during lock

CACHE="$HOME/.cache/swww"
PID_FILE="$CACHE/mpvpaper.pid"
WALLPAPER_FILE="$HOME/.cache/current_wallpaper"

# Run forever in background
while true; do
    sleep 2
    
    # Check if hyprlock is running (screen is locked)
    if pgrep -x hyprlock > /dev/null; then
        # Check if mpvpaper is still running
        if [ -f "$PID_FILE" ]; then
            MPVPAPER_PID=$(cat "$PID_FILE")
            
            # If mpvpaper died, restart it
            if ! ps -p "$MPVPAPER_PID" > /dev/null 2>&1; then
                if [ -f "$WALLPAPER_FILE" ]; then
                    WALL=$(cat "$WALLPAPER_FILE")
                    
                    # Check if it's a video file
                    EXT="${WALL##*.}"
                    if [[ "$EXT" =~ ^(mp4|mkv|webm|mov|avi|flv|wmv)$ ]]; then
                        # Restart mpvpaper silently
                        nohup mpvpaper '*' "$WALL" \
                          -o "loop --panscan=1.0 --no-pause --idle --keep-open=yes --untimed" \
                          >/dev/null 2>&1 &
                        echo $! > "$PID_FILE"
                    fi
                fi
            fi
        fi
    fi
done