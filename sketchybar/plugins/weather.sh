#!/bin/bash
# wttr.in locates by IP. Pin a city with e.g. https://wttr.in/London?format=...
W=$(curl -s -m 10 'https://wttr.in/?format=%c%t')
W=${W//+/}
case "$W" in ''|*Unknown*|*html*) exit 0 ;; esac
sketchybar --set "$NAME" label="$W"
