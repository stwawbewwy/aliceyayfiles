#!/bin/bash

VOLPERC=$(amixer get Master | awk -F"[][]" '/Left:/ { print $2 }' | sed 's/.\{1\}$//')
VOLSTAT=$(amixer get Master | awk -F"[][]" '/Left:/ { print $4 }')

ICON() {
    if [ "$VOLSTAT" = "on" ]; then

        if [[ VOLPERC -eq 0 ]]; then
            ICON="婢"
        elif [[ VOLPERC -le 30 ]]; then
            ICON="奄"
        elif [[ VOLPERC -le 60 ]]; then
            ICON="奔"
        else
            ICON="墳"
        fi

    else
        ICON="婢"
    fi
    echo $ICON
}

PERCENT() {
    echo $VOLPERC
}

[ "$1" = "icon" ] && ICON && exit
[ "$1" = "percent" ] && PERCENT && exit
exit
