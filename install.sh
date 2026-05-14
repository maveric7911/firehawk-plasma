#!/usr/bin/env bash
# Install the Firehawk Plasma color scheme into ~/.local/share/color-schemes/
# and apply it to the current Plasma session. Idempotent — re-run anytime.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCHEME_SRC="$REPO_DIR/Firehawk.colors"
SCHEME_DIR="$HOME/.local/share/color-schemes"
SCHEME_DST="$SCHEME_DIR/Firehawk.colors"

red()   { printf '\033[31m%s\033[0m\n' "$*" >&2; }
green() { printf '\033[32m%s\033[0m\n' "$*"; }

if [[ ! -f "$SCHEME_SRC" ]]; then
    red "missing source file: $SCHEME_SRC"
    exit 1
fi

if ! command -v plasma-apply-colorscheme >/dev/null 2>&1; then
    red "plasma-apply-colorscheme not found — is Plasma 6 installed?"
    exit 1
fi

mkdir -p "$SCHEME_DIR"
install -m 644 "$SCHEME_SRC" "$SCHEME_DST"
green "✓ installed: $SCHEME_DST"

plasma-apply-colorscheme Firehawk
green "✓ applied: Firehawk is now your active Plasma color scheme"

cat <<EOF

Next steps:
  - Open System Settings → Colors & Themes → Colors to verify Firehawk is selected
  - For Konsole selection to pick up the amber palette, set in your profile [Appearance]:
        InvertSelectionColors=false
    then: pkill konsole && konsole &

Uninstall:
  $REPO_DIR/uninstall.sh
EOF
