#!/bin/zsh

# zsh-specific options and environment

_comp_options+=(globdots)   # include hidden files in completion
_comp_options+=(nocaseglob) # case insensitive globbing

setopt interactivecomments
setopt long_list_jobs
setopt extended_glob
setopt append_history
setopt inc_append_history

# remove duplicates from PATH
typeset -U path PATH

source "${XDG_CONFIG_HOME:-$HOME/.config}/shell/env.sh"

declare -A ZINIT
ZINIT[ZCOMPDUMP_PATH]="$XDG_CACHE_HOME/zsh/zcompdump-$ZSH_VERSION"
ZINIT[COMPINIT_OPTS]="-C"

ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_EVALCACHE_DIR="$XDG_CACHE_HOME/zsh-evalcache"

export HYPHEN_INSENSITIVE="true"
export CASE_SENSITIVE="false"
export DISABLE_AUTO_TITLE="true"
export ENABLE_CORRECTION="true"
export HIST_STAMPS="dd.mm.yyyy"
export HISTFILE="$XDG_CACHE_HOME/.zsh-history"
export HISTSIZE=100000
export SAVEHIST=1000000

export skip_global_compinit=1

export zic_case_insensitive=true
export zic_ignore_dot=true

local timefmt_lines=(
    $'================================='
    $'CPU\t%P'
    $'user\t%*U s'
    $'system\t%*S s'
    $'total\t%*E s'
    $'maxmem\t%M MiB'
    $'I/O\t%I/%O'
    $'pgflts\t%F/%R'
    $'swaps\t%W'
    $'switch\t%w/%c'
    $'================================='
)

export TIMEFMT=$'\n'"${(F)timefmt_lines}"
export REPORTTIME=60
