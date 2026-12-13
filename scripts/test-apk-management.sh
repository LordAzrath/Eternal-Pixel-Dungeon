#!/usr/bin/env bash
set -Eeuo pipefail
SOURCE_ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)"
TEST_HOME="$(mktemp -d)"
trap 'rm -rf "$TEST_HOME"' EXIT
ROOT="$TEST_HOME/project"
MOCK="$TEST_HOME/mock-bin"
mkdir -p "$ROOT/scripts" "$ROOT/android/build/outputs/apk/debug" "$MOCK"
cp "$SOURCE_ROOT/scripts/epd-apk" "$ROOT/scripts/epd-apk"
printf 'old apk bytes\n' > "$ROOT/android/build/outputs/apk/debug/android-debug.apk"

cat > "$MOCK/unzip" <<'EOF'
#!/usr/bin/env sh
exit 0
EOF
cat > "$MOCK/aapt2" <<'EOF'
#!/usr/bin/env sh
cat <<'BADGING'
package: name='com.lordazrath.eternalpixeldungeon' versionCode='1008' versionName='0.0.0.4'
launchable-activity: name='com.shatteredpixel.shatteredpixeldungeon.android.AndroidLauncher'
BADGING
EOF
cat > "$MOCK/termux-open" <<'EOF'
#!/usr/bin/env sh
printf '%s\n' "$1" > "$MOCK_OPENED"
EOF
cat > "$MOCK/am" <<'EOF'
#!/usr/bin/env sh
printf '%s\n' "$*" > "$MOCK_LAUNCH_ARGS"
EOF
cat > "$ROOT/gradlew" <<'EOF'
#!/usr/bin/env sh
mkdir -p android/build/outputs/apk/debug
printf 'new apk bytes\n' > android/build/outputs/apk/debug/android-debug.apk
EOF
chmod +x "$MOCK/"* "$ROOT/gradlew"
export MOCK_OPENED="$TEST_HOME/opened-path"
export MOCK_LAUNCH_ARGS="$TEST_HOME/launch-args"
export PATH="$MOCK:$PATH"

output="$(bash "$ROOT/scripts/epd-apk" apk)"
grep -Fq "Package: com.lordazrath.eternalpixeldungeon" <<< "$output"
grep -Fq "Version: 0.0.0.4" <<< "$output"
grep -Fq "SHA-256:" <<< "$output"

bash "$ROOT/scripts/epd-apk" install
[ "$(cat "$MOCK_OPENED")" = "$ROOT/android/build/outputs/apk/debug/android-debug.apk" ]

bash "$ROOT/scripts/epd-apk" backup
backup_count="$(find "$ROOT/backups/apk" -type f -name '*.apk' | wc -l | tr -d ' ')"
[ "$backup_count" -eq 1 ]

bash "$ROOT/scripts/epd-apk" run
grep -Fq -- '-p com.lordazrath.eternalpixeldungeon' "$MOCK_LAUNCH_ARGS"

bash "$ROOT/scripts/epd-apk" build-install
backup_count="$(find "$ROOT/backups/apk" -type f -name '*.apk' | wc -l | tr -d ' ')"
[ "$backup_count" -eq 2 ]
[ "$(cat "$MOCK_OPENED")" = "$ROOT/android/build/outputs/apk/debug/android-debug.apk" ]
grep -Fq 'new apk bytes' "$ROOT/android/build/outputs/apk/debug/android-debug.apk"

echo "Eternal Pixel Dungeon APK management tests passed."
