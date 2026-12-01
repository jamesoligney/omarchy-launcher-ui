# Top Bar — Tray Anchored Right, Right Ear Spans Full Width Brief

Status: Build brief. James said go, 2026-12-01.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/top-bar-32px-black-report.md (commit `f5cf0de`).

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided — confirmed 2026-12-01

- **Top bar 32px black is in (`f5cf0de`) and is great.** The drop-down tray for hidden icons is brilliant.
- **Two fixes only, in this stage.**

### Fix 1 — Tray icons move to the right side of that left ear

- The drop-down tray does not accommodate the moving workspaces area.
- The workspaces island changes width as workspaces come and go, so the tray island next to it moves left / right with it, and the drop-down tray under it moves too.
- **Fix: the primary tray icons move to the right side of that left ear.**
- Anchor the tray island to the **right edge of the left ear**, not to the right edge of the workspaces island. Its x position — and the drop-down tray under it — must stay put when the workspaces island grows or shrinks.
- Workspaces stay far left, as they are. The gap between workspaces and tray is now the flexible space, not a fixed 24px from the workspaces island. The tray island itself does not move.
- Primary tray icons out, unchanged: Wi-Fi (N), Bluetooth (T), sound, mic (M), in that order, 27px, centred vertically in the 32px bar.
- Sliding tray: unchanged in content and behaviour — hidden icons (Superwhisper, Omapop, FX, scratchpad, Matrix Screens, Monitor, Tricky Tiles, Lock Explorer, jimmy.menu, agents / AI mark A, Stay Awake, Silence, SetReminder, Locus), solid black 32px deep, slides downward below the tray island on hover or Super+D then Q, Left/Right arrows, Enter, Esc, hover-out to close. It now drops from the anchored tray island, so its position is stable.

### Fix 2 — Right ear: 3 elements equidistant, spanning the entirety of that right ear

- **Clock sits at the left edge of the right ear.**
- **The 3 elements on the right ear are equidistant, and they span the entirety of that right ear.**
- James, 2026-12-01: "When I say equidistant, I mean they can span the entirety of that right ear."
- That means: clock at the left edge of the right ear, weather at the right edge of the right ear, battery in the middle, with equal spacing between clock–battery and battery–weather, and the three together spanning the full width of the right ear. Extra spacing is in the gaps between the elements, not bunched at one end, and not outside them.
- Elements themselves are unchanged: time / battery 40px SF Compact Display Black at 30%, ink 27px; weather visible art 27px, centred vertically, 2.5px padding above / below in the 32px bar.
- Do NOT change the size, font, opacity, or order of the right-ear elements. Only their horizontal spacing / distribution in the right ear.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the top bar only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the black bar itself. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/top-bar-tray-anchor-right-ear-span-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn** — check it there, do NOT switch themes in this stage.
- Bar stays: 32px black, reserves `[0, 32, 0, 0]`, elements 27px, 2.5px padding.
- Verify live, once each: (1) add / remove a workspace, tray island and its drop-down do not move; (2) sliding tray still opens on hover and Super+D Q and closes cleanly; (3) right ear: clock at left edge, battery middle, weather at right edge, equal gaps, spanning the full ear width; (4) no QML errors.
- Report (short): tray anchor position, right-ear spacing, what was verified once each, and what James should check by eye (does the tray stay put when workspaces change? does the right ear span read right?).

## Out of scope — explicitly

- Do NOT change the bar depth (32), colour (black), or reserves.
- Do NOT change the right-ear element sizes, fonts, opacity, or order.
- Do NOT change the tray contents — primary out / hidden in sliding tray, as in `f5cf0de`.
- Do NOT change the weather icons, their mapping, or the weather data fix.
- Do NOT change the float centre (314, 265) or float size (1100×619).
- Do NOT change the fullscreen rule: YouTube video 0,0 full screen, maximized window keeps the reserve, border gone in both.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
