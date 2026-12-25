![Banner de BlackArch OPS Dotfiles](<BlackArch OPS Dotfiles Repository.png>)

<h1 align="center">BlackArch OPS Dotfiles</h1>

<p align="center"><strong>BLACKARCH OPS | Investigación y análisis</strong></p>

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
  <img alt="Ghostty" src="https://img.shields.io/badge/Ghostty-101015?style=for-the-badge&amp;logoColor=E82127&amp;logo=ghostty">
  <img alt="Bash" src="https://img.shields.io/badge/Bash-101015?style=for-the-badge&amp;logo=gnubash&amp;logoColor=E82127">
  <img alt="tmux" src="https://img.shields.io/badge/tmux-101015?style=for-the-badge&amp;logo=tmux&amp;logoColor=E82127">
</p>

[English](README.md) · [Perfil de GitHub](https://github.com/Sylviomanuel-netizen)

Configuraciones de apariencia del escritorio y la terminal recuperadas del ThinkPad de BLACKARCH OPS. Este repositorio publica archivos de referencia, no un instalador automático.

> **PRIMERO LA PRESERVACIÓN:** Revisa y combina únicamente los ajustes que necesites. No sobrescribas tus configuraciones actuales ni interrumpas sesiones o escritorios activos.

## Capturas de pantalla

| Hyprland — Cyberpunk Yellow | Hyprland — espacio skull | Hyprland — cuadrícula de escritorio |
|:---:|:---:|:---:|
| ![Hyprland Cyberpunk Yellow](screenshots/hyprland-cyberpunk-yellow.png) | ![Hyprland skull workspace](screenshots/hyprland-skull-workspace.png) | ![Hyprland escritorio](screenshots/hyprland-desktop.jpg) |

| Hyprland — escritorio SOL ORIGINS | Hyprland — terminal con banner BLACKARCH OPS |
|:---:|:---:|
| ![Hyprland escritorio SOL ORIGINS](screenshots/hyprland-sol-origins-browser.jpg) | ![Hyprland terminal con banner](screenshots/hyprland-skull-banner.jpg) |

## Mapa de configuraciones

| **MÓDULO** | **ARCHIVO** | **FUNCIÓN** |
|:---|:---|:---|
| **01 / Hyprland** | [`hypr/`](hypr/) | Compositor Wayland, árbol de configuración Lua, atajos, reglas de ventana, hyprlock y hypridle |
| **02 / Waybar** | [`waybar/`](waybar/) | Temas, módulos y definiciones de color de la barra de estado |
| **03 / Quickshell** | [`quickshell/`](quickshell/) | Superficies de barra lateral, barra de estado, vista general y fondos de pantalla |
| **04 / SwayNC** | [`swaync/`](swaync/) | Demonio de notificaciones y temas del centro de control |
| **05 / Rofi** | [`rofi/`](rofi/) | Lanzador, selector de temas, portapapeles y menús de captura |
| **06 / Kitty** | [`kitty/`](kitty/) | Perfil de terminal y esquema de color |
| **07 / Fastfetch** | [`fastfetch/`](fastfetch/) | Diseño de información del sistema con logo ThinkPad y paleta BLACKARCH OPS |
| **08 / Wlogout, Walker, btop, matugen** | [`wlogout/`](wlogout/), [`walker/`](walker/), [`btop/`](btop/), [`matugen/`](matugen/) | Menú de energía, tema del lanzador, visor de procesos y tubería de colores |
| **09 / Ghostty** | [`ghostty/config`](ghostty/config) | Colores y opacidad de la terminal |
| **10 / XFCE Terminal** | [`xfce4/terminal/terminalrc`](xfce4/terminal/terminalrc) | Paleta y tipografía |
| **11 / Bash** | [`bash/prompt.sh`](bash/prompt.sh) | Prompt interactivo BLACKARCH OPS |
| **12 / tmux** | [`tmux/appearance.conf`](tmux/appearance.conf) | Bordes de paneles y barra de estado |

## Perfiles recuperados

| **PERFIL** | **CONFIGURACIÓN ORIGINAL** | **APARIENCIA** |
|:---|:---|:---|
| [Hyprland](hypr/) | `~/.config/hypr` | Árbol de configuración en Lua, diseño dwindle, 10px interior / 16px exterior, decoraciones con desenfoque y transparencia, bordes personalizados, hyprlock desbloqueado con huella |
| [Waybar](waybar/) | `~/.config/waybar` | Temas modulares de barra de estado: centro cristal negro y rojo y la variante Cyberpunk Yellow |
| [Quickshell](quickshell/) | `~/.config/quickshell` | Aplicaciones de barra lateral, barra de estado, vista general y fondos con un `CustomTheme` compartido |
| [SwayNC](swaync/) | `~/.config/swaync` | Tarjetas de notificación translúcidas y centro de control con paleta generada por matugen |
| [Rofi](rofi/) | `~/.config/rofi` | Lanzador, selector de temas, portapapeles y menús de captura |
| [Kitty](kitty/) | `~/.config/kitty` | Fondo negro, opacidad y fragmentos de color de matugen |
| [Fastfetch](fastfetch/) | `~/.config/fastfetch` | Diseño estilo neofetch, claves carbón, valores rojos, logo ThinkPad en chafa |
| [Wlogout](wlogout/) | `~/.config/wlogout` | Diseño y estilo del menú de energía |
| [Walker](walker/) | `~/.config/walker` | Tema y definiciones de color del lanzador |
| [btop](btop/) | `~/.config/btop` | Tema del visor de procesos |
| [matugen](matugen/) | `~/.config/matugen` | Configuración de derivación de color, plantillas y scripts post-hook |
| [Ghostty](ghostty/config) | `~/.config/ghostty/config` | Fondo negro con opacidad del 82 %, texto claro, cursor rojo y selección rojo oscuro |
| [XFCE Terminal](xfce4/terminal/terminalrc) | `~/.config/xfce4/terminal/terminalrc` | Fondo negro transparente, paleta personalizada de 16 colores y Liberation Mono 10 |
| [Prompt de Bash](bash/prompt.sh) | `~/.bashrc` | Directorio actual, último código de salida distinto de cero y entorno virtual activo |
| [Apariencia de tmux](tmux/appearance.conf) | `~/.tmux.conf` | Barra inferior, bordes oscuros y panel activo rojo |

Integra manualmente los ajustes que desees en tus archivos existentes. El fragmento de tmux contiene seis directivas observadas de apariencia y actualización.

## Probar el prompt y tmux sin reemplazar configuraciones

Desde una copia local del repositorio, inicia una sesión interactiva limpia de Bash:

```bash
bash --noprofile --norc -i
```

Dentro de esa sesión, ejecuta:

```bash
source ./bash/prompt.sh
false
true
exit
```

`false` permite comprobar el indicador `EXIT:1`; `true` lo elimina.

Para probar tmux de forma independiente, ejecuta `tmux -L ops-dotfiles-preview -f "$PWD/tmux/appearance.conf" new-session` usando un nombre de socket sin uso. Cierra esa sesión al terminar.

## Notas de Hyprland

El árbol de Hyprland está por capas: `hyprland.lua` carga `functions`, monitores, entrada, gestos, autostart, colores y los módulos `conf.*`, y luego carga opcionalmente `custom.lua` al final para que las personalizaciones locales ganen. El cambio de tema lo gestionan los scripts de temas de ML4W del autor (no incluidos en este repositorio) y el selector de Waybar en [`waybar/themeswitcher.sh`](waybar/themeswitcher.sh).

- `hypr/conf/windows/*.lua` contiene las variantes de borde (1–4px, inverso, cristal, transparente, gamemode y el borde Cyberpunk Yellow).
- `hypr/conf/decorations/*.lua` contiene redondeo, desenfoque y sombras.
- `hypr/conf/keybindings/` contiene el mapa de atajos.
- `hypr/hyprlock.conf` y `hypr/hypridle.conf` gestionan el bloqueo y la inactividad.
- `hypr/colors.conf` y `hypr/colors.lua` los genera matugen a partir del fondo actual.

## Nombres de temas XFCE

El ThinkPad informó `BlackArch-Obsidian-Red` para el tema GTK y `BlackArch-Matte` para las decoraciones de ventana xfwm4. Sus archivos aún no se han recuperado para publicación.


## Portafolio BLACKARCH OPS

[Perfil principal](https://github.com/Sylviomanuel-netizen) · [BlackArch-Android](https://github.com/Sylviomanuel-netizen/BlackArch-Android) · [RestlessOS-Moto-G-2025](https://github.com/Sylviomanuel-netizen/RestlessOS-Moto-G-2025) · [GrapheneOS-Installation-Guide](https://github.com/Sylviomanuel-netizen/GrapheneOS-Installation-Guide) · [GrapheneOS-Privacy-Guide](https://github.com/Sylviomanuel-netizen/GrapheneOS-Privacy-Guide.) · [Whonix-Installation-Guide](https://github.com/Sylviomanuel-netizen/Whonix-Installation-Guide) · [BlackArch-Installation-Guide](https://github.com/Sylviomanuel-netizen/BlackArch-Installation-Guide) · [BlackArch-LUKS-Encryption](https://github.com/Sylviomanuel-netizen/BlackArch-LUKS-Encryption)
