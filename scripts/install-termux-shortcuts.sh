#!/usr/bin/env sh
set -eu
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
EXPECTED="$ROOT"
CURRENT=$(pwd -P)
case "${PREFIX:-}" in
  "") echo "This shortcut installer is intended for Termux." >&2; exit 2 ;;
esac
case "$ROOT" in "$HOME/Eternal-Pixel-Dungeon") ;; *) echo "Unexpected EPD location: $ROOT (expected $HOME/Eternal-Pixel-Dungeon)" >&2; exit 2 ;; esac

if [ -d "$PREFIX/bin" ] && [ -w "$PREFIX/bin" ]; then
  BIN="$PREFIX/bin"
else
  BIN="$HOME/.local/bin"
  mkdir -p "$BIN"
fi

# Prefix-free command wrappers. Each checks the caller's current directory;
# no wrapper changes directories or runs from outside this checkout.
make_wrapper() {
  name="$1"
  action="$2"
  target="$BIN/$name"
  cat > "$target" <<EOF
#!/usr/bin/env sh
EXPECTED_ROOT="$ROOT"
CURRENT_ROOT=\$(pwd -P)
if [ "\$CURRENT_ROOT" != "\$EXPECTED_ROOT" ]; then
  echo "Eternal Pixel Dungeon commands only run from \$EXPECTED_ROOT" >&2
  exit 2
fi
exec sh "$ROOT/scripts/epd" "$action" "\$@"
EOF
  chmod 755 "$target"
}

for entry in \
  "Help:help" "Update:update" "Pull:pull" "Deps:deps" "Test:test" \
  "Tests:test" "Check:check" "Verify:verify" "Lint:lint" "Build:build" \
  "Android:android" "Release:release" "Clean:clean" "Status:status" \
  "Log:log" "Version:version" "Doctor:doctor" "Diagnose:diagnose" \
  "Upstream:upstream" "Shortcuts:shortcuts" "Setup:install-shortcuts" \
  "Branch:branch"; do
  name=${entry%%:*}
  action=${entry#*:}
  make_wrapper "$name" "$action"
done

# Delete the old global EPD-prefixed/general aliases.
for name in epd eternal Eternal EPD epd-update epd-pull epd-upstream epd-deps \
  epd-test epd-check epd-verify epd-lint epd-build epd-android epd-release \
  epd-clean epd-status epd-log epd-version epd-doctor epd-shortcuts \
  epd-setup epd-help epd-branch epd-diagnose; do
  rm -f "$BIN/$name"
done

# Install the same shared shell dispatcher as Aster. Re-running either
# project's installer leaves one consistent, directory-aware command layer.
BASHRC="$HOME/.bashrc"
TMP=$(mktemp)
if [ -f "$BASHRC" ]; then
  awk '
    $0 == "# >>> PROJECT-SCOPED COMMANDS >>>" { skip=1; next }
    $0 == "# <<< PROJECT-SCOPED COMMANDS <<<" { skip=0; next }
    !skip { print }
  ' "$BASHRC" > "$TMP"
fi
cat >> "$TMP" <<'EOF'

# >>> PROJECT-SCOPED COMMANDS >>>
project_command() {
  local here
  here="$(pwd -P)"
  if [ "$here" = "$HOME/Aster" ]; then
    node "$HOME/Aster/scripts/aster-command.js" "$@"
  elif [ "$here" = "$HOME/Eternal-Pixel-Dungeon" ]; then
    sh "$HOME/Eternal-Pixel-Dungeon/scripts/epd" "$@"
  elif [ "$here" = "$HOME/pixel-art-engine" ]; then
    sh "$HOME/pixel-art-engine/scripts/pixel-art-studio" "$@"
  else
    echo "Project command refused: enter ~/Aster, ~/Eternal-Pixel-Dungeon, or ~/pixel-art-engine first." >&2
    return 2
  fi
}
Aster() {
  if [ "$#" -eq 0 ]; then cd "$HOME/Aster"; return; fi
  if [ "$(pwd -P)" != "$HOME/Aster" ]; then
    echo "Aster commands only run from $HOME/Aster" >&2
    return 2
  fi
  node "$HOME/Aster/scripts/aster-command.js" "$@"
}
aster() { Aster "$@"; }
EOF
for name in Help Update Pull Deps Test Tests Check Verify Lint Build Android Release Clean Status Log Version Doctor Diagnose Upstream Shortcuts Setup Branch Index Catalog Search Assets Asset; do
  lower=$(printf '%s' "$name" | tr '[:upper:]' '[:lower:]')
  printf '%s() { project_command %s "$@"; }\n' "$name" "$lower" >> "$TMP"
done
cat >> "$TMP" <<'EOF'
# <<< PROJECT-SCOPED COMMANDS <<<
EOF
mv "$TMP" "$BASHRC"

echo "Installed prefix-free, directory-scoped EPD commands in $BIN."
echo "They only run from $ROOT; they do not change directories."
echo "The same shell commands dispatch by directory to Aster, EPD, or Pixel Art Studio."
echo "Apply shell commands now: . ~/.bashrc"
