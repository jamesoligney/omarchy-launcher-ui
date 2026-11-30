# Left ear: one tier, no window title, centred and slightly larger (2026-11-30)

**Changed** (`jimmy.bar/Bar.qml`, `shell.toml`):
- **Window title removed**, with its `windowTitle` binding and its row. Nothing replaces it, and no hidden row is left.
- **One tier:** the icon row now spans the full bar height and is **centred on the left ear's centre** (x 384.5). Contents and order are unchanged. Locus is not in the row: the quick-tiles stage (`4194d42`) made it the crescent quick tile at the end, so the brief's list predates that.
- **Slightly larger:** the whole row is scaled as one (`island.left-scale`), so the spacing stays proportional. I tried **1.2** (big step, reads large), pulled back, and **shipped 1.12**. Row is 503px in the ear's 709 of room, so it fits.

The right ear, the centre workspaces, the weather and the no-background look are unchanged.

**Verified once each** (live theme **Afterburn Cyber**, not switched):
- Title gone; one centred row, larger.
- Leader letters **N T M A Q** sit under their icons at the bar's bottom edge.
- Bar 75px, `[0, 75, 0, 0]`, no background or border, no QML errors.

**For you to check by eye:**
- Does the centred single row read right?
- Is 1.12 the right "slightly larger"? It's one token, `island.left-scale`; 1.2 was the big step.

**Backup:** `~/.local/state/omarchy-launcher-backups/20261130-153448-left-ear-one-tier`

![Before (two tiers), 1.2, 1.12 (shipped)](left-ear-one-tier/before-120-112.png)
![Leader letters](left-ear-one-tier/leader.png)
