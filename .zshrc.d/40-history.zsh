#!/bin/zsh
#
# history.zsh - Dynamic HISTFILE isolation under XDG_STATE_HOME.
#




# Store history files in XDG_STATE_HOME (~/.local/state/zsh)
HIST_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/zsh"
[[ -d "$HIST_DIR" ]] || mkdir -p "$HIST_DIR"

if [[ -n "$DISTROBOX_ENTER_PATH" || -n "$CONTAINER_ID" ]]; then
  # Inside a Distrobox container: isolate history per container name
  local box_name="${CONTAINER_ID:-distrobox}"
  export HISTFILE="${HIST_DIR}/history_${box_name}"
else
  # On the host system: use the main host history file
  export HISTFILE="${HIST_DIR}/history_host"
fi

# Create history directory if missing
[[ -d "${HISTFILE:h}" ]] || mkdir -p "${HISTFILE:h}"

# Memory and disk history limits
export HISTSIZE=50000
export SAVEHIST=50000

# History persistence and behavior
setopt EXTENDED_HISTORY
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE