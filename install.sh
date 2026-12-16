#!/bin/sh
set -e
cd "$(dirname "$0")"

# Bash
stow --adopt bash
git restore bash

# Neovim
if ! command -v nvim > /dev/null 2>&1; then
  sudo pacman -S --needed --noconfirm neovim
fi
stow --adopt nvim
git restore nvim

# Pacman (copied, not symlinked)
sudo install -m 644 pacman/etc/pacman.conf /etc/pacman.conf

# ssh
mkdir -p ~/.ssh && chmod 700 ~/.ssh
stow --adopt ssh
git restore ssh

# sshd (copied, not symlinked)
sudo install -m 644 sshd/etc/ssh/sshd_config /etc/ssh/sshd_config

# Ghostty
stow --adopt ghostty
git restore ghostty

# KDE Plasma (copied, not symlinked; run ./kde/kde.sh backup to update)
if command -v plasmashell > /dev/null 2>&1; then
  ./kde/kde.sh restore
fi
