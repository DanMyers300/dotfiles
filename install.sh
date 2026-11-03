#!/bin/sh

#
# --- Bash --- #
#

if [ -e "$HOME/.bashrc" ]; then
  rm $HOME/.bashrc
fi


ln -s $HOME/dotfiles/.bashrc $HOME/.bashrc
. $HOME/.bashrc

#
# --- Neovim --- #
#

if [ -e "$HOME/.config/nvim" ]; then
  rm -r $HOME/.config/nvim
fi

ln -s $HOME/dotfiles/nvim $HOME/.config/nvim

#
# --- Ghostty --- #
#
if [ -e "$HOME/.config/ghostty" ]; then
  rm -r $HOME/.config/ghostty
fi

ln -s $HOME/dotfiles/ghostty $HOME/.config/ghostty
