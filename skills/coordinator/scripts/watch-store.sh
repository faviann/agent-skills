#!/usr/bin/env bash
# Blocks until the orchestrator writes a question or catch-up to the store, or until it is gone.
# Usage: watch-store.sh <store-dir> <orchestrator-agent-name-or-pane-id> [poll-seconds]
# Exit 0 and print "new: <file>" when questions.md or catchup.md changed since the last return;
# exit 2 and print "gone: <agent>" when herdr no longer knows the orchestrator.
set -u
store=$1 agent=$2 every=${3:-30}
marker="$store/.coordinator-read"
[ -e "$marker" ] || touch -d @0 "$marker"
while :; do
  for f in questions.md catchup.md; do
    if [ "$store/$f" -nt "$marker" ]; then
      touch "$marker"   # before the coordinator reads, so a later write still wakes the next run
      echo "new: $f"; exit 0
    fi
  done
  herdr agent get "$agent" >/dev/null 2>&1 || { echo "gone: $agent"; exit 2; }
  sleep "$every"
done
