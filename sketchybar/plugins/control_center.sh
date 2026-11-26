#!/bin/bash
# SketchyBar control centre popup. Replaces clicking the native Control Center,
# which reveals the hidden macOS menu bar. $1 = action.
export PATH="/opt/homebrew/bin:$PATH"
WIFI_DEV=$(networksetup -listallhardwareports | awk '/Wi-Fi/{getline; print $2}')

wifi_state() { networksetup -getairportpower "$WIFI_DEV" | awk '{print $NF}'; }

refresh() {
  local bt dark vol
  bt=$([ "$(blueutil -p)" = 1 ] && echo On || echo Off)
  dark=$(defaults read -g AppleInterfaceStyle 2>/dev/null | grep -q Dark && echo On || echo Off)
  vol=$(osascript -e 'output volume of (get volume settings)')
  sketchybar --set cc.wifi label="Wi-Fi: $(wifi_state)" \
             --set cc.bluetooth label="Bluetooth: $bt" \
             --set cc.dark label="Dark mode: $dark" \
             --set cc.volume slider.percentage="$vol"
}

case "$1" in
  toggle)    sketchybar --set control_center popup.drawing=toggle; refresh ;;
  close)     sketchybar --set control_center popup.drawing=off ;;
  wifi)      if [ "$(wifi_state)" = On ]; then networksetup -setairportpower "$WIFI_DEV" off
             else networksetup -setairportpower "$WIFI_DEV" on; fi; refresh ;;
  bluetooth) blueutil -p toggle; sleep 1; refresh ;;
  dark)      osascript -e 'tell application "System Events" to tell appearance preferences to set dark mode to not dark mode'; refresh ;;
  volume)    case "$SENDER" in
               mouse.clicked) osascript -e "set volume output volume $PERCENTAGE" ;;
               volume_change) sketchybar --set cc.volume slider.percentage="$INFO" ;;
             esac ;;
  settings)  sketchybar --set control_center popup.drawing=off; open -a "System Settings" ;;
esac
