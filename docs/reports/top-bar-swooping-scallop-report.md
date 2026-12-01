# Top bar swooping scallop (2026-12-01)

**Built on:** `c281551`. Live theme **Afterburn** (not switched).

**Why it read as a slash:** the Bézier in `c281551` had its control points crossed over (the first reached 0.6 of the span, the second sat at 0.4), which pinched the S into a tight bend between two flat ends.

**Changed (`jimmy.bar/Bar.qml`, `shell.toml`):**
- **One long, even swoop per side:** a single cubic with both control points at the midpoint, so it eases down from the bar's edge to the line under the tray with no bend, no straight drop and no elbow, and mirrors on the way back up.
- **Length:** it starts **20px outside** the tray (`bar.scallop-sweep` 18 → 20, the top of your 15–20) and finishes `bandSpacing` (10px) **inside** the tray edge, clear of the first icon: about **30px of curve** per side.
- **Same curve for the tray's black and the rule:** the tray's black shape (`trayFlare`) and the rule use the identical path, so the tray is shaped by the swoop, with no rectangle under it.
- Closed, the rule is straight at y 33.5.

Bar depth, colour, reserves, the rule's y, weight and colour, the tray and the float centre are all untouched.

**Verified once each:** tray open (one smooth swoop each side, crop below), tray closed (rule straight, 61 = `#3D3D3D` at y 33.5), reserves `[0, 34, 0, 0]`, no QML errors.

**For you to check by eye:** does it read as a swoop, not a slash? The drop is 34px over about 30px, so it stays fairly diagonal in its middle however smooth it is. A longer swoop is the lever (the token is capped in the brief at 20 outside); say if you want it to run further.

**Backup:** `~/.local/state/omarchy-launcher-backups/20261201-143532-top-bar-swoop`

![Tray open](top-bar-swooping-scallop/tray-open.png)
