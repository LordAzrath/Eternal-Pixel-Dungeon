# Eternal Pixel Dungeon

**Eternal Pixel Dungeon** is an Android-first, single-player, turn-based roguelike built on the open-source Estranged Pixel Dungeon codebase. This repository is the beginning of a larger independent game project: new classes, races, enemies, bosses, items, progression systems, secrets, and story will be developed in stages.

> **Current development version: 0.0.0.2** — directory-scoped Termux commands and shortcut cleanup. The game is still an early work in progress.

## Project identity

| Setting | Value |
| --- | --- |
| Display name | Eternal Pixel Dungeon |
| Android application ID | `com.lordazrath.eternalpixeldungeon` |
| Android source namespace | `com.shatteredpixel.shatteredpixeldungeon.android` (retained for compatibility) |
| Version name | Root `VERSION` file |
| Android version code | `1008` |
| Primary platform | Android |

The Android application ID is separate from the Java namespace. Keeping the inherited namespace avoids breaking the existing launcher class and manifest-relative activity names. The new application ID allows Eternal Pixel Dungeon to be installed alongside the original Estranged Pixel Dungeon app.

## Termux command shortcuts

Install or refresh the commands from inside the project:

```bash
cd ~/Eternal-Pixel-Dungeon
bash scripts/install-termux-shortcuts.sh
source ~/.bashrc
```

The global `Eternal <command>` prefix (also `eternal` and `EPD`) works from any directory and runs inside `~/Eternal-Pixel-Dungeon`. Invoking `Eternal` without a command changes the interactive shell into the project directory. Prefix calls with a command use a subshell, so they leave the caller's directory unchanged. Termux:Widget entries are named `Eternal Help`, `Eternal Update`, etc. and always enter the project before dispatching.

| Command | Purpose |
| --- | --- |
| `Help` | Show command help |
| `Update` / `Pull` | Fast-forward from GitHub `origin/main` |
| `Version` | Show app version and identifiers |
| `Deps` | Refresh Gradle dependencies |
| `Test` | Run core JVM tests |
| `Check` / `Verify` | Run Gradle checks |
| `Lint` | Run Android lint (requires SDK) |
| `Build` / `Android` | Build Android debug APK (requires SDK) |
| `Release` | Build Android release APK (requires SDK) |
| `Clean` | Clean Gradle outputs |
| `Status` | Show Git status and remotes |
| `Log` | Show recent commits |
| `Doctor` / `Diagnose` | Diagnose Java, Gradle, Git, SDK, and branch setup |
| `Branch` | Safely rename local `master` to `main` when clean |
| `Upstream` | Fetch Estranged upstream without merging |
| `Shortcuts` | List shortcuts |
| `Setup` | Reinstall shortcut commands |

The obsolete `epd-*` executable aliases are removed; the intentional global shell prefixes `Eternal`, `eternal`, and `EPD` are installed by the shortcut installer.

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
