#!/usr/bin/env bash
# Throwaway (TallyLock 0.2 step 5, build step 3): a production label made by tallylock label sign itself.
set -euo pipefail
T=/tmp/v/bin/tallylock
name=prod-github-builder
tag=()
case "$GITHUB_REF" in refs/tags/sigtest/s3-annot*) name=prod-annotated-git-tag; tag=(--git-tag "$GITHUB_REF");; esac
dir="out/production/$name"
mkdir -p "$dir"
cp receipts/C.tallylock.json "$dir/receipt.tallylock.json"
if ! "$T" label sign "$dir/receipt.tallylock.json" "${tag[@]}" --public-log-ok --json > "$dir/sign-report.json"; then
  cat "$dir/sign-report.json"; exit 1
fi
cat "$dir/sign-report.json"; echo
"$T" label verify "$dir/receipt.tallylock.json" "$dir/receipt.tallylock.label.sigstore.json" --github "$GITHUB_REPOSITORY" --human
