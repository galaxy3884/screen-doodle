#!/bin/bash
# Smoke test before a release: the app must build and still be running two seconds after launch.
set -e
cd "$(dirname "$0")"
./build.sh
./draw & pid=$!
sleep 2
if kill -0 "$pid" 2>/dev/null; then
  kill "$pid"
  echo "smoke: ok"
else
  echo "smoke: the app exited on launch" >&2
  exit 1
fi
