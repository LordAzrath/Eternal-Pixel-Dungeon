#!/usr/bin/env bash
set -Eeuo pipefail

REPO="LordAzrath/Eternal-Pixel-Dungeon"
WORKFLOW="android-ci.yml"
ARTIFACT="eternal-pixel-dungeon-android-debug"
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)"
LOCAL_VERSION="$(tr -d '[:space:]' < "$ROOT/VERSION")"
DEBUG_APK="$ROOT/android/build/outputs/apk/debug/android-debug.apk"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

fail() { echo "Eternal Update App: $*" >&2; exit 2; }

echo "=== Eternal Pixel Dungeon App Update ==="
command -v gh >/dev/null 2>&1 || fail "GitHub CLI (gh) is required. Install it with: pkg install gh"
gh auth status >/dev/null 2>&1 || fail "GitHub CLI is not authenticated. Run: gh auth login"
VERSION_B64="$(gh api "repos/$REPO/contents/VERSION" --jq .content)" || fail "Could not read the latest version from GitHub main."
VERSION="$(printf '%s' "$VERSION_B64" | base64 --decode | tr -d '[:space:]')"
[ -n "$VERSION" ] || fail "GitHub main returned an empty version."
if [ "$LOCAL_VERSION" != "$VERSION" ]; then
  echo "Local source is v$LOCAL_VERSION; the app updater will use GitHub main v$VERSION."
  echo "Run Eternal Update separately when you want to sync the source checkout."
fi

download_artifact() {
  local run_id="$1" destination="$2"
  mkdir -p "$destination"
  gh run download "$run_id" --repo "$REPO" --name "$ARTIFACT" --dir "$destination" >/dev/null 2>&1 || return 1
  DOWNLOADED_APK="$(find "$destination" -type f -name '*.apk' -print -quit)"
  [ -n "$DOWNLOADED_APK" ] && [ -s "$DOWNLOADED_APK" ]
}

apk_version() {
  command -v aapt2 >/dev/null 2>&1 || fail "aapt2 is required to validate the downloaded APK."
  command -v unzip >/dev/null 2>&1 || fail "unzip is required to validate the downloaded APK."
  unzip -tq "$1" >/dev/null 2>&1 || return 1
  local badging
  badging="$(aapt2 dump badging "$1" 2>/dev/null)" || return 1
  printf '%s\n' "$badging" | sed -n "s/^package:.* versionName='\([^']*\)'.*/\1/p" | head -n 1
}

dispatch_build() {
  local request_id
  request_id="$(date -u +%Y%m%dT%H%M%SZ)-$$"
  echo "Requesting a fresh GitHub Actions build for version $VERSION..."
  gh workflow run "$WORKFLOW" --repo "$REPO" --ref main --field "request_id=$request_id"
  RUN_ID=""
  for _ in $(seq 1 60); do
    RUN_ID="$(gh run list --repo "$REPO" --workflow "$WORKFLOW" --branch main --event workflow_dispatch --limit 20 --json databaseId,displayTitle --jq "[.[] | select((.displayTitle // \"\") | contains(\"$request_id\"))] | first | .databaseId // empty" 2>/dev/null || true)"
    [ -n "$RUN_ID" ] && break
    sleep 2
  done
  [ -n "$RUN_ID" ] || fail "Could not locate the workflow run created for request $request_id. Check GitHub Actions before retrying."
  echo "Started GitHub Actions run $RUN_ID."
}

echo "[1/4] Checking the latest Android build on GitHub..."
RUN_DATA="$(gh run list --repo "$REPO" --workflow "$WORKFLOW" --branch main --limit 1 --json databaseId,status,conclusion --jq '.[0] | [.databaseId // "", .status // "", .conclusion // ""] | @tsv' 2>/dev/null || true)"
IFS=$'\t' read -r RUN_ID RUN_STATUS RUN_CONCLUSION <<< "$RUN_DATA"

if [ -z "${RUN_ID:-}" ] || [ "$RUN_STATUS" = "completed" ] && [ "$RUN_CONCLUSION" != "success" ]; then
  dispatch_build
  RUN_STATUS="queued"
  RUN_CONCLUSION=""
fi

if [ "$RUN_STATUS" = "queued" ] || [ "$RUN_STATUS" = "in_progress" ]; then
  echo "[2/4] Waiting for GitHub Actions run $RUN_ID..."
  gh run watch "$RUN_ID" --repo "$REPO" --exit-status || fail "GitHub Actions build $RUN_ID failed. No APK was installed. Check: https://github.com/$REPO/actions/runs/$RUN_ID"
elif [ "$RUN_STATUS" != "completed" ] || [ "$RUN_CONCLUSION" != "success" ]; then
  dispatch_build
  gh run watch "$RUN_ID" --repo "$REPO" --exit-status || fail "GitHub Actions build $RUN_ID failed. No APK was installed. Check: https://github.com/$REPO/actions/runs/$RUN_ID"
fi

echo "[3/4] Downloading the build artifact..."
if ! download_artifact "$RUN_ID" "$TMP/$RUN_ID"; then
  echo "The latest successful build artifact is unavailable or expired; requesting one fresh build."
  dispatch_build
  gh run watch "$RUN_ID" --repo "$REPO" --exit-status || fail "Fresh GitHub Actions build failed. No APK was installed. Check: https://github.com/$REPO/actions/runs/$RUN_ID"
  download_artifact "$RUN_ID" "$TMP/$RUN_ID" || fail "Build succeeded, but its APK artifact could not be downloaded."
fi

ACTUAL_VERSION="$(apk_version "$DOWNLOADED_APK")" || fail "Downloaded APK failed ZIP or Android metadata validation."
if [ "$ACTUAL_VERSION" != "$VERSION" ]; then
  echo "The available artifact is version ${ACTUAL_VERSION:-unknown}, but the checkout expects $VERSION."
  echo "Requesting a fresh build rather than installing an outdated APK."
  dispatch_build
  gh run watch "$RUN_ID" --repo "$REPO" --exit-status || fail "Fresh GitHub Actions build failed. No APK was installed. Check: https://github.com/$REPO/actions/runs/$RUN_ID"
  download_artifact "$RUN_ID" "$TMP/$RUN_ID" || fail "Fresh build succeeded, but its APK artifact could not be downloaded."
  ACTUAL_VERSION="$(apk_version "$DOWNLOADED_APK")" || fail "Fresh APK failed ZIP or Android metadata validation."
  [ "$ACTUAL_VERSION" = "$VERSION" ] || fail "Fresh artifact version $ACTUAL_VERSION does not match expected $VERSION."
fi

BADGING="$(aapt2 dump badging "$DOWNLOADED_APK")"
printf '%s\n' "$BADGING" | grep -Fq "name='com.lordazrath.eternalpixeldungeon'" || fail "Downloaded APK has the wrong application ID."
printf '%s\n' "$BADGING" | grep -Fq "versionCode='1009'" || fail "Downloaded APK has an unexpected Android version code."
printf '%s\n' "$BADGING" | grep -Fq "launchable-activity: name='com.shatteredpixel.shatteredpixeldungeon.android.AndroidLauncher'" || fail "Downloaded APK has the wrong launcher activity."

echo "[4/4] Backing up the previous APK and handing off the new one..."
mkdir -p "$(dirname "$DEBUG_APK")"
if [ -s "$DEBUG_APK" ]; then
  bash "$ROOT/scripts/epd-apk" backup "$DEBUG_APK"
fi
STAGED="$DEBUG_APK.new"
cp "$DOWNLOADED_APK" "$STAGED"
chmod 600 "$STAGED"
mv -f "$STAGED" "$DEBUG_APK"
echo "Downloaded APK installed into the local project build path."
echo "Version: $ACTUAL_VERSION"
echo "SHA-256: $(sha256sum "$DEBUG_APK" | awk '{print $1}')"
exec bash "$ROOT/scripts/epd-apk" install "$DEBUG_APK"
