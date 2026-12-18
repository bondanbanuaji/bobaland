#!/bin/bash
if ! command -v swayosd-server &> /dev/null; then
    echo "SwayOSD not found. Installing..."
    yay -S --noconfirm swayosd-git
else
    echo "SwayOSD is already installed."
fi
