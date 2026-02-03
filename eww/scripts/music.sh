#!/bin/bash

playerctl --player=mpd --follow metadata --format '{{emoji(status)}} {{title}}'
