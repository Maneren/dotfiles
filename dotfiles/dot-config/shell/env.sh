#!/usr/bin/env bash

# environment shared between bash and zsh

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

export LANG=en_US.UTF-8
export LANGUAGE=en
export LC_ALL=en_US.UTF-8
export LC_CTYPE=en_US.UTF-8
export LC_NUMERIC=en_US.UTF-8
export LC_TIME=cs_CZ.UTF-8
export LC_COLLATE=cs_CZ.UTF-8
export LC_MONETARY=cs_CZ.UTF-8
export LC_MESSAGES=en_US.UTF-8
export LC_PAPER=cs_CZ.UTF-8
export LC_NAME=cs_CZ.UTF-8
export LC_ADDRESS=cs_CZ.UTF-8
export LC_TELEPHONE=cs_CZ.UTF-8
export LC_MEASUREMENT=cs_CZ.UTF-8
export LC_IDENTIFICATION=cs_CZ.UTF-8

export LESSHISTFILE="-"

export ANDROID_USER_HOME="$XDG_DATA_HOME"/android
export ANDROID_HOME="$ANDROID_USER_HOME"/sdk
export CARGO_HOME="$XDG_DATA_HOME"/cargo
export CUDA_CACHE_PATH="$XDG_CACHE_HOME"/nv
export DOCKER_CONFIG="$XDG_CONFIG_HOME"/docker
export DOTNET_CLI_HOME="$XDG_DATA_HOME"/dotnet
export GHCUP_USE_XDG_DIRS=true
export GNUPGHOME="$XDG_DATA_HOME"/gnupg
export GOPATH="$XDG_DATA_HOME"/go
export GTK2_RC_FILES="$XDG_CONFIG_HOME"/gtk-2.0/gtkrc
export IPYTHONDIR="$XDG_CONFIG_HOME/ipython"
export _JAVA_OPTIONS="-Djava.util.prefs.userRoot=$XDG_CONFIG_HOME/java -Djavafx.cachedir=$XDG_CACHE_HOME/openjfx"
export JULIA_DEPOT_PATH="$XDG_DATA_HOME/julia:$JULIA_DEPOT_PATH"
export KERAS_HOME="${XDG_STATE_HOME}/keras"
export KDEHOME="$XDG_CONFIG_HOME"/kde
export NDK_HOME="$ANDROID_HOME/ndk/27.0.12077973"
export NODE_REPL_HISTORY="$XDG_CACHE_HOME/.node_repl_history"
export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME"/npm/npmrc
export NUGET_PACKAGES="$XDG_CACHE_HOME"/NuGetPackages
export OMNISHARPHOME="$XDG_CONFIG_HOME"/omnisharp
export PLATFORMIO_CORE_DIR="$XDG_DATA_HOME"/platformio
export PNPM_HOME="$XDG_DATA_HOME/pnpm"
export PYTHONHISTFILE="$XDG_CACHE_HOME/.python_history"
export RUSTUP_HOME="$XDG_DATA_HOME"/rustup
export STACK_XDG=1
export W3M_DIR="$XDG_DATA_HOME"/w3m
export WAKATIME_HOME="$XDG_CONFIG_HOME/wakatime"
export WASMTIME_HOME="$XDG_DATA_HOME"/wasmtime
export WINEPREFIX="$XDG_DATA_HOME"/wine
export XCURSOR_PATH=/usr/share/icons:"$XDG_DATA_HOME/icons"

# use global target folder for cargo
export CARGO_TARGET_DIR="$XDG_CACHE_HOME"/cargo/target

export CC=clang
export CXX=clang++
export LD=mold

cflags=(
    '-mtune=native'
    '-pipe'
    '-fno-plt'
    '-fexceptions'
    '-Wformat'
    '-Werror=format-security'
    '-fstack-clash-protection'
    '-fno-omit-frame-pointer'
    '-mno-omit-leaf-frame-pointer'
)
cxxflags=("${cflags[@]}" "-Wp,-D_GLIBCXX_ASSERTIONS")
ldflags=(
    '-Wl,-O4'
    '-Wl,--sort-common'
    '-Wl,--as-needed'
    '-Wl,-z,relro'
    '-Wl,-z,now'
    '-Wl,-z,pack-relative-relocs'
    "-fuse-ld=${LD}"
)

export CFLAGS="${cflags[*]}"
export CXXFLAGS="${cxxflags[*]}"
export LDFLAGS="${ldflags[*]}"
export LTOFLAGS="-flto=thin"

_prepend_path() {
    local path_entry path_prefix=""
    for path_entry in "$@"; do
        case ":$PATH:" in
            *":$path_entry:"*) ;;
            *) path_prefix="$path_prefix$path_entry:" ;;
        esac
    done
    PATH="$path_prefix$PATH"
}

_append_path() {
    local path_entry
    for path_entry in "$@"; do
        case ":$PATH:" in
            *":$path_entry:"*) ;;
            *) PATH="$PATH:$path_entry" ;;
        esac
    done
}

# prepend custom paths
_prepend_path \
    "$HOME/.local/bin" \
    "$HOME/.cabal/bin" \
    "$HOME/.ghcup/bin" \
    "$XDG_DATA_HOME/pnpm/bin" \
    "$XDG_DATA_HOME/bob/nvim-bin" \
    "$CARGO_HOME/bin" \
    "$GOPATH/bin" \
    "$PNPM_HOME" \
    "$WASMTIME_HOME"

# append custom paths
# prefer locally installed LSPs before mason
_append_path "$XDG_DATA_HOME/nvim/mason/bin"

unset -f _prepend_path _append_path
export PATH

export SELECTED_EDITOR="nvim"
export EDITOR="nvim"
export PAGER="ov"
export MANPAGER='nvim +Man!'

# by default run make in parallel mode
MAKEFLAGS="-j $(nproc)"
export MAKEFLAGS

export DOTNET_CLI_TELEMETRY_OPTOUT=1
