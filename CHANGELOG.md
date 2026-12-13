# Changelog

## 0.0.0.5 — Eternal Pixel Dungeon identity overhaul

- Established the Obsidian Reliquary brand system while retaining the product name Eternal Pixel Dungeon.
- Added the canonical brand guide, Reliquary Sigil concept, restrained dark-fantasy palette and title-screen tagline.
- Reworked Android launcher vector resources around the new brand mark.
- Removed Shattered and Re-ARranged alternate identity selectors from player-facing About and Change History screens; retained upstream attribution and licence notices.
- Replaced inherited player-facing store/support/update copy with EPD-specific wording.
- Preserved the Android application ID, signing identity, inherited Java namespace and save compatibility.

## 0.0.0.4 — Remote Android builds and app updates

- Moved normal Android APK compilation to GitHub Actions.
- Added the remote APK updater, stable signing-key setup and APK validation.
- Added fast Termux workflows and retained optional local Gradle builds.

## 0.0.0.3 — APK management and release helpers

- Added APK inspection, validation, backups and installer handoff.
- Added project-scoped Termux commands and status/diagnostic helpers.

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
