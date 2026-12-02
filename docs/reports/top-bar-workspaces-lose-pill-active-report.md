# Lose the pill behind the active tile (2026-12-02)

**Changed** (`jimmy.bar/Bar.qml`, one line): the active tile's colour is now solid (accent x 0.30 flattened onto the bar's black) instead of 30% alpha, so the quiet tile under it no longer shows through. Inactive workspaces keep their quiet tile. Everything else untouched (groove foot, 25px cylinder, dots, wiggle, 36px bar).

**Verified once by eye, real size:** at rest and mid-slide (3 to 2), the active tile is solid with no ghost behind it.

**For you to check:** the solid tile is a little darker than before, because the grey tile was lifting it. If you want it brighter, raise the 0.30 in `tileColor`. I ran `omarchy restart shell` once because hot-reload missed the edit.

![Rest](top-bar-workspaces-lose-pill-active/rest.png)
![Slide](top-bar-workspaces-lose-pill-active/slide.png)
