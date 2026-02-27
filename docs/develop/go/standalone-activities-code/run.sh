#!/usr/bin/env bash
#
# Exercise all Go code samples from standalone-activities.mdx.
#
# Prerequisites:
#   - temporal server running on localhost:7233 (temporal server start-dev)
#   - Go installed
#
set -euo pipefail

cd "$(dirname "$0")"

echo "=== Building ==="
go build ./...

echo ""
echo "=== Starting worker in background ==="
go run standalone-activity/helloworld/worker/main.go &
WORKER_PID=$!
sleep 2

cleanup() {
    echo ""
    echo "=== Stopping worker (PID $WORKER_PID) ==="
    kill "$WORKER_PID" 2>/dev/null || true
    wait "$WORKER_PID" 2>/dev/null || true
}
trap cleanup EXIT

echo ""
echo "=== Running starter (execute activity, list, count) ==="
go run standalone-activity/helloworld/starter/main.go

echo ""
echo "=== All Go samples executed successfully ==="
