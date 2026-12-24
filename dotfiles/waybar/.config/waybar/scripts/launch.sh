#!/bin/bash

qs kill
pkill waybar
pkill swaync 

qs &
# waybar &
swaync &
