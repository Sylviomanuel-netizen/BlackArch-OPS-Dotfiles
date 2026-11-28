![BlackArch OPS Dotfiles Repository banner](<BlackArch OPS Dotfiles Repository.png>)

<h1 align="center">BlackArch OPS Dotfiles</h1>

<p align="center"><strong>BLACKARCH OPS | Research &amp; Investigation</strong></p>

<p align="center">
  <img alt="Linux" src="https://img.shields.io/badge/Linux-101015?style=for-the-badge&amp;logo=linux&amp;logoColor=E82127">
  <img alt="BlackArch" src="https://img.shields.io/badge/BlackArch-101015?style=for-the-badge&amp;logo=archlinux&amp;logoColor=E82127">
  <img alt="XFCE" src="https://img.shields.io/badge/XFCE-101015?style=for-the-badge&amp;logo=xfce&amp;logoColor=E82127">
  <img alt="Ghostty" src="https://img.shields.io/badge/Ghostty-101015?style=for-the-badge&amp;logo=ghostty&amp;logoColor=E82127">
  <img alt="Bash" src="https://img.shields.io/badge/Bash-101015?style=for-the-badge&amp;logo=gnubash&amp;logoColor=E82127">
  <img alt="tmux" src="https://img.shields.io/badge/tmux-101015?style=for-the-badge&amp;logo=tmux&amp;logoColor=E82127">
</p>

[Español](README.es.md) · [GitHub profile](https://github.com/Sylviomanuel-netizen)

Terminal appearance profiles recovered from the BLACKARCH OPS ThinkPad.

> **PRESERVATION FIRST:** These are reference configurations. Review and merge only the settings you need. Do not overwrite your live dotfiles, active terminal sessions or desktop theme files.

## Configuration map

| **MODULE** | **FILE** | **PURPOSE** |
|:---|:---|:---|
| **01 / Ghostty** | [`ghostty/config`](ghostty/config) | Terminal color and opacity profile |
| **02 / XFCE Terminal** | [`xfce4/terminal/terminalrc`](xfce4/terminal/terminalrc) | Terminal palette and font settings |
| **03 / Bash** | [`bash/prompt.sh`](bash/prompt.sh) | Interactive BLACKARCH OPS prompt |
| **04 / tmux** | [`tmux/appearance.conf`](tmux/appearance.conf) | Pane borders and status-bar appearance |



| Profile | Live configuration | Appearance |
|---|---|---|
| [Ghostty](ghostty/config) | `~/.config/ghostty/config` | Black background at 82% opacity, light text, red cursor and dark-red selection |
| [XFCE Terminal](xfce4/terminal/terminalrc) | `~/.config/xfce4/terminal/terminalrc` | Transparent black background, custom 16-color palette and Liberation Mono 10 |
| [Bash prompt](bash/prompt.sh) | `~/.bashrc` | Working directory, last nonzero exit status and active virtual environment |
| [tmux appearance](tmux/appearance.conf) | `~/.tmux.conf` | Bottom status bar, dark borders and a red active pane |

Merge the settings you want into your existing configuration. The tmux fragment contains the six observed styling and refresh directives.

## Try the prompt and tmux profile

From the checkout, start a clean interactive Bash with `bash --noprofile --norc -i`, then run `source ./bash/prompt.sh`. Run `false` to display `EXIT:1`, then `true` to clear it. Run `exit` to leave the preview. The portable prompt uses Bash 5.1+ with the default `promptvars` setting. It keeps existing prompt hooks; a later hook that sets PS1 can override the display. The original ThinkPad hook also appends history. History policy stays in the user's own shell configuration.

To preview tmux independently from the checkout, run `tmux -L ops-dotfiles-preview -f "$PWD/tmux/appearance.conf" new-session` using an unused socket name. Exit that session when finished.

## XFCE theme names

The ThinkPad reported `BlackArch-Obsidian-Red` for its GTK theme and `BlackArch-Matte` for xfwm4 window decorations. Their theme files have not been recovered for publication.


## BLACKARCH OPS portfolio

[Main profile](https://github.com/Sylviomanuel-netizen) · [BlackArch-Android](https://github.com/Sylviomanuel-netizen/BlackArch-Android) · [RestlessOS-Moto-G-2025](https://github.com/Sylviomanuel-netizen/RestlessOS-Moto-G-2025) · [GrapheneOS-Installation-Guide](https://github.com/Sylviomanuel-netizen/GrapheneOS-Installation-Guide) · [GrapheneOS-Privacy-Guide](https://github.com/Sylviomanuel-netizen/GrapheneOS-Privacy-Guide.) · [Whonix-Installation-Guide](https://github.com/Sylviomanuel-netizen/Whonix-Installation-Guide) · [BlackArch-Installation-Guide](https://github.com/Sylviomanuel-netizen/BlackArch-Installation-Guide) · [BlackArch-LUKS-Encryption](https://github.com/Sylviomanuel-netizen/BlackArch-LUKS-Encryption)
