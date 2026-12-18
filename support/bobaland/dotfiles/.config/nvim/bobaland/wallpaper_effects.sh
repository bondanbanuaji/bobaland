#!/usr/bin/env bash
set -e

WALL="$1"
[ -z "$WALL" ] && exit 0

# Save current wallpaper for restoration
echo "$WALL" > "$HOME/.cache/current_wallpaper"

CACHE="$HOME/.cache/swww"
mkdir -p "$CACHE"

NORMAL="$CACHE/wallpaper.png"
BLUR="$CACHE/wallpaper_blur.png"
DARK="$CACHE/wallpaper_dark.png"
VIGNETTE="$CACHE/wallpaper_vignette.png"
LOCK="$CACHE/lock.png"
LOCK_BG="$CACHE/lock_bg.png"
VIDEO_THUMB="$CACHE/video_thumb.png"
HYPRLOCK_CONFIG="$CACHE/hyprlock_bg.conf"

# ───────────────────────────────
# Random cinematic origin (weighted)
# ───────────────────────────────
POSITIONS=(
  # Corners - Classic anchors
  "0.05,0.05" "0.95,0.05" "0.05,0.95" "0.95,0.95"
  "0.1,0.1" "0.9,0.1" "0.1,0.9" "0.9,0.9"
  "0.15,0.15" "0.85,0.15" "0.15,0.85" "0.85,0.85"
  
  # Edge midpoints - Smooth entries
  "0.5,0.05" "0.5,0.95" "0.05,0.5" "0.95,0.5"
  "0.5,0.1" "0.5,0.9" "0.1,0.5" "0.9,0.5"
  
  # Golden ratio points - Aesthetic perfection
  "0.382,0.382" "0.618,0.382" "0.382,0.618" "0.618,0.618"
  "0.382,0.5" "0.618,0.5" "0.5,0.382" "0.5,0.618"
  
  # Thirds rule - Photography composition
  "0.333,0.333" "0.667,0.333" "0.333,0.667" "0.667,0.667"
  "0.333,0.5" "0.667,0.5" "0.5,0.333" "0.5,0.667"
  
  # Off-center subtle - Modern minimalism
  "0.25,0.25" "0.75,0.25" "0.25,0.75" "0.75,0.75"
  "0.4,0.3" "0.6,0.3" "0.4,0.7" "0.6,0.7"
  "0.3,0.4" "0.7,0.4" "0.3,0.6" "0.7,0.6"
  
  # Diagonal dynamics - Kinetic energy
  "0.2,0.3" "0.8,0.3" "0.2,0.7" "0.8,0.7"
  "0.3,0.2" "0.7,0.2" "0.3,0.8" "0.7,0.8"
  
  # Center weighted - Safe but elegant
  "0.5,0.5" "0.45,0.45" "0.55,0.55" "0.45,0.55" "0.55,0.45"
)

POS=${POSITIONS[RANDOM % ${#POSITIONS[@]}]}

# Random transition type selection (weighted for best aesthetics)
TRANSITIONS=("grow" "grow" "grow" "wave" "wave" "wipe" "outer")
TRANSITION_TYPE=${TRANSITIONS[RANDOM % ${#TRANSITIONS[@]}]}

# Bezier curves for different moods
BEZIERS=(
  ".25,.1,.25,1"    # Ease-in-out (smooth, professional)
  ".33,0,.67,1"     # Ease-in-out-cubic (balanced)
  ".42,0,.58,1"     # Ease-in-out-sine (gentle)
  ".16,.84,.44,1"   # Custom ease (cinematic)
  ".22,.61,.36,1"   # Anticipation (playful)
)
BEZIER=${BEZIERS[RANDOM % ${#BEZIERS[@]}]}

# Detect if video or gif
EXT="${WALL##*.}"
IS_ANIMATED=false
if [[ "$EXT" =~ ^(mp4|mkv|webm|mov|avi|flv|wmv|gif)$ ]]; then
    IS_ANIMATED=true
fi

# Ensure swww is running (needed for both image and video transition)
if ! pgrep -x swww-daemon > /dev/null; then
    swww-daemon --format xrgb >/dev/null 2>&1 &
    sleep 0.5 
fi

if [ "$IS_ANIMATED" = true ]; then
    # ANIMATED WALLPAPER LOGIC (Video or GIF)
    
    # Check if it's a video file (excluding gif)
    IS_VIDEO=false
    if [[ "$EXT" =~ ^(mp4|mkv|webm|mov|avi|flv|wmv)$ ]]; then
        IS_VIDEO=true
    fi

    if [ "$IS_VIDEO" = true ]; then
        if ! command -v mpvpaper &> /dev/null; then
            notify-send "Error" "mpvpaper not found. Please install it to use video wallpapers."
            exit 1
        fi

        # Kill any existing mpvpaper instances
        pkill mpvpaper || true

        # Extract first frame for transition
        ffmpeg -y -i "$WALL" -vframes 1 -f image2 "$VIDEO_THUMB" >/dev/null 2>&1
        
        # 1. Start visual transition using swww with the first frame
        swww img "$VIDEO_THUMB" \
          --transition-type "$TRANSITION_TYPE" \
          --transition-pos "$POS" \
          --transition-duration 3.0 \
          --transition-fps 60 \
          --transition-bezier "$BEZIER" \
          --transition-angle $(( RANDOM % 360 )) \
          --transition-step 90

        # 2. Start mpvpaper with flag to NEVER pause (critical for lockscreen)
        # --mpv-opt flags: loop, panscan, keep-open, idle, no-pause, untimed
        nohup mpvpaper '*' "$WALL" \
          -o "loop --panscan=1.0 --no-pause --idle --keep-open=yes --untimed" \
          >/dev/null 2>&1 &

        # Save PID for monitoring
        echo $! > "$CACHE/mpvpaper.pid"

        # Copy thumb for lockscreen fallback
        cp "$VIDEO_THUMB" "$LOCK"
    else
        # GIF logic (handled by swww directly)
        pkill mpvpaper || true
        
        swww img "$WALL" \
          --transition-type "$TRANSITION_TYPE" \
          --transition-pos "$POS" \
          --transition-duration 3.0 \
          --transition-fps 60 \
          --transition-bezier "$BEZIER" \
          --transition-angle $(( RANDOM % 360 )) \
          --transition-step 90
          
        # Copy original for lockscreen fallback
        cp "$WALL" "$LOCK"
    fi

else
    # IMAGE WALLPAPER LOGIC
    
    # Kill mpvpaper if running
    pkill mpvpaper || true

    # Ultra smooth transition with randomized elegance
    swww img "$WALL" \
      --transition-type "$TRANSITION_TYPE" \
      --transition-pos "$POS" \
      --transition-duration 3.0 \
      --transition-fps 60 \
      --transition-bezier "$BEZIER" \
      --transition-angle $(( RANDOM % 360 )) \
      --transition-step 90

    # Cache lockscreen base
    cp "$WALL" "$LOCK"
fi

# ═══════════════════════════════════════════════════════════════
# 💎 PREMIUM IMAGE PROCESSING - FOR LOCKSCREEN THUMBNAILS
# ═══════════════════════════════════════════════════════════════

if [ -f "$LOCK" ]; then
    # Ensure vipsthumbnail works on the lock image
    vipsthumbnail "$LOCK" \
      --size 2560x1440 \
      --smartcrop attention \
      --linear \
      -o "$NORMAL"

    # ───────────────────────────────────────────────────────────────
    # 🌫️ Luxe Glass Blur - Premium Glassmorphism
    # ───────────────────────────────────────────────────────────────
    vips gaussianblur "$NORMAL" "$BLUR" 28 --precision integer
    vips linear "$BLUR" "$BLUR" 1.05 2

    # ───────────────────────────────────────────────────────────────
    # 🌑 Cinematic Depth + Vignette - Film Grade
    # ───────────────────────────────────────────────────────────────
    vips linear "$NORMAL" "$DARK" 0.62 -8
    vips vignette "$DARK" "$VIGNETTE" \
      --radius 0.92 \
      --strength 0.38
fi

# ═══════════════════════════════════════════════════════════════
# 🔒 PREPARE LOCK_BG BEFORE CONFIG GENERATION (CRITICAL FIX)
# ═══════════════════════════════════════════════════════════════
if [ "$IS_ANIMATED" = true ]; then
    # For animated wallpapers: create transparent background or dark overlay
    if command -v convert &> /dev/null; then
        # Create 1x1 transparent pixel (Hyprlock will stretch it)
        convert -size 1x1 xc:transparent "$LOCK_BG"
    else
        # Fallback: create dark overlay using ImageMagick or copy blur
        if [ -f "$BLUR" ]; then
            cp "$BLUR" "$LOCK_BG"
        else
            # Last resort: create a black image
            convert -size 2560x1440 xc:black "$LOCK_BG" 2>/dev/null || touch "$LOCK_BG"
        fi
    fi
else
    # For static wallpapers: use the blurred version
    if [ -f "$BLUR" ]; then
        cp "$BLUR" "$LOCK_BG"
    else
        # Fallback to normal if blur doesn't exist
        cp "$NORMAL" "$LOCK_BG" 2>/dev/null || cp "$LOCK" "$LOCK_BG"
    fi
fi

# ═══════════════════════════════════════════════════════════════
# 🎨 GENERATE DYNAMIC HYPRLOCK CONFIG
# ═══════════════════════════════════════════════════════════════

{
    if [ "$IS_ANIMATED" = true ]; then
        # For animated wallpapers: no background image (enable xray), no blur on main bg
        echo "\$wallpaper_path ="
        echo "\$current_blur_passes = 0"
        echo "\$current_blur_size = 0"
        echo ""
        echo "# Dark overlay for animated wallpapers"
        echo "shape {"
        echo "    monitor ="
        echo "    size = 2560, 1440"
        echo "    color = \$dark_overlay"
        echo "    rounding = 0"
        echo "    border_size = 0"
        echo "    position = 0, 0"
        echo "    halign = center"
        echo "    valign = center"
        echo "    zindex = -1"
        echo "}"
    else
        # For static wallpapers: use blurred background, enable blur on main bg
        echo "\$wallpaper_path = $LOCK_BG"
        echo "\$current_blur_passes = \$blur_passes"
        echo "\$current_blur_size = \$blur_size"
    fi
    
    # Always include the Glass Panel for the input field to ensure readability
    echo ""
    echo "background {  # Glass Panel"
    echo "    monitor ="
    echo "    path = screenshot"
    echo "    blur_passes = 2"
    echo "    blur_size = 2"
    echo "    brightness = 0.5"
    echo "    contrast = 0.8"
    echo "    size = 420, 160"
    echo "    position = 0, -40"
    echo "    halign = center"
    echo "    valign = center"
    echo "    zindex = 0"
    echo "}"
} > "$HYPRLOCK_CONFIG"

exit 0