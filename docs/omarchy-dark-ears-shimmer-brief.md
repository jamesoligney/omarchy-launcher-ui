# Dark Ears + Shimmering Accent Border Brief

Status: Build brief. James said go, 2026-11-30.
Build from docs/omarchy-bar-refined-brief.md plus this brief.
Prerequisite: neutral-glass-ears stage is live (commit 2ce22a1e19344660a663cfa6305a46cad9bd29e4). Left ear is glassy white, right ear is glassy black. This stage applies the winner and adds the accent.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## The decisions (James, 2026-11-30)

1. **Dark ears win.** Apply the glassy black ear to both ears. Left ear changes from glassy white to glassy black; right ear stays glassy black.
2. **Theme-coloured accent, in the style of the shimmering window borders.** Not a static accent fill, not a static 1px line — a shimmering accent border on the ears, like the active window's `hypr-shiny-border` effect.
3. **Time and battery percentage even lower opacity, with a text border.** Clock and battery percentage go to **10% opacity** (down from 30% in the combined quick-tiles brief), with a **1px border around the text at 50% opacity** — a stroke / outline around the glyphs themselves, not a box around the text.
4. **Glass look is missing.** James, 2026-11-30: "there's virtually no glass look going on there though as far as i can tell." The dark glass at 0.70 reads flat. Fix the glass feel in this stage — see below.

## Part 1 — Dark ears, both sides

- Left ear: change from `rgba(1, 1, 1, 0.70)` glassy white to the same glassy black as the right ear, `rgba(0, 0, 0, 0.70)` (or whatever the live right-ear value is — audit the live code first, do not guess).
- Right ear: unchanged.
- Centre island unchanged. Solid black from the top to the notch bottom (y 32), fading to transparent by the bar bottom. Workspaces stay there.

## Part 2 — Shimmering theme-coloured accent border

- Add a theme-coloured accent border to the ears, in the style of the active window's shimmering border (`hypr-shiny-border`, `border-fx.lua`: effect "shiny", `shimmer=true`, `shimmer_hz 0.45`).
- The accent should shimmer / pulse slowly, the same rate and same feel as the window border, so the ears and the active window feel like one system — not a second static line next to it.
- Use the theme accent colour (Afterburn orange / Redline red, theme-aware, no hardcoded colour). The shimmer is brightness / alpha moving around the border, not a hue change.
- **Shimmer clash is known and accepted.** James, 2026-11-30: "i understand that we'll have a shimmer-clash going on. we'll see how it reads." The ears' shimmering border and the active window's shimmering border sit close together (window border just below the bar). Do not try to solve the clash in advance by desyncing, dimming, or moving it — build it as described, report how it reads, and James will judge by eye whether the clash works or bothers him.
- Keep the border thin (1px, as with the window border). Do not make it a thick glow or a fill.
- Audit first: find how the window border shimmer is implemented and whether the same effect can be reused for the ears, or whether the ears need their own shimmer in QML. Report which route was taken, in one line.

## Part 3 — Time and battery: 10% opacity, 1px text border at 50%

- Clock and battery percentage: **40px SF Compact Display Black, 10% opacity** (down from 30% in the combined brief, and from 60% / 32px in the earlier right-ear brief — 40px / 10% is the current locked value).
- Add a **1px border around the text at 50% opacity** — a stroke / outline around the glyphs themselves, so the huge chunky letters stay legible at 10% fill. Not a box, not a background, not a pill — an outline on the letters.
- Weather is separate / later (James, 2026-11-30). Do not change weather in this stage.
- Everything else stays SF Compact Display Medium, no bold.

## Part 4 — Glass look

- James can see virtually no glass look on the dark ears. **James's diagnosis, 2026-11-30: "I know exactly why the glass doesn't show. It's because the background behind those ears is dark or black, which most of my backgrounds are."** That is the cause — black glass over a black / dark wallpaper has nothing to refract. Blur is invisible when there's no light or contrast behind it to blur. Do NOT chase more blur as the fix.
- Fix the glass feel by giving it something to show: a subtle light highlight (top edge / inner edge light), a slightly lighter dark glass (not pure black), and/or a frosted texture, so the glass reads as a surface even over a dark wallpaper. Go big first then pull back (James's tuning rule — do not creep).
- Report what was changed and whether the glass now reads as glass on both themes. If the glass still does not read, say so plainly in the report — do not claim it does.

## Build checklist (standing rules)

- **Minimum testing only.** Open once, type once / click once, Esc once, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the centre black. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/dark-ears-shimmer-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Audit first: read live `jimmy.bar/Bar.qml` and `shell.toml`, and the current ear fill / border code, and `border-fx.lua` / the shiny-border implementation. State in the report what the old ear fill was and what each new ear is.
- Verify live on Afterburn Redline and on Afterburn default, then restore Redline.
- Verify live, once each: both ears dark glass, shimmering accent border present, time / battery 40px Black at 10% with 1px text border at 50%, centre black unchanged, workspaces legible, bar 75px, reserves `[0, 75, 0, 0]`, no QML errors.
- Report (short): what each ear is now, whether the glass reads as glass, how the shimmer reads next to the window border, what was verified once each, and what James should check by eye (does the shimmer clash work or bother him? which glass fix landed?).

## Out of scope

- Do not apply a static accent fill to the ears.
- Do not change the centre, the fade, the curve radius (16), or any element position.
- Do not change the weather, the float default, inheritance, Super+L / Super+T, leader keys, oma-cast, Vicinae, or the pickers.
- Do not change the quick-tiles / Q-group work from the combined brief, except for the time / battery opacity and text border in Part 3 above. If that combined brief is not live yet, build this stage on top of whatever is live and say so in the report.
- No frame, no hull, no bevel, no molding, no hard line.
