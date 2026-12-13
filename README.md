# Eternal Pixel Dungeon

**Eternal Pixel Dungeon** is an Android-first, single-player, turn-based roguelike built on the open-source Estranged Pixel Dungeon codebase. This repository is the beginning of a larger independent game project: new classes, races, enemies, bosses, items, progression systems, secrets, and story will be developed in stages.

> **Current development version: 0.0.0.3** — validated APK installation, backup and launch commands, with Aster-compatible shortcut names. The game is still an early work in progress.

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

The global `Eternal <command>` prefix (also `eternal` and `EPD`) works from any directory and runs inside `~/Eternal-Pixel-Dungeon`. Invoking `Eternal` without a command changes the interactive shell into the project directory. Prefix calls with a command use a subshell, so they leave the caller's directory unchanged. Termux:Widget entries use the same action labels as Aster wherever actions overlap (for example, `Eternal Update`, `Eternal Update App`, `Eternal Run`, `Eternal Check`, `Eternal Diagnose` and `Eternal Status`). EPD-specific actions retain their own names.

| Command | Purpose |
| --- | --- |
| `Help` | Show command help |
| `Backup` | Back up the current debug APK |
| `Update` / `Pull` | Fast-forward from GitHub `origin/main` |
| `Update App` | Build, preserve the previous APK, then open the installer |
| `Run` | Launch the installed game |
| `Check` / `Verify` | Run Gradle verification checks |
| `Build` / `Android` | Build Android debug APK (requires SDK) |
| `Install` | Validate and open the debug APK in Android's installer |
| `Build Install` | Build, back up the previous APK, and open the installer |
| `APK` / `APK Backup` | Inspect APK metadata or create an APK backup |
| `Test` | Run core JVM tests |
| `Deps` | Refresh Gradle dependencies |
| `Lint` | Run Android lint (requires SDK) |
| `Release` | Build Android release APK (requires SDK) |
| `Clean` | Clean Gradle outputs |
| `Status` | Show Git status, remotes and debug APK availability |
| `Logs` | Show recent Git commits |
| `Version` | Show app version and identifiers |
| `Diagnose` | Diagnose Java, Gradle, Git, SDK and Android helper tools |
| `Branch` | Safely rename local `master` to `main` when clean |
| `Upstream` | Fetch Estranged upstream without merging |
| `Shortcuts` | List and refresh Termux shortcuts |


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
