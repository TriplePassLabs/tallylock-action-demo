#!/usr/bin/env bash
# Throwaway (TallyLock 0.2 step 5, build step 3): receipt files at this commit (C) and at its parent (D).
set -euo pipefail
T=/tmp/v/bin/tallylock
mkdir -p "$GITHUB_WORKSPACE/receipts"
receipt() {
  local dir=$1 name=$2 plan
  plan=$(cd "$dir" && "$T" run --no-anchor --no-tsa --json -- python3 -c "print('tested by the builder')" | jq -r .plan_id)
  (cd "$dir" && "$T" export "$plan" --format receipt --out "$GITHUB_WORKSPACE/receipts/$name.tallylock.json" --json > /dev/null)
}
receipt "$GITHUB_WORKSPACE" C
git worktree add -q --detach /tmp/parent HEAD~1
receipt /tmp/parent D
ls -la "$GITHUB_WORKSPACE/receipts"
