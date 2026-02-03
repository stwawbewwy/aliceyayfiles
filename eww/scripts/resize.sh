#!/bin/bash

swaymsg -t subscribe '["mode"]' --monitor | {
    while read -r JSON; do
        echo $JSON | jq -r .change
    done
}
