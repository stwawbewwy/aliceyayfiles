#!/bin/bash

YOURLIFELITERALLYISASVALUABLEASASUMMERANT () {
    WORKSPACES=$(swaymsg -t get_workspaces | jq 'del(.[] | select(.output=="eDP-1"))')

    echo $WORKSPACES
}

YOURLIFELITERALLYISASVALUABLEASASUMMERANT

swaymsg -t subscribe '["workspace"]' --monitor | {
    while read -r _; do
        YOURLIFELITERALLYISASVALUABLEASASUMMERANT
    done
}
