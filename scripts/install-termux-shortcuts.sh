#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$HOME/Eternal-Pixel-Dungeon"
[ -d "$ROOT" ] || { echo "Eternal Pixel Dungeon checkout not found at $ROOT" >&2; exit 2; }
ROOT="$(CDPATH= cd -- "$ROOT" && pwd -P)"
[ -f "$ROOT/scripts/epd" ] || { echo "Eternal Pixel Dungeon dispatcher is missing." >&2; exit 2; }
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
  printf 'sh "$ROOT/scripts/epd" %q\n' "$action" >> "$target"
  cat >> "$target" <<'WIDGET'
RESULT=$?
echo
echo "Eternal Pixel Dungeon command finished with exit code $RESULT."
echo "Leaving an interactive Termux shell in $ROOT."
exec bash -l
WIDGET
  chmod 700 "$target"
}
for label in Help Update Deps Test Check Lint Build Android Release Clean Status Log Version Doctor Diagnose Upstream Shortcuts Setup Branch; do
  case "$label" in
    Help) action=help;; Update) action=update;; Deps) action=deps;; Test) action=test;;
    Check) action=check;; Lint) action=lint;; Build) action=build;; Android) action=android;;
    Release) action=release;; Clean) action=clean;; Status) action=status;; Log) action=log;;
    Version) action=version;; Doctor) action=doctor;; Diagnose) action=diagnose;;
    Upstream) action=upstream;; Shortcuts) action=shortcuts;; Setup) action=setup;; Branch) action=branch;;
  esac
  write_widget "$label" "$action"
done

# Keep the existing prefix-free executable commands, but make each one
# self-locating so it is safe to invoke from any starting directory.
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
for entry in Help:help Update:update Pull:pull Deps:deps Test:test Tests:tests Check:check Verify:verify Lint:lint Build:build Android:android Release:release Clean:clean Status:status Log:log Version:version Doctor:doctor Diagnose:diagnose Upstream:upstream Shortcuts:shortcuts Setup:setup Branch:branch; do
  make_wrapper "${entry%%:*}" "${entry#*:}"
done
# Remove obsolete project-prefix executable aliases only.
for name in epd epd-update epd-pull epd-upstream epd-deps epd-test epd-check epd-verify epd-lint epd-build epd-android epd-release epd-clean epd-status epd-log epd-version epd-doctor epd-shortcuts epd-setup epd-help epd-branch epd-diagnose; do
  rm -f "$BIN/$name"
done

BASHRC="$HOME/.bashrc"
TMP="$(mktemp)"
if [ -f "$BASHRC" ]; then
  awk '
    $0 == "# >>> PROJECT-SCOPED COMMANDS >>>" || $0 == "# >>> ETERNAL PREFIX >>>" { skip=1; next }
    $0 == "# <<< PROJECT-SCOPED COMMANDS <<<" || $0 == "# <<< ETERNAL PREFIX <<<" { skip=0; next }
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
EternalUpdate() { eternal_command update "$@"; }
EternalTest() { eternal_command test "$@"; }
EternalBuild() { eternal_command build "$@"; }
EternalStatus() { eternal_command status "$@"; }
EternalDoctor() { eternal_command doctor "$@"; }
EternalShortcuts() { eternal_command shortcuts "$@"; }
# <<< ETERNAL PREFIX <<<
BLOCK
bash -n "$TMP"
mv "$TMP" "$BASHRC"
echo "Installed Eternal global prefixes: Eternal, eternal, EPD, and Eternal* helpers."
echo "Eternal-prefixed commands change the current shell into $ROOT before dispatch; widgets and standalone commands enter it in their launch process."
echo "Apply shell changes with: source ~/.bashrc"
echo "Refresh the Termux:Widget shortcut list."
