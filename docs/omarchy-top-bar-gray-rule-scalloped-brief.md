# Top Bar — Thin Gray Rule, Scalloped for Drop-Down Tray Brief

Status: Build brief. James said go, 2026-12-01.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/top-bar-32px-black-report.md (commit `f5cf0de`) and docs/reports/top-bar-tray-anchor-right-ear-span-report.md if that stage has landed — check git log first, and say in the report which state you built on.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided — confirmed 2026-12-01

- **Thin gray rule along the bottom of the bar — scalloped to include the drop-down tray when it's visible.**
- James, 2026-12-01: "that's correct" — confirmed: when the tray is closed, the rule is just straight along the bottom of the bar, no scallop. When the tray is open, the rule dips down around the tray, outlining it, then back up.

## The change — one addition only

### Thin gray rule, scalloped for the tray

- Add a **thin gray rule, 1px, along the bottom edge of the 32px black bar**, across the full width.
- Gray, not theme accent, not white, not black — a thin gray line, muted, so it reads as a hairline separator, not a border. Use a neutral gray that reads on black at 32px.
- **When the sliding tray is closed:** the rule is straight, along the bottom of the bar, no scallop, no dip.
- **When the sliding tray is visible:** the rule is **scalloped to include the drop-down tray** — it does not run straight across and cut through the tray. It dips down around the tray, outlining it, then back up to the bottom of the bar. The tray is included inside the rule's outline.
- The scallop should follow the tray's outline — down the left side of the tray, along its bottom, up the right side — with the same 1px gray rule, same colour, same weight. No extra border, no shadow, no pill, no background change to the tray itself.
- The rule is a line only. It does not change the bar depth (32px), the reserves (`[0, 32, 0, 0]`), the element heights (27px), or the tray contents / behaviour.
- The tray still opens on hover or Super+D then Q, closes on Esc / hover-out / selection, as before.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the top bar only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the black bar itself and the gray rule. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/top-bar-gray-rule-scalloped-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn** — check it there, do NOT switch themes in this stage.
- Verify live, once each: (1) tray closed — thin gray rule straight along the bottom of the bar, full width; (2) tray open — rule scallops down around the drop-down tray, outlining it, then back up; (3) tray closes cleanly, rule returns to straight; (4) no QML errors.
- Report (short): gray value used, scallop shape, what was verified once each, and what James should check by eye (does the rule read as a hairline? does the scallop include the tray cleanly?).

## Out of scope — explicitly

- Do NOT change the bar depth (32), colour (black), or reserves.
- Do NOT change the right-ear element sizes, fonts, opacity, or order — right ear spans the full ear width as in the previous stage, if that stage has landed; if it has not landed yet, do not build it here.
- Do NOT change the tray anchor (right side of the left ear), tray contents, or tray open / close behaviour.
- Do NOT change the weather icons, their mapping, or the weather data fix.
- Do NOT change the float centre or float size.
- Do NOT change the fullscreen rule: YouTube video 0,0 full screen, maximized window keeps the reserve, border gone in both.
- Do NOT add a border, pill, background, or shadow to the bar or the tray, other than the 1px gray rule itself.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
