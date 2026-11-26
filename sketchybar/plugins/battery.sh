#!/bin/bash
BATT=$(pmset -g batt)
PCT=$(echo "$BATT" | grep -Eo '[0-9]+%' | head -1)
PCT=${PCT%\%}
[ -z "$PCT" ] && exit 0
case "$PCT" in
  9[0-9]|100) ICON="" ;;
  [6-8][0-9]) ICON="" ;;
  [3-5][0-9]) ICON="" ;;
  [1-2][0-9]) ICON="" ;;
  *)          ICON="" ;;
esac
case "$BATT" in *"AC Power"*) ICON="" ;; esac
sketchybar --set "$NAME" icon="$ICON" label="$PCT%"
