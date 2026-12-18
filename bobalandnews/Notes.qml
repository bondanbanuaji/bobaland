import QtQuick
import qs

// what the What's new sheet says about this release: the version's own section
// of CHANGELOG.md, written out by support/whatsnew/build-notes.py so the two
// never disagree. edit the changelog, then run that again, rather than this file.
// pictures are paths under assets/; one that is not there yet keeps its place
// while `placeholders` is on, and folds away once it is off
QtObject {
    // the sheet opens by itself once, on the first start of a shell whose
    // VERSION file says this
    readonly property string version: "2.0.0"
    readonly property string name: I18n.tr("Pastel Dark")
    readonly property string date: I18n.tr("18 December 2026")
    readonly property bool placeholders: false
    readonly property var heroes: []
    readonly property string intro: "Bobaland 2.0 is a fresh foundation. The desktop is rebuilt on the latest Quickshell base, wearing Bobaland's Pastel Dark identity: <code>#1e1e2e</code> surfaces, <code>#cba6f7</code> purple, <code>#89b4fa</code> blue and <code>#94e2d5</code> teal. The shell, its own apps, the login screen and the installer all start from that palette."
    readonly property var sections: [
        {
            "level": 1,
            "icon": "auto_awesome",
            "title": I18n.tr("Bobaland 2.0"),
            "intro": "",
            "images": [],
            "items": [
                {
                    "text": "<b>Pastel Dark is the default.</b> On first run the shell seeds <code>~/.config/bobaland/themes/pastel-dark/quickshell.json</code> into its palette cache, so the bar, dock, control centre, widgets, lock screen and login screen open in Bobaland's colours before a wallpaper is chosen.",
                    "code": ""
                },
                {
                    "text": "<b>A new Quickshell base.</b> The shell carries the complete desktop: the bar in islands, notches or a full strip; the dock and launcher; the control centre and its editor; desktop widgets and icons; edit mode; Lumen, Lens and BobalandShot; lyrics, music and the visualiser; ten lock-screen styles; notifications, OSD and sounds; and Settings for all of it.",
                    "code": ""
                },
                {
                    "text": "<b>Bobaland's own mark.</b> The logo is now a bubble-tea cup: a purple cup and lid, a blue straw, three teal pearls and a sparkle. It is used on the start button, in Settings, on the login screen and in the README.",
                    "code": ""
                },
                {
                    "text": "<b>Three new bundled wallpapers.</b> <code>pastel-dusk</code> is the default, with <code>boba-night</code> and <code>lavender-haze</code> beside it in <code>~/Pictures/wallpapers/pastel-dark</code>.",
                    "code": ""
                }
            ]
        },
        {
            "level": 1,
            "icon": "download",
            "title": I18n.tr("Installer"),
            "intro": "",
            "images": [],
            "items": [
                {
                    "text": "<b>Bobaland colours in the terminal.</b> The installer prints the Bobaland ASCII banner and uses purple steps and cyan accents, with yellow warnings and red errors.",
                    "code": ""
                },
                {
                    "text": "<b><code>--dry-run</code>.</b> Checks the system, prints the plan and exits without changing anything.",
                    "code": ""
                },
                {
                    "text": "<b><code>--with-bobaland-dotfiles</code>.</b> Copies the classic Bobaland dotfiles to <code>~/.config/bobaland-legacy</code> for reference. They are never activated, so the old Waybar/Rofi/Hyprland files cannot collide with the Quickshell desktop.",
                    "code": ""
                },
                {
                    "text": "<b>Same safety, same flags.</b> Every existing switch still works: <code>--no-theming</code>, <code>--no-look</code>, <code>--no-hypr</code>, <code>--with-hypr</code>, <code>--no-apps</code>, <code>--no-wallpapers</code>, <code>--no-plugins</code>, <code>--no-sddm</code>, <code>--login-screen</code>, <code>--skip-deps</code>, <code>-y</code>, <code>--gui</code> and <code>--terminal</code>. Existing configs are backed up with timestamps before a change.",
                    "code": ""
                },
                {
                    "text": "<b>Qt compatibility is checked before the shell is installed.</b> The installer runs <code>quickshell --private-check-compat</code> and, on a mismatch, shows the exact warning and how to rebuild Quickshell before continuing. On Hyprland 0.57+ it also warns that the optional cursor plugin falls back to upstream <code>main</code>.",
                    "code": ""
                }
            ]
        },
        {
            "level": 1,
            "icon": "palette",
            "title": I18n.tr("Theming"),
            "intro": "",
            "images": [],
            "items": [
                {
                    "text": "<b>Pastel Dark palette.</b> The new fixed theme in <code>~/.config/bobaland/themes/pastel-dark</code> runs from <code>#1e1e2e</code> and <code>#181825</code> surfaces through <code>#cba6f7</code> primary, <code>#89b4fa</code> secondary and <code>#94e2d5</code> tertiary, with <code>#f38ba8</code> errors and <code>#cdd6f4</code> text.",
                    "code": ""
                },
                {
                    "text": "<b>Login screen in Pastel Dark.</b> The SDDM theme's fallback palette, accent and text colours now match the shell; each account still paints its own copy from its current wallpaper.",
                    "code": ""
                },
                {
                    "text": "<b>Classic dotfiles preserved.</b> The original Bobaland <code>.config</code> tree, <code>.zshrc</code>, <code>.tmux.conf</code>, <code>.stow-local-ignore</code>, <code>sddm.conf.example</code> and sync script ship under <code>support/bobaland/dotfiles</code> for reference.",
                    "code": ""
                }
            ]
        },
        {
            "level": 1,
            "icon": "palette",
            "title": I18n.tr("Look and feel"),
            "intro": "",
            "images": [],
            "items": [
                {
                    "text": "<b>A new mark that matches the name.</b> The cup, straw and pearls use the theme's accent, secondary and tertiary colours, and animate in on the launcher and in Settings.",
                    "code": ""
                },
                {
                    "text": "<b>Poster clock font.</b> The bundled poster figures are renamed to <code>Bobaland Poster</code> throughout the font's name table.",
                    "code": ""
                },
                {
                    "text": "<b>What's new sheet.</b> The first start of 2.0 shows the new Pastel Dark, the installer flags and the mark once, and links to this changelog.",
                    "code": ""
                }
            ]
        },
        {
            "level": 1,
            "icon": "update",
            "title": I18n.tr("Updates"),
            "intro": "",
            "images": [],
            "items": [
                {
                    "text": "The in-shell updater and its release checks point at the Bobaland repository and read Bobaland's own published releases.",
                    "code": ""
                }
            ]
        }
    ]
    // the whole history, every version
    readonly property string fullUrl: "https://github.com/bondanbanuaji/bobaland/blob/main/CHANGELOG.md"
}
