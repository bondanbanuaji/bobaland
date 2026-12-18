#!/bin/bash

case "$1" in
    wifi-toggle)
        if rfkill list wifi | grep -q "Soft blocked: yes"; then
            rfkill unblock wifi
        else
            rfkill block wifi
        fi
        ;;
    wifi-status)
        if rfkill list wifi | grep -q "Soft blocked: no"; then
            echo true
        else
            echo false
        fi
        ;;
    bt-toggle)
        if rfkill list bluetooth | grep -q "Soft blocked: yes"; then
            rfkill unblock bluetooth
        else
            rfkill block bluetooth
        fi
        ;;
    bt-status)
        if rfkill list bluetooth | grep -q "Soft blocked: no"; then
            echo true
        else
            echo false
        fi
        ;;
    *)
        echo "Usage: $0 {wifi-toggle|wifi-status|bt-toggle|bt-status}"
        exit 1
        ;;
esac
