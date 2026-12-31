# Chicago95 Vector Bonus Pack

An optional icon theme extension for Chicago95. The icons use discrete
SVG geometry representing the original pixels, not traced or AI-redrawn
images. The source colors and transparency are retained.

## Install

Install Chicago95 first. Clone this repository, enter its directory, and run:

```bash
bash install.sh
```

No sudo is needed. The installer copies the `icons/bonus-*.svg` files to
`~/.local/share/icons/Chicago95-Vector-Bonus/scalable/apps/`, installs a
theme index that inherits Chicago95, and activates it on XFCE when possible.
It uses the currently selected Chicago95 variant if one is active.

For a different Chicago95 variant, specify its exact internal theme name:
`bash install.sh --base Chicago95-tux`.
To install without selecting the theme: `bash install.sh --no-activate`.

## Choose icons

In XFCE, right-click a launcher, open Properties, and click its icon.
In the icon chooser select Application Icons or All Icons and search
for `bonus-`. Some XFCE versions present a different category selector.
For a launcher manually edited in a text editor, use an icon name without
the extension; for example, `Icon=bonus-SPACE31`. You can also browse to
the SVG file directly if the picker does not update. Reopen the picker
after installation; thousands of icons may take a moment to load.

Existing icon assignments are not changed. Switching themes away from
the extension can make named bonus icons unavailable, so choose the bonus
theme to use them.

## Uninstall

```bash
bash uninstall.sh
```

If the bonus theme is active, the uninstaller restores the previously
selected icon theme (or the Chicago95 base) before removing the extension.
It does not modify the original Chicago95 files. Launchers that still refer
to bonus icons may need their icon changed after uninstalling.

## Rendering limitations

SVGs specify `shape-rendering="crispEdges"`. They contain the original
pixel shapes and palette, but arbitrary non-integer scaling can still
produce one- and two-device-pixel widths. Some renderers may ignore the
crisp-edge hint or resize an already rasterized SVG. Integer multiples
of the source dimensions give the most faithful rendering. No smoothing,
tracing, or inferred artwork is performed.

## Artwork and licensing

This repository is not affiliated with Microsoft or the Chicago95 project.
Include only artwork that you are permitted to redistribute, and document
its provenance and applicable license(s). Pixel-to-vector conversion does
not change the copyright status of source artwork. The scripts and artwork
can have different licenses.

## Repository layout

The `icons/` directory contains the generated `bonus-*.svg` files.
The conversion tool is not required to install the pack. The installer
refuses to install an empty pack and detects conflicting non-owned
theme directories. The supplied scripts are designed for Linux/XFCE.
