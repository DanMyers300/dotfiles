#!/bin/sh

checkAndRemove () {
  file=$1

  if [ -e "$file" ] || [ -L "$file" ]; then
    rm -r "$file"
  fi
}

#
# --- Bash --- #
#

checkAndRemove $HOME/.bashrc

ln -s $HOME/dotfiles/bashrc $HOME/.bashrc
. $HOME/.bashrc

#
# --- SSH --- #
#

checkAndRemove $HOME/.ssh/config

ln -s $HOME/dotfiles/ssh/config $HOME/.ssh/config

#
# --- Neovim --- #
#

checkAndRemove $HOME/.config/nvim

ln -s $HOME/dotfiles/nvim $HOME/.config/nvim

#
# --- Ghostty --- #
#

checkAndRemove $HOME/.config/ghostty

ln -s $HOME/dotfiles/ghostty $HOME/.config/ghostty
