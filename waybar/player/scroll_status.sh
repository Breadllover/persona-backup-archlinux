#!/bin/bash

# Configurações
zscroll --before-text "♪ " --delay 0.3 \
        --match-command "playerctl status" \
        --match-text "Playing" "--scroll 1" \
        --match-text "Paused" "--scroll 0" \
        --update-check true "playerctl metadata --format '{{ title }} - {{ artist }}'" &

wait
