#!/bin/sh
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
source_workflow="$repo_dir/workflow/Open Folder in Codex.workflow"
target_dir="$HOME/Library/Services"
target_workflow="$target_dir/Open Folder in Codex.workflow"

if [ ! -d "$source_workflow" ]; then
  echo "Missing workflow source: $source_workflow" >&2
  exit 1
fi

mkdir -p "$target_dir"
rm -rf "$target_workflow"
cp -R "$source_workflow" "$target_workflow"

if [ -x /System/Library/CoreServices/pbs ]; then
  /System/Library/CoreServices/pbs -update >/dev/null 2>&1 || true
fi

echo "Installed: $target_workflow"
echo "Use Finder > right-click a folder > Quick Actions or Services > Open Folder in Codex"

