#!/bin/bash
OUT=$(/root/scripts/disk_guard.sh)
HEALTH=$(curl -fsS -m 10 http://127.0.0.1:8787/health 2>/dev/null | head -c 120)
echo "$OUT"
if [ -z "$HEALTH" ]; then echo "ALERT: WebUI health check failed"; else echo "WebUI health ok"; fi
