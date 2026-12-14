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

## Terminal: kitty, not Ghostty

kitty replaced Ghostty on buratino on 2026-12-12 and on malvina on 2026-12-14. Measured on buratino, 4K Dell at 120 Hz unless noted:
- New window: foot 49 ms; kitty 59 ms warm (single-instance), 341 ms cold; Ghostty 190 ms warm (systemd service, also via D-Bus directly), 438 ms cold.
- 10 Hz counter, maximized: foot 0% GPU busy, kitty 3%, Ghostty 6% (translucent: foot 0%, kitty 7%, Ghostty 10%).
- Full-screen nvim scroll, 120 lines/s, chip power PPT (idle 2.9 W): kitty 6.2 W (CPU 14%, gnome-shell 20%); foot 10.5 W (32%, gnome-shell 69% uploading its 4K buffers); Ghostty 17.1 W (45%, GPU 86% busy at top clock).
- cursor_trail (kitty's own, not a shader), maximized on the 4K: idle 1% GPU busy, 2.8 W, the same as without it; the cursor jumping across the screen twice a second without pause: 34%, 7.5 W, kitty 7% CPU, gnome-shell 15% (without the trail 0%, 2.8 W). Each jump draws for ~0.3 s (cursor_trail_decay), so typing costs nothing.

Check after `upd` and `chezmoi apply` (kitty replaces tmux locally):
- [ ] layout-retype (AltGr+Space) in kitty; touchpad scroll speed and momentum.
- [ ] Ctrl+B prefix on the Russian layout too: c, " and % splits, hjkl, z zoom, 1-9, Tab, Shift+R resize, ? palette; Ctrl+B Ctrl+B reaches tmux over ssh.
- [ ] Sessions: Ctrl+B S opens nixos-config/dotfiles, Shift+S saves, ( goes back; the tab bar shows only that session.
- [ ] Ctrl+Shift+H / G: scrollback and last output in nvim with colours, q quits.
- [ ] Right-click copies the selection or pastes, middle-click pastes the selection, Ctrl+click opens links, click at the prompt moves the cursor.
- [ ] A notification for a 10 s+ command while kitty is unfocused.
- [ ] yazi images inside tmux (allow-passthrough on).

malvina (Ubuntu 24.04), switched 2026-12-14:
- kitty 0.51.1 from kitty's signed tarball in `~/.local/kitty.app` (apt's 0.32 is too old for this config: sessions, cursor_trail); links in `~/.local/bin`, `.desktop` files in `~/.local/share/applications`. No auto-updates: unpack a newer tarball by hand.
- Super+Return is GNOME's built-in terminal key there, running `org.gnome.desktop.default-applications.terminal` exec = `~/.local/kitty.app/bin/kitty --single-instance --start-as=maximized` (absolute: the session PATH lacks `~/.local/bin`). GNOME 51 on buratino has no such key, hence the custom shortcut in nixos-config gnome.nix. Check it again after a GNOME upgrade on malvina.
- [ ] `apt remove ghostty kitty kitty-doc kitty-shell-integration` (keep kitty-terminfo); kitty as x-terminal-emulator; no Ghostty leftovers in `~`.
- [ ] The checklist above, on malvina.

Ghostty measured and dropped (2026-12-12):
- `custom-shader` (cursor_smear): redrew every frame. On malvina (two 4K screens) it kept the iGPU at 1500 MHz with 2% idle; without it ~60-70% idle.
- On buratino (GNOME 51), idle GPU busy at 1500 MHz: 99% with shader, translucency and blur; 68% without the shader; 33% without blur; 1% at 400 MHz once opaque. Translucency and blur made gnome-shell recomposite all the time. On malvina (GNOME 46) they cost nothing measurable, but one config for both: Ghostty is opaque everywhere.
