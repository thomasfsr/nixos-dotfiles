#!/usr/bin/env bash

set +e
# some env can't auto run the portal, so need this
/usr/lib/xdg-desktop-portal-wlr  >/dev/null 2>&1 &

# xwayland dpi scale
echo "Xft.dpi: 140" | xrdb -merge #dpi缩放
# xrdb merge ~/.Xresources >/dev/null 2>&1

# dms shell
# QT_WAYLAND_FORCE_DPI=96 dms run >/dev/null 2>&1 &

# ime input
fcitx5 --replace -d >/dev/null 2>&1 &

# keep clipboard content
wl-clip-persist --clipboard regular --reconnect-tries 0 >/dev/null 2>&1 &

# clipboard content manager
wl-paste --type text --watch cliphist store >/dev/null 2>&1 &

# inhibit by audio
sway-audio-idle-inhibit >/dev/null 2>&1 &

HOUR=$(date +%H)

if (( HOUR >= 6 && HOUR < 17 )); then
    WALLPAPER="$HOME/.config/mango/wallpaper/a_bird_on_a_branch.jpg"
else
    WALLPAPER="$HOME/.config/mango/wallpaper/shibainu.jpeg"
fi

swaybg -i "$WALLPAPER" -m fill >/dev/null 2>&1 &

waybar -c ~/.config/waybar/config.jsonc -s ~/.config/waybar/style.css >/dev/null 2>&1 &
