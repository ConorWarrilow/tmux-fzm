#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

if [ -x "$(command -v copyq)" ]; then
  copyq &>/dev/null &
fi

[ -z "$TMUX_FUZM_LAUNCH_KEY" ] && TMUX_FUZM_LAUNCH_KEY="K"
tmux bind-key "$TMUX_FUZM_LAUNCH_KEY" run-shell -b "$CURRENT_DIR/fuzm.sh"
