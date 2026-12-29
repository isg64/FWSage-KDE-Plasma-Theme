#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

SYSTEM_INSTALL=false
UNINSTALL=false
APPLY=false
APPLY_LAYOUT=false

usage() {
    cat <<'EOF'
Usage: ./install.sh [OPTIONS]

Install or uninstall the FWSage KDE Plasma 6 Global Theme bundle
(Global Theme, Plasma Style, Color Scheme, and Aurorae Window Decoration).

Options:
  --apply          Apply the FWSage global theme after installing (appearance only)
  --apply-layout   Apply the FWSage global theme AND desktop/panel layout (--resetLayout)
  --system         Install system-wide to /usr/share (requires root)
  --uninstall      Remove all installed FWSage theme components
  -h, --help       Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --apply)
            APPLY=true
            shift
            ;;
        --apply-layout)
            APPLY=true
            APPLY_LAYOUT=true
            shift
            ;;
        --system)
            SYSTEM_INSTALL=true
            shift
            ;;
        --uninstall)
            UNINSTALL=true
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            echo "Unknown option: $1" >&2
            usage >&2
            exit 1
            ;;
    esac
done

if [[ "$SYSTEM_INSTALL" == true ]]; then
    if [[ "$(id -u)" -ne 0 ]]; then
        echo "Error: --system requires root privileges (run with sudo)." >&2
        exit 1
    fi
    DATA_DIR="/usr/share"
else
    DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}"
fi

LOOKANDFEEL_DIR="$DATA_DIR/plasma/look-and-feel/FWSage"
DESKTOPTHEME_DIR="$DATA_DIR/plasma/desktoptheme/FWSageStyle"
COLORSCHEME_FILE="$DATA_DIR/color-schemes/FWSage.colors"
AURORAE_DIR="$DATA_DIR/aurorae/themes/SageFrameworkDeco"

if [[ "$UNINSTALL" == true ]]; then
    echo "Removing FWSage theme components from $DATA_DIR..."
    rm -rf "$LOOKANDFEEL_DIR" "$DESKTOPTHEME_DIR" "$AURORAE_DIR"
    rm -f "$COLORSCHEME_FILE"
    echo "Done. FWSage has been uninstalled."
    exit 0
fi

echo "Installing FWSage theme components into $DATA_DIR..."

mkdir -p \
    "$DATA_DIR/plasma/look-and-feel" \
    "$DATA_DIR/plasma/desktoptheme" \
    "$DATA_DIR/color-schemes" \
    "$DATA_DIR/aurorae/themes"

rm -rf "$LOOKANDFEEL_DIR" "$DESKTOPTHEME_DIR" "$AURORAE_DIR"

cp -r "$SCRIPT_DIR/look-and-feel/FWSage" "$LOOKANDFEEL_DIR"
cp -r "$SCRIPT_DIR/plasma/desktoptheme/FWSageStyle" "$DESKTOPTHEME_DIR"
cp "$SCRIPT_DIR/color-schemes/FWSage.colors" "$COLORSCHEME_FILE"
cp -r "$SCRIPT_DIR/aurorae/themes/SageFrameworkDeco" "$AURORAE_DIR"

echo "Installed:"
echo "  - Global Theme:      $LOOKANDFEEL_DIR"
echo "  - Plasma Style:      $DESKTOPTHEME_DIR"
echo "  - Color Scheme:      $COLORSCHEME_FILE"
echo "  - Window Decoration: $AURORAE_DIR"

if [[ "$APPLY" == true ]]; then
    if [[ "$SYSTEM_INSTALL" == true ]]; then
        echo "Note: Skipping --apply during root --system install. Run 'plasma-apply-lookandfeel -a FWSage' as your user."
    elif command -v plasma-apply-lookandfeel >/dev/null 2>&1; then
        if [[ "$APPLY_LAYOUT" == true ]]; then
            echo "Applying FWSage global theme and desktop layout..."
            plasma-apply-lookandfeel -a FWSage --resetLayout
        else
            echo "Applying FWSage global theme..."
            plasma-apply-lookandfeel -a FWSage
        fi
    else
        echo "Warning: plasma-apply-lookandfeel not found; apply 'FWSage' from System Settings > Colors & Themes > Global Theme." >&2
    fi
else
    echo ""
    echo "Next steps:"
    echo "  1. Open System Settings > Colors & Themes > Global Theme and select 'FWSage'"
    echo "     (or run: plasma-apply-lookandfeel -a FWSage)"
    echo "  2. Optional: Install YAMIS-Cosmic icons, McMojave-cursors, and the layout widgets"
    echo "     listed in README.md to match the full preview."
fi
