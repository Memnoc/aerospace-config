#!/bin/bash
# Open the native macOS Control Center. Needs Accessibility for SketchyBar.
osascript -e 'tell application "System Events" to tell process "ControlCenter" to click (first menu bar item of menu bar 1 whose description is "Control Center")'
