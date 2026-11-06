#!/bin/sh

# Bash
stow --adopt bash
git restore bash/.bashrc

# Neovim

if ! command -v "nvim --help" > /dev/null 2>&1; then
  sudo pacman -S neovim --noconfirm --needed
fi

stow --adopt nvim
git restore nvim/.config/nvim

# Pacman
stow --adopt -v -t / pacman
git restore pacman/etc/pacman.conf
