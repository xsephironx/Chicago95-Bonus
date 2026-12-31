# Chicago95 Bonus

<p align="center">
  <img src="Screenshots/Chicago95_Bonus.png" alt="Chicago95 Bonus showcased on an XFCE desktop">
</p>

**Give your modern applications a 1990s desktop icon.**

Chicago95 Bonus is an unofficial add-on for [Chicago95](https://github.com/grassmunk/Chicago95), the Windows 95-inspired desktop theme for XFCE. It expands the existing icon theme with thousands of authentic vintage icon designs, giving modern applications, games, shortcuts, and custom launchers a much larger selection of period-appropriate artwork.

The bonus pack is intended to complement Chicago95, not replace it. It installs as a separate icon theme that inherits Chicago95 (or another installed base icon theme), leaving the original theme files unchanged.

## What's included?

| Collection | Number of icons |
| --- | ---: |
| Original ICO collection | **9,457** |
| Duplicate icons within the collection | 1,836 |
| Exact matches already present in Chicago95 | 16 |
| Total duplicate icons omitted and archived | **1,852** |
| Remaining original ICO files | 7,605 |
| Original ICO files that could not be converted | 1 |
| **SVG icons installed by the bonus pack** | **7,604** |

The collection contains artwork gathered from a variety of older icon libraries, including imagery associated with classic games, productivity software, system utilities, hardware, and the early Internet.

Some recognizable examples include artwork associated with:

- **Classic DOS and Windows-era PC games:** [Commander Keen](converted-icons/bonus-keen1.svg), [SimCity](converted-icons/bonus-simcity3.svg), [King's Quest](converted-icons/bonus-kq3.svg), [Duke Nukem](converted-icons/bonus-dukenuk1.svg), [Space Quest III](converted-icons/bonus-sq3a.svg), [Lemmings](converted-icons/bonus-lemm.svg), [Civilization](converted-icons/bonus-civ.svg), [Railroad Tycoon](converted-icons/bonus-railtyco.svg), [Wing Commander](converted-icons/bonus-wingcom.svg), [MechWarrior](converted-icons/bonus-mechwar1.svg), [Solitaire](converted-icons/bonus-solitair.svg), [Minesweeper](converted-icons/bonus-mines.svg).
- **Applications and services:** [Microsoft Word](converted-icons/bonus-winworda.svg), [Microsoft Excel](converted-icons/bonus-excelcha.svg), [Lotus 1-2-3](converted-icons/bonus-lots123.svg), [CorelDRAW](converted-icons/bonus-corelicn.svg), [AutoCAD](converted-icons/bonus-autocad2.svg), [Quicken](converted-icons/bonus-quicken2.svg), [dBASE IV](converted-icons/bonus-dbase-iv.svg), [FoxPro](converted-icons/bonus-foxpro.svg), [Borland Delphi](converted-icons/bonus-delphi.svg), [Microsoft Paint](converted-icons/bonus-mspaint.svg), [America Online](converted-icons/bonus-aol3.svg).

Each link points to a representative SVG included in the installable collection. These identifications are based on the original filenames and visible artwork; they do not establish that the icons are official assets or confirm their licensing.

### Requirements

- A Linux desktop using XFCE or Cinnamon. Other FreeDesktop-compatible environments may also work but have not been tested. The scripts support automatic theme activation and restoration on XFCE and Cinnamon when their desktop settings utilities are available.
- [Chicago95](https://github.com/grassmunk/Chicago95) (recommended, but optional).
- Git, if you plan to clone the repository through the terminal.

Chicago95 is recommended, but not required. By default, the installer uses an active Chicago95 variant or the installed Chicago95 theme. If Chicago95 is absent, it can inherit your currently selected XFCE or Cinnamon icon theme. To explicitly select any compatible installed icon theme, use its exact internal theme name, for example:

```bash
bash install.sh --base Adwaita
```


## Installation
Clone the repository and run the installer:

```bash
git clone https://github.com/xsephironx/Chicago95-Bonus.git
cd Chicago95-Bonus
bash install.sh
```

If you downloaded the repository as a ZIP instead, extract it and run `bash install.sh` from the extracted directory.

No root privileges are required. The installer copies **only the SVG icons in `converted-icons/`** to your user-local icon theme directory, creates the Chicago95 Vector Bonus Pack theme, and attempts to activate it automatically.

If automatic activation is unavailable, select **Chicago95 Vector Bonus Pack** manually:

- **XFCE:** Settings → Appearance → Icons.
- **Cinnamon:** System Settings → Themes → Icons.
- **Other desktops:** Use the equivalent icon theme settings.

The original base theme is not overwritten. The `icons/` directory contains the retained original ICO files; `icons-duplicates/` contains exact duplicates omitted from the converted collection, including matches already found in Chicago95. Neither directory is installed.

To install without changing your current icon theme, use:

```bash
bash install.sh --no-activate
```

## Using the bonus icons

After installation and activation, the bonus icons should be accessible through your desktop environment's icon picker. The exact steps and options vary by desktop.

1. Right-click a desktop shortcut or launcher and open its properties.
2. Click its icon to open the icon chooser.
3. Select **Application Icons** or **All Icons**, if available.
4. Search for `bonus-` to find icons from this collection.

All bonus icons use the `bonus-` filename prefix, making them easy to distinguish from the original Chicago95 icons. Choose any design that suits the application you want to represent; the pack deliberately provides alternatives rather than automatically replacing application icons.

For a manually edited `.desktop` launcher, specify the icon name without the file extension, for example, if the file is named `bonus-space31.svg`:

```ini
Icon=bonus-space31
```

Use the exact spelling of the corresponding SVG filename, including its capitalization. If your picker does not list the icons, browse directly to the installed SVG files in `${XDG_DATA_HOME:-$HOME/.local/share}/icons/Chicago95-Vector-Bonus/scalable/apps/`. Existing launcher assignments are not changed automatically.

## Why SVG?

Most of the original artwork was designed for a 32 × 32 pixel icon grid with the limited color palettes common on 1990s desktops.

The converted icons are SVG vector images made directly from the original pixel shapes. Each colored pixel is represented by crisp vector geometry, preserving the original colors, contours, dithering, and transparency without tracing, AI reconstruction, or introducing modern gradients.

The SVGs request crisp-edge rendering so that, where supported, desktop renderers can scale them without blurring the artwork through antialiasing. At non-integer scaling ratios, however, some pixel widths and heights will vary. This is unavoidable when fitting a 32 × 32 pixel grid onto a 48 × 48 screen-pixel grid.

**For the most authentic appearance, a desktop icon size of 32 × 32 is recommended.** Integer multiples of the original size, such as 64x64, also preserve the original pixel proportions when rendered directly without antialiasing.

## Repository layout

```text
.
├── converted-icons/    # 7,604 installable SVG icons
├── icons/              # 7,605 retained original ICO files
├── icons-duplicates/   # 1,852 archived duplicate ICO files
├── Screenshots/        # Desktop screenshots and showcase image
├── install.sh          # User-local theme installer
├── uninstall.sh        # Theme removal and restoration
└── README.md
```

The original ICO collection and the omitted duplicates are preserved in the repository for preservation and archival purposes. Exact duplicate artwork, including icons already found in the installed Chicago95 theme used for comparison, was excluded from the converted collection. Visually similar icons and background variants were retained when their removal was not justified.

## Uninstallation

From the repository's root directory:

```bash
bash uninstall.sh
```

On XFCE and Cinnamon, the uninstaller restores the previous installed icon theme (or an available base/fallback theme) before removing the bonus theme if it is active. If restoration fails, the uninstaller leaves the bonus theme installed and asks you to select another theme. On other desktops, switch to your regular icon theme manually before confirming removal. The original base theme is not removed.

**Before uninstalling:** Change any shortcuts explicitly assigned a `bonus-` icon back to their preferred standard icons. The scripts do not modify your launchers; those shortcuts may display missing icons after removal or after switching away from the bonus theme. If you use multiple desktop environments, select your usual theme in the other sessions as well.

Installation, reinstallation, and removal have been tested with isolated, simulated XFCE and Cinnamon settings. Native desktop icon chooser behavior has not been verified on Cinnamon.

## Credits

- **Chicago95:** [grassmunk and the Chicago95 contributors](https://github.com/grassmunk/Chicago95) for recreating the classic Windows 95 desktop experience on Linux.
- **Vintage icon artwork:** Credit belongs to the many original icon artists, designers, software developers, and publishers whose work appears in the original collection. Complete per-icon source information is unfortunately not available.
- **Desktop wallpaper:** [Modus Interactive](https://modus-interactive.itch.io/), *Bryce Render Pack* ([v1](https://modus-interactive.itch.io/bryce-render-pack-v1) and [v2](https://modus-interactive.itch.io/bryce-render-pack-v2)). The Bryce Render Pack artwork is licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). The wallpaper is shown as part of the desktop screenshot, with the Chicago95 Bonus logo overlaid.

Chicago95 Bonus is an independent community add-on and is not affiliated with or endorsed by Microsoft, the Chicago95 project, or the publishers of the original icon artwork. Rights to the underlying artwork remain with the respective rights holders; converting a bitmap to SVG does not change its original copyright or licensing status. Per-icon redistribution permissions have not been comprehensively verified. No blanket license is asserted for the third-party artwork.
