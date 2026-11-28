![BlackArch OPS Dotfiles Repository banner](<BlackArch OPS Dotfiles Repository.png>)

# BlackArch OPS Dotfiles

Terminal appearance profiles recovered from the BLACKARCH OPS ThinkPad.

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
