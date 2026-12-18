#!/usr/bin/env bash

USER_NAME="$(whoami)"
FULL_NAME="$(getent passwd "$USER_NAME" | cut -d: -f5 | cut -d, -f1)"

NEW_NAME=$(zenity --entry \
  --title="User Profile" \
  --text="Edit full name:" \
  --entry-text="$FULL_NAME")

if [ -n "$NEW_NAME" ]; then
  sudo chfn -f "$NEW_NAME" "$USER_NAME"
  notify-send "Profile updated" "Name changed to $NEW_NAME"
fi
