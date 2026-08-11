#!/usr/bin/env bash
# Install sand CLI (unofficial Grok Bot terminal bridge)
set -euo pipefail

REPO_RAW_BASE="${SAND_INSTALL_BASE:-}"
PREFIX="${SAND_PREFIX:-$HOME/.local}"
BIN_DIR="$PREFIX/bin"
SAND_HOME="${SAND_HOME:-$HOME/.sand}"

echo "Installing sand → $BIN_DIR/sand"

mkdir -p "$BIN_DIR" "$SAND_HOME"/{inbox,archive,cache,outbox}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [[ -f "$SCRIPT_DIR/bin/sand" ]]; then
  cp "$SCRIPT_DIR/bin/sand" "$BIN_DIR/sand"
else
  # curl | bash style: fetch from GitHub raw if not running from a checkout
  RAW_URL="${REPO_RAW_BASE:-https://raw.githubusercontent.com/alokwhitewolf/sand/main/bin/sand}"
  curl -fsSL "$RAW_URL" -o "$BIN_DIR/sand"
fi
chmod +x "$BIN_DIR/sand"

# ensure ~/.local/bin on PATH hint
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *)
    echo
    echo "Note: $BIN_DIR is not on your PATH."
    echo "Add this to your shell rc:"
    echo "  export PATH=\"$BIN_DIR:\$PATH\""
    ;;
esac

echo
echo "Installed: $BIN_DIR/sand"
echo "Data dir:  $SAND_HOME"
echo
echo "Next:"
echo "  1. Open Grok Bot and pick the agent chat that should receive CLI prompts"
echo "  2. Paste the routine from agent/ROUTINE.md (or run: sand setup-help)"
echo "  3. Try:  sand ls"
echo "           sand \"hello from the terminal\""
echo
"$BIN_DIR/sand" --help | head -20
