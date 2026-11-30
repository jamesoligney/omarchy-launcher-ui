# Right ear chunkier: SF Compact Display Black at 32 (2026-11-30)

Built from `docs/omarchy-bar-refined-brief.md` plus `docs/omarchy-right-ear-chunkier-brief.md` (downloaded first into `docs/`). Time and battery percentage in the right ear are now **32px SF Compact Display Black at 60% opacity**; the weather is untouched and everything else stays Medium.

**Done:**
- Real Black TTF installed and in use — no synthetic bold on Medium.
- Time 26 → 32 Black, battery 26 → 32 Black, both at 60% opacity.
- Weather glyph unchanged (28, same colour, same space).
- Bar still 75 tall, reserves `[0, 75, 0, 0]`, no QML errors.
- Checked live on Afterburn Redline and Afterburn default, restored to Redline.

**What to judge by eye:** is 32 Black chunky enough, or does it need 36? Is 60% about right, or too dim? Both are one token each (`primary.text-size`, `primary.alpha`).

## Font installed

The download was a zip, not a TTF: `~/Downloads/sf-compact-display-black.zip` → `SF Compact Display Black/SF Compact Display Black.ttf`.

| | |
|---|---|
| Installed as | `~/.local/share/fonts/SF Compact Display Black.ttf` (410,356 bytes) |
| Same place as Medium | yes, `SF Compact Display Medium.ttf` untouched beside it |
| fontconfig | `fc-list` → `SF Compact Display:style=Black`; `fc-scan` weight **210** |
| Not in the repo | correct — Apple-licensed, like Medium |

**How Black is selected:** the family is unchanged (`ui.font` = `SF Compact Display`, which holds both Medium and Black), and a new weight token `primary.weight = 900` asks Qt for the black face. Qt maps 900 → fontconfig weight 210, and the only 210 face is the Black TTF. Verified inside Qt itself (`qml6` + `Text.fontInfo`):

```
FAMILY=SF Compact Display  STYLE=Black  WEIGHT=900  PIXELSIZE=32
```

So it is the real Black outlines, not Medium thickened.

## Token changes — `~/.config/omarchy/shell.toml`

```toml
[primary]
text-size                = 32      # was 26
glyph-size               = 28      # unchanged (weather)
weight                   = 900     # new: the Black face
alpha                    = 0.60    # new: 32px Black held back
```

## Code change — `~/.config/omarchy/plugins/jimmy.bar/Bar.qml`

Two new readers next to the existing primary tokens:

```qml
readonly property int primaryWeight: num("primary.weight", 400)
readonly property real primaryAlpha: num("primary.alpha", 1)
```

Time label: `font.weight: root.primaryWeight`, `color: root.ink`, `opacity: root.primaryAlpha`.
Battery label: `font.weight: root.primaryWeight`, `opacity: root.primaryAlpha`, and the neutral (on-battery, healthy) colour moved from `root.quiet` to `root.ink` so the 60% is applied once, not twice (quiet is already 0.72).

No literals, no new components, ~8 lines. Weather's `WeatherIcon` block is unchanged.

## Actual sizes and widths

Qt metrics (32 Black vs 26 Medium, tabular figures on):

| Text | 26 Medium | 32 Black | Change |
|---|---|---|---|
| `8:49 AM` | 91.73 px | **124.19 px** | +35% |
| `79%` | — | **67.55 px** | — |

Live ink on screen (logical px, screenshot analysis):

| | Before | After |
|---|---|---|
| Time ink | x 1222.0–1310.0 (88.0 wide) | x 1197.0–1318.0 (121.0 wide) |
| Battery ink | x 1352.5–1398.0 (45.5) | x 1360.0–1424.0 (64.5) |
| Weather ink | x 1442.5–1460.5 (18.5) | x 1469.0–1487.0 (18.5, unchanged) |
| Gap time → battery | 42.5 | 42.0 |
| Gap battery → weather | 44.5 | 45.0 |

**Fit.** Right ear runs from the notch edge at x 959 to the screen edge at 1728. The island grew from roughly 311 to 363 logical px of content, and being centred on the ear's centre (~1343) it spreads evenly: time now starts **238 px clear of the notch**, and the weather ends **241 px clear of the right edge**. The gaps to the weather glyph did not change (the row's 38px spacing is fixed), so **nothing crowds the weather** — 45px still sits between the battery and the cloud.

**Centring.** Vertical ink midpoints: time 37.75, battery 37.75 (spark pixels push its box to ~41.5 while charging), weather 37.25 — all on the bar's 37.5 centre line. Nothing overflows or clips.

## Live verification (once each)

| Check | Result |
|---|---|
| `hyprctl monitors` | `reserved: 0 75 0 0`, scale 2 — bar height unchanged |
| QML log after the one shell restart | no `jimmy.bar` errors. One pre-existing warning remains (`ShellIpc … another handler is registered for target omarchy.bar`, stock bar + jimmy.bar) — not from this change |
| Afterburn Redline | time/battery Black at 32, 60%; weather unchanged |
| Afterburn default | same; battery takes the theme's orange accent, still 60% |
| Restore | back on **Afterburn Redline** |

Screenshots: `/tmp/opencode/before-ear.png`, `after-ear.png`, `theme-afterburn.png`, `restored.png` (local only).

## What is unchanged

Left island, workspaces, band, centre fade, ears' curve, island layout and spacing, weather glyph, quick strip, floats, binds, pickers — no edits. The Black weight is used **only** for these two labels; nothing else was made bold.

## Backup

`~/.local/state/omarchy-launcher-backups/right-ear-chunkier-20261130-084811` (mode 700, local only, 15 MB): every `jimmy.*` plugin, `shell.json`, `shell.toml`, the active theme, `~/.config/hypr/*.lua`, and the fonts dir listing + `fc-list` before the install, plus before/after checksums. Checksum diff shows **only** `Bar.qml` and `shell.toml` changed; every other live file is byte-identical.

Not backed up on purpose: runtime state (clipboard history, recents, pins, notifications) and the licensed font binaries — the latter are reinstallable from `~/Downloads/`.

## Build protocol

Start: `omarchy-kbd-backlight hold` (level 32 saved) + `omarchy toggle idle stay-awake`. End: `omarchy toggle idle allow-idle` + `omarchy-kbd-backlight release`, and `omarchy-shell idle status` now shows `stayAwake: false`, `enabled: true`.

Reloads: one `omarchy restart shell` (QML change requires it), on its own. No summon loops, no `omarchy refresh shell`.

## Still unconfirmed / next

- Both numbers are a live judgement: 32 at 60% is the brief's starting point, not settled. Say "bigger" (36) or "dimmer/brighter" and it is a one-token change each.
- Weather was deliberately left alone, as the brief asks; it is the next thing to build out with the space the ear now has.
