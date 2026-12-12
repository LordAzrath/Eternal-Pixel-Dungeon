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

make_command() {
    name="$1"
    action="$2"
    target="$BIN/$name"
    cat > "$target" <<EOF
#!/usr/bin/env sh
exec "$ROOT/scripts/epd" "$action" "\$@"
EOF
    chmod 755 "$target"
}

cat > "$BIN/epd" <<EOF
#!/usr/bin/env sh
exec "$ROOT/scripts/epd" "\$@"
EOF
chmod 755 "$BIN/epd"

make_command epd-update update
make_command epd-deps deps
make_command epd-test test
make_command epd-check check
make_command epd-build build
make_command epd-status status
make_command epd-doctor doctor
make_command epd-shortcuts shortcuts

echo "Eternal Pixel Dungeon shortcuts installed in: $BIN"
echo "Try: epd-status, epd-update, epd-test, epd-build"
case ":$PATH:" in
    *":$BIN:"*) ;;
    *) echo "Add this to your shell profile if needed: export PATH=\"$BIN:\$PATH\"" ;;
esac
