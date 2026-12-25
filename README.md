![BlackArch OPS Dotfiles Repository banner](<BlackArch OPS Dotfiles Repository.png>)

<h1 align="center">BlackArch OPS Dotfiles</h1>

<p align="center"><strong>BLACKARCH OPS | Research &amp; Investigation</strong></p>

<p align="center">
  <img alt="Linux" src="https://img.shields.io/badge/Linux-101015?style=for-the-badge&amp;logo=linux&amp;logoColor=E82127">
  <img alt="BlackArch" src="https://img.shields.io/badge/BlackArch-101015?style=for-the-badge&amp;logo=archlinux&amp;logoColor=E82127">
  <img alt="Hyprland" src="https://img.shields.io/badge/Hyprland-101015?style=for-the-badge&amp;logo=hyprland&amp;logoColor=E82127">
  <img alt="Waybar" src="https://img.shields.io/badge/Waybar-101015?style=for-the-badge&amp;logo=wayland&amp;logoColor=E82127">
  <img alt="Quickshell" src="https://img.shields.io/badge/Quickshell-101015?style=for-the-badge&amp;logo=qt&amp;logoColor=E82127">
  <img alt="SwayNC" src="https://img.shields.io/badge/SwayNC-101015?style=for-the-badge&amp;logo=sway&amp;logoColor=E82127">
  <br>
  <img alt="Rofi" src="https://img.shields.io/badge/Rofi-101015?style=for-the-badge&amp;logo=gnome&amp;logoColor=E82127">
  <img alt="Kitty" src="https://img.shields.io/badge/Kitty-101015?style=for-the-badge&amp;logo=kitty&amp;logoColor=E82127">
  <img alt="Fastfetch" src="https://img.shields.io/badge/Fastfetch-101015?style=for-the-badge&amp;logo=asciinema&amp;logoColor=E82127">
  <img alt="Ghostty" src="https://img.shields.io/badge/Ghostty-101015?style=for-the-badge&amp;logo=ghostty&amp;logoColor=E82127">
  <img alt="Bash" src="https://img.shields.io/badge/Bash-101015?style=for-the-badge&amp;logo=gnubash&amp;logoColor=E82127">
  <img alt="tmux" src="https://img.shields.io/badge/tmux-101015?style=for-the-badge&amp;logo=tmux&amp;logoColor=E82127">
</p>

[Español](README.es.md) · [GitHub profile](https://github.com/Sylviomanuel-netizen)

Terminal and desktop appearance profiles recovered from the BLACKARCH OPS ThinkPad.

> **PRESERVATION FIRST:** These are reference configurations. Review and merge only the settings you need. Do not overwrite your live dotfiles, active terminal sessions or desktop theme files.

## Screenshots

| Hyprland — Cyberpunk Yellow | Hyprland — skull workspace | Hyprland — desktop grid |
|:---:|:---:|:---:|
| ![Hyprland Cyberpunk Yellow](screenshots/hyprland-cyberpunk-yellow.png) | ![Hyprland skull workspace](screenshots/hyprland-skull-workspace.png) | ![Hyprland desktop](screenshots/hyprland-desktop.jpg) |

| Hyprland — SOL ORIGINS desktop | Hyprland — BLACKARCH OPS banner terminal |
|:---:|:---:|
| ![Hyprland SOL ORIGINS desktop](screenshots/hyprland-sol-origins-browser.jpg) | ![Hyprland skull banner terminal](screenshots/hyprland-skull-banner.jpg) |

## Configuration map

| **MODULE** | **FILE** | **PURPOSE** |
|:---|:---|:---|
| **01 / Hyprland** | [`hypr/`](hypr/) | Wayland compositor, Lua configuration tree, keybindings, window rules, hyprlock and hypridle |
| **02 / Waybar** | [`waybar/`](waybar/) | Status bar themes, modules and colour definitions |
| **03 / Quickshell** | [`quickshell/`](quickshell/) | Sidebar, status bar, overview and wallpaper shell surfaces |
| **04 / SwayNC** | [`swaync/`](swaync/) | Notification daemon and control centre themes |
| **05 / Rofi** | [`rofi/`](rofi/) | Launcher, theme selector, clipboard and screenshot menus |
| **06 / Kitty** | [`kitty/`](kitty/) | Terminal profile and colour scheme |
| **07 / Fastfetch** | [`fastfetch/`](fastfetch/) | System info layout with ThinkPad logo and BLACKARCH OPS palette |
| **08 / Wlogout, Walker, btop, matugen** | [`wlogout/`](wlogout/), [`walker/`](walker/), [`btop/`](btop/), [`matugen/`](matugen/) | Power menu, launcher theme, process viewer theme and colour template pipeline |
| **09 / Ghostty** | [`ghostty/config`](ghostty/config) | Terminal colour and opacity profile |
| **10 / XFCE Terminal** | [`xfce4/terminal/terminalrc`](xfce4/terminal/terminalrc) | Terminal palette and font settings |
| **11 / Bash** | [`bash/prompt.sh`](bash/prompt.sh) | Interactive BLACKARCH OPS prompt |
| **12 / tmux** | [`tmux/appearance.conf`](tmux/appearance.conf) | Pane borders and status-bar appearance |

## Profiles recovered

| Profile | Live configuration | Appearance |
|---|---|---|
| [Hyprland](hypr/) | `~/.config/hypr` | Lua-first configuration tree, dwindle layout, 10px inner / 16px outer gaps, blurred translucent decorations, custom borders, fingerprint-unlocked hyprlock |
| [Waybar](waybar/) | `~/.config/waybar` | Modular status bar themes including the black-and-red glass centre and the Cyberpunk Yellow variant |
| [Quickshell](quickshell/) | `~/.config/quickshell` | Sidebar, status bar, overview and wallpaper apps driven by a shared `CustomTheme` |
| [SwayNC](swaync/) | `~/.config/swaync` | Translucent notification cards and control centre, matugen-driven palette |
| [Rofi](rofi/) | `~/.config/rofi` | Launcher, theme switcher, clipboard and screenshot menus |
| [Kitty](kitty/) | `~/.config/kitty` | Black background, opacity and matugen colour fragments |
| [Fastfetch](fastfetch/) | `~/.config/fastfetch` | Neofetch-style layout, charcoal keys, red values, chafa ThinkPad logo |
| [Wlogout](wlogout/) | `~/.config/wlogout` | Power menu layout and styling |
| [Walker](walker/) | `~/.config/walker` | Launcher theme and colour definitions |
| [btop](btop/) | `~/.config/btop` | Process viewer theme |
| [matugen](matugen/) | `~/.config/matugen` | Colour derivation config, templates and post-hook scripts |
| [Ghostty](ghostty/config) | `~/.config/ghostty/config` | Black background at 82% opacity, light text, red cursor and dark-red selection |
| [XFCE Terminal](xfce4/terminal/terminalrc) | `~/.config/xfce4/terminal/terminalrc` | Transparent black background, custom 16-colour palette and Liberation Mono 10 |
| [Bash prompt](bash/prompt.sh) | `~/.bashrc` | Working directory, last nonzero exit status and active virtual environment |
| [tmux appearance](tmux/appearance.conf) | `~/.tmux.conf` | Bottom status bar, dark borders and a red active pane |

Merge the settings you want into your existing configuration. The tmux fragment contains the six observed styling and refresh directives.

## Try the prompt and tmux profile

From the checkout, start a clean interactive Bash with `bash --noprofile --norc -i`, then run `source ./bash/prompt.sh`. Run `false` to display `EXIT:1`, then `true` to clear it. Run `exit` to leave the preview. The portable prompt uses Bash 5.1+ with the default `promptvars` setting. It keeps existing prompt hooks; a later hook that sets PS1 can override the display. The original ThinkPad hook also appends history. History policy stays in the user's own shell configuration.

To preview tmux independently from the checkout, run `tmux -L ops-dotfiles-preview -f "$PWD/tmux/appearance.conf" new-session` using an unused socket name. Exit that session when finished.

## Hyprland notes

The Hyprland tree is layered: `hyprland.lua` requires `functions`, monitors, input, gestures, autostart, colours and the `conf.*` modules, then optionally loads `custom.lua` last so local overrides win. Theme switching is handled by the owner's ML4W theme scripts (not included in this repository) and the Waybar theme switcher in [`waybar/themeswitcher.sh`](waybar/themeswitcher.sh).

- `hypr/conf/windows/*.lua` holds the border variants (1–4px, reverse, glass, transparent, gamemode, and the Cyberpunk Yellow border).
- `hypr/conf/decorations/*.lua` holds rounding, blur and shadow variants.
- `hypr/conf/keybindings/` holds the keybinding map.
- `hypr/hyprlock.conf` and `hypr/hypridle.conf` cover lock screen and idle behaviour.
- `hypr/colors.conf` and `hypr/colors.lua` are generated by matugen from the current wallpaper; the Cyberpunk Yellow palette and the BLACKARCH OPS black-and-red accents are applied through the theme scripts.

Commands worth knowing:

```bash
hyprctl reload        # reload configuration
hyprctl clients       # list open windows
hyprctl monitors      # list displays
```

## XFCE theme names

The ThinkPad reported `BlackArch-Obsidian-Red` for its GTK theme and `BlackArch-Matte` for xfwm4 window decorations. Their theme files have not been recovered for publication.


## BLACKARCH OPS portfolio

[Main profile](https://github.com/Sylviomanuel-netizen) · [BlackArch-Android](https://github.com/Sylviomanuel-netizen/BlackArch-Android) · [RestlessOS-Moto-G-2025](https://github.com/Sylviomanuel-netizen/RestlessOS-Moto-G-2025) · [GrapheneOS-Installation-Guide](https://github.com/Sylviomanuel-netizen/GrapheneOS-Installation-Guide) · [GrapheneOS-Privacy-Guide](https://github.com/Sylviomanuel-netizen/GrapheneOS-Privacy-Guide.) · [Whonix-Installation-Guide](https://github.com/Sylviomanuel-netizen/Whonix-Installation-Guide) · [BlackArch-Installation-Guide](https://github.com/Sylviomanuel-netizen/BlackArch-Installation-Guide) · [BlackArch-LUKS-Encryption](https://github.com/Sylviomanuel-netizen/BlackArch-LUKS-Encryption)
