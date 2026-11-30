# Drop Shimmer, Static 1px Accent Border Brief

Status: Build brief. James said go, 2026-11-30.
Build from docs/omarchy-bar-refined-brief.md plus this brief.
Prerequisite: dark-ears-shimmer stage is live (commit 46e7463).

## Reporting — CONFIRMED minimal (James, 2026-11-30)

**Yes, we are still on minimal reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James said about 46e7463 (2026-11-30)

- The outline doesn't work on the time and battery.
- The "shimmering outline" is insane. The ONLY way we can use it is if it can be identical to the behavior on the window outlines. Right now it's racing back and forth — so dumb.
- Also, the outline should *only* be on the bottom and inside edges. The top and outside feel like they extend to infinity.
- Then they created a gradient to indicate the glass thing which doesn't work, either.
- James is leaning away from the shimmering border on the ears — drop that and keep the accent color 1px border.

## The change

1. **Drop the shimmering border on the ears entirely.** Remove the shimmer animation, the sweeping bright band, the 30fps Canvas repaint, and the `bar.shimmer-hz` / shimmer tokens. Do not try to fix the shimmer by syncing phase or slowing it — James is dropping it. Quickshell CPU should go back down (report said ~16% while shimmering, vs ~9% with battery sparks alone).
2. **Keep a static accent-colour 1px border on the ears.** Theme accent, theme-aware, no hardcoded colour. Static, no animation, no sweeping band.
3. **Border only on the bottom and inside edges.** Bottom edge of each ear, and the inside edge (the edge facing the centre / notch, with its 16px curve). **No border on the top edge and no border on the outside edge** — James, 2026-11-30: "the top and outside feel like they extend to infinity." That is the intent — the top and outside should feel like they extend to infinity, with no border stopping them.
4. **Remove the glass gradient.** The gradient to indicate the glass thing doesn't work — remove the light catch fading down from the top edge (`bar.glass-highlight`) and the lift if it was part of that gradient attempt. Report what the ears are after removal. Do not replace the gradient with another gradient in this stage. Ears stay dark glass, both sides.
5. **Time and battery: leave them at 10%, remove the border.** James, 2026-11-30: "no, on the time and battery, leave them at 10%, remove the border." The 1px glyph outline at 50% does not work — remove it entirely. Clock and battery percentage stay at **40px SF Compact Display Black, 10% opacity**, with no outline, no box, no background.

## Build checklist (standing rules)

- **Minimum testing only.** Open once, type once / click once, Esc once, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the centre black. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/drop-shimmer-static-border-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Audit first: read live `jimmy.bar/Bar.qml` and `shell.toml`, and the current shimmer / border / glass / outline code from 46e7463. State in the report what was removed and what remains.
- Verify live on Afterburn Redline and on Afterburn default, then restore Redline.
- Verify live, once each: no shimmer animation, static 1px accent border on bottom + inside edges only (no top, no outside), glass gradient removed, time / battery legible, centre black unchanged, workspaces legible, bar 75px, reserves `[0, 75, 0, 0]`, no QML errors.
- Report (short): what changed, whether the border reads right on bottom + inside only, what happened with the time / battery outline, what was verified once each, and what James should check by eye.

## Out of scope

- Do not re-add shimmer, do not sync phase, do not slow the shimmer — it is dropped.
- Do not add a border to the top or outside edges.
- Do not add another gradient to indicate glass.
- Do not change the centre, the fade, the curve radius (16), or any element position.
- Do not change the weather, the float default, inheritance, Super+L / Super+T, leader keys, oma-cast, Vicinae, or the pickers.
- No frame, no hull, no bevel, no molding, no hard line.
