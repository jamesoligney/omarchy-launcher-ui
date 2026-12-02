# Workspaces: the sliding pill (2026-12-02)

**Built on:** `35c0210` (depth dots), after `6d55ef8`. Live theme **Afterburn** (not switched).

**Changed (`jimmy.bar/Bar.qml`):**
- **One accent pill replaces the keycap bevel** (the bevel canvas is gone). The tiles are now a quiet, flat track (42×27, 1px gap, 6px ends, 10% fill); numbers stay 18px; the window-count dots are unchanged (2.5px, up to 3 plus a 7px `+`, none when empty).
- **The pill:** accent at 30%, the tile's size (42×27), radius 6, sitting **behind the active number** (above the track, below the numbers and dots, so they stay crisp). Switching workspaces slides it to the new number, and a workspace added or removed slides it too.
- **Motion** reuses the launcher's `CardMotion`: its own `spring()` and its tokens. The **travel** follows the X spring (ω24, ζ0.40, so it overshoots and settles). The **squash** follows the Y spring (from 0.70, ω20, ζ0.46): the pill dips to 70% height and springs back, and widens by half that amount while squashed. A mid-flight change continues from where the pill is. Nothing jumps.
- The right-edge anchor, the tray far left and click and leader behaviour are unchanged.

**Verified once each:** the pill sits behind the active number; one switch to workspace 2 (one mid-slide capture shows it stretched and squashed between 1 and 2, then at rest behind 2) and back to 3; the dots match the window counts (1, 2 and 2); no bevel; reserves `[0, 34, 0, 0]`; no config or QML errors.

**For you to check by eye:** does the sliding pill read as the active workspace, and does the motion feel right? Tuning knobs: the pill's alpha (0.30) and the stretch (0.5) in `Bar.qml`; the spring itself is the shared `[motion]` tokens, so changing those changes the launcher too.

**Backup:** `~/.local/state/omarchy-launcher-backups/20261202-074926-workspaces-sliding-pill`

![Mid-slide, at rest behind 2, back to 3](top-bar-workspaces-sliding-pill/slide-mid-to2-back.png)
