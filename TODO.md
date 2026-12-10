# TODO

Not deployed (see .chezmoiignore).

## Wallpapers out of the repo

`private_dot_local/private_share/private_wallpapers/` holds 23 files, 58 MB in HEAD, ~190 MB of blobs in history (incl. the older `.local/share/wallpapers/` set). Nothing references them; GNOME uses its own copy in `~/.local/share/backgrounds/`. Some come from wallpaper sites with unclear licences, and this repo is public. 10 are committed as mode 100755.

- Move them out of chezmoi (masterdata or Syncthing); keep only one if the Hyprland setup needs it.
- Shrinking the repo needs `git filter-repo --invert-paths` on both wallpaper paths plus a force push: rewrites public history, clones on malvina must be re-cloned.

## Ghostty start-up and GPU

Ghostty looks bad on start: an empty GNOME blur rectangle first, then the window. Also `custom-shader` (cursor_smear) makes it redraw at 120 Hz in 4K all the time, and `background-blur` is likely active on GNOME 51 (Mutter has ext_background_effect_manager_v1). Options: drop shader and/or blur, set opacity to 1, or go back to foot. Undecided.
