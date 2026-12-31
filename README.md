# herdr-calm

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

A calm, low-stimulation look for [Herdr](https://herdr.dev/): soft light and dark themes, larger and more open text, no sounds, and a higher text-contrast floor. Designed for focus and sensory comfort, and a good fit for neurodivergent users and anyone who wants a quieter workspace.

Works with both the **Herdr desktop app** (`app/`) and the **terminal `herdr`** (`terminal/`). Tested with Herdr.app and herdr 0.9.5 on macOS.

**On the go?** See [Herdr on your phone](guides/herdr-on-phone.md) to connect your phone to Herdr on your computer.

## Quick start: Herdr desktop app

```sh
git clone https://github.com/minitelle/herdr-calm.git
cd herdr-calm
bash scripts/apply-app.sh
```

The app applies changes live; no restart needed. The script copies two themes into `~/.config/herdr-app/themes/`, merges the calm settings into `settings.json`, and backs up your original settings first.

- Dark Mac: you get **calm-dark** (soft slate, warm off-white text).
- Light Mac: you get **calm-light** (warm cream, soft charcoal text).

To undo:

```sh
bash scripts/restore-app.sh
```

## What it changes (desktop app)

| Setting | Value | Why |
|---|---|---|
| Theme | `calm-dark` and `calm-light`, following the system | Avoids pure black and white, which cause glare |
| Contrast | Body text 9.8:1 (light) and 10.7:1 (dark); accents at least 4.5:1 | Readable without harshness; meets WCAG AA |
| `minimum_contrast` | 4.5 | Program colors below this ratio are corrected |
| `font_size` | 15 | Easier to read than the default 14 |
| `terminal_line_height` | 1.3 | More space between lines |
| `sounds` | Off | Sudden audio breaks focus |

Edit `app/settings.calm.json` or the theme files before applying to change any value. Other settings you already have, such as custom sound files, are kept.

## Two things at once

Herdr shows one tab at a time. To see two things side by side, split a tab into panes:

| Shortcut | Action |
|---|---|
| `Cmd+D` | Split right |
| `Cmd+Shift+D` | Split down |
| `Cmd+Option+Arrows` | Move between panes |
| `Cmd+Option+Shift+Arrows` | Swap panes |
| `Cmd+Shift+Enter` | Zoom a pane to full size, and back |
| `Cmd+Shift+W` | Close a pane |

## Fonts

The app ships JetBrains Mono, Geist Mono and Geist, and accepts any installed font. Set `"font"` in `settings.json` (for example `"Atkinson Hyperlegible Mono"` after installing it from the [Braille Institute](https://www.brailleinstitute.org/freefont/)). Add `"font_size"` and `"terminal_line_height"` to taste.

## Terminal `herdr`

```sh
bash scripts/apply-terminal.sh      # backs up, validates, installs, reloads
bash scripts/restore-terminal.sh    # undo
```

This installs `terminal/config.toml` to `~/.config/herdr/config.toml`: calm themes, symbol status indicators, always-on pane labels and borders, no sounds, one quiet delayed toast, and a wider sidebar. Also available as the plugin actions `apply` and `restore` (`herdr plugin install minitelle/herdr-calm`).

## Guides

- [Herdr on your phone](guides/herdr-on-phone.md): connect your iPhone or Android phone to Herdr on your computer over Tailscale and SSH.

## Not covered

The desktop app has no setting for status shapes, so status shows by color only.

## License

Licensed under the [MIT License](LICENSE).
