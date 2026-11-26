#!/bin/bash
# Show focused + non-empty workspaces, highlight the focused one.
export PATH="/opt/homebrew/bin:$PATH"
FOCUSED="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}"
NONEMPTY=" $(aerospace list-workspaces --monitor all --empty no | tr '\n' ' ') "
args=()
for sid in 1 2 3 4 5 6 7 8 9; do
  if [ "$sid" = "$FOCUSED" ]; then
    args+=(--set "space.$sid" drawing=on background.drawing=on label.color=0xff191724)
  elif [[ "$NONEMPTY" == *" $sid "* ]]; then
    args+=(--set "space.$sid" drawing=on background.drawing=off label.color=0xffe0def4)
  else
    args+=(--set "space.$sid" drawing=off)
  fi
done
sketchybar "${args[@]}"
