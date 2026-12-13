#!/usr/bin/env bash
set -Eeuo pipefail

SOURCE_ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)"
TEST_HOME="$(mktemp -d)"
trap 'rm -rf "$TEST_HOME"' EXIT
ROOT="$TEST_HOME/project"
MOCK="$TEST_HOME/mock-bin"
mkdir -p "$ROOT/scripts" "$ROOT/android/build/outputs/apk/debug" "$MOCK"
cp "$SOURCE_ROOT/scripts/update-epd-app.sh" "$ROOT/scripts/"
cp "$SOURCE_ROOT/scripts/epd-apk" "$ROOT/scripts/"
TEST_VERSION="$(tr -d '[:space:]' < "$SOURCE_ROOT/VERSION")"
TEST_VERSION_CODE="$(sed -n 's/.*appVersionCode = \\([0-9]*\\).*/\\1/p' "$SOURCE_ROOT/build.gradle")"
export MOCK_VERSION="$TEST_VERSION"
export MOCK_VERSION_CODE="$TEST_VERSION_CODE"
export MOCK_VERSION_B64="$(printf '%s\n' "$TEST_VERSION" | base64 | tr -d '\n')"
printf '%s\n' "$TEST_VERSION" > "$ROOT/VERSION"
printf 'old locally signed APK\n' > "$ROOT/android/build/outputs/apk/debug/android-debug.apk"

cat > "$MOCK/gh" <<'EOF'
#!/usr/bin/env sh
case "$1:$2" in
  auth:status) exit 0 ;;
  api:repos/LordAzrath/Eternal-Pixel-Dungeon/contents/VERSION) printf '%s' "$MOCK_VERSION_B64" ;;
  run:list) printf '123\tcompleted\tsuccess\n' ;;
  run:download)
    while [ "$#" -gt 0 ]; do
      if [ "$1" = "--dir" ]; then shift; mkdir -p "$1"; printf 'new remote APK bytes\n' > "$1/android-debug.apk"; exit 0; fi
      shift
    done
    exit 2
    ;;
  *) echo "Unexpected gh mock call: $*" >&2; exit 2 ;;
esac
EOF
cat > "$MOCK/aapt2" <<'EOF'
#!/usr/bin/env sh
cat <<'BADGING'
package: name='com.lordazrath.eternalpixeldungeon' versionCode='$MOCK_VERSION_CODE' versionName='$MOCK_VERSION'
launchable-activity: name='com.shatteredpixel.shatteredpixeldungeon.android.AndroidLauncher'
BADGING
EOF
cat > "$MOCK/unzip" <<'EOF'
#!/usr/bin/env sh
exit 0
EOF
cat > "$MOCK/termux-open" <<'EOF'
#!/usr/bin/env sh
printf '%s\n' "$1" > "$MOCK_OPENED"
EOF
chmod +x "$MOCK/"*
export MOCK_OPENED="$TEST_HOME/opened-path"
export PATH="$MOCK:$PATH"

bash "$ROOT/scripts/update-epd-app.sh"
[ "$(cat "$ROOT/android/build/outputs/apk/debug/android-debug.apk")" = "new remote APK bytes" ]
[ "$(find "$ROOT/backups/apk" -type f -name '*.apk' | wc -l | tr -d ' ')" -eq 1 ]
[ "$(cat "$MOCK_OPENED")" = "$ROOT/android/build/outputs/apk/debug/android-debug.apk" ]
echo "Eternal Pixel Dungeon remote APK updater tests passed."
