#!/bin/sh
# Включить / выключить тачпад.

TP_ID=$(xinput list --short 2>/dev/null \
    | grep -i 'touchpad' \
    | grep -o 'id=[0-9]*' \
    | head -n1 \
    | cut -d= -f2)

[ -z "$TP_ID" ] && exit 1

state=$(xinput list-props "$TP_ID" 2>/dev/null \
    | sed -n 's/.*Device Enabled ([0-9]*):[[:space:]]*//p' \
    | head -n1)

if [ "$state" = "1" ]; then
    xinput disable "$TP_ID"
    notify-send -t 2000 "Тачпад" "Отключён" >/dev/null 2>&1
else
    "$HOME/.config/bspwm/touchpad.sh"
    notify-send -t 2000 "Тачпад" "Включён" >/dev/null 2>&1
fi
