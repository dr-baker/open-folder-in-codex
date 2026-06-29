#!/bin/sh
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
workflow="$repo_dir/workflow/Open Folder in Codex.workflow"

plutil -lint \
  "$workflow/Contents/Info.plist" \
  "$workflow/Contents/Resources/document.wflow"

encoded=$(/usr/bin/osascript -l JavaScript -e 'function run(argv) { return encodeURIComponent(argv[0]); }' '/tmp/Codex Test')

if [ "$encoded" != "%2Ftmp%2FCodex%20Test" ]; then
  echo "Unexpected URL encoding: $encoded" >&2
  exit 1
fi

echo "OK"

