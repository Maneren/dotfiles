#!/bin/bash

# bash-specific aliases

# shellcheck disable=SC1091
source "${XDG_CONFIG_HOME:-$HOME/.config}/shell/aliases.sh"

# enable color support
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='grep -E --color=auto'

alias reload='source ~/.bashrc'
alias relaod='reload'
