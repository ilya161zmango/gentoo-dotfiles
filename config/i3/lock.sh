#!/usr/bin/env bash

BLANK='#00000000'
CLEAR='#31324488'
DEFAULT='#cba6f7cc'
TEXT='#cdd6f4ff'
WRONG='#f38ba8ff'
VERIFYING='#a6e3a1ff'
KEYHL='#f5c2e7ff'
BSHL='#fab387ff'

/usr/bin/i3lock \
--insidever-color=$CLEAR     \
--ringver-color=$VERIFYING   \
--insidewrong-color=$CLEAR   \
--ringwrong-color=$WRONG     \
--inside-color=$BLANK        \
--ring-color=$DEFAULT        \
--line-color=$BLANK          \
--separator-color=$DEFAULT   \
--verif-color=$TEXT          \
--wrong-color=$TEXT          \
--time-color=$TEXT           \
--date-color=$TEXT           \
--layout-color=$TEXT         \
--keyhl-color=$KEYHL         \
--bshl-color=$BSHL           \
--screen 1                   \
--blur 7                     \
--clock                      \
--indicator                  \
--time-str="%H:%M:%S"        \
--date-str="%A, %d %B"       \
--keylayout 1                \
--verif-text="Проверка..."   \
--wrong-text="Неверный пароль!" \
--noinput-text="Пусто"       \
--lock-text="Блокировка..."  \
--lockfailed-text="Ошибка!"  \
--radius=120                 \
--ring-width=8.0             \
--time-font="JetBrainsMono Nerd Font" \
--date-font="JetBrainsMono Nerd Font" \
--layout-font="JetBrainsMono Nerd Font" \
--verif-font="JetBrainsMono Nerd Font" \
--wrong-font="JetBrainsMono Nerd Font" \
--time-size=36               \
--date-size=16
