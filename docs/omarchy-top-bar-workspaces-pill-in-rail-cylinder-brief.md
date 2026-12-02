# Top Bar — Workspace Pill in Rail, Cylinder + Wiggle Brief

Status: Build brief. James said go, 2026-12-02.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/top-bar-workspaces-sliding-pill-report.md if that stage has landed, otherwise docs/reports/top-bar-workspaces-depth-dots-report.md (commit `35c0210`) — check git log first, and say in the report which state you built on.

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided — confirmed 2026-12-02

- **Definitions, confirmed:**
  - **Tile** = the highlight "workspace" representation behind the number, either gray or theme accent. One tile per workspace.
  - **Pill** = the entire workspace bar encompassing whatever workspaces are currently present. One pill, containing all the tiles.
  - **Workspace number and dots live inside the tile, which is inside the pill, which is attached to the rail.**
  - So the pill *and* the tile are attached to the rail.
- **Pill rests *in* the rail, bead nests *inside* the rail.**
- **We are NOT talking about a "bead" anymore — it is a 5–7px wide rounded-end cylinder with a narrower tab connecting it to the tile.**
- **Understated, elegant, muted — not overkill.** If it sounds like a lot on paper, in practice it is tiny, about 7px of height at the bottom of the bar. Keep it quiet.
- **Plus one tiny thing: a little wiggle of the number of the workspace that's being landed on.**

## The change — pill in rail, cylinder + wiggle

### 1. Rail is a slot, not a line

- Make the rail a **slot, not a line** — a 3–4px tall slot in the bar, a dark groove, with a light 1px line in the middle of it.
- The pill sits *in* the slot, so the slot is the rail, and the pill is in it. You can see the pill going into the slot, because the slot has height, not just a 1px line. That gives the threaded look without needing space below the rail — the space is *in* the rail itself.
- The slot is subtle — dark groove, not black-on-black invisible, not bright and noisy. Just enough contrast to read as a groove. The light line in the middle is *very* thin — 1px, muted — otherwise it competes with the cylinder.
- The gray rule along the bottom of the bar, at y=33.5, becomes this slot. When the tray is closed, the slot is straight. When the tray is open, the slot scallops / swoops around the tray, as before — the slot *is* the rule, in its new form.

### 2. Tile + tab + cylinder, animated inside the pill, behind the numbers / dots

- **The cylinder / tab / tile is one thing, animated *inside* the pill, *behind* the workspace numbers / dots.**
- The numbers and the dots do NOT move — they stay fixed in their workspace positions, on top. The tile — with its tab going down, and its cylinder nestled in the slot — slides *behind* them, inside the pill, from one workspace position to the next.
- When you switch workspaces, the tile + tab + cylinder slides in behind the new active workspace's number and dots. The number and dots on top don't move, they just get highlighted by the tile sliding in behind them.
- **Cylinder:** 5–7px wide, rounded-end, lying horizontally in the slot, like a little capsule in the groove. It is 3D, with a radial gradient, a highlight on top, a shadow on the bottom, so it reads as round, not flat. It is wider than the tab, so there is a clear neck where the tab meets the cylinder.
- **Tab:** narrower, 1–2px, flat, same colour as the tile, no extra contrast. It goes up from the centre of the cylinder to the bottom of the tile. It is just the connection, not a feature. It touches the tile — 0px gap — so the tile, tab, and cylinder are one continuous piece.
- **Bead is no longer a bead** — it is that cylinder. Do NOT build a round bead / dot. Build the cylinder.
- **Only the active tile has a cylinder / tab.** Inactive tiles have no cylinder, no tab, just the tile, number, and dots.
- **Remove the keycap bevel from `35c0210`** — 1px top light edge / bottom dark edge. That was the lame representation, superseded by the sliding pill / cylinder. Do NOT keep the bevel as well as the cylinder — one active indicator only, the tile + cylinder.
- **Understated, muted:** cylinder is accent, but desaturated, quiet, 60–70% opacity, not full shouty orange. Highlight is *very* subtle — just a 1px light touch on top, enough to read as round, not enough to sparkle. No glow, no shadow, no extra outline. Just the cylinder, the tab, and the slot.

### 3. Dots move to the top of the tile

- **Window-count dots move to the top of the tile**, so they do not compete with the cylinder at the bottom.
- Dots: tiny 2.5×2.5px dots under — now *above* — the number, at the top of the tile, centred, accent at 0.85 on active, quiet at 0.70 on inactive, capped at 3 dots + a 7px bold `+` when a workspace has more than 3 windows, 0 dots = empty workspace, refreshes on `openwindow` / `closewindow`, as built in `35c0210`.
- Numbers stay at 18px (12px ink), as restored in `6d55ef8`. Tiles stay 42×27, 1px gap, rounded only at the row's two ends (6px), as built in `6d55ef8`.

### 4. Animation — carry over our design language, anchored to the rail

- **Keep the squash-and-stretch animation from the launcher** — the shared `jimmy.shared/CardMotion.qml` animation, X 0.80 / ω24 / ζ0.40, Y 0.70 / ω20 / ζ0.46, peak about 1.05, undershoot about 0.987. It is a continuation of our design language.
- **Anchor the squash-and-stretch to the bottom edge, not the centre.** As the accent tile slides, its bottom edge stays on the rail / in the slot the whole time — it never lifts off, never floats, never gaps. Its top edge is the part that squashes and stretches, flexing up and down a little as it moves, like a thing sliding along a track with a bit of bounce.
- Horizontally, it still slides with the same squash in X, same overshoot, same feel as the launcher.

### 5. Little wiggle of the number being landed on

- **Plus a little wiggle of the number of the workspace that's being landed on.**
- When the tile + tab + cylinder slides in behind a workspace, the number on that workspace gives a tiny wiggle — a little shake / bounce, just as it lands — to say "you're here now."
- Not a big animation, just a tiny wiggle, once, on landing. Subtle, understated, same as the rest of this stage.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at the top bar only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette except the black bar itself and the gray rule / slot. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/top-bar-workspaces-pill-in-rail-cylinder-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn** — check it there, do NOT switch themes in this stage.
- Bar stays: 34px black, reserves `[0, 34, 0, 0]`, right ear 22px centred (6px above / below).
- Verify live, once each: (1) pill rests in the slot, slot reads as a groove; (2) active tile has a 5–7px cylinder in the slot, with a narrower tab touching the tile, 3D with a subtle highlight; (3) switching workspaces slides the tile + tab + cylinder behind the new number, with squash-and-stretch anchored to the bottom, bottom edge stays on the rail; (4) number wiggles once on landing; (5) dots are at the top of the tile, matching window count, no dots = empty; (6) no QML errors.
- Report (short): slot height / colour, cylinder size / colour / highlight, wiggle amount, what was verified once each, and what James should check by eye (does the cylinder read as a cylinder in a slot, understated? does the wiggle read?).

## Out of scope — explicitly

- Do NOT build a round bead / dot — it is a cylinder now.
- Do NOT build option #2 (folder tabs) or option #3 (window frame tiles) in this stage.
- Do NOT build option #1 from the earlier list (live miniature inside the tile) — James has used it before, it feels too busy.
- Do NOT keep the keycap bevel as well as the cylinder.
- Do NOT change the tile size (42×27), numbers' size (18px), or dots' size, except moving dots to the top.
- Do NOT change the right ear (22px, centred, equidistant spanning).
- Do NOT change the bar depth (34), colour (black), or reserves.
- Do NOT change the tray contents, anchor, or open / close behaviour, except the rule becoming a slot.
- Do NOT change the weather icons, their mapping, or the weather data fix.
- Do NOT change the float centre or float size.
- Do NOT change the fullscreen rule: YouTube video 0,0 full screen, maximized window keeps the reserve, border gone in both.
- Do NOT add a border, pill, background, glow, or shadow to the bar or the tray, other than the slot / gray rule itself.
- No frame, no hull, no bevel on the bar, no molding, no hard line, no shimmer — the bevel in this brief is on the workspace tiles only, and it is superseded by the cylinder.
