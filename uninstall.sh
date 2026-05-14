#!/usr/bin/env bash
# Remove the Firehawk Plasma color scheme and revert to BreezeDark.
set -euo pipefail

SCHEME_DST="$HOME/.local/share/color-schemes/Firehawk.colors"

red()   { printf '\033[31m%s\033[0m\n' "$*" >&2; }
green() { printf '\033[32m%s\033[0m\n' "$*"; }
yellow(){ printf '\033[33m%s\033[0m\n' "$*"; }

yellow "This will:"
echo "  - Apply BreezeDark as your active Plasma color scheme"
echo "  - Delete $SCHEME_DST"
echo
read -rp "Continue? [y/N] " ans
case "${ans,,}" in
    y|yes) ;;
    *) echo "Aborted."; exit 0 ;;
esac

if command -v plasma-apply-colorscheme >/dev/null 2>&1; then
    plasma-apply-colorscheme BreezeDark
    green "✓ reverted to BreezeDark"
else
    red "plasma-apply-colorscheme not found — skipping scheme apply"
fi

if [[ -f "$SCHEME_DST" ]]; then
    rm -f "$SCHEME_DST"
    green "✓ removed: $SCHEME_DST"
else
    yellow "(scheme file already absent)"
fi
