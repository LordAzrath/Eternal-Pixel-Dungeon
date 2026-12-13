#!/usr/bin/env bash
set -Eeuo pipefail
SOURCE_ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)"
TEST_HOME="$(mktemp -d)"
trap 'rm -rf "$TEST_HOME"' EXIT
mkdir -p "$TEST_HOME/Eternal-Pixel-Dungeon/scripts" "$TEST_HOME/.shortcuts" "$TEST_HOME/prefix/bin"
cat > "$TEST_HOME/Eternal-Pixel-Dungeon/scripts/epd" <<'EOF'
#!/usr/bin/env sh
printf 'PWD=%s\n' "$(pwd -P)"
printf 'ARGS:'
for arg in "$@"; do printf ' <%s>' "$arg"; done
printf '\n'
EOF
chmod +x "$TEST_HOME/Eternal-Pixel-Dungeon/scripts/epd"
cat > "$TEST_HOME/.bashrc" <<'EOF'
# preserve-me
# >>> PIXEL ART PREFIX >>>
pixel_test_sentinel() { :; }
# <<< PIXEL ART PREFIX <<<
# >>> ASTER PREFIX >>>
aster_test_sentinel() { :; }
# <<< ASTER PREFIX <<<
EOF
HOME="$TEST_HOME" PREFIX="$TEST_HOME/prefix" bash "$SOURCE_ROOT/scripts/install-termux-shortcuts.sh" >/dev/null
HOME="$TEST_HOME" PREFIX="$TEST_HOME/prefix" bash "$SOURCE_ROOT/scripts/install-termux-shortcuts.sh" >/dev/null
grep -Fq '# preserve-me' "$TEST_HOME/.bashrc"
grep -Fq 'pixel_test_sentinel' "$TEST_HOME/.bashrc"
grep -Fq 'aster_test_sentinel' "$TEST_HOME/.bashrc"
[ "$(grep -Fc '# >>> ETERNAL PREFIX >>>' "$TEST_HOME/.bashrc")" -eq 1 ]
bash -n "$TEST_HOME/.bashrc"
for widget in "$TEST_HOME"/.shortcuts/Eternal\ *; do [ -x "$widget" ]; grep -Fq 'exec bash -l' "$widget"; bash -n "$widget"; done
for pair in Help:help Update:update Deps:deps Test:test Check:check Lint:lint Build:build Android:android Release:release Clean:clean Status:status Log:log Version:version Doctor:doctor Diagnose:diagnose Upstream:upstream Shortcuts:shortcuts Setup:setup Branch:branch; do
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
wrapper_out="$(cd "$TEST_HOME" && HOME="$TEST_HOME" "$TEST_HOME/prefix/bin/Update")"
grep -Fq "PWD=$TEST_HOME/Eternal-Pixel-Dungeon" <<< "$wrapper_out"
grep -Fq 'ARGS: <update>' <<< "$wrapper_out"
echo "Eternal Pixel Dungeon Termux shortcut integration tests passed."
