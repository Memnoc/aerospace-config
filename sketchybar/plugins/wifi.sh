#!/bin/bash
# SSID is redacted by macOS unless sketchybar has Location access; show it when available.
DEV=$(networksetup -listallhardwareports | awk '/Wi-Fi/{getline; print $2}')
SSID=$(ipconfig getsummary "$DEV" 2>/dev/null | awk -F' : ' '/^ *SSID/{print $2}')
if [ -n "$(ipconfig getifaddr "$DEV")" ]; then
  { [ -z "$SSID" ] || [ "$SSID" = "<redacted>" ]; } && SSID="Connected"
  sketchybar --set "$NAME" icon="" label="$SSID"
else
  sketchybar --set "$NAME" icon="󰖪" label="Off"
fi
