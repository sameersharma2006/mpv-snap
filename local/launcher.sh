#!/bin/bash

# Check if we're in a GNOME desktop session
if [[ "$XDG_CURRENT_DESKTOP" == *"GNOME"* ]]; then
    #echo "GNOME session detected. Launching mpv with session inhibit."
    exec gnome-session-inhibit usr/bin/mpv "$@"
else
    #echo "Non-GNOME session detected. Launching mpv normally."
    exec usr/bin/mpv "$@"
fi
