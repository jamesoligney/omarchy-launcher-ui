# Active tile into the rail (2026-12-02)

**Changed** (`jimmy.bar/Bar.qml` only):
- **Tab removed.**
- **Tile** now runs 3px (`tileSink`) below its row, into the rail's groove, to the groove's middle (y 34.5 of the 32-36 slot), centred on the cylinder, stopping above the cylinder's bottom. Bottom corners 1.5px; the top flexes with the slide as before.
- **Cylinder:** unchanged, 25px, full-accent, 3D, drawn on top.
- Wiggle, dots, 36px bar and rail untouched.

**Verified once by eye, real size:** at rest, the tile reads as sitting in the rail with the cylinder on top, brightest. While sliding (3 to 2) the tile and cylinder move together with the groove running under them.

**For you to check:** the tile's foot stops at the groove's middle; say if you want it deeper (`tileSink`) or its bottom corners rounder. I ran `omarchy restart shell` once because hot-reload missed the edit.

![Rest](top-bar-workspaces-tile-into-rail/rest.png)
![Slide](top-bar-workspaces-tile-into-rail/slide.png)
