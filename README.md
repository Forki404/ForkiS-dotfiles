# Graphite Dotfiles

My personal Linux configuration files (dotfiles).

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

- Detects installed dependencies: Hyprland, Hyprlock, Kitty, Fish, Waybar, Rofi and Wofi.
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

## Graphite Dotfiles (русский)

Мои личные конфигурационные файлы для Linux.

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

- Проверяет наличие зависимостей: Hyprland, Hyprlock, Kitty, Fish, Waybar, Rofi и Wofi.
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
