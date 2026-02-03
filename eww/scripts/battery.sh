#!/bin/bash

BATPERC=$(cat /sys/class/power_supply/BAT0/capacity)
BATSTAT=$(cat /sys/class/power_supply/BAT0/status)

ICON() {
    if [ "$BATSTAT" == "Charging" ]; then
        ICON=""
    else
        if [[ BATPERC -le 15 ]]; then
            ICON=""
            notify-send -u critical "Low Battery" "Charge now"
        elif [[ BATPERC -le 20 ]]; then
            ICON=""
        elif [[ BATPERC -le 30 ]]; then
            ICON=""
        elif [[ BATPERC -le 40 ]]; then
            ICON=""
        elif [[ BATPERC -le 50 ]]; then
            ICON=""
        elif [[ BATPERC -le 60 ]]; then
            ICON=""
        elif [[ BATPERC -le 70 ]]; then
            ICON=""
        elif [[ BATPERC -le 80 ]]; then
            ICON=""
        elif [[ BATPERC -le 90 ]]; then
            ICON=""
        elif [[ BATPERC -le 100 ]]; then
            ICON=""
        fi
    fi
    echo $ICON
}

PERCENT() {
    echo $BATPERC
}

[ "$1" = "icon" ] && ICON && exit
[ "$1" = "percent" ] && PERCENT && exit
exit
