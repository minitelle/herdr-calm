# Use Herdr on your phone with your computer

The Herdr phone app (iPhone, iPad or Android) connects over SSH to the Herdr running on your computer. Tailscale provides the network, so nothing is exposed to the internet.

These steps were worked out with an iPhone and a Mac. Android and Linux or Windows computers follow the same idea but have not been tested here.

On a work computer, check with IT before turning on SSH or installing Tailscale.

## Before you start

| On your computer | On your phone |
|---|---|
| Herdr desktop app, or `herdr-core` (`hc`) | The official Herdr app: [App Store](https://apps.apple.com/app/id6828898364) or [Google Play](https://play.google.com/store/apps/details?id=dev.herdr.app) |

The terminal `herdr` (TUI) is not supported by the official app. No separate SSH app such as Termius is needed.

## Steps

1. **Tailscale:** install it on the computer and the phone, and sign in to the same account on both.
2. **Turn on SSH (computer):**
   - Mac: System Settings > General > Sharing > Remote Login. Allow only your own user.
   - Linux or Windows: turn on the OpenSSH server.
3. **Find your details (computer):** `tailscale ip -4` gives the address (or copy it from the Tailscale menu), and `whoami` gives the username (on Windows, use the part after the `\`).
4. **Herdr app (phone):** add your computer, using `<tailscale-ip>` and `<username>`. It may already be listed from your Tailscale devices.
5. **Sign in:** follow the app's prompt. If it gives you a public key, add it to `~/.ssh/authorized_keys` on the computer (Windows administrator accounts use a different file).

## Good to know

- Tailscale is only the network. Without SSH turned on, the connection fails.
- The computer must be awake.
- SSH also listens on your local Wi-Fi, so use a strong password, or use a key and disable password login.
- To undo: turn SSH off.

## Troubleshooting

- Check that Tailscale is on for both devices.
- Check the username: it is what `whoami` prints, not your email address.
- See the [Herdr mobile page](https://herdr.dev/mobile/) for current app details.
