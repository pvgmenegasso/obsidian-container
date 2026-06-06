#!/bin/sh
set -e
export DISPLAY=:1
# start X virtual framebuffer and run obsidian; x11vnc serves the display
Xvfb :1 -screen 0 1024x768x24 & sleep 0.5
x11vnc -display :1 -forever -shared -nopw -quiet &

# run AppImage (no-sandbox helps on minimal images)
./Obsidian.AppImage --no-sandbox

