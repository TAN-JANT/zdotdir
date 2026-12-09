#!/bin/zsh
#
# 00-platform.zsh - Detect host/container platform and register platform fpath before compinit.
#
setopt EXTENDED_GLOB

typeset -A PLATFORM_MAPPING=(
  archlinux    arch
  abra-ubuntu  abra-ubuntu
)

if [[ -n "$CONTAINER_ID" ]]; then
  export ZSH_HOST="$CONTAINER_ID"
elif [[ -f /run/.containerenv && "$(< /run/.containerenv)" =~ 'name="([^"]+)"' ]]; then
  export ZSH_HOST="${match[1]}"
elif [[ -f /etc/hostname ]]; then
  export ZSH_HOST=$(< /etc/hostname)
else
  export ZSH_HOST="${HOST:-$(hostname)}"
fi

export PLATFORM="${PLATFORM_MAPPING[$ZSH_HOST]:-common}"

local zdir="${ZDOTDIR:-$HOME/.config/zsh}"
local platform_func_dir="${zdir}/.zfunctions/platforms/${PLATFORM}"

# Register platform functions & completions into fpath BEFORE 10-antidote.zsh runs compinit
if [[ -d "$platform_func_dir" ]]; then
  fpath=("$platform_func_dir" $fpath)
  local pfuncs=("$platform_func_dir"/*~_*(N.:t))
  (( $#pfuncs )) && autoload -Uz $pfuncs
fi