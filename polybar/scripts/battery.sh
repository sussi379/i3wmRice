#!/usr/bin/env bash

BAT=/sys/class/power_supply/BAT0

if [ -f "$BAT/capacity" ]; then
    CAP=$(cat "$BAT/capacity")

    # Determine battery icon based on charge level
    if [ "$CAP" -ge 75 ]; then
        ICON=""   # Full battery
    elif [ "$CAP" -ge 50 ]; then
        ICON=""   # 75% battery
    elif [ "$CAP" -ge 25 ]; then
        ICON=""   # 50% battery
    elif [ "$CAP" -ge 10 ]; then
        ICON=""   # 25% battery
    else
        ICON=""   # Empty battery
    fi

    if [ -f "$BAT/status" ]; then
        STATUS=$(cat "$BAT/status")

        if [ "$STATUS" = "Charging" ]; then
            echo "$ICON +$CAP%"
        else
            echo "$ICON $CAP%"
        fi
    else
        echo "$ICON $CAP%"
    fi
else
    echo "No battery"
fi
