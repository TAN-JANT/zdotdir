#!/bin/zsh
#
# modern-unix.zsh - Enable modern CLI replacements if installed.
#

# bat (named batcat on Debian/Ubuntu)
if (( $+commands[bat] )); then
  alias cat='bat --paging=never --style=plain'
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
  export MANROFFOPT="-c"
elif (( $+commands[batcat] )); then
  alias bat='batcat'
  alias cat='batcat --paging=never --style=plain'
  export MANPAGER="sh -c 'col -bx | batcat -l man -p'"
  export MANROFFOPT="-c"
fi

# eza
if (( $+commands[eza] )); then
  alias ls='eza --icons --group-directories-first'
fi

if (( $+commands[python3] )); then
  alias py='python3'
elif (( $+commands[python] )); then
  alias py='python'
fi

alias cls='clear'

# Rebuild Zsh completion cache and reload shell
alias compinit-reload='rm -f "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump"* && exec zsh'