#!/usr/bin/env bash
# ATYRO CLOUD — unified Pterodactyl + theme installer menu
# Safe bootstrap: never runs an unverified third-party Panel installer.
set -Eeuo pipefail

RED='\033[0;31m'; CRIMSON='\033[38;5;160m'; WHITE='\033[1;37m'; MUTED='\033[0;37m'; RESET='\033[0m'
PANEL_DOCS='https://pterodactyl.io/panel/1.0/getting_started.html'
THEME_DOCS='https://github.com/Tanveer9830/Atyrocloude-theam-petro-pannal'

draw_menu() {
  clear 2>/dev/null || true
  printf "\n%b" "$CRIMSON"
  cat <<'ART'
     _    _____ __   __ _____   ___
    / \  |_   _|\ \ / /| ____| / _ \
   / _ \   | |   \ V / |  _|  | | | |
  / ___ \  | |    | |  | |___ | |_| |
 /_/   \_\ |_|    |_|  |_____| \___/
ART
  printf "%b\n" "$RESET"
  printf "%b       ATYRO CLOUD HOSTING%b\n" "$WHITE" "$RESET"
  printf "%b     Unified Panel & Theme Setup%b\n\n" "$MUTED" "$RESET"
  printf "  +------------------------------+  +------------------------------+\n"
  printf "  |  %b[1] INSTALL PTERODACTYL%b     |  |  %b[2] INSTALL ATYRO THEME%b     |\n" "$WHITE" "$RESET" "$WHITE" "$RESET"
  printf "  |  Set up the base Panel       |  |  Add the black/crimson UI    |\n"
  printf "  |  Official setup guidance    |  |  Theme compatibility check  |\n"
  printf "  +------------------------------+  +------------------------------+\n\n"
  printf "  [3] Check server prerequisites\n"
  printf "  [0] Exit\n\n"
}

find_panel() {
  if [[ -n "${PTERODACTYL_DIR:-}" && -f "${PTERODACTYL_DIR}/artisan" ]]; then
    printf '%s\n' "$PTERODACTYL_DIR"; return 0
  fi
  local candidate
  for candidate in /var/www/pterodactyl /var/www/panel /var/www/html/pterodactyl; do
    if [[ -f "$candidate/artisan" && -f "$candidate/composer.json" ]]; then
      printf '%s\n' "$candidate"; return 0
    fi
  done
  return 1
}

install_panel_guidance() {
  printf "\n%bPTERODACTYL PANEL%b\n\n" "$WHITE" "$RESET"
  printf "This option prepares you for the base Panel installation.\n"
  printf "Pterodactyl requires a supported OS, PHP, Composer, database, Redis,\n"
  printf "web server, queue worker, cron and (for production) a domain/TLS setup.\n\n"
  printf "For safety, this installer does not execute an unknown remote root script\n"
  printf "or guess your OS/network/domain/database settings. Follow the maintained\n"
  printf "official installation guide: %s\n\n" "$PANEL_DOCS"
  printf "After the Panel is installed, run this menu again and choose option 2.\n"
}

install_theme_preflight() {
  local panel_dir
  if ! panel_dir="$(find_panel)"; then
    printf "\n%bPterodactyl was not found.%b\n" "$RED" "$RESET"
    printf "Install the Panel first (option 1), or set PTERODACTYL_DIR to its path.\n"
    return 2
  fi

  printf "\nPanel directory: %s\n" "$panel_dir"
  if command -v php >/dev/null 2>&1; then
    (cd "$panel_dir" && php artisan --version 2>/dev/null) || true
  else
    printf "%bPHP CLI is missing; cannot inspect the Panel version.%b\n" "$RED" "$RESET"
    return 2
  fi

  printf "\n%bTheme compatibility status%b\n" "$WHITE" "$RESET"
  printf "The Git repository currently contains design tokens and a static preview,\n"
  printf "but not the tested React/Laravel integration patch required to activate\n"
  printf "the theme inside Pterodactyl. No Panel files have been changed.\n\n"
  printf "We will enable installation only after a version-specific patch, backup,\n"
  printf "integrity checks and rollback have been tested on a staging Panel.\n"
  printf "Project: %s\n" "$THEME_DOCS"
  return 3
}

check_prerequisites() {
  printf "\n%bServer prerequisite check%b\n\n" "$WHITE" "$RESET"
  for cmd in bash curl php composer git; do
    if command -v "$cmd" >/dev/null 2>&1; then
      printf "  [OK] %-10s %s\n" "$cmd" "$(command -v "$cmd")"
    else
      printf "  [--] %-10s not found\n" "$cmd"
    fi
  done
  printf "\n"
  if [[ -r /etc/os-release ]]; then
    . /etc/os-release
    printf "  OS: %s %s\n" "${PRETTY_NAME:-unknown}" "${VERSION_ID:-}"
  fi
  printf "  Architecture: %s\n" "$(uname -m)"
  if [[ "$EUID" -eq 0 ]]; then
    printf "  Running as: root (system changes require extra care)\n"
  else
    printf "  Running as: $(id -un)\n"
  fi
}

while true; do
  draw_menu
  read -r -p "Select [0-3]: " choice || exit 0
  case "$choice" in
    1) install_panel_guidance; read -r -p "Press Enter to return..." _ ;;
    2) install_theme_preflight || true; read -r -p "Press Enter to return..." _ ;;
    3) check_prerequisites; read -r -p "Press Enter to return..." _ ;;
    0) printf "\nNo changes made. Goodbye.\n"; exit 0 ;;
    *) printf "\nInvalid selection. Choose 0, 1, 2 or 3.\n"; sleep 1 ;;
  esac
done
