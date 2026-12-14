#!/usr/bin/env bash
command -v uv >/dev/null 2>&1 && uv cache clean >/dev/null 2>&1 || true
find /tmp -maxdepth 1 -type f -mtime +3 -delete 2>/dev/null || true
USED=$(du -sm /root 2>/dev/null | awk '{print $1}')
PCT=$(( USED * 100 / 15360 ))
echo "[$(date '+%Y-%m-%d %H:%M:%S')] /root used ${USED}MB of 15GiB quota (${PCT}%)"
[ "$PCT" -ge 85 ] && echo "WARNING: disk quota usage ${PCT}%!"
exit 0
