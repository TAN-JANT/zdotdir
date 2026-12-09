#!/bin/zsh
#
# 90-platform-scripts.zsh - Source platform-specific configuration scripts after plugins & defaults.
#

local platform_conf_dir="${ZDOTDIR:-$HOME/.config/zsh}/.zshrc.d/platforms/${PLATFORM}"

if [[ -d "$platform_conf_dir" ]]; then
  for conf in "$platform_conf_dir"/*.zsh(N); do
    source "$conf"
  done
fi