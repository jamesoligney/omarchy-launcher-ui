# Top Bar — Tab That Connects Cylinder and Tile, Bar +2px Brief

Status: Build brief. James said go, 2026-12-02.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/top-bar-workspaces-cylinder-fix-report.md (commit `4a66386`).

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided — confirmed 2026-12-02

- **Wiggle is great now. Do NOT change it.** Landed number swings about -16°, +13°, -8°, +4° and back to 0 over roughly 400ms, pops to 1.22× size on the first swing. Keep it exactly as it is in `4a66386`.
- **Cylinder is now 15px wide. Keep it.**
- **There is STILL no tab.** The `4a66386` report claims: "Tab: now 5px wide, running from the centre of the cylinder up to the tile with no gap. Tile, tab and cylinder read as one piece, at rest and while sliding." James's eye says otherwise — there is still no tab visible. The report's claim is not trusted here. James's eye wins.
- **Notch is cutting into the rail a little bit.** It does not show in the screenshot James captured, but live, the notch is cutting into the rail, changing the look of it. Add another pixel or two to the top menu bar so the rail can be unobstructed by the notch.

## The change — two points only, very clear and direct

### 1. Create a tab that connects the cylinder and the tile — VISIBLE, no gap

- **This is the whole job. Make a tab. Make it visible.**
- **Tab: 5px wide, running from the centre of the cylinder up to the tile.**
- **Tab comes off the centre of the cylinder.** Not off the side, not off an edge — centre.
- **Tab touches the tile. Tab touches the cylinder. No gap anywhere.**
  - Top of tab touches the bottom edge of the tile, 0px gap.
  - Bottom of tab touches the top edge of the cylinder, 0px gap.
  - Tile, tab, and cylinder read as **one piece, at rest and while sliding**. If there is a gap, a line, a shadow, or a background-coloured pixel between any two of them, it is wrong.
- **Tab must be VISIBLE to the eye, at real size, in the bar, not just in a magnified screenshot.**
  - Tab is 5px wide, so it is wide enough to see. Do NOT make it 1-2px. Do NOT make it the same colour as the black background, or the same colour as the dark groove, or it will disappear. Tab must contrast with the background it sits on.
  - Tab colour: same as the tile / cylinder — theme accent, muted as before, 60-70% opacity — so tile, tab, and cylinder are one colour, one piece. If that colour disappears against the background, say so in the report in one line, and use a colour that *does* read.
  - Tab height: from the top of the cylinder to the bottom of the tile. Measure it live and report it in one line. Do NOT guess it.
- **Verify the tab by eye, live, at real size, once, at rest AND while sliding.** Not in a magnified crop, not in a single frame, not by code inspection. Look at the bar, at normal size, and confirm: is there a visible 5px tab connecting the cylinder to the tile? Yes or no, in one line.
- If the tab cannot be made visible at 5px wide in the space available, say so in the report in one line, and do NOT claim it is done.

### 2. Bar +2px, so the rail is unobstructed by the notch

- **Notch is cutting into the rail a little bit, live.**
- **Add 2px to the top menu bar: 34px → 36px total.**
- Bar depth **36px**, reserves **`[0, 36, 0, 0]`**, top bar black, permanent 36px black reserve across the top.
- Rail / slot moves down with the bar, so it is fully below the 32px notch, unobstructed. Report the new rail y in one line.
- Elements: right ear stays 22px, centred vertically in the 36px bar = 7px above / 7px below. Left ear tiles stay 27px, centred vertically = 4.5px above / 4.5px below. Do NOT change element sizes in this stage, only their vertical centring for the new bar depth.
- Float centre must be recomputed for the new usable area — centre the 1100×619 floating default in the space below the 36px bar. Report the new centre.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the top bar only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the black bar itself and the gray rule / slot. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/top-bar-tab-connects-cylinder-tile-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn** — check it there, do NOT switch themes in this stage.
- Verify live, once each: (1) tab is visible at real size, 5px wide, centre of cylinder, touching tile and cylinder, no gap, at rest; (2) tab is visible while sliding; (3) rail is unobstructed by the notch, fully visible across the centre; (4) wiggle is unchanged, still great; (5) no QML errors.
- Report (short): tab width / height / colour, new bar depth, new rail y, new float centre, what was verified once each by eye at real size, and what James should check by eye (is there a visible tab? is the rail clear of the notch?).

## Out of scope — explicitly

- Do NOT change the wiggle. It is great now, keep it exactly as in `4a66386`.
- Do NOT change the cylinder width (15px).
- Do NOT change the right ear size (22px) or left ear size (27px), only their vertical centring for the 36px bar.
- Do NOT change the tray contents, anchor, or open / close behaviour.
- Do NOT change the weather icons, their mapping, or the weather data fix.
- Do NOT change the float size (1100×619), only its centre.
- Do NOT change the fullscreen rule: YouTube video 0,0 full screen, maximized window keeps the reserve, border gone in both.
- Do NOT add a border, pill, background, glow, or shadow to the bar or the tray, other than the slot / gray rule itself.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer.
