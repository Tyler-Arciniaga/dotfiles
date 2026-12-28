#!/usr/bin/env zsh
source "$HOME/.config/sketchybar/spaces.sh"

AEROSPACE=/opt/homebrew/bin/aerospace
FOCUSED="${FOCUSED_WORKSPACE:-$($AEROSPACE list-workspaces --focused)}"

source "$HOME/.config/sketchybar/icon_map.sh"

app_icon() {
    __icon_map "$1"
    echo "$icon_result"
}

# One query for every window, grouped by workspace below.
typeset -A icons seen
while IFS='|' read -r ws app; do
  [[ -z "$ws" ]] && continue
  [[ -n "${seen[$ws|$app]}" ]] && continue # one icon per app per workspace
  seen[$ws|$app]=1
  icons[$ws]+="$(app_icon "$app") "
done < <($AEROSPACE list-windows --all --format '%{workspace}|%{app-name}')

args=()
for sid in $SPACES; do
  apps="${icons[$sid]% }"
  if [[ "$sid" == "$FOCUSED" ]]; then
    args+=(--set "space.$sid" drawing=on
      background.color=0xfff5a97f
      icon.color=0xff24273a label.color=0xff24273a)
  elif [[ -n "$apps" ]]; then
    args+=(--set "space.$sid" drawing=on
      background.color=0xcc494d64
      icon.color=0xffcad3f5 label.color=0xffcad3f5)
  else
    args+=(--set "space.$sid" drawing=off)
    continue
  fi
  if [[ -n "$apps" ]]; then
    args+=(--set "space.$sid" label="$apps" label.drawing=on)
  else
    args+=(--set "space.$sid" label.drawing=off)
  fi
done

# sketchybar "${args[@]}"
# Skip the redraw entirely if nothing changed (polling and double events become free)
STATE_FILE="/tmp/sketchybar_aerospace_state"
state="${args[*]}"
[[ -f "$STATE_FILE" && "$(<$STATE_FILE)" == "$state" ]] && exit 0
print -r -- "$state" > "$STATE_FILE"

# Fade color changes instead of snapping
sketchybar --animate tanh 6 "${args[@]}"
