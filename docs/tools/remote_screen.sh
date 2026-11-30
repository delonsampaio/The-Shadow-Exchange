#!/bin/bash
# The Player Screen as a web link for remote players (instead of a Discord screen share).
#   bash docs/tools/remote_screen.sh start    start the server and a Cloudflare quick tunnel; prints the link
#   bash docs/tools/remote_screen.sh local    the server only, http://127.0.0.1:8765/ (testing on this Mac)
#   bash docs/tools/remote_screen.sh stop     stop both (the link dies)
#   bash docs/tools/remote_screen.sh status
# The link is new every time it starts. It only ever shows what the TV shows (see remote_screen.py).
# Needs: cloudflared (brew install cloudflared). Logs and pid files live in $TMPDIR/shadow-remote/.
set -u
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
RUN="${TMPDIR:-/tmp}/shadow-remote"; mkdir -p "$RUN"
PORT=8765

alive() { [ -f "$RUN/$1.pid" ] && kill -0 "$(cat "$RUN/$1.pid")" 2>/dev/null; }

start_server() {
  if alive server; then return 0; fi
  nohup python3 -I "$ROOT/docs/tools/remote_screen.py" --port "$PORT" > "$RUN/server.log" 2>&1 &
  echo $! > "$RUN/server.pid"; sleep 1
  alive server || { echo "The server did not start:"; cat "$RUN/server.log"; exit 1; }
}

stop_all() {
  for p in tunnel server; do
    if alive "$p"; then kill "$(cat "$RUN/$p.pid")" 2>/dev/null; fi
    rm -f "$RUN/$p.pid"
  done
}

case "${1:-}" in
  start)
    command -v cloudflared >/dev/null || { echo "cloudflared is missing: brew install cloudflared"; exit 1; }
    start_server
    if ! alive tunnel; then
      : > "$RUN/tunnel.log"
      nohup cloudflared tunnel --no-autoupdate --url "http://127.0.0.1:$PORT" > "$RUN/tunnel.log" 2>&1 &
      echo $! > "$RUN/tunnel.pid"
    fi
    for _ in $(seq 1 30); do
      URL=$(grep -o 'https://[a-z0-9-]*\.trycloudflare\.com' "$RUN/tunnel.log" | head -1)
      [ -n "$URL" ] && break; sleep 1
    done
    if [ -z "${URL:-}" ]; then echo "No link after 30 s; the tunnel log says:"; tail -5 "$RUN/tunnel.log"; exit 1; fi
    echo "$URL" > "$RUN/url"
    echo "Link for the remote players: $URL"
    ;;
  local) start_server; echo "Local test: http://127.0.0.1:$PORT/  (stop with: bash docs/tools/remote_screen.sh stop)" ;;
  stop) stop_all; rm -f "$RUN/url"; echo "Stopped: the link no longer works." ;;
  status)
    alive server && echo "server: running on 127.0.0.1:$PORT" || echo "server: stopped"
    alive tunnel && echo "link: $(cat "$RUN/url" 2>/dev/null || echo starting)" || echo "link: off"
    ;;
  *) echo "Usage: bash docs/tools/remote_screen.sh start|local|stop|status"; exit 2 ;;
esac
