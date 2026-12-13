# Eternal Pixel Dungeon

**Eternal Pixel Dungeon** is an Android-first, single-player, turn-based roguelike built on the open-source Estranged Pixel Dungeon codebase. This repository is the beginning of a larger independent game project: new classes, races, enemies, bosses, items, progression systems, secrets, and story will be developed in stages.

> **Current development version: 0.0.0.5** — a complete Eternal Pixel Dungeon identity overhaul, with a new Obsidian Reliquary brand system and refreshed Android launcher treatment. The game remains an early work in progress.

## Project identity

| Setting | Value |
| --- | --- |
| Display name | Eternal Pixel Dungeon |\n| Brand system | [Obsidian Reliquary](BRAND_GUIDE.md) |\n| Core line | The depths remember. |
| Android application ID | `com.lordazrath.eternalpixeldungeon` |
| Android source namespace | `com.shatteredpixel.shatteredpixeldungeon.android` (retained for compatibility) |
| Version name | Root `VERSION` file |
| Android version code | `1008` (kept stable for this development line) |
| Minimum Android API | `24` |
| Primary platform | Android |

The Android application ID is separate from the Java namespace. Keeping the inherited namespace avoids breaking the existing launcher class and manifest-relative activity names. The new application ID allows Eternal Pixel Dungeon to be installed alongside the original Estranged Pixel Dungeon app.

## Fast Termux workflow

The normal phone workflow no longer compiles Gradle locally:

| Command | Purpose |
| --- | --- |
| `Eternal Update` | Pull source updates from GitHub |
| `Eternal Update App` | Reuse the latest successful GitHub APK build, or request a new one when needed; validate, back up and open the installer |
| `Eternal Run` | Launch the installed game |
| `Eternal Status` | Show source and local APK status |
| `Eternal Check` | Run verification checks |

`Update App` uses GitHub Actions and the GitHub CLI (`gh`); it does not run Gradle on the phone. It waits for an in-progress build, reuses a successful artifact where possible, and only requests a fresh workflow run when there is no usable build. The APK is checked for ZIP integrity, package ID, version, version code and launcher activity before replacing the local APK. The previous APK is backed up, and Android's installer still requires confirmation.

## One-time remote signing setup

Android only permits an installed app to be updated by an APK signed with the same certificate. The remote builder therefore needs the phone's existing Gradle debug keystore; otherwise a GitHub-hosted debug build would have a different signature and Android would reject it as an update.

1. Install and authenticate GitHub CLI in Termux (`pkg install gh`, then `gh auth login`).
2. Run `Eternal Signing Setup` once. It uploads the existing `~/.android/debug.keystore` as the encrypted repository Actions secret `EPD_DEBUG_KEYSTORE_BASE64`.
3. The script deliberately refuses to generate a replacement key, because that would not match an already-installed local build.

The workflow uses a temporary key for pull-request compile checks if the secret is not configured, but it does not publish an installable APK in that case. Builds on `main` require the stable key and publish the validated APK artifact for 14 days.

## Optional local development commands

| Command | Purpose |
| --- | --- |
| `Build` | Build Android debug APK locally (requires Android SDK) |
| `Build Install` | Local Gradle build, back up previous APK, then open installer |
| `Install` | Validate and open the current local APK installer |
| `APK` / `APK Backup` | Inspect APK metadata or create a backup |
| `Test` | Run core JVM tests |
| `Deps` | Refresh Gradle dependencies |
| `Lint` | Run Android lint (requires SDK) |
| `Release` | Build Android release APK (requires SDK) |
| `Clean` | Clean Gradle outputs |
| `Logs` | Show recent Git commits |
| `Version` | Show app version and identifiers |
| `Diagnose` | Diagnose Java, Gradle, Git, SDK and Android helper tools |
| `Upstream` | Fetch Estranged upstream without merging |
| `Shortcuts` | List and refresh Termux shortcuts |

## Termux command shortcuts

Install or refresh the commands from inside the project:

```bash
cd ~/Eternal-Pixel-Dungeon
bash scripts/install-termux-shortcuts.sh
source ~/.bashrc
```

The global `Eternal <command>` prefix (also `eternal` and `EPD`) works from any directory and runs inside `~/Eternal-Pixel-Dungeon`. Invoking `Eternal` without a command changes the interactive shell into the project directory. Prefix calls with a command use a subshell, so they leave the caller's directory unchanged. Termux:Widget entries use the same action labels as Aster wherever actions overlap (for example, `Eternal Update`, `Eternal Update App`, `Eternal Run`, `Eternal Check`, `Eternal Diagnose` and `Eternal Status`). EPD-only actions retain their own names, including `Eternal Build` and the one-time `Eternal Signing Setup`.

## Build requirements

- JDK 17
- Gradle wrapper (Gradle 8.13)
- Android SDK Platform 35 and Android build tools 35.0.0 for local Android builds
- GitHub CLI (`gh`) authenticated to `LordAzrath/Eternal-Pixel-Dungeon` for remote APK updates and signing setup

GitHub Actions installs the Android SDK on hosted Linux runners. The Android SDK is not required on the phone for the normal `Update App` workflow.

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
