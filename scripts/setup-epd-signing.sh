#!/usr/bin/env bash
set -Eeuo pipefail

REPO="LordAzrath/Eternal-Pixel-Dungeon"
# Android Gradle Plugin's default debug signing config always uses this path.
KEYSTORE="$HOME/.android/debug.keystore"

echo "=== Eternal Pixel Dungeon signing setup ==="
command -v gh >/dev/null 2>&1 || { echo "GitHub CLI (gh) is required. Install it with: pkg install gh" >&2; exit 2; }
command -v keytool >/dev/null 2>&1 || { echo "Java keytool is required. Install or configure JDK 17 first." >&2; exit 2; }
gh auth status >/dev/null 2>&1 || { echo "GitHub CLI is not authenticated. Run: gh auth login" >&2; exit 2; }
[ -s "$KEYSTORE" ] || {
  echo "The existing Android debug keystore was not found at: $KEYSTORE" >&2
  echo "This setup deliberately will not generate a replacement: the remote APK must use the same signing key as the app already installed on your phone." >&2
  exit 2
}
keytool -list -keystore "$KEYSTORE" -storepass android -alias androiddebugkey >/dev/null 2>&1 || {
  echo "The existing debug keystore could not be opened with Android's standard debug credentials." >&2
  exit 2
}

echo "Uploading the existing phone debug keystore to this repository's Actions secrets..."
base64 "$KEYSTORE" | tr -d '\n' | gh secret set EPD_DEBUG_KEYSTORE_BASE64 --repo "$REPO"
echo "Stable signing key configured. Future GitHub builds will be installable as updates to builds signed with this phone key."
echo "The key was uploaded as an encrypted GitHub Actions secret; it was not added to the repository."
echo "Certificate fingerprint:"
keytool -list -v -keystore "$KEYSTORE" -storepass android -alias androiddebugkey 2>/dev/null | sed -n '/SHA1:/p; /SHA256:/p'
