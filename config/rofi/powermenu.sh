#!/usr/bin/env bash
ch=$(printf "  Блокировка\n  Выход из i3\n  Перезагрузка\n  Выключение" | rofi -dmenu -i -p "Питание" -theme-str "window {width: 260px;} listview {lines: 4;}")
case "$ch" in
  *Блокировка*) ~/.config/i3/lock.sh ;;
  *Выход*) i3-msg exit ;;
  *Перезагрузка*) sudo /sbin/reboot ;;
  *Выключение*) sudo /sbin/poweroff ;;
esac
