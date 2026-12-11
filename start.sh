#!/bin/sh
# Serve the page and open it.
cd "$(dirname "$0")" || exit 1
PORT=${1:-8765}
python3 -m http.server "$PORT" >/dev/null 2>&1 &
sleep 1
open "http://localhost:$PORT/"
echo "Running at http://localhost:$PORT/  (stop with: pkill -f 'http.server $PORT')"
