# Fullscreen — Revert to Split Fullscreen, Keep Reserve for All Brief

Status: Build brief. James said go, 2026-12-01.
Build from docs/omarchy-bar-refined-brief.md plus this brief, plus docs/reports/fullscreen-keep-reserve-lose-border-report.md (commit `6f4b898`).

## Reporting (standing rule, James 2026-11-30)

**Absolute minimum reporting.** Short report only: what changed in a few lines, what was verified once each, what's still open / what James needs to check by eye, backup name, commit hash. No pixel tables, no full build checklist in the report, no undo essay — the backup and git history cover undo. We can always go back and query as necessary.

## What James has decided — confirmed 2026-12-01

- **All fullscreen windows should keep the reserve — EXCEPT a YouTube video in fullscreen.**
- James, 2026-12-01: "i think i have to go that direction because sadly tabs can be obscured if a full-screen window has them. Yeah, if by split full screen you mean just keep the reserve, then yes, that's what we're doing, I'm afraid."
- **The rule, confirmed 2026-12-01: if the YouTube video itself is fullscreen, it goes 0,0, full screen. If the window the video is in is just maximized, that still keeps the reserve.**
- This reverts the follow-up decision in `6f4b898` that removed the reserve for fullscreen (true fullscreen `at=[0,0]`, `size=[1728,1117]`) — but ONLY for maximized / window fullscreen, NOT for YouTube video fullscreen. That decision was based on YouTube letterbox bars sitting behind the notch, but tabs in a fullscreen window can be obscured if the reserve is gone, so the reserve has to stay for all fullscreen windows with tabs / chrome.
- **Border stays gone in fullscreen.** That part of `6f4b898` is kept — a fullscreen YouTube video has no theme accent border, and a maximized window in fullscreen also has no border.

## The change — revert fullscreen to split, keep reserve, keep border gone

1. **Restore the notch reserve for fullscreen windows with tabs / chrome — EXCEPT YouTube video fullscreen.**
   - Put back `require("hypr.notch")` in `~/.config/hypr/hyprland.lua` (removed in `6f4b898`), and restore `~/.config/hypr/notch.lua` split-fullscreen handling as it was before `6f4b898` (built on `00a2fcc`, notch-top-reserve report).
   - **Maximized windows / fullscreen windows with tabs:** top reserve 32px, top edge below the notch, no content — including tabs — hidden behind the notch. Split fullscreen.
   - **YouTube video itself fullscreen:** goes 0,0, full screen (`at=[0,0]`, `size=[1728,1117]`), no reserve. Letterbox bars sit behind the notch, tabs are not in play because it is just the video.
   - Fullscreen reserves are therefore: `[0, 32, 0, 0]` for a window fullscreen, `[0, 0, 0, 0]` for a YouTube video fullscreen. Bottom 0 in both because the bottom bar (46px) hides cleanly in fullscreen.
   - Normal windows: reserves stay `[0, 32, 0, 46]`.
2. **Keep the border gone in fullscreen.**
   - Do NOT revert the `CShinyBorder` fix in `6f4b898`: `client == FSMODE_FULLSCREEN` as well as `internal == FSMODE_FULLSCREEN` is fullscreen (0 extents, no draw, no damage, pulse stopped).
   - A fullscreen YouTube video in Helium: no theme accent border, no shiny border, no pulse.
   - Normal focused windows keep their border exactly as they are now (`border_size = 2`, shiny border enabled).
3. **Do NOT unload the shiny-border plugin mid-session again.**
   - The `6f4b898` report notes: unloading `hypr-shiny-border.so` mid-session caused Hyprland to crash in `CRenderPass::clear()` and restart the session. Do not unload a plugin mid-session in this stage. If a rebuild is needed, load it cleanly on restart, and say in the report how it was loaded.

## Build checklist (standing rules)

- **Minimum testing only.** Verify once each, stop. No automated test loops, no dozens of rounds, no `wtype` driving the desktop, no launching apps unattended. Standing rule from 2026-11-27.
- **Minimum reporting only** — see top of this brief.
- **No screenshots of the Workspace tray. No screenshot loops.** One look at a fullscreen window's top edge / tabs only, if you must, then stop. James judges by eye.
- Backup at build start: mode 700, local only, everything that determines behavior. Audit first, include every `jimmy.*` plugin, shell.json / shell.toml, theme files, `border-fx.lua`, `notch.lua`, `hyprland.lua`, and the weather-icons folder. Runtime state stays local, never in git.
- Build start: `omarchy-kbd-backlight hold` + `omarchy toggle idle stay-awake`. Build end: `omarchy toggle idle allow-idle` + backlight release + confirm `omarchy-shell idle status` shows `"enabled": true, "stayAwake": false`. Never use bare `omarchy toggle idle` to check state. Never `omarchy refresh shell`.
- `hyprctl reload` only. No shell restart unless the change requires it, and then on its own, never combined with a summon loop.
- Theme-aware, no hardcoded palette. Keyboard-first. Efficient, clean, light code.
- Report to docs/reports/fullscreen-split-reserve-revert-report.md, commit, push, hash only. **Short report only** — see top.

## Details

- Live theme is **Afterburn Voltage** — check it there, do NOT switch themes in this stage.
- Verify live, once each: a fullscreen window with tabs — top edge below the notch, tabs visible, no content under the notch, no theme accent border, bottom bar hidden, no QML / config errors, no Hyprland crash / restart. Also verify once: a YouTube video fullscreen — 0,0, full screen, no border, letterbox bars behind the notch. Also verify once: a normal focused window still has its border, reserves `[0, 32, 0, 46]`.
- Report (short): what was restored, what was kept (border fix), what was verified once each, and what James should check by eye (fullscreen with tabs: tabs clear of the notch? no border?).

## Out of scope — explicitly

- Do NOT change the right ear. No nudge up, no size / font / opacity change to time, battery, or weather.
- Do NOT change the left ear, centre workspaces, or their positions / sizes.
- Do NOT change the bar depth (46), bottom reserve (46 in normal mode), or the bottom bar itself.
- Do NOT change the border effect for normal, non-fullscreen windows.
- Do NOT change the weather icons, their mapping, or the weather data fix.
- Do NOT add a background, border, pill, or centre black back to the bar.
- No frame, no hull, no bevel, no molding, no hard line, no shimmer on the bar.
