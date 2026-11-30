# herdr-adhd-config

A [herdr](https://herdr.dev) configuration designed for ADHD and neurodivergent users: calm colors, low visual noise, no surprise sounds, and status that never depends on color alone.

Tested with herdr 0.9.5.

## What it changes and why

| Setting | Choice | Why |
|---|---|---|
| Colors | Soft slate (dark) and warm cream (light), switching with your Mac's appearance | Avoids pure black and white, which cause glare and eye strain |
| Contrast | Body text 9.8:1 (light) and 10.7:1 (dark); accents at least 4.5:1 | Readable without harshness; meets WCAG AA |
| Status indicators | Symbols, not just colored dots | Meaning is clear for color-blind users and when color is hard to process |
| Pane labels and borders | Always shown | Reduces "which window am I in?" disorientation |
| Sounds | Off | Sudden audio is a common sensory trigger and breaks focus |
| Notifications | One quiet in-app toast, delayed 3 seconds | Fewer interruptions from fast-changing state |
| Tab bar | Hidden when there is one tab | Less clutter |
| New workspace and tab | Prompts for a name; confirms before close | Naming aids orientation; confirmation prevents accidental loss |
| Sidebar | Wider, extra row spacing, state symbol and text first | Easier scanning, fewer truncated names |

## Install

```bash
git clone https://github.com/minitelle/herdr-adhd-config.git
cd herdr-adhd-config
bash install.sh
```

The script backs up your current config, copies this one to `~/.config/herdr/config.toml`, validates it with `herdr config check`, and reloads herdr. To undo, copy the backup file back.

## Fonts

herdr does not control fonts: it uses your terminal's font. For a more readable setup, set these in your terminal's profile:

- **Font:** [Atkinson Hyperlegible Mono](https://www.brailleinstitute.org/freefont/) (free, designed for legibility), or JetBrains Mono.
- **Size:** 14 to 16 pt.
- **Line spacing:** 1.3 to 1.4 if your terminal supports it.
- **Cursor:** a steady block or bar, with blinking off.

## Customize

All colors live in `[theme.custom.dark]` and `[theme.custom.light]` in `config.toml`. Run `herdr config check` after editing and `herdr server reload-config` to apply without restarting.

## Not covered

herdr has no setting for fonts, animation or spinner speed, so those depend on your terminal.
