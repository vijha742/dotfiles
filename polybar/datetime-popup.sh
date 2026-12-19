#!/usr/bin/env bash

# Datetime popup for polybar: calendar (left column) + dunst notification
# history (right column) in a rofi window pinned below the bar's center.
# Click the date module to toggle it.
# Navigation: Control+Left/Right = prev/next month, Control+Up/Down = prev/next year.

# Clicking again while open closes it
pgrep -x rofi >/dev/null && { pkill -x rofi; exit; }

# shortcut: offsets/width tuned for the 28px top bar + 6px gaps on a 1920px screen, revisit if that changes
THEME_STR='window { location: north; anchor: north; x-offset: 0px; y-offset: 40px; width: 900px; } listview { columns: 2; }'

Y=$(date +%Y); M=$(date +%-m)
while :; do
  # Build calendar (left column)
  CAL=$(python3 -m calendar "$Y" "$M" | sed '/^$/d')
  CAL_LINES=$(printf '%s\n' "$CAL" | wc -l)

  # Build notifications (right column) - max 12 to keep it balanced
  NOTIFS=$(dunstctl history 2>/dev/null | jq -r '
    .data[]?[]? |
    ("
\(.timestamp.data | tonumber? // 0 | strftime("%H:%M"))  \(.summary.data // .appname.data // "notify"): \(.body.data)") |
    gsub("\n"; " ") | gsub("<[^>]*>"; "") | .[0:80]
  ' | head -12)
  [ -z "$NOTIFS" ] && NOTIFS="no notifications"

  # Pad notifications to match calendar line count so columns align
  NOTIF_LINES=$(printf '%s\n' "$NOTIFS" | wc -l)
  if [ "$NOTIF_LINES" -lt "$CAL_LINES" ]; then
    PAD=$((CAL_LINES - NOTIF_LINES))
    NOTIFS=$(printf '%s\n%s' "$NOTIFS" "$(printf '\n%.0s' $(seq 1 $PAD))")
  elif [ "$CAL_LINES" -lt "$NOTIF_LINES" ]; then
    # Truncate notifications to calendar height
    NOTIFS=$(printf '%s\n' "$NOTIFS" | head -"$CAL_LINES")
  fi

  # rofi fills column-major: first half = left column, second half = right column
  MENU=$(printf '%s\n%s' "$CAL" "$NOTIFS")

  printf '%s\n' "$MENU" | rofi -dmenu -p "$(date -d "$Y-$(printf '%02d' "$M")-01" '+%B %Y')" \
    -mesg "Control+←/→  month   ·   Control+↑/↓  year" \
    -kb-entry-history-up '' -kb-entry-history-down '' \
    -kb-move-word-back 'Alt+b' -kb-move-word-forward 'Alt+f' \
    -kb-custom-1 'Control+Left' -kb-custom-2 'Control+Right' \
    -kb-custom-3 'Control+Up' -kb-custom-4 'Control+Down' \
    -theme themes/tokyonight.rasi -theme-str "$THEME_STR" >/dev/null
  rc=$?

  case $rc in
    10) if [ "$M" = 1 ]; then M=12; Y=$((Y-1)); else M=$((M-1)); fi ;;
    11) if [ "$M" = 12 ]; then M=1; Y=$((Y+1)); else M=$((M+1)); fi ;;
    12) Y=$((Y-1)) ;;
    13) Y=$((Y+1)) ;;
    *) exit ;;
  esac
done
