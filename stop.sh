#!/bin/bash
# Stop the dedicated browser gracefully so its profile stays clean.
set -u
DIR="$(cd "$(dirname "$0")" && pwd)"; PORT="${MY_BROWSER_CDP_PORT:-9333}"
[ -f "$DIR/daemon.pid" ] && kill "$(cat "$DIR/daemon.pid")" 2>/dev/null
for i in $(seq 1 15); do curl -s -m 2 "http://127.0.0.1:$PORT/json/version" >/dev/null 2>&1 || { rm -f "$DIR/daemon.pid"; echo "my-browser stopped"; exit 0; }; sleep 1; done
echo "still up - check $DIR/daemon.log"; exit 1
