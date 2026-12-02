# Workspace cylinder / tab: colour and size (2026-12-02)

**Changed** (`jimmy.bar/Bar.qml` only):
- **Tab:** 10px wide, 1.5px tall, exactly the tile's colour (`tileColor`), off the cylinder's centre up to the tile, 0px gap.
- **Cylinder:** 25 x 3, rounded ends, the number's own colour (full accent, no opacity). Light top edge (lighter 1.7x) and dark underside (darker 2.4x) so it reads round.
- Wiggle, bar 36px and rail untouched.

**Verified once by eye, real size:** at rest, the tab reads as the tile extended down and the cylinder is as bright as the number, with a visible highlight and shadow. While sliding (3 to 2), tile, tab and cylinder move as one piece.

**For you to check:** the tab is only 1.5px tall (the gap between tile and slot at a 36px bar), so it reads as a wide neck. Say if you want the cylinder lower or the tile higher for a longer tab. The shell hot-reload did not pick up this edit, so I ran `omarchy restart shell` once.

![Rest](top-bar-workspaces-cylinder-colour-size/rest.png)
![Slide](top-bar-workspaces-cylinder-colour-size/slide.png)
