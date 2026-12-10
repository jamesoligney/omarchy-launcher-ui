-- Extra autostart processes.
-- o.launch_on_start("my-service")

-- Typing sounds (Mechvibes AppImage in ~/.local/opt/mechvibes; replaced Klack 2026-12-07).
o.launch_on_start("mechvibes")

-- Keep the clipboard after the source app closes (stock Omarchy flags; skips password manager copies).
o.launch_on_start([[wl-clip-persist --clipboard regular --all-mime-type-regex '^(?!x-kde-passwordManagerHint).+']])
