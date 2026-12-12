#!/usr/bin/env bash
# Install kanata and run kanata.kbd as a system service. Run it again after editing kanata.kbd.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

if ! command -v kanata >/dev/null; then
  echo "==> Building kanata from the AUR (cargo, takes a few minutes)"
  if command -v cargo >/dev/null; then
    # yay installs the repo rust package to satisfy the cargo build dependency,
    # and pacman refuses that when the system is behind on updates.
    build=$(mktemp -d)
    git clone --depth 1 https://aur.archlinux.org/kanata.git "$build"
    (cd "$build" && makepkg --nodeps --install --noconfirm)
    rm -rf "$build"
  else
    yay -S --needed --noconfirm kanata
  fi
fi

echo "==> Validating config"
kanata --cfg ./kanata.kbd --check

echo "==> Installing config to /etc/kanata.kbd"
sudo install -Dm644 ./kanata.kbd /etc/kanata.kbd

echo "==> Loading uinput now and at boot"
echo uinput | sudo tee /etc/modules-load.d/uinput.conf >/dev/null
sudo modprobe uinput

echo "==> Installing kanata.service"
sudo install -Dm644 ./kanata.service /etc/systemd/system/kanata.service
sudo systemctl daemon-reload
sudo systemctl enable kanata.service
sudo systemctl restart kanata.service

sleep 2
systemctl is-active kanata.service
echo "kanata is running. Emergency exit: Left Ctrl + Space + Esc"
