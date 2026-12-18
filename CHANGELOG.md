# Changelog

## v2.0.0 — 2026-12-18

Bobaland 2.0 is a fresh foundation. The desktop is rebuilt on the latest
Quickshell base, wearing Bobaland's Pastel Dark identity: `#1e1e2e` surfaces,
`#cba6f7` purple, `#89b4fa` blue and `#94e2d5` teal. The shell, its own apps,
the login screen and the installer all start from that palette.

### Bobaland 2.0

- **Pastel Dark is the default.** On first run the shell seeds
  `~/.config/bobaland/themes/pastel-dark/quickshell.json` into its palette cache,
  so the bar, dock, control centre, widgets, lock screen and login screen open in
  Bobaland's colours before a wallpaper is chosen.
- **A new Quickshell base.** The shell carries the complete desktop: the bar in
  islands, notches or a full strip; the dock and launcher; the control centre and
  its editor; desktop widgets and icons; edit mode; Lumen, Lens and BobalandShot;
  lyrics, music and the visualiser; ten lock-screen styles; notifications, OSD
  and sounds; and Settings for all of it.
- **Bobaland's own mark.** The logo is now a bubble-tea cup: a purple cup and lid,
  a blue straw, three teal pearls and a sparkle. It is used on the start button,
  in Settings, on the login screen and in the README.
- **Three new bundled wallpapers.** `pastel-dusk` is the default, with
  `boba-night` and `lavender-haze` beside it in `~/Pictures/wallpapers/pastel-dark`.

### Installer

- **Bobaland colours in the terminal.** The installer prints the Bobaland ASCII
  banner and uses purple steps and cyan accents, with yellow warnings and red
  errors.
- **`--dry-run`.** Checks the system, prints the plan and exits without changing
  anything.
- **`--with-bobaland-dotfiles`.** Copies the classic Bobaland dotfiles to
  `~/.config/bobaland-legacy` for reference. They are never activated, so the
  old Waybar/Rofi/Hyprland files cannot collide with the Quickshell desktop.
- **Same safety, same flags.** Every existing switch still works: `--no-theming`,
  `--no-look`, `--no-hypr`, `--with-hypr`, `--no-apps`, `--no-wallpapers`,
  `--no-plugins`, `--no-sddm`, `--login-screen`, `--skip-deps`, `-y`, `--gui` and
  `--terminal`. Existing configs are backed up with timestamps before a change.
- **Qt compatibility is checked before the shell is installed.** The installer
  runs `quickshell --private-check-compat` and, on a mismatch, shows the exact
  warning and how to rebuild Quickshell before continuing. On Hyprland 0.57+
  it also warns that the optional cursor plugin falls back to upstream `main`.

### Theming

- **Pastel Dark palette.** The new fixed theme in
  `~/.config/bobaland/themes/pastel-dark` runs from `#1e1e2e` and `#181825`
  surfaces through `#cba6f7` primary, `#89b4fa` secondary and `#94e2d5` tertiary,
  with `#f38ba8` errors and `#cdd6f4` text.
- **Login screen in Pastel Dark.** The SDDM theme's fallback palette, accent and
  text colours now match the shell; each account still paints its own copy from
  its current wallpaper.
- **Classic dotfiles preserved.** The original Bobaland `.config` tree, `.zshrc`,
  `.tmux.conf`, `.stow-local-ignore`, `sddm.conf.example` and sync script ship
  under `support/bobaland/dotfiles` for reference.

### Look and feel

- **A new mark that matches the name.** The cup, straw and pearls use the theme's
  accent, secondary and tertiary colours, and animate in on the launcher and in
  Settings.
- **Poster clock font.** The bundled poster figures are renamed to
  `Bobaland Poster` throughout the font's name table.
- **What's new sheet.** The first start of 2.0 shows the new Pastel Dark, the
  installer flags and the mark once, and links to this changelog.

### Updates

- The in-shell updater and its release checks point at the Bobaland repository
  and read Bobaland's own published releases.
