# Bar moved to the bottom: three islands, one level (2026-11-30)

**Built on:** the left-ear one-tier stage (`7f9f3eb`: no title, one centred row at 1.12), on top of the no-background bar (`10b3f00`). Live theme: **Afterburn Phantom** (not switched).

**Measured (logical px, live, before the move):** time ink about 32.5 tall (battery is the same face); weather art about 25 for the live cloud and up to about 48 for the tallest Figma icons; left icon row about 18.5; workspace chip 28. **Depth set to 56:** the tallest, the weather art at about 48, plus 4 above and below.

**Changed:**
- **`jimmy.bar`:**
  - The bar window and its reserve strip are anchored to the **bottom**: `bar.height = 56`, reserving 56 and nothing else.
  - The ears are the screen's two halves, since there is no notch at the bottom: left row centred at x 432, right ear at x 1296.
  - Workspaces are centred on 864 at the **same level** as the ears; all three are centred at **y about 28 of 56**.
  - Leader letters sit just inside the bar's bottom edge, under their elements (nothing exists below a bottom bar).
  - The bar API position is now "bottom".
- **Things that hang from the bar now grow upward:** `BarLayout` publishes `bottom` / `depth` / `inset` and a `hang()` helper. Toasts (`jimmy.notifications`), adopted panels (`PanelShell`), the reminder card and the OSD sit above the bar and scale from their bottom edge.
- **`hypr/monitors.lua`:** the top reserve went from 32 to **0**.
- **Reserves are now `[0, 0, 0, 56]`.** Tiled windows run y **7 → 1054**, ending above the bar.
- **Float centre:** the rule is unchanged (`center = true`). On the new usable area it centres at about **(314, 221)**.
- No background, border, notch, centre black or fade anywhere.

**Verified once each:**
- Bar at the bottom with three islands on one level (crop below).
- Reserves and window extents as above.
- Leader letters N T M A Q / C B W under their elements.
- The battery panel opens **above** the right ear, and a toast (one `notify-send`) rises from the bar.
- No config or QML errors.

**Not exercised:** fullscreen hiding (the bar's fullscreen logic is unchanged and it still unmounts the whole bar; worth one check by hand), and a brand-new floating window at the new centre.

**For you to check by eye:**
- Does it read as one level at the bottom?
- Is 56 tight enough? It's one token, `bar.height`.
- **With the top reserve at 0, the camera notch can overlap the top edge of a window** (tiled windows start at y 7). Say if you want a small top reserve back.

**Backup:** `~/.local/state/omarchy-launcher-backups/20261130-154548-bottom-bar`

![Bottom bar with leader letters](bottom-bar/bottom-bar-leader.png)
![Panel and toast growing upward](bottom-bar/panel-and-toast.png)
