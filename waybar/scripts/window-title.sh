#!/bin/bash

hyprctl -j activewindow | python -c '
import sys, json

window = json.load(sys.stdin)

if "screen-protected" in window.get("tags", []):
    print("")
else:
    print(window.get("title", ""))
'
