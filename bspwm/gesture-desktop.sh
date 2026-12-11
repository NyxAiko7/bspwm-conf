#!/bin/sh
# Переключение рабочего стола bspwm жестом.
# Вызывается из libinput-gestures, который может быть запущен в другой
# X-сессии (например, в MATE), поэтому перебираем все активные дисплеи.
# $1 = next | prev

case "$1" in
    next|prev) ;;
    *) exit 64 ;;
esac

for sock in /tmp/.X11-unix/X[0-9]*; do
    [ -S "$sock" ] || continue
    d=":${sock##*X}"
    DISPLAY="$d" bspc desktop -f "$1.local" >/dev/null 2>&1
done
