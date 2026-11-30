# herdr-calm

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

A calm, low-stimulation setup for [Herdr](https://herdr.dev/): soft light and dark themes, no sounds, status shown by shape as well as color, and clearer panes. Designed for focus and sensory comfort, and a good fit for neurodivergent users and anyone who wants a quieter terminal.

Tested with Herdr 0.9.5.

## Quick start

```sh
herdr plugin install minitelle/herdr-calm
herdr plugin action invoke apply --plugin herdr-calm
```

Applying backs up your current config, installs this one, validates it and reloads Herdr. To undo:

```sh
herdr plugin action invoke restore --plugin herdr-calm
```

## What it changes and why

| Setting | Choice | Why |
|---|---|---|
| Colors | Soft slate (dark) and warm cream (light), following your system appearance | Avoids pure black and white, which cause glare and eye strain |
| Contrast | Body text 9.8:1 (light) and 10.7:1 (dark); accents at least 4.5:1 | Readable without harshness; meets WCAG AA |
| Status indicators | Symbols, not just colored dots | Meaning stays clear for color-blind users |
| Pane labels and borders | Always shown | Less "which window am I in?" disorientation |
| Sounds | Off | Sudden audio breaks focus and can be uncomfortable |
| Notifications | One quiet in-app toast, delayed 3 seconds | Fewer interruptions from fast-changing state |
| Tab bar | Hidden when there is one tab | Less clutter |
| New workspace and tab | Prompts for a name; confirms before close | Naming aids orientation; confirmation prevents accidental loss |
| Sidebar | Wider, extra row spacing, state symbol and text first | Easier scanning, fewer truncated names |

## Requirements

- Herdr 0.9.0 or newer
- Linux or macOS

## Fonts

Herdr does not control fonts; it uses your terminal's font. For a more readable setup, set these in your terminal profile:

- **Font:** [Atkinson Hyperlegible Mono](https://www.brailleinstitute.org/freefont/) (free, designed for legibility) or JetBrains Mono
- **Size:** 14 to 16 pt
- **Line spacing:** 1.3 to 1.4 if supported
- **Cursor:** steady block or bar, blinking off

## Customize

All colors live in `[theme.custom.dark]` and `[theme.custom.light]` in `config.toml`. After editing, run `herdr config check` and `herdr server reload-config`.

## Manual install (without the plugin system)

```sh
git clone https://github.com/minitelle/herdr-calm.git
cd herdr-calm
bash scripts/apply.sh
```

## Not covered

Herdr has no setting for fonts, animation or spinner speed, so those depend on your terminal.

## License

Licensed under the [MIT License](LICENSE).
