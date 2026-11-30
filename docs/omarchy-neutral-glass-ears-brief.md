# Neutral Glass Ears Brief — One White, One Black, No Border

Status: Build brief. James said go, 2026-11-30.
Build from docs/omarchy-bar-refined-brief.md plus this brief.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## The problem (James, 2026-11-30)

The transparent accent colour in the ears tends to be a different shade / hue than the actual accent colour. The ears are much larger than a typical menubar, so a full accent colour would be too heavy, overwhelming. The tint (accent at 0.22 over dark background, glass 0.70, wallpaper behind) shifts the hue — dark background darkening it, wallpaper bleeding through, low alpha washing it out. On a 777px-wide ear it reads as a different colour entirely.

## The change — Option 1, revised

Neutral glass ears, **no border**, accent only inside the ear.

1. **Remove the accent tint from the ear fill entirely.** No `Qt.tint(background, accent @ 0.22)` in the ear fill. No 1px accent border around the ears — James, 2026-11-30: a 1px border will clash with the highlighted border of the active window, and he can see that bothering him. No edge, no underline, no accent line on the inner curved edge either, in this stage.
2. **Test one per ear.** James is torn between glassy white or black, so test one per ear in this stage:
   - **Left ear: glassy white** — transparent white glass.
   - **Right ear: glassy black** — transparent black / dark glass.
   - Both at the same glass alpha as now (0.70), so the comparison is white vs black, not alpha vs alpha. James will judge by eye which reads better, and the winner will be applied to both ears in a later stage. Do not apply one to both yet.
3. **Glass feel is even more important here.** With no accent in the fill, the glass feel is what makes the ears read as glass and not as flat grey. Keep the translucency, keep the blur behind the ears, keep the see-through feel. Do not make them solid or flat. Report what the glass is (alpha, blur, what's behind it) and whether it still reads as glass on both themes.
4. **Accent lives only inside the ear, where it already means something.** Active workspace chip, battery sparks / charging colour, time / battery at 40px Black, status lights when active, etc. Do not add new accent elements to the ears in this stage.
5. **Centre island unchanged.** Solid black from the top to the notch bottom (y 32), fading to transparent by the bar bottom (y 75, or the new fade end if the fade fix is live). Workspaces stay there. Do not change the centre in this stage.

## Build checklist (standing rules)

- **Minimum testing only.** Open once, type once / click once, Esc once, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the centre black. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/neutral-glass-ears-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Audit first: read live `jimmy.bar/Bar.qml` and `shell.toml`, and the current ear fill code. State in the report what the old fill was and what each new fill is (left white, right black, alpha, blur).
- Verify live on Afterburn Redline and on Afterburn default, then restore Redline.
- Verify live, once each: left ear white glass, right ear black glass, no border, no accent tint in the fill, centre black unchanged, workspaces legible, bar 75px, reserves `[0, 75, 0, 0]`, no QML errors.
- Report (short): what each ear is now, whether the glass still reads as glass, what was verified once each, and what James should check by eye (which ear — white or black — reads better?).

## Out of scope

- Do not apply the winner to both ears yet — that is a later decision after James judges by eye.
- Do not add a border, underline, or accent edge to the ears.
- Do not change the centre, the fade, the curve radius (16), or any element position.
- Do not change the weather, the float default, inheritance, Super+L / Super+T, leader keys, oma-cast, Vicinae, or the pickers.
- No frame, no hull, no bevel, no molding, no hard line.
