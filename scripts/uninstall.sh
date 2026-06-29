#!/bin/sh
set -eu

target_workflow="$HOME/Library/Services/Open Folder in Codex.workflow"

rm -rf "$target_workflow"

if [ -x /System/Library/CoreServices/pbs ]; then
  /System/Library/CoreServices/pbs -update >/dev/null 2>&1 || true
fi

echo "Removed: $target_workflow"

