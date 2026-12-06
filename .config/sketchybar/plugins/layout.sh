#!/bin/sh

# Layout je nach Bildschirm: ist ein Ultrawide angeschlossen (Seitenverhältnis ab 2:1, z. B. 21:9 oder 32:9),
# stehen Spaces und Uhr in der Mitte. Sonst (ein oder mehrere normale Bildschirme) Spaces links, Uhr rechts.
# Läuft beim Start (sketchybar --update) und bei display_change (Bildschirm an-/abgesteckt, Auflösung geändert).

ULTRAWIDE_RATIO=2

if sketchybar --query displays | /usr/bin/python3 -c '
import json, sys
ratio = float(sys.argv[1])
displays = json.load(sys.stdin)
sys.exit(0 if any(d["frame"]["w"] / d["frame"]["h"] >= ratio for d in displays) else 1)
' "$ULTRAWIDE_RATIO"; then
  SPACES=center
  CLOCK=center
else
  SPACES=left
  CLOCK=right
fi

sketchybar --set '/space\..*/' position="$SPACES" \
           --set clock position="$CLOCK"
