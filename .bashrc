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
# --- SSH --- #
#
if [ -z "$SSH_AUTH_SOCK" ]; then
  eval "$(ssh-agent -s)" > /dev/null
fi

ssh-add -l &>/dev/null || grep -slR "PRIVATE_KEY" ~/.ssh | xargs -r ssh-add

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
