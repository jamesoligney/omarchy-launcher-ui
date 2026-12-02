# Top bar: left ear swap, right ear at 22px (2026-12-02)

**Built on:** `a6a942e` (the swooping-scallop stage had landed). Live theme **Afterburn** (not switched).

**Changed (`jimmy.bar/Bar.qml`, `shell.toml`):**
- **Left ear swapped:** the **tray island is now far left** (at `island.left-padding`), and the **workspaces island hugs the right side of the ear** with its **right edge anchored**, so it grows leftward and never moves the tray. Contents and order are unchanged. The sliding tray's left edge now sits on the tray island's (its old right-edge alignment would have run off the screen), and its swoop follows it. The left ear is still two separate islands.
- **Right ear 22px:** time and battery font **40 → 32px** (SF Compact Display Black, 30%, same order and equidistant spanning), and the weather's visible art **27 → 22** (`primary.art-height`; same Figma/fallback, same 30% art cut-off). The ear stays centred in the 34px bar.

**Measured (rendered, text briefly opaque, on the black bar):**
- Time and battery **ink 22.0 tall**, with about 5.5–6.5 above and 6–7 below. That is within half a pixel of the 6 / 6 target. 33px read 22.5 and 30px read 20.5, so 32 is the closest whole size.
- The weather art reads 21–22 depending on the edge cut.

**Verified once each:**
- The tray is far left and the workspaces sit at the right of the left ear.
- A workspace added (by visiting an empty one) moved the workspaces' left edge from 660 to 630 with the right edge fixed at 733, and the tray island was pixel-identical.
- The sliding tray opens (IPC) with the swoop on both sides, closes, and the rule returns to straight at y 33.5 (61 = `#3D3D3D`).
- Reserves `[0, 34, 0, 0]`, no config or QML errors.

**Not exercised:** hover-opening the tray and Super+D then Q by key. They use the same open path as the IPC I used.

**For you to check by eye:** does the swap read right? Do the 22px right-ear elements read right? (The `%` and the clock differ by about 1px in their own optical centring.)

**Backup:** `~/.local/state/omarchy-launcher-backups/20261202-070523-swap-22px-right-ear`

![Before](top-bar-swap-22px-right-ear/before.png)
![After](top-bar-swap-22px-right-ear/after.png)
![Tray open](top-bar-swap-22px-right-ear/tray-open.png)
