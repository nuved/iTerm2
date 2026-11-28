#!/bin/zsh
# Starts ~/Applications/iTerm2-RTL.app with its suite and without any Claude Code variables, so a Claude Code session started in its tabs is not taken for a child of the session that launched the app (a child saves no transcript and cannot be resumed).
# Usage: tools/rtl-install/launch.sh
set -e
dest=~/Applications/iTerm2-RTL.app
[[ -d $dest ]] || { echo "$dest is not installed. Run tools/rtl-install/install.sh first." >&2; exit 1 }
unset_args=()
for name in ${(k)parameters[(R)*export*]}; do
    [[ $name == CLAUDE* ]] && unset_args+=(-u $name)
done
env $unset_args open -n "$dest" --args -suite iTerm2-rtl
