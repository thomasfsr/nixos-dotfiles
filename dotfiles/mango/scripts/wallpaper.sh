#!/usr/bin/env bash

HOUR=$(date +%H)

if (( HOUR >= 6 && HOUR < 17 )); then
    WALLPAPER="$HOME/.config/mango/wallpaper/fuba-samurai.png"
else
    WALLPAPER="$HOME/.config/mango/wallpaper/fuba-knight.png"
fi

exec swaybg -i "$WALLPAPER" -m fill
