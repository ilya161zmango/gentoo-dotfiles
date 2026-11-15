#!/usr/bin/env bash
s=$(playerctl status 2>/dev/null)
t=$(playerctl metadata --format "{{ title }}" 2>/dev/null)
if [ "$s" = "Playing" ]; then echo "  ${t:0:35}"; elif [ "$s" = "Paused" ]; then echo "  ${t:0:35}"; else echo ""; fi
