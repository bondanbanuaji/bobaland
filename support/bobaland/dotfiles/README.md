# Classic Bobaland dotfiles

These are the original Bobaland dotfiles (Hyprland, Waybar, Rofi, Ghostty,
SwayNC, Wlogout, btop, Cava, Neovim, Oh My Posh, and the helper scripts under
`.config/bobaland`), kept as reference alongside the Bobaland 2.0 Quickshell
desktop.

They are **not active** in Bobaland 2.0. The new shell lives in
`~/.config/quickshell` and its theme files live in `~/.config/bobaland`, so
copying the old `.config/bobaland` or `.config/hypr` into `$HOME` would mix the
two layouts.

If you want them on disk for reference or manual use:

```bash
./install.sh --with-bobaland-dotfiles
```

This copies the tree to `~/.config/bobaland-legacy` and backs up an existing
copy first. To use the classic Waybar/Rofi/Hyprland setup instead of the shell,
copy or stow the pieces you want from there yourself; the scripts inside expect
the classic `~/.config/bobaland` path.
