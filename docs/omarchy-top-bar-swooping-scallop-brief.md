# Top Bar — Swooping Scallop, Long Curved Line Brief

Status: Build brief. James said go, 2026-12-01.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/top-bar-34px-sweeping-scallop-report.md (commit `c281551`).

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided — confirmed 2026-12-01

- **More of a swoop, rather than a sweep.**
- James, 2026-12-01: "Yeah, that's the picture. It's more of a slash now."
- What Sonnet built in `c281551` is a rather sharp curve, then a straight line, then a slight curve onto the bottom of the tray, and the same on the other side. That is a sweep with a bend in it, not a swoop — it reads as a slash.
- What James wants is a **swooping line, a long curved line**.

## The change — swoop, not sweep

- Replace the current scallop shape with a **swooping line**.
- **One long, continuous, gentle curve** — not a sharp bend, then a straight line, then a slight bend.
- The curve eases down gradually, like a ski jump, from the bar to the bottom of the tray, and eases back up on the other side. No straight vertical drop in the middle, no sharp elbow, no slight curve at the end.
- **The curve should be 15 to 20 pixels.** That is the length / radius of the swoop — a long curve, 15–20px, so it reads as a swoop, not a slash.
- Down: one long swooping curve from the bottom of the bar down to a smooth line below the tray.
- Along the bottom: a smooth line below the tray.
- Up: one long swooping curve back up to the bottom of the bar on the other side, same 15–20px curve, same shape, mirrored.
- No square corners, no right angles, no straight vertical segment, no sharp curve.
- The tray's black shape must follow the same swooping curve — the tray itself is shaped by the swoop, not a rectangle with a curved rule on top of it.
- When the tray is closed, the rule is straight at y=33.5, as before.
- Gray rule weight and colour unchanged: 1px, `#3D3D3D`, `bar.rule-gray = 0.24`.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the top bar only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the black bar itself and the gray rule. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/top-bar-swooping-scallop-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn** — check it there, do NOT switch themes in this stage.
- Bar stays: 34px black, reserves `[0, 34, 0, 0]`, gray rule at y=33.5, elements 27px, 3.5px padding.
- Verify live, once each: (1) tray open — rule is one long swooping curve down, smooth line below, one long swooping curve up, no sharp bend, no straight vertical, no slash; (2) tray closed — rule straight at y=33.5; (3) tray closes cleanly, rule returns to straight; (4) no QML errors.
- Report (short): curve length / radius used, what was verified once each, and what James should check by eye (does it read as a swoop, not a slash?).

## Out of scope — explicitly

- Do NOT change the bar depth (34), colour (black), reserves, or rule y (33.5).
- Do NOT change the right-ear element sizes, fonts, opacity, or order.
- Do NOT change the tray anchor, tray contents, or tray open / close behaviour.
- Do NOT change the weather icons, their mapping, or the weather data fix.
- Do NOT change the float centre or float size.
- Do NOT change the fullscreen rule: YouTube video 0,0 full screen, maximized window keeps the reserve, border gone in both.
- Do NOT add a border, pill, background, or shadow to the bar or the tray, other than the 1px gray rule itself.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
