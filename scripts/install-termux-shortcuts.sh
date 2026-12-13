#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$HOME/Eternal-Pixel-Dungeon"
[ -d "$ROOT" ] || { echo "Eternal Pixel Dungeon checkout not found at $ROOT" >&2; exit 2; }
ROOT="$(CDPATH= cd -- "$ROOT" && pwd -P)"
[ -f "$ROOT/scripts/epd" ] || { echo "Eternal Pixel Dungeon dispatcher is missing." >&2; exit 2; }
for required in epd-apk update-epd-app.sh setup-epd-signing.sh; do
  [ -f "$ROOT/scripts/$required" ] || { echo "Eternal helper is missing: $required" >&2; exit 2; }
done
[ -n "${PREFIX:-}" ] || { echo "Run this installer from Termux." >&2; exit 2; }
SHORTCUTS="$HOME/.shortcuts"
mkdir -p "$SHORTCUTS"

write_widget() {
  local label="$1" action="$2" target
  target="$SHORTCUTS/Eternal $label"
  cat > "$target" <<'WIDGET'
#!/data/data/com.termux/files/usr/bin/bash
set -u
ROOT="$HOME/Eternal-Pixel-Dungeon"
if [ ! -d "$ROOT" ] || [ ! -f "$ROOT/scripts/epd" ]; then
  echo "Eternal Pixel Dungeon checkout or dispatcher is missing: $ROOT"
  read -r -p "Press Enter to close... " _; exit 2
fi
ROOT="$(CDPATH= cd -- "$ROOT" && pwd -P)" || exit 2
cd "$ROOT" || exit 2
WIDGET
  printf 'bash "$ROOT/scripts/epd" %q\n' "$action" >> "$target"
  cat >> "$target" <<'WIDGET'
RESULT=$?
echo
echo "Eternal Pixel Dungeon command finished with exit code $RESULT."
echo "Leaving an interactive Termux shell in $ROOT."
exec bash -l
WIDGET
  chmod 700 "$target"
}

for old in "Eternal Doctor" "Eternal Log" "Eternal Android" "Eternal Setup"; do
  rm -f "$SHORTCUTS/$old"
done

for item in \
  "Help:help" "Backup:backup" "Update:update" "Update App:update-app" \
  "Run:run" "Check:check" "Build:build" "Install:install" \
  "Build Install:build-install" "Signing Setup:signing-setup" \
  "APK:apk" "APK Backup:apk-backup" "Test:test" "Deps:deps" \
  "Lint:lint" "Release:release" "Clean:clean" "Status:status" \
  "Logs:logs" "Version:version" "Diagnose:diagnose" \
  "Upstream:upstream" "Shortcuts:shortcuts" "Branch:branch"; do
  write_widget "${item%%:*}" "${item#*:}"
done

if [ -d "$PREFIX/bin" ] && [ -w "$PREFIX/bin" ]; then BIN="$PREFIX/bin"; else BIN="$HOME/.local/bin"; mkdir -p "$BIN"; fi

BASHRC="$HOME/.bashrc"
TMP="$(mktemp)"
if [ -f "$BASHRC" ]; then
  awk '
    $0 == "# >>> ETERNAL PREFIX >>>" { skip=1; next }
    $0 == "# <<< ETERNAL PREFIX <<<" { skip=0; next }
    !skip { print }
  ' "$BASHRC" > "$TMP"
fi
cat >> "$TMP" <<'BLOCK'

# >>> ETERNAL PREFIX >>>
eternal_command() {
  local root
  root="$(CDPATH= cd -- "$HOME/Eternal-Pixel-Dungeon" 2>/dev/null && pwd -P)" || { echo "Eternal Pixel Dungeon checkout not found at $HOME/Eternal-Pixel-Dungeon" >&2; return 2; }
  [ -f "$root/scripts/epd" ] || { echo "Eternal Pixel Dungeon dispatcher is missing." >&2; return 2; }
  ( cd "$root" && bash "$root/scripts/epd" "$@" )
}
Eternal() {
  local root
  root="$(CDPATH= cd -- "$HOME/Eternal-Pixel-Dungeon" 2>/dev/null && pwd -P)" || { echo "Eternal Pixel Dungeon checkout not found at $HOME/Eternal-Pixel-Dungeon" >&2; return 2; }
  [ -f "$root/scripts/epd" ] || { echo "Eternal Pixel Dungeon dispatcher is missing." >&2; return 2; }
  cd "$root" || return 2
  if [ "$#" -gt 0 ]; then bash "$root/scripts/epd" "$@"; fi
}
eternal() { Eternal "$@"; }
EPD() { Eternal "$@"; }
EternalHelp() { eternal_command help "$@"; }
EternalBackup() { eternal_command backup "$@"; }
EternalUpdate() { eternal_command update "$@"; }
EternalUpdateApp() { eternal_command update-app "$@"; }
EternalRun() { eternal_command run "$@"; }
EternalCheck() { eternal_command check "$@"; }
EternalTest() { eternal_command test "$@"; }
EternalBuild() { eternal_command build "$@"; }
EternalInstall() { eternal_command install "$@"; }
EternalBuildInstall() { eternal_command build-install "$@"; }
EternalSigningSetup() { eternal_command signing-setup "$@"; }
EternalSetupSigning() { eternal_command signing-setup "$@"; }
EternalAPK() { eternal_command apk "$@"; }
EternalAPKBackup() { eternal_command apk-backup "$@"; }
EternalStatus() { eternal_command status "$@"; }
EternalDiagnose() { eternal_command diagnose "$@"; }
EternalDoctor() { eternal_command diagnose "$@"; }
EternalLogs() { eternal_command logs "$@"; }
EternalShortcuts() { eternal_command shortcuts "$@"; }
# <<< ETERNAL PREFIX <<<
BLOCK
bash -n "$TMP"
mv "$TMP" "$BASHRC"

# Shared command names are routed by the current project directory.
install -m 755 "$ROOT/scripts/project-shortcut-dispatch.sh" "$BIN/project-shortcut-dispatch"
for name in Help Backup Update Pull UpdateApp Run Start Stop Restart Status Logs Log Dashboard Diagnose Doctor Check Test Tests Maintenance Publicity Shortcuts AppSetup CompanionSetup BootSetup NotificationsTest NotificationsSetup Model MemoryStatus MemoryVerify MemoryOptimize MemorySearch MemoryReindex MemoryEvents MemoryMessages MemorySnapshot MemoryRecordHistory Version Once Index Assets Preflight Validate Render Search Asset NewProject Reference Review Export Deps Lint Build Install BuildInstall SigningSetup SetupSigning Signing App Companion Boot Health Notifications Memory APK APKBackup Release Clean Upstream Branch Setup ShortcutsCheck; do
  ln -sf "$BIN/project-shortcut-dispatch" "$BIN/$name"
done
echo "Installed directory-scoped shortcuts in $BIN. Commands route by the project directory, without a project prefix."
echo "Signing aliases: SigningSetup, SetupSigning, Eternal Signing Setup, and the Eternal Signing Setup widget."
echo "Installed Eternal global prefixes: Eternal, eternal, EPD, and matching Eternal* helpers."
echo "Update App now uses GitHub Actions; Build remains the optional local Gradle build."
echo "Apply shell changes with: source ~/.bashrc"
echo "Refresh the Termux:Widget shortcut list."
