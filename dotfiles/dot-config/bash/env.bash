#!/bin/bash

# bash-specific environment

# shellcheck disable=SC1091
source "${XDG_CONFIG_HOME:-$HOME/.config}/shell/env.sh"

# don't put duplicate lines or lines starting with space in the history
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

export HISTFILE="$XDG_CACHE_HOME/.bash-history"
export HISTSIZE=100000
export HISTFILESIZE=1000000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# make less more friendly for non-text input files, see lesspipe(1)
if [ -x /usr/bin/lesspipe ]; then
    eval "$(SHELL=/bin/sh lesspipe)"
fi
