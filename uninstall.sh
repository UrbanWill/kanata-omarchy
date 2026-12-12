#!/usr/bin/env bash
# Stop kanata and remove everything install.sh added.
set -euo pipefail

sudo systemctl disable --now kanata.service || true
sudo rm -f /etc/systemd/system/kanata.service /etc/kanata.kbd /etc/modules-load.d/uinput.conf
sudo systemctl daemon-reload

read -rp "Also uninstall the kanata package? [y/N] " answer
if [[ $answer == [yY] ]]; then
  # makepkg also installs a kanata-debug package when debug packages are enabled.
  sudo pacman -Rns $(pacman -Qq kanata kanata-debug 2>/dev/null)
fi
echo "kanata removed."
