#!/bin/sh
# Toggle zen mode for the window containing pane $1.
# Filler panes carry the pane option @zen=1, so leaving zen kills only those
# and keeps every other split.
pane="$1"
win=$(tmux display-message -p -t "$pane" '#{window_id}')
fillers=$(tmux list-panes -t "$win" -F '#{pane_id} #{@zen}' | awk '$2 == 1 { print $1 }')

if [ -n "$fillers" ]; then
    for p in $fillers; do
        tmux kill-pane -t "$p"
    done
else
    # -f spans the full window height, -d keeps focus on the current pane.
    for side in "-b -l 20%" "-l 25%"; do
        id=$(tmux split-window -d -f -h $side -t "$pane" -P -F '#{pane_id}' 'tail -f /dev/null')
        tmux set-option -p -t "$id" @zen 1
    done
fi
