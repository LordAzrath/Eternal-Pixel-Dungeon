#!/usr/bin/env sh
set -eu
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
if [ -n "${PREFIX:-}" ] && [ -d "$PREFIX/bin" ] && [ -w "$PREFIX/bin" ]; then
  BIN="$PREFIX/bin"
else
  BIN="$HOME/.local/bin"
  mkdir -p "$BIN"
fi
make_wrapper() {
  name="$1"; action="${2:-}"; target="$BIN/$name"
  if [ -n "$action" ]; then
    cat > "$target" <<EOF
#!/usr/bin/env sh
exec "$ROOT/scripts/epd" "$action" "\$@"
EOF
  else
    cat > "$target" <<EOF
#!/usr/bin/env sh
exec "$ROOT/scripts/epd" "\$@"
EOF
  fi
  chmod 755 "$target"
}
make_wrapper epd
make_wrapper eternal
make_wrapper Eternal
make_wrapper EPD
make_wrapper epd-update update
make_wrapper epd-pull pull
make_wrapper epd-upstream upstream
make_wrapper epd-deps deps
make_wrapper epd-test test
make_wrapper epd-check check
make_wrapper epd-verify verify
make_wrapper epd-lint lint
make_wrapper epd-build build
make_wrapper epd-android android
make_wrapper epd-release release
make_wrapper epd-clean clean
make_wrapper epd-status status
make_wrapper epd-log log
make_wrapper epd-version version
make_wrapper epd-doctor doctor
make_wrapper epd-shortcuts shortcuts
make_wrapper epd-setup install-shortcuts
echo "Eternal Pixel Dungeon shortcuts installed in: $BIN"
echo "Try: epd, Eternal Update, epd-test, epd-status"
case ":$PATH:" in *":$BIN:"*) ;; *) echo "Add to PATH: export PATH=\"$BIN:\$PATH\"" ;; esac
