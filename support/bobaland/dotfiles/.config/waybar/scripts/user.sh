#!/usr/bin/env bash

USER_NAME="$(whoami)"
FULL_NAME="$(getent passwd "$USER_NAME" | cut -d: -f5 | cut -d, -f1)"
HOST="$(hostnamectl hostname)"
AVATAR="$HOME/.face"

[ -z "$FULL_NAME" ] && FULL_NAME="$USER_NAME"

TOOLTIP="👤 $FULL_NAME
🔐 User: $USER_NAME
💻 Host: $HOST"

jq -n \
  --arg text "" \
  --arg tooltip "$TOOLTIP" \
  '{text: $text, tooltip: $tooltip}'
