# Use herdr on your iPhone with your Mac

The iPhone app connects to the herdr running on your Mac over SSH. Tailscale provides the network, so nothing is exposed to the internet.

On a work computer, check with IT before turning on Remote Login or installing Tailscale.

## Which app?

| On your Mac | On your iPhone |
|---|---|
| Herdr desktop app (`hc`) | The official [Herdr](https://apps.apple.com/app/id6828898364) app (may need iOS 26 or later) |
| Terminal `herdr` (TUI) | A third-party client; the official app does not support the TUI |

The steps below are for the desktop app. No separate SSH app such as Termius is needed.

## Steps

1. **Tailscale:** install it on the Mac and the iPhone, and sign in to the same account on both.
2. **Remote Login (Mac):** System Settings > General > Sharing > Remote Login. Allow only your own user.
3. **Find your details (Mac):** `tailscale ip -4` gives the address (or copy it from the Tailscale menu), and `whoami` gives the username.
4. **Herdr app (iPhone):** add your Mac, using `<mac-tailscale-ip>` and `<mac-username>`. It may already be listed from your Tailscale devices.
5. Sign in with your Mac password, or add the app's public key to `~/.ssh/authorized_keys` on the Mac.

## Good to know

- Tailscale is only the network. Without Remote Login the connection fails.
- The Mac must be awake.
- Remote Login also listens on your local Wi-Fi, so use a strong password, or use a key and disable password login.
- To undo: turn Remote Login off.

## Troubleshooting

- Check that Tailscale is on for both devices.
- Check the username: it is what `whoami` prints, not your email address.
- See the [Herdr mobile page](https://herdr.dev/mobile/) for current app details.
