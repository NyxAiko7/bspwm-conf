#!/bin/sh

# Перезапуск polybar на всех подключённых мониторах.
pkill -x polybar 2>/dev/null
while pgrep -x polybar >/dev/null 2>&1; do
    sleep 0.1
done

for m in $(polybar --list-monitors | cut -d: -f1); do
    MONITOR="$m" polybar -q --reload main >"/tmp/polybar-$m.log" 2>&1 &
done
