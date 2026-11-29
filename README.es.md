![Banner de BlackArch OPS Dotfiles](<BlackArch OPS Dotfiles Repository.png>)

<h1 align="center">BlackArch OPS Dotfiles</h1>

<p align="center"><strong>BLACKARCH OPS | Investigación y análisis</strong></p>

<p align="center">
  <img alt="Linux" src="https://img.shields.io/badge/Linux-101015?style=for-the-badge&amp;logo=linux&amp;logoColor=E82127">
  <img alt="BlackArch" src="https://img.shields.io/badge/BlackArch-101015?style=for-the-badge&amp;logo=archlinux&amp;logoColor=E82127">
  <img alt="XFCE" src="https://img.shields.io/badge/XFCE-101015?style=for-the-badge&amp;logo=xfce&amp;logoColor=E82127">
  <img alt="Ghostty" src="https://img.shields.io/badge/Ghostty-101015?style=for-the-badge&amp;logoColor=E82127&amp;logo=ghostty">
  <img alt="Bash" src="https://img.shields.io/badge/Bash-101015?style=for-the-badge&amp;logo=gnubash&amp;logoColor=E82127">
  <img alt="tmux" src="https://img.shields.io/badge/tmux-101015?style=for-the-badge&amp;logo=tmux&amp;logoColor=E82127">
</p>

[English](README.md) · [Perfil de GitHub](https://github.com/Sylviomanuel-netizen)

Configuraciones de apariencia de terminal recuperadas del ThinkPad de BLACKARCH OPS. Este repositorio publica archivos de referencia, no un instalador automático.

> **PRIMERO LA PRESERVACIÓN:** Revisa y combina únicamente los ajustes que necesites. No sobrescribas tus configuraciones actuales ni interrumpas sesiones o escritorios activos.

## Mapa de configuraciones

| **MÓDULO** | **ARCHIVO** | **FUNCIÓN** |
|:---|:---|:---|
| **01 / Ghostty** | [`ghostty/config`](ghostty/config) | Colores y opacidad de la terminal |
| **02 / XFCE Terminal** | [`xfce4/terminal/terminalrc`](xfce4/terminal/terminalrc) | Paleta y tipografía |
| **03 / Bash** | [`bash/prompt.sh`](bash/prompt.sh) | Prompt interactivo BLACKARCH OPS |
| **04 / tmux** | [`tmux/appearance.conf`](tmux/appearance.conf) | Bordes de paneles y barra de estado |

## Perfiles recuperados

| **PERFIL** | **CONFIGURACIÓN ORIGINAL** | **APARIENCIA** |
|:---|:---|:---|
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

`false` permite comprobar el indicador `EXIT:1`; `true` lo elimina. El prompt requiere Bash 5.1 o posterior y el ajuste predeterminado `promptvars`. Conserva los hooks existentes, aunque un hook posterior que modifique `PS1` puede sustituir el aspecto. La política del historial permanece en la configuración personal del usuario.

Para previsualizar tmux con un socket independiente, desde la copia local ejecuta:

```bash
tmux -L ops-dotfiles-preview -f "$PWD/tmux/appearance.conf" new-session
```

Cierra la sesión de prueba cuando termines.

## Nombres de temas XFCE

El ThinkPad registró `BlackArch-Obsidian-Red` como tema GTK y `BlackArch-Matte` como decoración de ventanas de xfwm4. **Los archivos originales de esos temas todavía no se han recuperado para publicarlos.** Este repositorio no debe presentarse como un paquete completo de temas XFCE.

## Portafolio BLACKARCH OPS

[Perfil principal](https://github.com/Sylviomanuel-netizen) · [BlackArch Android](https://github.com/Sylviomanuel-netizen/BlackArch-Android) · [RestlessOS Moto G 2025](https://github.com/Sylviomanuel-netizen/RestlessOS-Moto-G-2025) · [GrapheneOS Installation Guide](https://github.com/Sylviomanuel-netizen/GrapheneOS-Installation-Guide) · [GrapheneOS Privacy Guide](https://github.com/Sylviomanuel-netizen/GrapheneOS-Privacy-Guide.) · [Whonix Installation Guide](https://github.com/Sylviomanuel-netizen/Whonix-Installation-Guide) · [BlackArch Installation Guide](https://github.com/Sylviomanuel-netizen/BlackArch-Installation-Guide) · [BlackArch LUKS Encryption](https://github.com/Sylviomanuel-netizen/BlackArch-LUKS-Encryption) · [Tails Encrypted Persistence](https://github.com/Sylviomanuel-netizen/Tails-Encrypted-Persistence)
