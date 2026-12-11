#!/bin/sh
# Настройка тачпада для bspwm (X11).
# Работает и с synaptics, и с libinput — что окажется загружено.

# Ждём, пока X-сервер зарегистрирует устройство.
TP_ID=""
i=0
while [ "$i" -lt 25 ]; do
    TP_ID=$(xinput list --short 2>/dev/null \
        | grep -i 'touchpad' \
        | grep -o 'id=[0-9]*' \
        | head -n1 \
        | cut -d= -f2)
    [ -n "$TP_ID" ] && break
    sleep 0.2
    i=$((i + 1))
done

if [ -z "$TP_ID" ]; then
    echo "touchpad.sh: touchpad not found" >&2
    exit 1
fi

# Устройство могло быть выключено (например, горячей клавишей).
xinput enable "$TP_ID" 2>/dev/null

props=$(xinput list-props "$TP_ID" 2>/dev/null)

if echo "$props" | grep -q 'Synaptics'; then
    # --- synaptics ---------------------------------------------------------
    # 1 палец = ЛКМ, 2 пальца = ПКМ, 3 пальца = СКМ
    xinput set-prop "$TP_ID" "Synaptics Tap Action" 0 0 0 0 1 3 2 2>/dev/null
    xinput set-prop "$TP_ID" "Synaptics Click Action" 1 3 2 2>/dev/null

    # Двухпальцевый скролл (вертикальный и горизонтальный)
    xinput set-prop "$TP_ID" "Synaptics Two-Finger Scrolling" 1 1 2>/dev/null
    xinput set-prop "$TP_ID" "Synaptics Scrolling Distance" 34 34 2>/dev/null

    # Защита от касаний ладонью
    xinput set-prop "$TP_ID" "Synaptics Palm Detection" 1 2>/dev/null
    xinput set-prop "$TP_ID" "Synaptics Palm Dimensions" 10 200 2>/dev/null

    # На всякий случай снимаем программное отключение драйвера
    xinput set-prop "$TP_ID" "Synaptics Off" 0 2>/dev/null

    # Natural scrolling: раскомментируйте строку ниже
    # xinput set-prop "$TP_ID" "Synaptics Scrolling Distance" -34 -34 2>/dev/null

elif echo "$props" | grep -q 'libinput'; then
    # --- libinput ----------------------------------------------------------
    xinput set-prop "$TP_ID" "libinput Tapping Enabled" 1 2>/dev/null
    xinput set-prop "$TP_ID" "libinput Tapping Drag Enabled" 1 2>/dev/null
    xinput set-prop "$TP_ID" "libinput Disable While Typing Enabled" 1 2>/dev/null
    xinput set-prop "$TP_ID" "libinput Natural Scrolling Enabled" 0 2>/dev/null
    xinput set-prop "$TP_ID" "libinput Accel Speed" 0.2 2>/dev/null
    xinput set-prop "$TP_ID" "libinput Click Method Enabled" 1 0 2>/dev/null
    xinput set-prop "$TP_ID" "libinput Scroll Method Enabled" 1 0 0 2>/dev/null
fi

# Проверка для лога
xinput list-props "$TP_ID" 2>/dev/null | grep -E 'Device Enabled|Synaptics (Tap Action|Two-Finger Scrolling|Palm Detection)' >&2
