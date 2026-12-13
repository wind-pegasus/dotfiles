#!/usr/bin/env zsh

if [ -z "$WAYLAND_DISPLAY" ] && [ -n "$XDG_VTNR" ] && [ "$XDG_VTNR" -eq 1 ] ; then
    echo "-----------------------"
    echo "  Choose your session  "
    echo "-----------------------"
    echo "1) Sway"
    echo "2) Hyprland"
    echo ""

    read -t 10 -k 1 "choice?Selection [1]: "
    echo ""

    mkdir -p ~/.cache

    case $choice in
        *)
            echo "Starting Sway..."
            exec sway > ~/.cache/sway.log 2>&1
            ;;
        2)
            echo "Starting Hyprland..."
            exec start-hyprland > ~/.cache/hyprland.log 2>&1
            ;;
    esac
fi
