#!/bin/sh
set -eu

openbox &
x11vnc -display "$DISPLAY" -localhost -rfbport 5900 -forever -shared -nopw &
websockify --web /usr/share/novnc 6080 127.0.0.1:5900 &

exec sourcegit
