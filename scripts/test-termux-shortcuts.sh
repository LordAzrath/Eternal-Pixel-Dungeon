#!/usr/bin/env bash
set -Eeuo pipefail
SOURCE_ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)"
TEST_HOME="$(mktemp -d)"
trap 'rm -rf "$TEST_HOME"' EXIT
mkdir -p "$TEST_HOME/Eternal-Pixel-Dungeon/scripts" "$TEST_HOME/.shortcuts" "$TEST_HOME/prefix/bin"
: > "$TEST_HOME/Eternal-Pixel-Dungeon/VERSION"
cat > "$TEST_HOME/Eternal-Pixel-Dungeon/scripts/epd" <<'EOF'
#!/usr/bin/env sh
printf 'PWD=%s\n' "$(pwd -P)"
printf 'ARGS:'
for arg in "$@"; do printf ' <%s>' "$arg"; done
printf '\n'
EOF
: > "$TEST_HOME/Eternal-Pixel-Dungeon/scripts/epd-apk"
: > "$TEST_HOME/Eternal-Pixel-Dungeon/scripts/update-epd-app.sh"
: > "$TEST_HOME/Eternal-Pixel-Dungeon/scripts/setup-epd-signing.sh"
cp "$SOURCE_ROOT/scripts/project-shortcut-dispatch.sh" "$TEST_HOME/Eternal-Pixel-Dungeon/scripts/project-shortcut-dispatch.sh"
chmod +x "$TEST_HOME/Eternal-Pixel-Dungeon/scripts/epd"
cat > "$TEST_HOME/.bashrc" <<'EOF'
# preserve-me
# >>> PROJECT-SCOPED COMMANDS >>>
shared_project_sentinel() { :; }
# <<< PROJECT-SCOPED COMMANDS <<<
# >>> PIXEL ART PREFIX >>>
pixel_test_sentinel() { :; }
# <<< PIXEL ART PREFIX <<<
# >>> ASTER PREFIX >>>
aster_test_sentinel() { :; }
# <<< ASTER PREFIX <<<
# >>> ETERNAL PREFIX >>>
old_eternal_sentinel() { :; }
# <<< ETERNAL PREFIX <<<
EOF
HOME="$TEST_HOME" PREFIX="$TEST_HOME/prefix" bash "$SOURCE_ROOT/scripts/install-termux-shortcuts.sh" >/dev/null
HOME="$TEST_HOME" PREFIX="$TEST_HOME/prefix" bash "$SOURCE_ROOT/scripts/install-termux-shortcuts.sh" >/dev/null

for sentinel in '# preserve-me' 'shared_project_sentinel' 'pixel_test_sentinel' 'aster_test_sentinel'; do
  grep -Fq "$sentinel" "$TEST_HOME/.bashrc"
done
! grep -Fq 'old_eternal_sentinel' "$TEST_HOME/.bashrc"
[ "$(grep -Fc '# >>> ETERNAL PREFIX >>>' "$TEST_HOME/.bashrc")" -eq 1 ]
[ "$(grep -Fc '# <<< ETERNAL PREFIX <<<' "$TEST_HOME/.bashrc")" -eq 1 ]
bash -n "$TEST_HOME/.bashrc"

for label in Help Backup Update "Update App" Run Check Build Install "Build Install" "Signing Setup" APK "APK Backup" Test Deps Lint Release Clean Status Logs Version Diagnose Upstream Shortcuts Branch; do
  widget="$TEST_HOME/.shortcuts/Eternal $label"
  [ -x "$widget" ] || { echo "Missing widget: $label" >&2; exit 1; }
  grep -Fq 'exec bash -l' "$widget"
  bash -n "$widget"
done
echo "Shortcut fixture contents:"; ls -la "$TEST_HOME/.shortcuts"
for obsolete in Doctor Log Android Setup; do
  [ ! -e "$TEST_HOME/.shortcuts/Eternal $obsolete" ] || { echo "Obsolete widget remains: $obsolete" >&2; exit 1; }
done

for pair in \
  Help:help Backup:backup Update:update "Update App:update-app" Run:run \
  Check:check Build:build Install:install "Build Install:build-install" \
  "Signing Setup:signing-setup" APK:apk "APK Backup:apk-backup" Test:test Deps:deps Lint:lint \
  Release:release Clean:clean Status:status Logs:logs Version:version \
  Diagnose:diagnose Upstream:upstream Shortcuts:shortcuts Branch:branch; do
  label="${pair%%:*}"; command="${pair#*:}"
  output="$(cd "$TEST_HOME" && printf '\n' | HOME="$TEST_HOME" bash "$TEST_HOME/.shortcuts/Eternal $label")"
  grep -Fq "PWD=$TEST_HOME/Eternal-Pixel-Dungeon" <<< "$output"
  grep -Fq "ARGS: <$command>" <<< "$output"
done

out="$(cd "$TEST_HOME" && HOME="$TEST_HOME" bash --noprofile --norc -c 'source "$HOME/.bashrc"; Eternal update; echo CALLER="$PWD"')"
grep -Fq "PWD=$TEST_HOME/Eternal-Pixel-Dungeon" <<< "$out"
grep -Fq 'ARGS: <update>' <<< "$out"
grep -Fq "CALLER=$TEST_HOME/Eternal-Pixel-Dungeon" <<< "$out"
out="$(cd "$TEST_HOME" && HOME="$TEST_HOME" bash --noprofile --norc -c 'source "$HOME/.bashrc"; Eternal; echo CALLER="$PWD"')"
grep -Fq "CALLER=$TEST_HOME/Eternal-Pixel-Dungeon" <<< "$out"
wrapper_out="$(cd "$TEST_HOME/Eternal-Pixel-Dungeon" && HOME="$TEST_HOME" "$TEST_HOME/prefix/bin/Update")"
grep -Fq "PWD=$TEST_HOME/Eternal-Pixel-Dungeon" <<< "$wrapper_out"
grep -Fq 'ARGS: <update>' <<< "$wrapper_out"
wrapper_out="$(cd "$TEST_HOME/Eternal-Pixel-Dungeon" && HOME="$TEST_HOME" "$TEST_HOME/prefix/bin/UpdateApp")"
grep -Fq 'ARGS: <update-app>' <<< "$wrapper_out"
wrapper_out="$(cd "$TEST_HOME/Eternal-Pixel-Dungeon" && HOME="$TEST_HOME" "$TEST_HOME/prefix/bin/SetupSigning")"
grep -Fq 'ARGS: <signing-setup>' <<< "$wrapper_out"
wrapper_out="$(cd "$TEST_HOME/Eternal-Pixel-Dungeon" && HOME="$TEST_HOME" "$TEST_HOME/prefix/bin/SigningSetup")"
grep -Fq 'ARGS: <signing-setup>' <<< "$wrapper_out"
wrapper_out="$(cd "$TEST_HOME/Eternal-Pixel-Dungeon" && HOME="$TEST_HOME" "$TEST_HOME/prefix/bin/Signing" Setup)"
grep -Fq 'ARGS: <signing-setup>' <<< "$wrapper_out"

bash "$SOURCE_ROOT/scripts/test-apk-management.sh"
echo "Eternal Pixel Dungeon Termux shortcut integration tests passed."
