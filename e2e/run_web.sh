#!/usr/bin/env bash
# Usage: e2e/run_web.sh [additional patrol test arguments...]

set -euo pipefail

ROOT_DIR=$(cd "$(dirname "$0")/.." && pwd)
BACKEND_BIN=${AFRODITE_BACKEND_BIN:-$ROOT_DIR/../afrodite-backend/target/debug/afrodite-backend}
# Keep these in sync with e2e/backend/config/simple_backend.toml.
WEB_PORT=47123
BACKEND_URL=http://127.0.0.1:47124

WORK_DIR=$ROOT_DIR/build/e2e

if [ ! -x "$BACKEND_BIN" ]; then
    echo "Backend binary not found: $BACKEND_BIN" >&2
    echo "Build it with 'cargo build' in afrodite-backend or set AFRODITE_BACKEND_BIN" >&2
    exit 1
fi

backend_status() {
    curl -s --noproxy '*' --max-time 2 -o /dev/null -w '%{http_code}' \
        "$BACKEND_URL/common_api/server_online"
}

if backend_status > /dev/null; then
    echo "Something is already listening on $BACKEND_URL. Stop it first." >&2
    exit 1
fi

make -s -C "$ROOT_DIR" prepare-web

rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR"
cp -r "$ROOT_DIR/e2e/backend/config" "$WORK_DIR/config"

cleanup() {
    kill "$BACKEND_PID" 2>/dev/null || true
    wait "$BACKEND_PID" 2>/dev/null || true
}

startup_failed() {
    echo "$1" >&2
    tail -n 30 "$WORK_DIR/backend.log" >&2
    exit 1
}

echo "Starting backend, log: $WORK_DIR/backend.log"
"$BACKEND_BIN" server \
    --config-dir "$WORK_DIR/config" \
    --data-dir "$WORK_DIR/data" \
    --sqlite-in-ram \
    > "$WORK_DIR/backend.log" 2>&1 &
BACKEND_PID=$!
trap cleanup EXIT

deadline=$((SECONDS + 60))
until [[ $(backend_status) == 200 ]]; do
    kill -0 "$BACKEND_PID" 2>/dev/null || startup_failed "Backend exited unexpectedly"
    (( SECONDS < deadline )) || startup_failed "Timed out waiting for the backend at $BACKEND_URL"
    sleep 1
done

cd "$ROOT_DIR"
HEADLESS_ARG=--web-headless
if [ "${E2E_HEADED:-0}" = "1" ]; then
    HEADLESS_ARG=--no-web-headless
fi

# The locale must be set explicitly as Flutter fails to start when
# browser language is derived from "C.UTF-8" system locale.
PATROL_ANALYTICS_ENABLED=false patrol test \
    --device chrome \
    "$HEADLESS_ARG" \
    --web-port "$WEB_PORT" \
    --web-server-timeout 300 \
    --web-locale en-US \
    --web-screenshot only-on-failure \
    --web-results-dir "$WORK_DIR/test-results" \
    --web-report-dir "$WORK_DIR/playwright-report" \
    --dart-define=DEBUG_SERVER_URL="$BACKEND_URL" \
    "$@"
