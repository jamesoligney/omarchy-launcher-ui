# Right Ear Chunkier Brief — SF Compact Display Black, Larger Time & Battery

Status: Build brief. James said go, 2026-11-30.
Build from docs/omarchy-bar-refined-brief.md plus this brief.

## The change (James, 2026-11-30)

Make the fonts on the right ear (time and battery percentage) larger and really chunkier — a bold / black version of the same fontface.

James downloaded **SF Compact Display Black**. It is in his Downloads folder (on Omarchy, `~/Downloads/sf-compact-display-black.*` — check the exact filename first, it may be a zip or a TTF).

## What to do

1. **Install the Black font.** Copy the Black TTF from `~/Downloads/` to `~/.local/share/fonts/` (same place as the Medium TTF from 2026-11-25), run `fc-cache`, and verify the font is visible to the shell (fontconfig lists SF Compact Display Black). Do not put the font file in the repo (Apple licensed, same as Medium).
2. **Right ear only: time and battery in Black, larger, at 60% opacity.** Time and battery percentage go from 26px Medium to **32px SF Compact Display Black, at 60% opacity** (drop the opacity by about 40%). James, 2026-11-30: the Black variant at 32 in white is going to be overwhelming, so drop the opacity and see how that reads. Go big first, then pull back if James says so — 32px at 60% is the starting point, not a creep from 26 to 28.
3. **Weather stays as it is for now, dealt with separately later.** James, 2026-11-30: deal with the weather separately — he would like to build that out more somehow, we have so much more room for it now. Do not change the weather in this stage.
4. **Everything else stays Medium, no bold.** The "no bold anywhere" lock from the font stage still stands everywhere except this right-ear change. Left island, workspaces, status lights, pickers, launcher — all stay SF Compact Display Medium, unchanged.

## Build checklist (standing rules)

- **Minimum testing only.** Open once, type once / click once, Esc once, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the fonts dir listing. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette. Keyboard-first. Efficient, clean, light code.
- Verify live, don't over-polish. Report to docs/reports/right-ear-chunkier-report.md, commit, push, hash only.

## Details

- Audit first: read live `jimmy.bar/Bar.qml` and `shell.toml`, and the current right-ear tokens (`primary.text-size 26`, `primary.glyph-size 28`). State in the report how the Black weight is selected (font family / weight token — do not fake bold by thickening Medium; use the real Black TTF).
- Check the right ear still fits at 32px Black: report the actual right-ear width, ink positions, and whether time / battery / weather still centre in the right ear at 37.5, and whether anything overflows or crowds the weather glyph.
- Verify live on Afterburn Redline and on Afterburn default, then restore Redline. Report both.
- Verify live, once each: bar 75px, reserves `[0, 75, 0, 0]`, no QML errors, time / battery render in Black, weather unchanged.
- Report: font file installed (exact filename, location), token changes, actual sizes / widths, and what James should check by eye (is it chunky enough, or does it need 36px / pulling back?).

## Out of scope

- Do not change the left island, workspaces, centre fade, ears' curve, or the right island layout.
- Do not change the weather glyph size.
- Do not make anything else bold / Black.
- Do not change the float default, inheritance, Super+L / Super+T, leader keys, oma-cast, Vicinae, or the pickers.
- No frame, no hull, no bevel, no molding, no hard line.
