#!/bin/sh

if [ -e "/home/dan/.bashrc" ]; then
  rm ~/.bashrc
fi

#
# --- Bash --- #
#

ln -s ~/dotfiles/.bashrc ~/.bashrc
. ~/.bashrc

#
# --- Neovim --- #
#
ln -s ~/dotfiles/nvim ~/.config/nvim
