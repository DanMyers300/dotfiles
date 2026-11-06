#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

. /usr/share/git/completion/git-prompt.sh

GIT_PS1_SHOWDIRTYSTATE=1      # * = unstaged changes, + = staged changes
GIT_PS1_SHOWUNTRACKEDFILES=1  # % = untracked files

PS1='\[\033[38;32m\]\u@\h\[\033[01;34m\] \w:\[\033[01;33m\]$(__git_ps1 " (%s)")\[\033[01;34m\] $ \[\033[00m\]'

#
# --- Rust --- #
#
. "$HOME/.cargo/env"

#
# --- Path --- #
#

export PATH="$HOME/.local/bin:$PATH"

#
# --- Alias Section --- #
#

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias vi='nvim'
alias stow_replace_single='stow --adopt "$@" && git -C ~/dotfiles restore .'
alias stow_replace_all='stow --adopt */ && git -C ~/dotfiles restore .'
