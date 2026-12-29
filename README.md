# FWSage

A dark, sage-green **KDE Plasma 6** Global Theme inspired by the Framework Laptop aesthetic.

![FWSage Desktop Preview](look-and-feel/FWSage/contents/previews/fullscreenpreview.jpg)

## What's Included

This repository bundles the `FWSage` Global Theme together with all custom sub-themes it depends on, plus a ready-to-install `.tar.gz` theme package archive:

| Component | Name | Path in Repo | Target Install Location |
| --- | --- | --- | --- |
| **Global Theme** | `FWSage` | `look-and-feel/FWSage/` (`FWSage.tar.gz`) | `~/.local/share/plasma/look-and-feel/FWSage` |
| **Plasma Style** | `FWSageStyle` | `plasma/desktoptheme/FWSageStyle/` | `~/.local/share/plasma/desktoptheme/FWSageStyle` |
| **Color Scheme** | `FWSage` | `color-schemes/FWSage.colors` | `~/.local/share/color-schemes/FWSage.colors` |
| **Window Decoration** | `SageFrameworkDeco` | `aurorae/themes/SageFrameworkDeco/` | `~/.local/share/aurorae/themes/SageFrameworkDeco` |

## Color Palette

| Role | Color | RGB |
| --- | --- | --- |
| Window / View Background | `#26292e` | `38, 41, 46` |
| Button Surface | `#2f343a` | `47, 52, 58` |
| Focus / Subtle Border | `#3f454d` | `63, 69, 77` |
| Sage Accent / Selection | `#779e63` | `119, 158, 99` |
| Soft Sage Secondary | `#a8c499` | `168, 196, 153` |
| Primary Foreground | `#fcfcfc` | `252, 252, 252` |

## Installation

### Option 1: Full Bundle via `install.sh` (Recommended)

Installs the Global Theme along with the custom Color Scheme, Plasma Style, and Aurorae Window Decoration:

```bash
git clone https://github.com/isg64/fwsage.git
cd fwsage
chmod +x install.sh
./install.sh
```

Useful installer flags:

```bash
# Install and apply appearance settings immediately
./install.sh --apply

# Install and apply both appearance AND the dual-panel desktop layout
./install.sh --apply-layout

# Install system-wide to /usr/share
sudo ./install.sh --system

# Uninstall all FWSage components
./install.sh --uninstall
```

You can also apply the theme anytime from **System Settings → Colors & Themes → Global Theme → FWSage**, or via:

```bash
plasma-apply-lookandfeel -a FWSage
```

### Option 2: Install the Packaged Global Theme File (`FWSage.tar.gz`)

`FWSage.tar.gz` is a standard KDE Plasma 6 KPackage (`Plasma/LookAndFeel`) archive.

Via CLI:

```bash
kpackagetool6 --type Plasma/LookAndFeel --install FWSage.tar.gz
```

Or via GUI:
1. Open **System Settings → Colors & Themes → Global Theme**.
2. Click **Install from File...** (or extract `FWSage.tar.gz` into `~/.local/share/plasma/look-and-feel/`).
3. Select `FWSage.tar.gz`.

> **Note:** `FWSage.tar.gz` only installs the Global Theme package itself. To get the matching sage color scheme, Plasma style, and window decoration, also install `color-schemes/FWSage.colors`, `plasma/desktoptheme/FWSageStyle`, and `aurorae/themes/SageFrameworkDeco` (or use `./install.sh`).

### Option 3: Manual Installation

```bash
mkdir -p ~/.local/share/plasma/look-and-feel \
         ~/.local/share/plasma/desktoptheme \
         ~/.local/share/color-schemes \
         ~/.local/share/aurorae/themes

cp -r look-and-feel/FWSage ~/.local/share/plasma/look-and-feel/
cp -r plasma/desktoptheme/FWSageStyle ~/.local/share/plasma/desktoptheme/
cp color-schemes/FWSage.colors ~/.local/share/color-schemes/
cp -r aurorae/themes/SageFrameworkDeco ~/.local/share/aurorae/themes/
```

## Recommended Third-Party Dependencies

To match the screenshot completely, install these third-party themes and widgets from the KDE Store (via **System Settings → Get New...**):

### Appearance
- **Icons:** `YAMIS-Cosmic` (*Yet Another Monochrome Icon Set*)
- **Cursors:** `McMojave-cursors`
- **Application Style:** `Breeze` (built-in)
- **Wallpaper:** `Mountain` (built-in KDE Plasma dynamic day/night wallpaper)

### Optional Panel Layout Widgets
Only needed if you choose to apply the included top + left panel layout (`--apply-layout` or checking **Desktop and window layout** in System Settings):
- **Simple Application Launcher** (`org.kde.plasma.simplekickoff`)
- **Panel Colorizer** ([luisbocanegra/plasma-panel-colorizer](https://github.com/luisbocanegra/plasma-panel-colorizer))
- **Panel Spacer Extended** ([luisbocanegra/plasma-panel-spacer-extended](https://github.com/luisbocanegra/plasma-panel-spacer-extended))
- **KVitals** ([yassine20011/kvitals](https://github.com/yassine20011/kvitals))
- **Kempt** ([erez-c137/kempt](https://github.com/erez-c137/kempt)) — DNF & Flatpak updates widget for Fedora KDE

## Credits

- **FWSage / FWSageStyle / SageFrameworkDeco** by [ISlimeGuy (isg64)](https://github.com/isg64)
- `FWSageStyle` is adapted from **JuxPlasma** by [juxtopposed](https://juxtopposed.com)
- `FWSage.colors` is adapted from **MoeDark** by jomada

## License

- `FWSage` Global Theme & `SageFrameworkDeco` Window Decoration: **GPL-3.0** (see [LICENSE](LICENSE))
- `FWSageStyle` Plasma Style: **LGPL** (derived from JuxPlasma; see `plasma/desktoptheme/FWSageStyle/metadata.json`)
