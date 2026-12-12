# bspwm-conf

Personal dotfiles for my BSPWM setup on Artix Linux.

![Desktop screenshot](./desktop.png)

## Overview

| Component      | App |
|----------------|-----|
| OS             | [Artix Linux](https://artixlinux.org/) |
| Window Manager | [BSPWM](https://github.com/baskerville/bspwm) |
| Hotkeys        | [sxhkd](https://github.com/baskerville/sxhkd) |
| Bar            | [Polybar](https://github.com/polybar/polybar) |
| Compositor     | [Picom](https://github.com/yshui/picom) |
| Terminal       | [Alacritty](https://github.com/alacritty/alacritty) |
| Launcher       | [Rofi](https://github.com/davatorium/rofi) |
| Shell          | [Fish](https://fishshell.com/) |

## Structure

```text
bspwm/     - bspwmrc and helper scripts (touchpad, gestures, polkit agent)
sxhkd/     - keyboard shortcuts
polybar/   - bar config and launch script
picom/     - compositor settings
rofi/      - launcher themes and config
```

## Installation

```bash
git clone https://github.com/NyxAiko7/bspwm-conf.git
cd bspwm-conf
./install.sh
```

The script copies configs into `~/.config` and creates a timestamped backup of existing `bspwm`, `sxhkd`, `polybar`, `picom`, and `rofi` directories before overwriting.

## Screenshot

The screenshot above was taken on an empty workspace.
