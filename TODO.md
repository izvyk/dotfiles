# TODO

Not deployed (see .chezmoiignore).

## Check after the 2026-12-10 review fixes

After `upd`, `chezmoi apply`, new shells and a re-login:

- [ ] Brightness on the lock screen: Fn keys and IQUNIX Space+1/2, on the panel and on the Dell under the pointer; OSD on both.
- [ ] Brightness and volume unlocked: keys and wheel as before, fast wheel spins don't lose ticks.
- [ ] wall-light: follows a video, also fullscreen; the fade settles; on a still screen gnome-shell stays near idle and the lamp keeps its colour for over a minute.
- [ ] wall-light menu: opening it doesn't switch the desk light; a desk slider while the desk light is off turns it on once; lock/unlock and the menu still work.
- [ ] layout-retype (AltGr+Space): works, and disabling/enabling the extension stays clean.
- [ ] us and ru still type ‰ • ≈ ≠ ✓ ✕ « » € and the AltGr arrows.
- [ ] Firefox after restart: nav-bar stays revealed while the site identity/permissions panel is open; no default-browser prompt.
- [ ] `fc-match 'ui\-monospace'` gives Iosevka Curly.
- [ ] fish starts faster (babelfish): `time fish -i -c exit`, was ~130 ms.
- [ ] psql: interactive session has AUTOCOMMIT off, `psql -c` commits.
- [ ] mpv: DEL cycles the OSC; screenshots land in ~/Pictures/Screenshots.
- [ ] swayimg: delete puts the file in the GNOME trash; pinch in the gallery is gentle.
- [ ] Zed: edit predictions come from Haimaker; fetch asks first.

## Wallpapers out of the repo

`private_dot_local/private_share/private_wallpapers/` holds 23 files, 58 MB in HEAD, ~190 MB of blobs in history (incl. the older `.local/share/wallpapers/` set). Nothing references them; GNOME uses its own copy in `~/.local/share/backgrounds/`. Some come from wallpaper sites with unclear licences, and this repo is public. 10 are committed as mode 100755.

- Move them out of chezmoi (masterdata or Syncthing); keep only one if the Hyprland setup needs it.
- Shrinking the repo needs `git filter-repo --invert-paths` on both wallpaper paths plus a force push: rewrites public history, clones on malvina must be re-cloned.

## Ghostty start-up and GPU

Ghostty looks bad on start: an empty GNOME blur rectangle first, then the window. `background-blur` is likely active on GNOME 51 (Mutter has ext_background_effect_manager_v1); unmeasured on buratino. Options: drop blur, set opacity to 1, or go back to foot. Undecided.

The `custom-shader` (cursor_smear) is gone: it redrew every frame, and on malvina (two 4K screens) kept the iGPU at 1500 MHz with 2% idle. Without it ~60-70% idle; translucency and blur cost nothing measurable there (GNOME 46).
