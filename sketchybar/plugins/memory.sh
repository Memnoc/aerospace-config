#!/bin/bash
# Used memory ~ Activity Monitor: (active + wired + compressed) / total RAM.
TOTAL=$(sysctl -n hw.memsize)
PCT=$(vm_stat | awk -v t="$TOTAL" '
  /page size of/            { ps = $8 }
  /Pages active/            { a = $3 }
  /Pages wired down/        { w = $4 }
  /occupied by compressor/  { c = $5 }
  END { printf "%d", (a + w + c) * ps * 100 / t }')
sketchybar --set "$NAME" label="$PCT%"
