# Chicago95 Bonus Icons

<p align="center">
  <img src="Screenshots/Chicago95_Bonus.png" alt="Chicago95 Bonus Icons showcased on an XFCE desktop">
</p>

**Give your modern applications a 1990s desktop icon.**

Chicago95 Bonus Icons is an unofficial add-on for [Chicago95](https://github.com/grassmunk/Chicago95), the Windows 95-inspired desktop theme for XFCE. It expands the existing icon theme with thousands of authentic vintage icon designs, giving modern applications, games, shortcuts, and custom launchers a much larger selection of period-appropriate artwork.

The bonus pack is intended to complement Chicago95, not replace it. It installs as a separate icon theme that inherits the original Chicago95 icons, so the rest of your themed desktop remains unchanged.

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

Examples of recognizable game and application names in the original assortment include **Commander Keen, SimCity, King's Quest, Duke Nukem, Tetris, Microsoft Word, Microsoft Excel, Lotus 1-2-3, CorelDRAW, AutoCAD, and Quicken**, and many more!

### Requirements

- A Linux desktop using XFCE or Cinnamon. Other FreeDesktop-compatible environments may also work but have not been tested. Automatic theme activation is only supported in XFCE.
- [Chicago95](https://github.com/grassmunk/Chicago95) installed first (Recommended).
- Git, if you plan to clone the repository through the terminal.

Chicago95 is recommended, but not required. Although this icon pack was designed to complement Chicago95, it can inherit any compatible installed icon theme. To install it with another theme, specify its name:

bash install.sh --base Adwaita


## Installation
Clone or download this repository. Open a terminal in its root directory and run:

```bash
bash install.sh
```

No root privileges are required. The installer copies **only the SVG icons in `converted-icons/`** to your user-local icon theme directory, creates the Chicago95 Vector Bonus Pack theme, and attempts to activate it automatically.

If automatic activation is unavailable, open **Settings → Appearance → Icons** and select **Chicago95 Vector Bonus Pack**.

The original Chicago95 installation is not overwritten. The archived ICO files in `icons/` and `icons-duplicates/` are not installed. This is because the icons are either duplicates within the pack or already come with Chicago95. I have included them for preservation and archival purposes.

To install without changing your current icon theme, use:

```bash
bash install.sh --no-activate
```

## Using the bonus icons

After installation and activation, the bonus icons will be accessible through your desktop environment's icon picker.

1. Right-click a desktop shortcut or launcher and open its properties.
2. Click its icon to open the icon chooser.
3. Select **Application Icons** or **All Icons**, if available.
4. Search for `bonus-` to find icons from this collection.

All bonus icons use the `bonus-` filename prefix, making them easy to distinguish from the original Chicago95 icons. Choose any design that suits the application you want to represent; the pack deliberately provides alternatives rather than automatically replacing application icons.

For a manually edited `.desktop` launcher, specify the icon name without the file extension, for example, if the file is named `bonus-space31.svg`:

```ini
Icon=bonus-space31
```

Use the exact spelling of the corresponding SVG filename, including its capitalization.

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
└── Readme.md
```

The original ICO collection and the omitted duplicates are preserved in the repository for preservation and archival purposes. Exact duplicate artwork, including icons already found in the installed Chicago95 theme used for comparison, was excluded from the converted collection. Visually similar icons and background variants were retained when their removal was not justified.

## Uninstallation

From the repository's root directory:

```bash
bash uninstall.sh
```

This removes the bonus theme and, if it is currently active, restores the previous icon theme or its Chicago95 base. It does not remove the original Chicago95 installation. To be honest, I have not tested uninstallation so proceed at your own risk. 

## Credits

- **Chicago95:** [grassmunk and the Chicago95 contributors](https://github.com/grassmunk/Chicago95) for recreating the classic Windows 95 desktop experience on Linux.
- **Vintage icon artwork:** Credit belongs to the many original icon artists, designers, software developers, and publishers whose work appears in the original collection. Complete per-icon source information is unfortunately not available.
- **Desktop wallpaper:** [Modus Interactive](https://modus-interactive.itch.io/), *Bryce Render Pack* ([v1](https://modus-interactive.itch.io/bryce-render-pack-v1) and [v2](https://modus-interactive.itch.io/bryce-render-pack-v2)). The pack artwork is licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). The wallpaper is shown as part of the desktop screenshot, with the Chicago95 Bonus logo overlaid.

Chicago95 Bonus is an independent community add-on and is not affiliated with or endorsed by Microsoft, the Chicago95 project, or the publishers of the original icon artwork. Rights to the underlying artwork remain with the respective rights holders; converting a bitmap to SVG does not change its original copyright or licensing status.
