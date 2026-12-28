#!/usr/bin/env zsh
usage=$(top -l 2 -n 0 -s 1 | awk '/^CPU usage/ {u=$3+0; s=$5+0} END {printf "%.0f", u+s}')
sketchybar --set "$NAME" label="${usage}%"
