# Eternal Pixel Dungeon

**Eternal Pixel Dungeon** is an independent, long-term Pixel Dungeon project built on the open-source Estranged Pixel Dungeon codebase. The project aims to grow into a substantial turn-based roguelike with expanded classes, races, enemies, bosses, items, progression, secrets, and story.

> **Development version:** `0.0.0.0` — early foundation stage. Features and design decisions are subject to change.

## Project goals

- Android-first development, with desktop support retained where practical.
- Preserve the familiar grid-based, turn-based Pixel Dungeon foundation while developing a distinct game.
- Build new content in deliberate, testable stages.
- Keep the original Estranged Pixel Dungeon project and installation separate from Eternal Pixel Dungeon.

## Getting started

The repository includes a Gradle wrapper and a small Termux command helper.

| Command | Purpose |
| --- | --- |
| `./scripts/epd help` | Show available commands |
| `./scripts/epd update` | Fast-forward from your GitHub `origin/main` |
| `./scripts/epd deps` | Refresh Gradle dependencies |
| `./scripts/epd test` | Run core JVM tests |
| `./scripts/epd check` | Run Gradle verification checks |
| `./scripts/epd build` | Build the Android debug APK when an Android SDK is configured |
| `./scripts/epd status` | Show Git and project status |
| `./scripts/epd doctor` | Check Java, Gradle, Git remotes, and Android SDK |
| `./scripts/epd shortcuts` | Explain optional Termux command shortcuts |

To install short Termux commands such as `epd-update`, `epd-test`, and `epd-build`, run:

```sh
sh scripts/install-termux-shortcuts.sh
```

The installer creates small command wrappers in Termux's executable directory. It does not change game files.

## Building

The Android build requires JDK 17 and Android SDK platform/build tools for API 35. On-device Termux builds may need additional SDK setup. GitHub Actions is configured to build the debug APK on GitHub-hosted runners and publish it as a workflow artifact.

## Project identity

- Display name: **Eternal Pixel Dungeon**
- Android application ID: `com.lordazrath.eternalp ixeldungeon` (remove the visual space: `com.lordazrath.eternalpixeldungeon`)
- Android namespace: retained from the upstream launcher package to avoid breaking class resolution.
- Version name: read from the root `VERSION` file.
- Version code: retained at 1006 for compatibility; it is not the human-readable version.

## Origins, attribution, and licence

Eternal Pixel Dungeon is derived from **Estranged Pixel Dungeon**, which continues **Re-ARranged Pixel Dungeon**, itself based on **Shattered Pixel Dungeon**.

- Estranged Pixel Dungeon: https://github.com/ijulee/estranged-pixel-dungeon
- Re-ARranged Pixel Dungeon: https://github.com/Hoto-Mocha/Re-ARranged-Pixel-Dungeon/
- Shattered Pixel Dungeon: https://github.com/00-Evan/shattered-pixel-dungeon

This repository retains the upstream GPL-3.0 licence and notices. See [LICENSE.txt](LICENSE.txt). Modifications and distribution must continue to comply with the applicable GPL terms and preserve required attribution.

## Repository remotes

- `origin`: this Eternal Pixel Dungeon repository.
- `upstream`: the original Estranged Pixel Dungeon repository.

Fetch upstream changes deliberately; do not merge them automatically into the game.
