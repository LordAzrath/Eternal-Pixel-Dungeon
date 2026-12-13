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
make_wrapper() {
  local name="$1" action="$2"
  cat > "$BIN/$name" <<EOF
#!/usr/bin/env bash
ROOT="$ROOT"
[ -d "\$ROOT" ] && [ -f "\$ROOT/scripts/epd" ] || { echo "Eternal Pixel Dungeon checkout or dispatcher missing." >&2; exit 2; }
cd "\$ROOT" || exit 2
exec bash "\$ROOT/scripts/epd" "$action" "\$@"
EOF
  chmod 755 "$BIN/$name"
}
for entry in \
  Help:help Backup:backup Update:update Pull:pull UpdateApp:update-app \
  Run:run Deps:deps Test:test Tests:tests Check:check Verify:verify \
  Lint:lint Build:build Android:android Install:install BuildInstall:build-install \
  SetupSigning:signing-setup APK:apk APKBackup:apk-backup Release:release \
  Clean:clean Status:status Log:logs Logs:logs Version:version \
  Doctor:diagnose Diagnose:diagnose Upstream:upstream Shortcuts:shortcuts \
  Setup:setup Branch:branch; do
  make_wrapper "${entry%%:*}" "${entry#*:}"
done

for name in epd epd-update epd-pull epd-upstream epd-deps epd-test epd-check epd-verify epd-lint epd-build epd-android epd-release epd-clean epd-status epd-log epd-version epd-doctor epd-shortcuts epd-setup epd-help epd-branch epd-diagnose; do
  rm -f "$BIN/$name"
done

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
echo "Installed Eternal global prefixes: Eternal, eternal, EPD, and matching Eternal* helpers."
echo "Update App now uses GitHub Actions; Build remains the optional local Gradle build."
echo "Apply shell changes with: source ~/.bashrc"
echo "Refresh the Termux:Widget shortcut list."
