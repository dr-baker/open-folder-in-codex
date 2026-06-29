# Open Folder in Codex

A tiny macOS Finder Quick Action that opens the selected folder as a Codex workspace.

It installs a user-level Automator workflow named **Open Folder in Codex**. In Finder, right-click a folder and choose **Quick Actions > Open Folder in Codex** or **Services > Open Folder in Codex**.

## Requirements

- macOS
- The Codex desktop app installed
- Codex version with `codex://new?path=` deep link support

## Install

```sh
./scripts/install.sh
```

The installer copies:

```text
Open Folder in Codex.workflow -> ~/Library/Services/
```

Then it refreshes the macOS Services registry.

## Use

1. Open Finder.
2. Right-click a folder.
3. Select **Quick Actions > Open Folder in Codex** or **Services > Open Folder in Codex**.

If the action does not appear immediately, relaunch Finder:

```sh
killall Finder
```

## Uninstall

```sh
./scripts/uninstall.sh
```

## Verify

```sh
./scripts/check.sh
```

This lints the workflow plists and verifies the URL encoding used for folder paths.

