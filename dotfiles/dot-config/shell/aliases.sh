#!/bin/sh
# shellcheck shell=bash

# aliases and functions shared between bash and zsh

pastop() {
    pactl unload-module module-null-sink
    pactl unload-module module-rtp-send
}

pastart() {
    pastop >/dev/null 2>&1
    pactl load-module module-null-sink sink_name=rtp format=s16be channels=2 rate=48000
    pactl load-module module-rtp-send source=rtp.monitor destination=224.0.0.56 port=4010 mtu=480
}

nv() {
    local target="$1"
    shift

    local work_dir
    if [ "$target" = "" ]; then
        work_dir="."
        target="."
    elif [[ -f "$target" ]]; then
        work_dir="$(dirname "$target")"
        target="$(basename "$target")"
    else
        work_dir="$target"
        target=""
    fi

    (
        cd "$work_dir" || exit
        neovide "$target" "$@"
    )
}

alias dotfiles='$EDITOR ~/git-repos/dotfiles'

alias docker-enable-qemu='docker run --rm --privileged multiarch/qemu-user-static --reset -p yes'

qr() {
    qrencode -m 2 -t utf8 <<<"$1"
}
alias record='asciinema rec'
alias dropcache='echo 3 | sudo tee /proc/sys/vm/drop_caches'

# make apps respect XDG
alias adb='HOME="$XDG_DATA_HOME"/android adb'
alias wget='wget --hsts-file="$XDG_DATA_HOME/wget-hsts"'

ikill() {
    ps aux | fzf -m | awk '{print $2}' | xargs kill -9
}

alias ls='lsd'
alias l='ls -l'
alias la='ls -A'
alias lla='ls -lA'
alias lt='ls --tree'
alias lls='l --total-size -S'
alias las='lls -A'

alias cls='clear'

alias ip='ip --color=auto'

gitc() {
    local url="$1"
    shift

    if [ "$url" = "" ]; then
        echo "Usage: gitc <url>"
        return 1
    fi

    if [[ $url = Maneren/* || $url != */* ]]; then
        url="git@github.com:Maneren/${url#Maneren/}"
    elif [[ $url = ssh:* ]]; then
        url="git@github.com:${url#ssh:}"
    fi

    echo "Cloning '$url'"
    git clone "$url" "$@"
}

bk() {
    local file
    for file in "$@"; do
        cp -r "$file" "$file.bak"
    done
}
backup() {
    local D file
    D=$(date +"%Y-%m-%d-%H-%M")
    for file in "$@"; do
        cp -r "$file" "$file.T.$D.bak"
        echo "copied '$file' to '$file.T.$D.bak'"
    done
}

yy() {
    local tmp cwd
    tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
    trap 'rm -f -- "$tmp"' EXIT INT TERM
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(cat -- "$tmp")" && [ "$cwd" != "" ] && [ "$cwd" != "$PWD" ]; then
        cd "$cwd" || true
    fi
    rm -f -- "$tmp"
    trap - EXIT INT TERM
}

watchpath() {
    local callback target_event
    local -a targets=() event_args=()

    while [ "${#}" -gt 0 ]; do
        case "$1" in
            --)
                shift
                targets=("$@")
                break
                ;;
            *)
                if [ "$callback" = "" ]; then
                    callback="$1"
                else
                    target_event="$1"
                fi
                ;;
        esac
        shift
    done

    if [ "${#targets[@]}" -eq 0 ]; then
        echo "Usage: watchpath [callback] [event] -- <targets>"
        return 1
    fi

    if [ "$callback" = "" ]; then
        # shellcheck disable=SC2016
        callback='echo ${file}: ${event}'
    fi

    if [ "$target_event" = "" ]; then
        event_args=(-e modify)
    elif [ "$target_event" != 'all' ]; then
        event_args=(-e "$target_event")
    fi

    local folder name file output
    while true; do
        if ! output=$(inotifywait -rq "${event_args[@]}" "${targets[@]}"); then
            echo "inotifywait failed"
            return 2
        fi

        # shellcheck disable=SC2034
        read -r folder event name <<<"$output"

        if [ "$folder" != "" ]; then
            file="$folder$name"
        else
            file="$folder"
        fi

        echo "$ $(eval "echo \"$callback\"")"
        eval "$callback"
    done
}

alias rm='rm -Iv --one-file-system'
alias cp='cp -iv'
alias mv='mv -iv'

alias i='yay -S'
alias rem='yay -Rs'

alias autoremove='pacman -Qdtq | sudo pacman -Rns -'

mkcd() {
    mkdir "$1"
    cd "$1" || return
}

alias npx='pnpm dlx'

alias '7z-0'='7z a -mx0'
alias '7z-zstd'='7z a -mx3 -mm=ZSTD'
alias '7z-zstdx'='7z a -mx7 -mm=ZSTD'
alias '7z-lzma'='7z a -mx3 -mm=LZMA'
alias '7z-lzmax'='7z a -mx7 -mm=LZMA'
alias '7zip-0'='7z a -tzip -mx0'
alias '7zip'='7z a -tzip -mx3'
alias '7zipx'='7z a -tzip -mx7'
alias '7zip-zstd'='7z a -tzip -mx5 -mm=ZSTD'
alias '7zip-zstdx'='7z a -tzip -mx15 -mm=ZSTD'
alias '7tar'='7z a -ttar'
