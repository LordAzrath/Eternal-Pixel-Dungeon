# Changelog

## 0.0.0.2 — Project-scoped Termux commands

- Reworked Aster and Eternal Pixel Dungeon Termux shortcuts to check the current working directory before running.
- Removed EPD-prefixed global command aliases; use short commands from inside the EPD project directory.
- Unified the shared shell command dispatcher so identical command names select Aster or EPD based on the current project directory.
- Shortcut wrappers no longer silently change directories before executing.
- Increased the Android version code to 1008.

## 0.0.0.1 — Eternal identity and tooling

- Set the product version to 0.0.0.1 and Android version code to 1007.
- Rebranded the Android app identity, launcher icon, title screen, and About screen.
- Added separate attribution for the Estranged Pixel Dungeon source project.
- Updated default English update and save-warning messages.
- Rebuilt the Termux command helper and expanded shortcuts.
- Improved Android SDK setup in the GitHub Actions build workflow.
- Corrected Android target SDK metadata and iOS launcher class metadata.
