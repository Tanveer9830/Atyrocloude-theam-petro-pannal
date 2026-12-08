#!/usr/bin/env bash
# ATYRO CLOUD HOSTING — Made by Tanveer
# Non-destructive installer menu scaffold.
set -Eeuo pipefail
RED='\033[0;31m'; WHITE='\033[1;37m'; RESET='\033[0m'
clear 2>/dev/null || true
printf "\n%b ATYRO CLOUD HOSTING%b\nPremium Pterodactyl theme & panel setup\n\n" "$RED" "$RESET"
printf "  1) Install ATYRO CLOUD Theme\n  2) Install Pterodactyl Panel\n  0) Exit\n\n"
read -r -p "Choose an option [0-2]: " choice
case "$choice" in
1)
  printf "\n%bTheme installation preflight%b\n" "$WHITE" "$RESET"
  found=0
  for path in /var/www/pterodactyl /var/www/panel; do
    if [[ -f "$path/artisan" && -f "$path/composer.json" ]]; then printf "Possible Panel path: %s\n" "$path"; found=1; fi
  done
  if [[ "$found" == 0 ]]; then printf "%bNo Panel found in standard paths. No files changed.%b\n" "$RED" "$RESET"; exit 2; fi
  printf "\nThis repository currently contains a preview, not a tested v1.11.x production patch.\nNo Panel files were changed. A future verified release will enable installation.\n"
  ;;
2)
  printf "\nPanel installation changes system services and must be performed carefully.\n"
  printf "This scaffold does not execute an unverified remote script.\n"
  printf "Official guide: https://pterodactyl.io/panel/1.0/getting_started.html\nNo files changed.\n"
  ;;
0|"") printf "Exiting. No changes made.\n" ;;
*) printf "%bInvalid selection.%b\n" "$RED" "$RESET"; exit 1 ;;
esac
