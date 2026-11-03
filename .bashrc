#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

. /usr/share/git/completion/git-prompt.sh

PS1='\[\033[38;32m\]\u@\h\[\033[01;34m\] \w:\[\033[01;33m\]$(__git_ps1)\[\033[01;34m\] $ \[\033[00m\]'

#
# --- Rust --- #
#
. "$HOME/.cargo/env"

#
# --- Alias Section --- #
#

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias vi='nvim'
