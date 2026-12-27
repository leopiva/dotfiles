#!/bin/bash

direction="$1"
step="$2"

current=$(brightnessctl get)
max=$(brightnessctl max)

# Luminosità corrente in percentuale
percent=$((current * 100 / max))

case "$direction" in
    down)
        if [ "$percent" -le "$step" ] && [ "$current" -gt 1 ]; then
            brightnessctl set 1
        else
            brightnessctl set "$step%-"
        fi
        ;;

    up)
        if [ "$current" -eq 0 ]; then
            brightnessctl set 1
        elif [ "$current" -le 1 ]; then
            brightnessctl set "$step%"
        else
            brightnessctl set "$step%+"
        fi
        ;;

    *)
        exit 1
        ;;
esac
