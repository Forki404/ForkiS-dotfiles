#!/bin/bash

chosen=$(printf "󰐥  Выключение\n󰜉  Перезагрузка\n󰍃  Выход из системы" | rofi -dmenu -i -p "Питание")

case "$chosen" in
    *Выключение)
        systemctl poweroff
        ;;
    *Перезагрузка)
        systemctl reboot
        ;;
    *Выход*)
        hyprctl eval 'hl.dispatch(hl.dsp.exit())'
        ;;
esac
