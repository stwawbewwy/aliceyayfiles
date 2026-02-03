#!/bin/bash

BRIGHTNESSPERC=$(($(($(brightnessctl g)*100))/$(brightnessctl m)))

ICON() {
    if [[ BRIGHTNESSPERC -le 30 ]]; then
        ICON="󰃞 󰋑"
    elif [[ BRIGHTNESSPERC -le 60 ]]; then
        ICON="󰃟 󰋑"
    else
        ICON="󰃠 󰋑"
    fi
    echo $ICON
}

PERCENT() {
    echo $BRIGHTNESSPERC
}

[ "$1" = "icon" ] && ICON && exit
[ "$1" = "percent" ] && PERCENT && exit
exit
