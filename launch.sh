#!/bin/bash
# Start the dedicated browser (idempotent; no-op if CDP already answers).
set -u
DIR="$(cd "$(dirname "$0")" && pwd)"
PORT="${MY_BROWSER_CDP_PORT:-9333}"
mkdir -p "$DIR/profile"
if curl -s -m 3 "http://127.0.0.1:$PORT/json/version" >/dev/null 2>&1; then echo "my-browser already up on 127.0.0.1:$PORT"; exit 0; fi
nohup node "$DIR/daemon.mjs" >>"$DIR/daemon.log" 2>&1 &
echo $! > "$DIR/daemon.pid"
for i in $(seq 1 40); do curl -s -m 2 "http://127.0.0.1:$PORT/json/version" >/dev/null 2>&1 && { echo "my-browser up on 127.0.0.1:$PORT"; exit 0; }; sleep 1; done
echo "FAILED: CDP not up in 40s - see $DIR/daemon.log"; exit 1
