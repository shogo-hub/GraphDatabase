#!/bin/bash
set -eu

# The former Chroma container may have created root-owned database files.
if [ ! -O /data ]; then
    sudo chown -R "$(id -u):$(id -g)" /data
fi

log=/tmp/chroma.log
nohup flock -n /data/.chroma.lock /opt/chroma/bin/chroma run \
    --host 127.0.0.1 --port 8000 --path /data </dev/null >>"$log" 2>&1 &

for attempt in {1..60}; do
    if curl -fsS --max-time 1 "$CHROMA_URL/api/v2/heartbeat" >/dev/null 2>&1; then
        exit 0
    fi
    sleep 1
done

tail -n 30 "$log" >&2
exit 1
