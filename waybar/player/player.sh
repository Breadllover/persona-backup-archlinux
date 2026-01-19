#!/bin/bash

mode="$1"

artist=$(playerctl metadata artist 2>/dev/null | cut -c1-20)
title=$(playerctl metadata title 2>/dev/null | cut -c1-35)
status=$(playerctl status 2>/dev/null)

if [[ "$status" == "Playing" ]]; then
    icon="⏸"
else
    icon="▶"
fi

case "$mode" in
  artist)
    echo "{\"text\":\"$artist\"}"
    ;;
  controls)
    echo "{\"text\":\"⏮  $icon  ⏭\"}"
    ;;
  title)
    echo "{\"text\":\"$title\"}"
    ;;
esac
