# zdotdir

> My personal Zsh config using the [antidote](https://github.com/getantidote/antidote) plugin manager (forked from [getantidote/zdotdir](https://github.com/getantidote/zdotdir)).

## Description

I didn't want to use Oh-My-Zsh directly, so here's my personal [antidote](https://github.com/getantidote/antidote)-based Zsh config.

This repository holds my customized configuration forked from [getantidote/zdotdir](https://github.com/getantidote/zdotdir).

## Installation

If you want to install my Zsh configuration instead of [getantidote/zdotdir](https://github.com/getantidote/zdotdir), clone this project to `$ZDOTDIR`, and then make `~/.zshenv` source `$ZDOTDIR/.zshenv`.

```zsh
# clone this project
ZDOTDIR=~/.config/zsh
git clone https://github.com/TAN-JANT/zdotdir $ZDOTDIR

# source the .zshenv from ZDOTDIR
[[ -f ~/.zshenv ]] && mv -f ~/.zshenv ~/.zshenv.bak
echo ". $ZDOTDIR/.zshenv" > ~/.zshenv

# start a new zsh session
zsh
