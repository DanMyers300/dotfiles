#!/bin/sh

#
# --- Bash --- #
#

if [ -e "$HOME/.bashrc" ] || [ -L "$HOME/.bashrc" ]; then
  rm $HOME/.bashrc
fi


ln -s $HOME/dotfiles/bashrc $HOME/.bashrc
. $HOME/.bashrc

#
# --- SSH --- #
#

if [ -e "$HOME/.ssh/config" ] || [ -L "$HOME/.ssh/config" ]; then
  rm $HOME/.ssh/config
fi

ln -s $HOME/dotfiles/ssh/config $HOME/.ssh/config

#
# --- Neovim --- #
#

if [ -e "$HOME/.config/nvim" ] || [ -L "$HOME/.config/nvim" ]; then
  rm -r $HOME/.config/nvim
fi

ln -s $HOME/dotfiles/nvim $HOME/.config/nvim

#
# --- Ghostty --- #
#
if [ -e "$HOME/.config/ghostty" ] || [ -L "$HOME/.config/nvim" ]; then
  rm -r $HOME/.config/ghostty
fi

ln -s $HOME/dotfiles/ghostty $HOME/.config/ghostty
