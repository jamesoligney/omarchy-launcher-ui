# Top Bar — Workspace Tiles: Depth + Window Dots Brief

Status: Build brief. James said go, 2026-12-02.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/top-bar-workspaces-modular-tiles-report.md (commit `6d55ef8`).

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided — confirmed 2026-12-02

- **Workspace tiles need more elaborate decoration. Right now they are just flat pill segments.**
- James has used systems with option #1 (live miniature inside the tile) before and they feel too busy — **do NOT build #1.**
- **Go with 3 and 4, please.**

### 3. Depth — a subtle bevel / raised tile

- Give each tile a very slight raised look — a **1px light edge on top, 1px dark edge on bottom**, like a physical keycap.
- **Active tile is raised a touch more**, inactive tiles sit flat.
- Subtle, not heavy — it should read as depth, not as a border or a bevel on the hull. Keep it in the same language as the bar's black and the gray rule.
- Tiles stay 42×27, 1px gap, rounded only at the row's two ends (6px), nearly square joints (1.5px), as built in `6d55ef8`.

### 4. Window-count dots under the number

- Keep the number, but add a **tiny dot under it for each window on that workspace** — 1 dot, 2 dots, 3 dots.
- **No dots = empty workspace.**
- Dots are tiny, quiet, informative. They make the tiles feel like a system, not just a list.
- Numbers stay at 18px (12px ink), as restored in `6d55ef8`. Do NOT enlarge the numbers again.
- Dots sit under the number, centred, within the 27px tile height. If a workspace has many windows, cap the dots at a readable count — say 3 dots + a small "+" if more — and report the cap in one line.

## The change — dressing only

- Dressing only: depth + dots. No change to tile size, tile position, tile order, or tile behaviour.
- Workspaces stay hugging the right side of the left ear, right edge anchored, growing leftward, tray far left, as built in `6d55ef8` / `098702c`.
- Inactive tile: faint grey fill (10% of the foreground), as before, plus the bevel, plus dots.
- Active tile: 22% accent tint and accent number, as before, plus raised a touch more, plus dots.
- Click → focus workspace, leader Super+D then 1–9 unchanged.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the top bar only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the black bar itself and the gray rule. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/top-bar-workspaces-depth-dots-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn** — check it there, do NOT switch themes in this stage.
- Bar stays: 34px black, reserves `[0, 34, 0, 0]`, gray rule at y=33.5, swooping scallop, right ear 22px centred (6px above / below).
- Verify live, once each: (1) tiles read as raised keycaps, active raised more, inactive flat; (2) dots under the number match the window count on that workspace, no dots = empty; (3) numbers still 18px, tiles still 42×27; (4) no QML errors.
- Report (short): bevel values used, dot size / cap, what was verified once each, and what James should check by eye (does the depth read as subtle, not heavy? do the dots read cleanly?).

## Out of scope — explicitly

- Do NOT build option #1 (live miniature inside the tile) — James has used it before, it feels too busy.
- Do NOT build option #2 (accent underline / top edge with glow) in this stage.
- Do NOT change the tile size, position, order, or behaviour.
- Do NOT change the numbers' size (18px).
- Do NOT change the right ear (22px, centred, equidistant spanning).
- Do NOT change the bar depth (34), colour (black), reserves, or rule y (33.5).
- Do NOT change the tray contents, anchor, or open / close behaviour.
- Do NOT change the weather icons, their mapping, or the weather data fix.
- Do NOT change the float centre or float size.
- Do NOT change the fullscreen rule: YouTube video 0,0 full screen, maximized window keeps the reserve, border gone in both.
- Do NOT add a border, pill, background, or shadow to the bar or the tray, other than the 1px gray rule itself.
- No frame, no hull, no bevel on the bar, no molding, no hard line, no shimmer — the bevel in this brief is on the workspace tiles only.
