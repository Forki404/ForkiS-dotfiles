# Graphite Dots

Minimalist and simple dotfiles for Linux. A lightweight Hyprland setup built around a small set of tools: Hyprland, Hyprlock, Kitty, Fish, Waybar, Rofi, Wofi and Mako. No bloat, just a clean and fast desktop that is easy to read, tweak and make your own.

## Keybindings

`SUPER` is the Windows key.

### Hyprland

| Shortcut | Action |
| --- | --- |
| `SUPER + Q` | Open terminal (Kitty) |
| `SUPER + C` | Close active window |
| `SUPER + H` | Toggle screen-share protection for the active window |
| `SUPER + M` | Open power menu |
| `SUPER + L` | Lock screen (Hyprlock) |
| `SUPER + E` | Open file manager (Dolphin) |
| `SUPER + R` | Open app launcher (hyprlauncher) |
| `SUPER + A` | Open app launcher (Wofi) |
| `SUPER + Z` | Toggle floating window |
| `SUPER + P` | Toggle pseudo-tiling |
| `SUPER + J` | Toggle split (dwindle layout) |
| `SUPER + V` | Clipboard history (cliphist + Wofi) |
| `PRINT` | Screenshot an area to clipboard (grim + slurp) |
| `SUPER + ←/→/↑/↓` | Move focus between windows |
| `SUPER + 1…0` | Switch to workspace 1–10 |
| `SUPER + SHIFT + 1…0` | Move active window to workspace 1–10 |
| `SUPER + S` | Toggle special workspace `magic` |
| `SUPER + SHIFT + S` | Move active window to special workspace `magic` |
| `SUPER + scroll down/up` | Switch to next/previous workspace |
| `SUPER + left mouse drag` | Move window |
| `SUPER + right mouse drag` | Resize window |
| `ALT + SHIFT` | Switch keyboard layout (US/RU) |
| `3-finger horizontal swipe` | Switch workspace |
| `XF86AudioRaiseVolume` / `XF86AudioLowerVolume` | Volume up / down (5%) |
| `XF86AudioMute` | Mute output |
| `XF86AudioMicMute` | Mute microphone |
| `XF86MonBrightnessUp` / `XF86MonBrightnessDown` | Brightness up / down (5%) |
| `XF86AudioNext` / `XF86AudioPrev` | Next / previous track |
| `XF86AudioPlay` / `XF86AudioPause` | Play/pause |

### Waybar

| Shortcut | Action |
| --- | --- |
| Left click on volume | Open `pavucontrol` |
| Right click on volume | Open `pavucontrol` |
| Scroll on volume | Change volume by 5% |
| Left click on power icon | Open power menu |
| Left click on DND icon | Toggle Do Not Disturb |

## Installation

### Automatic installation (install.sh)

The repository includes an interactive installer that checks dependencies, can install missing packages and copies the configurations into `~/.config`.

1. Clone the repository:
   ```bash
   git clone https://github.com/Forki404/ForkiS-dotfiles.git
   ```
   or
   ```bash
   git clone https://github.com/Forki404/GraphiteDots
   ```
2. Make the installer executable and run it:
   ```bash
   cd ForkiS-dotfiles   # or GraphiteDots
   chmod +x install.sh
   ./install.sh
   ```
   If `sudo` is available, you will be asked for your password only when packages need to be installed.

What the installer does:

- Detects installed dependencies: Hyprland, Hyprlock, Kitty, Fish, Waybar, Rofi, Wofi and Mako.
- Detects the system package manager and can install missing packages.
- Offers a full installation or a manual selection of components.
- Copies the selected configurations into `~/.config`.
- Backs up existing configurations before replacing them (to `~/.config/.graphitedots-backup-<timestamp>`).
- Provides a menu with options: install dependencies, full installation, manual component selection and exit.

Supported package managers:

- **pacman** — Arch Linux, EndeavourOS, Manjaro
- **apt-get** — Debian, Ubuntu, Linux Mint
- **dnf** — Fedora, Nobara, CentOS Stream
- **zypper** — openSUSE Tumbleweed, openSUSE Leap, SLES
- **apk** — Alpine Linux, postmarketOS, Chimera Linux
- **xbps-install** — Void Linux

### Manual installation

1. Clone the repository:
   ```bash
   git clone https://github.com/Forki404/ForkiS-dotfiles.git
   ```
   or
   ```bash
   git clone https://github.com/Forki404/GraphiteDots
   ```
2. Copy all files and folders from the cloned repository into `~/.config/`.
3. Restart the corresponding applications or log out and log back in.

## Graphite Dots (русский)

Минималистичные и простые дотфайлы для Linux. Лёгкая конфигурация Hyprland, построенная вокруг небольшого набора инструментов: Hyprland, Hyprlock, Kitty, Fish, Waybar, Rofi, Wofi и Mako. Ничего лишнего — только чистый и быстрый рабочий стол, который легко читать, менять и подстраивать под себя.

## Сочетания клавиш

`SUPER` — клавиша Windows.

### Hyprland

| Сочетание | Действие |
| --- | --- |
| `SUPER + Q` | Открыть терминал (Kitty) |
| `SUPER + C` | Закрыть активное окно |
| `SUPER + H` | Включить/выключить защиту окна от показа экрана |
| `SUPER + M` | Открыть меню питания |
| `SUPER + L` | Заблокировать экран (Hyprlock) |
| `SUPER + E` | Открыть файловый менеджер (Dolphin) |
| `SUPER + R` | Открыть лаунчер приложений (hyprlauncher) |
| `SUPER + A` | Открыть лаунчер приложений (Wofi) |
| `SUPER + Z` | Переключить плавающее окно |
| `SUPER + P` | Переключить псевдотайлинг |
| `SUPER + J` | Переключить разделение (dwindle) |
| `SUPER + V` | История буфера обмена (cliphist + Wofi) |
| `PRINT` | Скриншот области в буфер обмена (grim + slurp) |
| `SUPER + ←/→/↑/↓` | Переместить фокус между окнами |
| `SUPER + 1…0` | Переключиться на рабочий стол 1–10 |
| `SUPER + SHIFT + 1…0` | Переместить активное окно на рабочий стол 1–10 |
| `SUPER + S` | Переключить специальный рабочий стол `magic` |
| `SUPER + SHIFT + S` | Переместить активное окно на специальный рабочий стол `magic` |
| `SUPER + прокрутка вниз/вверх` | Следующий/предыдущий рабочий стол |
| `SUPER + ЛКМ с перетаскиванием` | Переместить окно |
| `SUPER + ПКМ с перетаскиванием` | Изменить размер окна |
| `ALT + SHIFT` | Переключить раскладку клавиатуры (US/RU) |
| `Свайп тремя пальцами по горизонтали` | Переключить рабочий стол |
| `XF86AudioRaiseVolume` / `XF86AudioLowerVolume` | Громкость больше / меньше (5%) |
| `XF86AudioMute` | Выключить/включить звук |
| `XF86AudioMicMute` | Выключить/включить микрофон |
| `XF86MonBrightnessUp` / `XF86MonBrightnessDown` | Яркость больше / меньше (5%) |
| `XF86AudioNext` / `XF86AudioPrev` | Следующий / предыдущий трек |
| `XF86AudioPlay` / `XF86AudioPause` | Воспроизведение/пауза |

### Waybar

| Сочетание | Действие |
| --- | --- |
| ЛКМ по громкости | Открыть `pavucontrol` |
| ПКМ по громкости | Открыть `pavucontrol` |
| Прокрутка по громкости | Изменить громкость на 5% |
| ЛКМ по значку питания | Открыть меню питания |
| ЛКМ по значку DND | Включить/выключить режим «Не беспокоить» |

## Установка

### Автоматическая установка (install.sh)

В репозитории есть интерактивный установщик, который проверяет зависимости, может установить недостающие пакеты и копирует конфигурации в `~/.config`.

1. Клонируйте репозиторий:
   ```bash
   git clone https://github.com/Forki404/ForkiS-dotfiles.git
   ```
   или
   ```bash
   git clone https://github.com/Forki404/GraphiteDots
   ```
2. Сделайте установщик исполняемым и запустите его:
   ```bash
   cd ForkiS-dotfiles   # или GraphiteDots
   chmod +x install.sh
   ./install.sh
   ```
   Если доступен `sudo`, пароль будет запрошен только при необходимости установки пакетов.

Что делает установщик:

- Проверяет наличие зависимостей: Hyprland, Hyprlock, Kitty, Fish, Waybar, Rofi, Wofi и Mako.
- Определяет пакетный менеджер системы и может установить недостающие пакеты.
- Предлагает полную установку или ручной выбор компонентов.
- Копирует выбранные конфигурации в `~/.config`.
- Создаёт резервную копию существующих конфигураций перед их заменой (в `~/.config/.graphitedots-backup-<timestamp>`).
- Показывает меню с пунктами: установка зависимостей, полная установка, ручной выбор компонентов и выход.

Поддерживаемые пакетные менеджеры:

- **pacman** — Arch Linux, EndeavourOS, Manjaro
- **apt-get** — Debian, Ubuntu, Linux Mint
- **dnf** — Fedora, Nobara, CentOS Stream
- **zypper** — openSUSE Tumbleweed, openSUSE Leap, SLES
- **apk** — Alpine Linux, postmarketOS, Chimera Linux
- **xbps-install** — Void Linux

### Ручная установка

1. Клонируйте репозиторий:
   ```bash
   git clone https://github.com/Forki404/ForkiS-dotfiles.git
   ```
   или
   ```bash
   git clone https://github.com/Forki404/GraphiteDots
   ```
2. Скопируйте все файлы и папки из клонированного репозитория в `~/.config/`.
3. Перезапустите соответствующие приложения или выйдите из системы и войдите снова.
