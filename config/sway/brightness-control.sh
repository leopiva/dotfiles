#!/bin/bash

direction="$1"
step="$2"

current=$(brightnessctl get)
max=$(brightnessctl max)

# Luminosità corrente in percentuale
percent=$((current * 100 / max))

case "$direction" in
    down)
        if [ "$percent" -le 1 ]; then
            brightnessctl set 0
        elif [ "$percent" -le "$step" ]; then
            brightnessctl set 1%
        else
            brightnessctl set "$step%-"
        fi
        ;;

    up)
        if [ "$percent" -eq 0 ]; then
            brightnessctl set 1%
        elif [ "$percent" -le 1 ]; then
            brightnessctl set "$step%"
        else
            brightnessctl set "$step%+"
        fi
        ;;

    *)
        echo "Uso: $0 {up|down} [step]"
        exit 1
        ;;
esac
