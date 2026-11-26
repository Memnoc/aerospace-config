#!/bin/bash
# $1: sleep | restart | shutdown. Restart/Shut Down show macOS's confirmation dialog.
sketchybar --set power popup.drawing=off
case "$1" in
  sleep)    pmset sleepnow ;;
  restart)  osascript -e 'tell application "loginwindow" to «event aevtrrst»' ;;
  shutdown) osascript -e 'tell application "loginwindow" to «event aevtrsdn»' ;;
esac
