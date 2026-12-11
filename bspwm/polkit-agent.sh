#!/bin/sh
# Агент аутентификации polkit для bspwm.
# Запускает первый доступный агент, если в этой X-сессии его ещё нет.

running_here() {
    for pid in $(pgrep -f "$1" 2>/dev/null); do
        [ "$pid" = "$$" ] && continue
        [ -r "/proc/$pid/environ" ] || continue
        tr '\0' '\n' < "/proc/$pid/environ" 2>/dev/null \
            | grep -qx "DISPLAY=$DISPLAY" && return 0
    done
    return 1
}

if running_here '[p]olkit-mate-authentication-agent-1' || \
   running_here '[x]fce-polkit'; then
    exit 0
fi

for agent in \
    /usr/libexec/polkit-mate-authentication-agent-1 \
    /usr/libexec/xfce-polkit
do
    if [ -x "$agent" ]; then
        setsid "$agent" >/tmp/polkit-agent.log 2>&1 &
        exit 0
    fi
done

echo "polkit-agent.sh: agent not found" >&2
exit 1
