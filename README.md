# Firehawk

Dark Plasma 6 color scheme with amber accents. Designed to pair with terminals that use a near-black/navy background — amber selection highlights and focus rings pop without being obnoxious.

![screenshot placeholder — drop a System Settings + Konsole shot here once installed](docs/screenshot.png)

## Why this exists

Most dark Plasma themes use the same cyan-blue accent (`61,174,233` — BreezeDark's color). Firehawk swaps the focus/hover/selection accents over to warm amber (`255,170,50`) without retheming everything from scratch, so it still feels like Plasma — just with a Firehawk paint job.

The selection palette uses dark text on amber background, which gives high contrast against both light and dark application content. Focus rings on buttons and form fields pick up the same amber so the visual language is consistent across the desktop.

## Install

### Quick install (from a clone)

```sh
git clone https://github.com/maveric7911/firehawk-plasma.git
cd firehawk-plasma
./install.sh
```

The installer drops `Firehawk.colors` into `~/.local/share/color-schemes/` and applies it via `plasma-apply-colorscheme Firehawk`. Idempotent — re-run anytime.

### Manual install

```sh
mkdir -p ~/.local/share/color-schemes
cp Firehawk.colors ~/.local/share/color-schemes/
plasma-apply-colorscheme Firehawk
```

### Via KDE Store (System Settings)

Once the scheme is published on store.kde.org, you can install it from inside Plasma:

1. System Settings → Colors & Themes → Colors
2. Click **Get New Colors**
3. Search for "Firehawk"
4. Install → Apply

## Uninstall

```sh
./uninstall.sh
```

Reverts to BreezeDark and removes the scheme file. The uninstaller asks for confirmation before applying any change.

## What gets changed

Compared to BreezeDark (the base):

| Group | Key | BreezeDark | Firehawk |
|---|---|---|---|
| All groups | `DecorationFocus` | `61,174,233` cyan | `255,170,50` amber |
| All groups | `DecorationHover` | `61,174,233` cyan | `255,170,50` amber |
| Selection | `BackgroundNormal` | `61,174,233` cyan | `255,170,50` amber |
| Selection | `BackgroundAlternate` | `30,87,116` dark cyan | `200,130,30` dark amber |
| Selection | `ForegroundActive` | `252,252,252` near-white | `12,14,24` near-black |
| Selection | `ForegroundNormal` | `252,252,252` near-white | `12,14,24` near-black |

Everything else (window background, button colors, body text, link colors, neutral/positive/negative accents) is unchanged from BreezeDark — the goal was a focused recolor, not a from-scratch theme.

## Pairs well with

- **Konsole** with a dark navy/black background (e.g. `12,14,24`) — the amber selection rendering uses `[Colors:Selection]` when the profile sets `InvertSelectionColors=false` in `[Appearance]`
- A matching Konsole color scheme is in the works as a separate release

## License

LGPL-2.0-or-later, matching upstream Breeze. See [LICENSE](LICENSE).

## Credits

Derived from BreezeDark (KDE Visual Design Group). Amber accent palette and Firehawk identity by Christopher Rice ([@maveric7911](https://github.com/maveric7911)).
