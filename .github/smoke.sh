#!/usr/bin/env bash
# Smoke test: serves the production build and checks the home page and every tool page answer 200.
set -euo pipefail
PORT=3123
pnpm exec next start -p "$PORT" >/dev/null 2>&1 &
trap 'kill $! 2>/dev/null || true' EXIT
for _ in $(seq 30); do curl -fs -o /dev/null "http://localhost:$PORT" && break; sleep 1; done
for p in / $(ls -d app/tools/*/ | sed 's#^app##; s#/$##'); do
  curl -fsS -o /dev/null "http://localhost:$PORT$p"
  echo "OK $p"
done
