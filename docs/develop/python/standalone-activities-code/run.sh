#!/usr/bin/env bash
#
# Exercise all Python code samples from standalone-activities.mdx.
#
# Prerequisites:
#   - temporal server running on localhost:7233 (temporal server start-dev)
#   - uv installed
#
set -euo pipefail

cd "$(dirname "$0")"

echo "=== Installing dependencies ==="
uv sync --quiet

echo ""
echo "=== Starting worker in background ==="
uv run python worker.py &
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
echo "=== execute_activity.py (execute a standalone activity) ==="
uv run python execute_activity.py

echo ""
echo "=== start_activity.py (start without waiting, then get result) ==="
uv run python start_activity.py

echo ""
echo "=== list_activities.py ==="
uv run python list_activities.py

echo ""
echo "=== count_activities.py ==="
uv run python count_activities.py

echo ""
echo "=== All Python samples executed successfully ==="
