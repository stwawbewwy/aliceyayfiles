#!/bin/bash

hour=$(date +%H)

if [ "$hour" -ge 19 ] || [ "$hour" -lt 7 ]; then
    echo "true"
else
    echo "false"
fi
