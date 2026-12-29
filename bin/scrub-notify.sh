#!/bin/sh
set -eu
quiet=0
[ "${1:-}" = "-q" ] && { quiet=1; shift; }
url="${1:?missing url}"
ok=$(curl -fsS "$url" | grep -c '"state":"clean"' || true)
[ "$quiet" -eq 0 ] && printf 'clean_pools=%s\n' "$ok"
exit 0