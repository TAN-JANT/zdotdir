#!/bin/zsh
#
# 15-options.zsh - Custom Zsh shell options not set by plugins.
#

# Allow comments in interactive commands
setopt INTERACTIVE_COMMENTS

# Allow using named directory paths (optional)
setopt CDABLE_VARS

# Disable highlight on pasted text
zle_highlight+=(paste:none)

# Enable .env.leave execution when exiting directories in autoenv
export AUTOENV_ENABLE_LEAVE=true