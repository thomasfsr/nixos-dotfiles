#!/usr/bin/env bash

HOUR=$(date +%H)

if (( HOUR >= 6 && HOUR < 17 )); then
    WALLPAPER="$HOME/.config/mango/wallpaper/a_bird_on_a_branch.jpg"
else
    WALLPAPER="$HOME/.config/mango/wallpaper/shibainu.jpeg"
fi

exec swaybg -i "$WALLPAPER" -m fill
