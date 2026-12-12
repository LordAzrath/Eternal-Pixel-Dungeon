# Eternal Pixel Dungeon

**Eternal Pixel Dungeon** is an Android-first, single-player, turn-based roguelike built on the open-source Estranged Pixel Dungeon codebase. This repository is the beginning of a larger independent game project: new classes, races, enemies, bosses, items, progression systems, secrets, and story will be developed in stages.

> **Current development version: 0.0.0.1** — foundational rebrand and development-tooling release. The game is still an early work in progress.

## Project identity

| Setting | Value |
| --- | --- |
| Display name | Eternal Pixel Dungeon |
| Android application ID | `com.lordazrath.eternalpixeldungeon` |
| Android source namespace | `com.shatteredpixel.shatteredpixeldungeon.android` (retained for compatibility) |
| Version name | Root `VERSION` file |
| Android version code | `1007` |
| Primary platform | Android |

The Android application ID is separate from the Java namespace. Keeping the inherited namespace avoids breaking the existing launcher class and manifest-relative activity names. The new application ID allows Eternal Pixel Dungeon to be installed alongside the original Estranged Pixel Dungeon app.

## Termux command shortcuts

Install the command wrappers once:

```sh
cd ~/Eternal-Pixel-Dungeon
sh scripts/install-termux-shortcuts.sh
```

Then use either the short command form or the named project command:

| Command | Purpose |
| --- | --- |
| `epd` / `Eternal` | Show help |
| `epd-update` / `epd-pull` | Fast-forward from GitHub `origin/main` |
| `epd-version` | Show app version and identifiers |
| `epd-deps` | Refresh Gradle dependencies |
| `epd-test` | Run core JVM tests |
| `epd-check` / `epd-verify` | Run Gradle checks |
| `epd-lint` | Run Android lint (requires Android SDK) |
| `epd-build` / `epd-android` | Build Android debug APK (requires Android SDK) |
| `epd-release` | Build Android release APK (requires Android SDK) |
| `epd-clean` | Clean Gradle outputs |
| `epd-status` | Show Git status and remotes |
| `epd-log` | Show recent commits |
| `epd-doctor` | Diagnose Java, Gradle, Git, SDK, and branch setup |
| `epd-branch` | Safely rename local `master` to `main` when clean |
| `epd-upstream` | Fetch Estranged upstream without merging |
| `epd-shortcuts` | List shortcuts |
| `epd-setup` | Reinstall shortcut wrappers |

The general command accepts forms such as `epd Update`, `epd Test`, `Eternal Update`, and `Eternal Test`. Standalone aliases are also installed, including `Update`, `Test`, `Check`, `Build`, `Status`, `Version`, `Doctor`, and `Setup`.

## Build requirements

- JDK 17
- Gradle wrapper (Gradle 8.13)
- Android SDK Platform 35 and Android build tools 35.0.0 for local Android builds

On-device Termux builds need an Android SDK configured through `ANDROID_HOME`, `ANDROID_SDK_ROOT`, or `local.properties`. If the SDK is not installed on the phone, GitHub Actions can build the APK on a hosted runner and publish it as an artifact.

## Project direction

The game remains Android-first. The existing grid-based, turn-based Pixel Dungeon foundation is being retained while new content is developed in deliberate, testable stages. Unfinalized game design decisions remain provisional.

## Upstream attribution and licence

Eternal Pixel Dungeon is derived from **Estranged Pixel Dungeon**, which continues **Re-ARranged Pixel Dungeon**, itself based on **Shattered Pixel Dungeon**.

- Estranged Pixel Dungeon: https://github.com/ijulee/estranged-pixel-dungeon
- Re-ARranged Pixel Dungeon: https://github.com/Hoto-Mocha/Re-ARranged-Pixel-Dungeon
- Shattered Pixel Dungeon: https://github.com/00-Evan/shattered-pixel-dungeon

The upstream GPL-3.0 licence and copyright notices are retained. See [LICENSE.txt](LICENSE.txt). Any distribution of modified binaries or source must comply with the applicable GPL terms and preserve required notices.

## Git remotes

- `origin`: this Eternal Pixel Dungeon repository.
- `upstream`: the original Estranged Pixel Dungeon repository.

Upstream changes are fetched for review and are never merged automatically.
