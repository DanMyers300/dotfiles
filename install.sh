#!/bin/sh

# Bash
stow --adopt bash
git restore bash/.bashrc

# Neovim
stow --adopt nvim
git restore nvim/.config/nvim

# Pacman
stow --adopt -v -t / pacman
git restore pacman/etc/pacman.conf
