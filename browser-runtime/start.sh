#!/bin/bash
set -euo pipefail
umask 077
mkdir -p "$HOME/Downloads" /tmp/nginx
Xvfb :99 -screen 0 1440x900x24 -nolisten tcp &
for i in $(seq 1 50); do if xdpyinfo >/dev/null 2>&1; then break; fi; sleep .2; done
xdpyinfo >/dev/null
openbox &
x11vnc -display :99 -localhost -rfbport 5900 -forever -shared -nopw -noxdamage &
websockify 127.0.0.1:6080 127.0.0.1:5900 &
nginx -g 'daemon off;' &
firefox-esr --no-remote --new-instance https://www.google.com/ &
wait -n
