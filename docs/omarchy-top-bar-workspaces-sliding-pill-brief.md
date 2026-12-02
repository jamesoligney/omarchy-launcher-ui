# Top Bar — Workspace Sliding Pill Brief

Status: Build brief. James said go, 2026-12-02.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/top-bar-workspaces-depth-dots-report.md (commit `35c0210`).

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided — confirmed 2026-12-02

- **The keycap bevel in `35c0210` is a lame representation of depth. It looks slightly better magnified, but it is quite small up there in the bar.**
- **Drop shadow on black does not work — it takes up too much space anyway.**
- **Go with option #1: The Sliding Pill. It is the most original and strongest.**
- James, 2026-12-02: "i like all of them but i agree that #1 is the most original and strongest. let's go with that. keep the dots representing open windows on the space. well done!!"
- **Keep the dots representing open windows on the space.**

## The change — The Sliding Pill

- **Forget individual tiles with a bevel. There is one pill, in accent, that slides left and right along a track.**
- The track is the row of workspace numbers, quiet and flat. Numbers stay at 18px (12px ink), as restored in `6d55ef8`. Tiles stay 42×27, 1px gap, rounded only at the row's two ends (6px), as built in `6d55ef8`.
- **The pill sits behind the active workspace's number.** When you switch workspaces, it slides to the new number.
- **The pill slides with the squash-and-stretch bounce we already have in the launcher** — the shared `jimmy.shared/CardMotion.qml` animation, X 0.80 / ω24 / ζ0.40, Y 0.70 / ω20 / ζ0.46, or the closest equivalent that reads at 42×27. The motion is the decoration — it feels alive, and it reads at 27px tall because it is motion + colour, not a 1px edge.
- The numbers never change, the dots stay under them. The active is a thing that moves.
- **Remove the keycap bevel from `35c0210`** — 1px top light edge / bottom dark edge, active raised a touch more. That was the lame representation, and it is superseded by the sliding pill. Do NOT keep the bevel as well as the pill — one active indicator only, the pill.
- **Keep the window-count dots:** tiny 2.5×2.5px dots under the number, 3px spacing, 3px from bottom, accent at 0.85 on active, quiet at 0.70 on inactive, capped at 3 dots + a 7px bold `+` when a workspace has more than 3 windows, 0 dots (number centred) = empty workspace, refreshes on `openwindow` / `closewindow`, as built in `35c0210`.
- Workspaces stay hugging the right side of the left ear, right edge anchored, growing leftward, tray far left, as built in `098702c` / `6d55ef8`.
- Click → focus workspace, leader Super+D then 1–9 unchanged. Clicking a workspace number slides the pill to it.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the top bar only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the black bar itself and the gray rule. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/top-bar-workspaces-sliding-pill-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn** — check it there, do NOT switch themes in this stage.
- Bar stays: 34px black, reserves `[0, 34, 0, 0]`, gray rule at y=33.5, swooping scallop, right ear 22px centred (6px above / below).
- Verify live, once each: (1) pill sits behind the active workspace number; (2) switching workspaces slides the pill to the new number, with the bounce, no jump; (3) dots still match the window count, no dots = empty; (4) bevel is gone; (5) no QML errors.
- Report (short): pill size / colour / animation used, what was verified once each, and what James should check by eye (does the sliding pill read as the active workspace? does the motion feel right?).

## Out of scope — explicitly

- Do NOT build option #2 (folder tabs) or option #3 (window frame tiles) in this stage — James liked all three, but #1 is the one to build now.
- Do NOT build option #1 from the earlier list (live miniature inside the tile) — James has used it before, it feels too busy.
- Do NOT keep the keycap bevel as well as the pill.
- Do NOT change the tile size (42×27), numbers' size (18px), or dots.
- Do NOT change the right ear (22px, centred, equidistant spanning).
- Do NOT change the bar depth (34), colour (black), reserves, or rule y (33.5).
- Do NOT change the tray contents, anchor, or open / close behaviour.
- Do NOT change the weather icons, their mapping, or the weather data fix.
- Do NOT change the float centre or float size.
- Do NOT change the fullscreen rule: YouTube video 0,0 full screen, maximized window keeps the reserve, border gone in both.
- Do NOT add a border, pill, background, or shadow to the bar or the tray, other than the 1px gray rule itself — the sliding pill is the workspace active indicator only.
- No frame, no hull, no bevel on the bar, no molding, no hard line, no shimmer.
