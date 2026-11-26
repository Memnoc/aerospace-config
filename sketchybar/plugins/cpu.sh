#!/bin/bash
# Total CPU use across all cores, as a percentage of the whole machine.
CORES=$(sysctl -n hw.ncpu)
PCT=$(ps -A -o %cpu= | awk -v c="$CORES" '{s+=$1} END {printf "%d", s/c}')
sketchybar --set "$NAME" label="$PCT%"
