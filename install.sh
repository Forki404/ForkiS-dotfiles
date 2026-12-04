#!/usr/bin/env bash
# GraphiteDots installer
# Supports repositories with either a .config/ directory or config folders
# placed directly in the repository root.

set -Eeuo pipefail

# -----------------------------------------------------------------------------
# Colors and paths
# -----------------------------------------------------------------------------
BLUE=$'\033[38;2;55;125;220m' # rgb(55, 125, 220)
GREEN=$'\033[38;2;80;200;120m'
RED=$'\033[38;2;235;90;90m'
YELLOW=$'\033[38;2;235;190;80m'
DIM=$'\033[2m'
BOLD=$'\033[1m'
RESET=$'\033[0m'

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$HOME/.config"

# Prefer a dedicated .config directory. Otherwise, treat config folders in the
# repository root as the source, excluding common project/documentation folders.
if [[ -d "$SCRIPT_DIR/.config" ]]; then
    CONFIG_SOURCE="$SCRIPT_DIR/.config"
    CONFIG_SOURCE_MODE=".config directory"
else
    CONFIG_SOURCE="$SCRIPT_DIR"
    CONFIG_SOURCE_MODE="repository root"
fi

CONFIG_ITEMS=()
SELECTED_ITEMS=()
MISSING_APPS=()
PKG_MANAGER=""
PKG_MANAGER_LABEL=""
BACKUP_DIR=""

APP_IDS=(hyprland hyprlock kitty fish waybar rofi wofi mako)
APP_LABELS=(Hyprland Hyprlock Kitty Fish Waybar Rofi Wofi Mako)

# -----------------------------------------------------------------------------
# Large title
# -----------------------------------------------------------------------------
get_glyph() {
    case "$1" in
        G) GLYPH=(' ███ ' '█    ' '█ ██ ' '█  █ ' ' ███ ') ;;
        R) GLYPH=('████ ' '█   █' '████ ' '█ █  ' '█  ██') ;;
        A) GLYPH=(' ███ ' '█   █' '█████' '█   █' '█   █') ;;
        P) GLYPH=('████ ' '█   █' '████ ' '█    ' '█    ') ;;
        H) GLYPH=('█   █' '█   █' '█████' '█   █' '█   █') ;;
        I) GLYPH=('█████' '  █  ' '  █  ' '  █  ' '█████') ;;
        T) GLYPH=('█████' '  █  ' '  █  ' '  █  ' '  █  ') ;;
        E) GLYPH=('█████' '█    ' '████ ' '█    ' '█████') ;;
        D) GLYPH=('████ ' '█   █' '█   █' '█   █' '████ ') ;;
        O) GLYPH=(' ███ ' '█   █' '█   █' '█   █' ' ███ ') ;;
        S) GLYPH=(' ████' '█    ' ' ███ ' '    █' '████ ') ;;
        N) GLYPH=('█   █' '██  █' '█ █ █' '█  ██' '█   █') ;;
        L) GLYPH=('█    ' '█    ' '█    ' '█    ' '█████') ;;
        *) GLYPH=('     ' '     ' '     ' '     ' '     ') ;;
    esac
}

print_big_text() {
    local text="$1"
    local row i char

    for ((row = 0; row < 5; row++)); do
        for ((i = 0; i < ${#text}; i++)); do
            char="${text:i:1}"
            if [[ "$char" == " " ]]; then
                printf '   '
            else
                get_glyph "$char"
                printf '%s  ' "${GLYPH[$row]}"
            fi
        done
        printf '\n'
    done
}

print_header() {
    printf '\n%s' "$BLUE"
    print_big_text 'GRAPHITE DOTS'
    printf '\n'
    print_big_text 'INSTALLER'
    printf '%s\n' "$RESET"
    printf '%sGraphiteDots configuration installer%s\n' "$BOLD" "$RESET"
    printf '%s────────────────────────────────────────────────────────%s\n\n' "$BLUE" "$RESET"
}

clear_screen() {
    if command -v clear >/dev/null 2>&1; then
        clear 2>/dev/null || printf '\033[2J\033[H'
    else
        printf '\033[2J\033[H'
    fi
}

# -----------------------------------------------------------------------------
# Detect config entries
# -----------------------------------------------------------------------------
load_config_items() {
    local path name
    CONFIG_ITEMS=()

    shopt -s nullglob dotglob
    for path in "$CONFIG_SOURCE"/*; do
        [[ -e "$path" || -L "$path" ]] || continue
        name="${path##*/}"

        # When configs are stored in the repository root, skip project files
        # and non-configuration folders. In .config/ mode, include its entries.
        if [[ "$CONFIG_SOURCE_MODE" == "repository root" ]]; then
            case "$name" in
                .git|.github|.gitlab|.vscode|.idea|.gitignore|.gitattributes|.gitmodules|\
                README|README.*|LICENSE|LICENSE.*|COPYING|CONTRIBUTING*|CHANGELOG*|\
                install.sh|assets|docs|documentation|scripts|wallpapers|screenshots|\
                previews|examples|tests|test|.editorconfig)
                    continue
                    ;;
            esac
        fi

        CONFIG_ITEMS+=("$name")
    done
    shopt -u nullglob dotglob
}

# -----------------------------------------------------------------------------
# Dependency and package manager detection
# -----------------------------------------------------------------------------
app_is_installed() {
    case "$1" in
        hyprland)
            command -v Hyprland >/dev/null 2>&1 || command -v hyprland >/dev/null 2>&1
            ;;
        hyprlock|kitty|fish|waybar|rofi|wofi|mako)
            command -v "$1" >/dev/null 2>&1
            ;;
        *)
            return 1
            ;;
    esac
}

detect_package_manager() {
    PKG_MANAGER=""
    PKG_MANAGER_LABEL=""

    if command -v pacman >/dev/null 2>&1; then
        PKG_MANAGER="pacman"
        PKG_MANAGER_LABEL="pacman"
    elif command -v apt-get >/dev/null 2>&1; then
        PKG_MANAGER="apt"
        PKG_MANAGER_LABEL="apt-get"
    elif command -v dnf >/dev/null 2>&1; then
        PKG_MANAGER="dnf"
        PKG_MANAGER_LABEL="dnf"
    elif command -v zypper >/dev/null 2>&1; then
        PKG_MANAGER="zypper"
        PKG_MANAGER_LABEL="zypper"
    elif command -v apk >/dev/null 2>&1; then
        PKG_MANAGER="apk"
        PKG_MANAGER_LABEL="apk"
    elif command -v xbps-install >/dev/null 2>&1; then
        PKG_MANAGER="xbps"
        PKG_MANAGER_LABEL="xbps-install"
    fi
}

collect_missing_dependencies() {
    local app
    MISSING_APPS=()
    for app in "${APP_IDS[@]}"; do
        if ! app_is_installed "$app"; then
            MISSING_APPS+=("$app")
        fi
    done
}

show_system_status() {
    local i app label

    printf '%s[ System dependencies ]%s\n' "$BOLD" "$RESET"
    for i in "${!APP_IDS[@]}"; do
        app="${APP_IDS[$i]}"
        label="${APP_LABELS[$i]}"
        if app_is_installed "$app"; then
            printf '  %s[✓]%-3s%s %s\n' "$GREEN" '' "$RESET" "$label"
        else
            printf '  %s[✗]%-3s%s %s\n' "$RED" '' "$RESET" "$label"
        fi
    done

    detect_package_manager
    printf '\n%s[ Package manager ]%s\n' "$BOLD" "$RESET"
    if [[ -n "$PKG_MANAGER_LABEL" ]]; then
        printf '  %s[✓]%s %s\n' "$GREEN" "$RESET" "$PKG_MANAGER_LABEL"
    else
        printf '  %s[✗]%s No supported package manager found\n' "$RED" "$RESET"
    fi

    printf '\n%s[ Configuration source ]%s\n' "$BOLD" "$RESET"
    printf '  %s\n' "$CONFIG_SOURCE"
    printf '  %sDetected entries: %d%s\n' "$DIM" "${#CONFIG_ITEMS[@]}" "$RESET"
    if ((${#CONFIG_ITEMS[@]} == 0)); then
        printf '  %sNo configuration entries were detected.%s\n' "$YELLOW" "$RESET"
    fi
    printf '\n'
}

show_dashboard() {
    clear_screen
    print_header
    show_system_status
    printf '%s[ Main menu ]%s\n' "$BOLD" "$RESET"
    printf '  [1] Install dependencies\n'
    printf '  [2] Full installation\n'
    printf '  [3] Choose components manually\n'
    printf '  [4] Exit\n\n'
}

# -----------------------------------------------------------------------------
# Prompts and privileged package installation
# -----------------------------------------------------------------------------
confirm_default_yes() {
    local question="$1"
    local answer

    while true; do
        printf '%s [Y/n]: ' "$question"
        read -r answer || return 1
        case "$answer" in
            ''|Y|y|Yes|YES|yes)
                return 0
                ;;
            N|n|No|NO|no)
                return 1
                ;;
            *)
                printf '%sPlease answer Y or n.%s\n' "$YELLOW" "$RESET"
                ;;
        esac
    done
}

run_privileged() {
    if ((EUID == 0)); then
        "$@"
    else
        sudo "$@"
    fi
}

package_name_for() {
    # Most package names are shared by the supported package managers.
    # Hyprland/Hyprlock may not be available in every distro's enabled repos.
    case "$1:$PKG_MANAGER" in
        mako:apt)
            # Debian/Ubuntu ship the notification daemon as mako-notifier.
            printf '%s' "mako-notifier"
            ;;
        *)
            printf '%s' "$1"
            ;;
    esac
}

install_dependencies() {
    local app
    local -a packages=()

    collect_missing_dependencies

    if ((${#MISSING_APPS[@]} == 0)); then
        printf '%sAll checked dependencies are already installed.%s\n' "$GREEN" "$RESET"
        return
    fi

    if [[ -z "$PKG_MANAGER" ]]; then
        detect_package_manager
    fi
    if [[ -z "$PKG_MANAGER" ]]; then
        printf '%sCannot install dependencies: no supported package manager was found.%s\n' "$RED" "$RESET"
        return
    fi

    printf '\nMissing dependencies:\n'
    for app in "${MISSING_APPS[@]}"; do
        printf '  - %s (%s)\n' "$app" "$(package_name_for "$app")"
        packages+=("$(package_name_for "$app")")
    done
    printf '\nPackage manager: %s\n' "$PKG_MANAGER_LABEL"

    if ! confirm_default_yes "Do you want to install the missing packages now?"; then
        printf '%sDependency installation cancelled.%s\n' "$YELLOW" "$RESET"
        return
    fi

    if ((EUID != 0)); then
        if ! command -v sudo >/dev/null 2>&1; then
            printf '%sError: sudo is not installed. Run the installer as root or install sudo first.%s\n' "$RED" "$RESET"
            return
        fi
        printf '\n%sAdministrator privileges are required. sudo may ask for your password.%s\n' "$YELLOW" "$RESET"
        if ! sudo -v; then
            printf '%sCould not obtain administrator privileges.%s\n' "$RED" "$RESET"
            return
        fi
    fi

    printf '\nInstalling dependencies...\n'
    local install_status=0
    case "$PKG_MANAGER" in
        pacman)
            run_privileged pacman -S --needed "${packages[@]}" || install_status=$?
            ;;
        apt)
            run_privileged apt-get install "${packages[@]}" || install_status=$?
            ;;
        dnf)
            run_privileged dnf install "${packages[@]}" || install_status=$?
            ;;
        zypper)
            run_privileged zypper install "${packages[@]}" || install_status=$?
            ;;
        apk)
            run_privileged apk add "${packages[@]}" || install_status=$?
            ;;
        xbps)
            run_privileged xbps-install "${packages[@]}" || install_status=$?
            ;;
        *)
            printf '%sUnsupported package manager.%s\n' "$RED" "$RESET"
            return 1
            ;;
    esac

    if ((install_status != 0)); then
        printf '%sPackage manager exited with status %d.%s\n' "$RED" "$install_status" "$RESET"
        return "$install_status"
    fi

    printf '\n%sDependency installation command finished.%s\n' "$GREEN" "$RESET"
}

# -----------------------------------------------------------------------------
# Component checklist
# -----------------------------------------------------------------------------
manual_component_selection() {
    local item answer index
    local -A checked=()
    SELECTED_ITEMS=()

    if ((${#CONFIG_ITEMS[@]} == 0)); then
        printf '%sThere are no configuration entries to choose from.%s\n' "$YELLOW" "$RESET"
        return 1
    fi

    for item in "${CONFIG_ITEMS[@]}"; do
        checked["$item"]=0
    done

    while true; do
        clear_screen
        print_header
        printf '%s[ Choose components ]%s\n\n' "$BOLD" "$RESET"
        for index in "${!CONFIG_ITEMS[@]}"; do
            item="${CONFIG_ITEMS[$index]}"
            if [[ "${checked[$item]}" == "1" ]]; then
                printf '  %s[x]%s %2d. %s\n' "$BLUE" "$RESET" "$((index + 1))" "$item"
            else
                printf '  [ ] %2d. %s\n' "$((index + 1))" "$item"
            fi
        done

        printf '\n%sEnter a number to toggle an item, A = select all, N = clear, D = done, Q = cancel.%s\n' "$DIM" "$RESET"
        printf 'Selection: '
        read -r answer || return 1

        case "$answer" in
            A|a)
                for item in "${CONFIG_ITEMS[@]}"; do checked["$item"]=1; done
                ;;
            N|n)
                for item in "${CONFIG_ITEMS[@]}"; do checked["$item"]=0; done
                ;;
            D|d)
                break
                ;;
            Q|q)
                printf '%sManual selection cancelled.%s\n' "$YELLOW" "$RESET"
                return 1
                ;;
            *)
                if [[ "$answer" =~ ^[0-9]+$ ]]; then
                    index=$((10#$answer - 1))
                    if ((index >= 0 && index < ${#CONFIG_ITEMS[@]})); then
                        item="${CONFIG_ITEMS[$index]}"
                        if [[ "${checked[$item]}" == "1" ]]; then
                            checked["$item"]=0
                        else
                            checked["$item"]=1
                        fi
                    else
                        printf '%sInvalid item number.%s\n' "$YELLOW" "$RESET"
                        sleep 1
                    fi
                else
                    printf '%sUnknown selection.%s\n' "$YELLOW" "$RESET"
                    sleep 1
                fi
                ;;
        esac
    done

    for item in "${CONFIG_ITEMS[@]}"; do
        if [[ "${checked[$item]}" == "1" ]]; then
            SELECTED_ITEMS+=("$item")
        fi
    done

    if ((${#SELECTED_ITEMS[@]} == 0)); then
        printf '%sNo components selected.%s\n' "$YELLOW" "$RESET"
        return 1
    fi
    return 0
}

# -----------------------------------------------------------------------------
# Copy configs, backing up existing destinations first
# -----------------------------------------------------------------------------
install_selected_configs() {
    local item source_path destination_path has_conflicts=0 failed=0
    local timestamp

    if ((${#SELECTED_ITEMS[@]} == 0)); then
        printf '%sNothing selected for installation.%s\n' "$YELLOW" "$RESET"
        return 1
    fi

    printf '\n%sSelected configuration entries:%s\n' "$BOLD" "$RESET"
    for item in "${SELECTED_ITEMS[@]}"; do
        printf '  - %s\n' "$item"
    done
    printf '\n'

    if ! confirm_default_yes "Are you sure you want to install these configuration items into '$CONFIG_DIR'?"; then
        printf '%sConfiguration installation cancelled.%s\n' "$YELLOW" "$RESET"
        return 0
    fi

    if ! mkdir -p -- "$CONFIG_DIR"; then
        printf '%sCould not create %s%s\n' "$RED" "$CONFIG_DIR" "$RESET"
        return 1
    fi

    # Create one timestamped backup directory if any destination already exists.
    for item in "${SELECTED_ITEMS[@]}"; do
        destination_path="$CONFIG_DIR/$item"
        if [[ -e "$destination_path" || -L "$destination_path" ]]; then
            has_conflicts=1
            break
        fi
    done

    if ((has_conflicts)); then
        timestamp="$(date '+%Y%m%d-%H%M%S')"
        BACKUP_DIR="$CONFIG_DIR/.graphitedots-backup-$timestamp"
        if ! mkdir -p -- "$BACKUP_DIR"; then
            printf '%sCould not create backup directory. Installation stopped.%s\n' "$RED" "$RESET"
            return 1
        fi
    else
        BACKUP_DIR=""
    fi

    printf '\nInstalling configurations into %s ...\n\n' "$CONFIG_DIR"
    for item in "${SELECTED_ITEMS[@]}"; do
        source_path="$CONFIG_SOURCE/$item"
        destination_path="$CONFIG_DIR/$item"

        if [[ ! -e "$source_path" && ! -L "$source_path" ]]; then
            printf '%s[SKIP]%s Source entry not found: %s\n' "$YELLOW" "$RESET" "$item"
            failed=1
            continue
        fi

        if [[ -e "$destination_path" || -L "$destination_path" ]]; then
            if [[ -z "$BACKUP_DIR" ]] || ! cp -a -- "$destination_path" "$BACKUP_DIR/"; then
                printf '%s[ERROR]%s Could not back up: %s\n' "$RED" "$RESET" "$item"
                failed=1
                continue
            fi
            printf '%s[BACKUP]%s %s\n' "$YELLOW" "$RESET" "$item"

            # Replace the selected component with the repository version.
            # The previous version is safely stored in BACKUP_DIR above.
            if ! rm -rf -- "$destination_path"; then
                printf '%s[ERROR]%s Could not replace existing entry: %s\n' "$RED" "$RESET" "$item"
                failed=1
                continue
            fi
        fi

        if cp -a -- "$source_path" "$CONFIG_DIR/"; then
            printf '%s[OK]%s %s\n' "$GREEN" "$RESET" "$item"
        else
            printf '%s[ERROR]%s Could not copy: %s\n' "$RED" "$RESET" "$item"
            failed=1
        fi
    done

    printf '\n'
    if [[ -n "$BACKUP_DIR" ]]; then
        printf 'Previous configurations were backed up to:\n  %s\n\n' "$BACKUP_DIR"
    fi

    if ((failed == 0)); then
        printf '%sGraphiteDots configuration installation completed.%s\n' "$GREEN" "$RESET"
    else
        printf '%sInstallation completed with errors. Check the messages above.%s\n' "$YELLOW" "$RESET"
    fi
}

pause_before_menu() {
    printf '\nPress Enter to return to the main menu...'
    read -r _ || true
}

# -----------------------------------------------------------------------------
# Main loop
# -----------------------------------------------------------------------------
load_config_items

while true; do
    show_dashboard
    printf 'Choose an option [1-4]: '
    if ! read -r choice; then
        printf '\nGoodbye.\n'
        exit 0
    fi

    case "$choice" in
        1)
            install_dependencies
            pause_before_menu
            ;;
        2)
            if ((${#CONFIG_ITEMS[@]} == 0)); then
                printf '%sNo configuration entries were found. Check the repository layout.%s\n' "$RED" "$RESET"
            else
                SELECTED_ITEMS=("${CONFIG_ITEMS[@]}")
                install_selected_configs
            fi
            pause_before_menu
            ;;
        3)
            if manual_component_selection; then
                install_selected_configs
            fi
            pause_before_menu
            ;;
        4)
            printf '\n%sExiting GraphiteDots Installer. Goodbye!%s\n' "$BLUE" "$RESET"
            exit 0
            ;;
        *)
            printf '%sInvalid option. Please choose 1, 2, 3 or 4.%s\n' "$YELLOW" "$RESET"
            sleep 1
            ;;
    esac
done
