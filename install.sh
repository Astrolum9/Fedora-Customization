#!/bin/bash
# Installs this look for the current user on Fedora KDE (Plasma 6).
# Your old settings are copied to ~/.config/fedora-customization-backup-<date> first.
set -euo pipefail
[ "$(id -u)" != 0 ] || { echo "Run this as your normal user, not with sudo."; exit 1; }
HERE="$(cd "$(dirname "$0")" && pwd)"
CONF="$HOME/.config"; DATA="$HOME/.local/share"
QDBUS="$(command -v qdbus-qt6 || command -v qdbus6 || command -v qdbus)"

for c in git curl python3 kwriteconfig6; do command -v "$c" >/dev/null || { echo "Missing: $c"; exit 1; }; done

B="$CONF/fedora-customization-backup-$(date +%Y%m%d-%H%M%S)"; mkdir -p "$B"
for f in kdeglobals kwinrc kremarc konsolerc plasmashellrc plasma-org.kde.plasma.desktop-appletsrc fastfetch/config.jsonc; do
  [ -e "$CONF/$f" ] && cp --parents -a "$CONF/$f" "$B/"
done
echo "Backup: $B"

echo "== Icons"
mkdir -p "$DATA/icons"
if [ ! -d "$DATA/icons/Papirus-Dark" ] || [ ! -d "$DATA/icons/Papirus" ]; then
  T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
  git clone -q --depth 1 https://github.com/PapirusDevelopmentTeam/papirus-icon-theme.git "$T/papirus"
  cp -a "$T/papirus/Papirus" "$T/papirus/Papirus-Dark" "$DATA/icons/"
fi
# The ChatGPT icon is downloaded from Tela Circle instead of being copied into this repo
curl -fsSL -o "$HERE/icons/custom/chatgpt.svg" \
  https://raw.githubusercontent.com/vinceliuice/Tela-circle-icon-theme/master/src/scalable/apps/chatgpt.svg \
  || echo "Could not download the ChatGPT icon, skipping it."
python3 "$HERE/icons/build-theme.py" "$DATA/icons"
/usr/libexec/plasma-changeicons AstroMix

echo "== Colors, font and window effects"
plasma-apply-colorscheme BreezeDark >/dev/null
plasma-apply-colorscheme --accent-color '#aa00ff' >/dev/null
for k in font menuFont toolBarFont; do
  kwriteconfig6 --notify --file kdeglobals --group General --key "$k" "Adwaita Sans,10,-1,5,400,0,0,0,0,0,0,0,0,0,0,1"
done
for e in cube magiclamp wobblywindows translucency; do kwriteconfig6 --file kwinrc --group Plugins --key "${e}Enabled" true; done
kwriteconfig6 --file kwinrc --group Plugins --key squashEnabled false
kwriteconfig6 --file kwinrc --group Effect-cube --key Background Color
kwriteconfig6 --file kwinrc --group Effect-cube --key BackgroundColor 26,8,38
[ -z "$QDBUS" ] || "$QDBUS" org.kde.KWin /KWin reconfigure

echo "== Konsole, prompt and fastfetch"
mkdir -p "$DATA/konsole" "$DATA/applications" "$CONF/fastfetch" "$HOME/.bashrc.d"
cp "$HERE"/konsole/* "$DATA/konsole/"
kwriteconfig6 --file konsolerc --group "Desktop Entry" --key DefaultProfile NeonPurple.profile
cp "$HERE/bash/pretty-prompt.sh" "$HOME/.bashrc.d/"
cp "$HERE/fastfetch/config.jsonc" "$CONF/fastfetch/"
cp "$HERE/applications/youtube.desktop" "$DATA/applications/"

echo "== Dock"
cp "$HERE/krema/kremarc" "$CONF/kremarc"
command -v krema >/dev/null || echo "Krema is not installed yet, see the README."

if [[ " $* " == *" --librewolf "* ]]; then
  if [ -f /usr/share/applications/librewolf.desktop ]; then
    echo "== LibreWolf as default browser"
    [ -e "$CONF/mimeapps.list" ] && cp -a "$CONF/mimeapps.list" "$B/"
    xdg-settings set default-web-browser librewolf.desktop
    kwriteconfig6 --file kdeglobals --group General --key BrowserApplication librewolf.desktop
  else
    echo "LibreWolf is not installed, skipping it."
  fi
fi

if [[ " $* " == *" --top-panel "* ]] && [ -n "$QDBUS" ]; then
  echo "== Top bar"
  "$QDBUS" org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript "$(cat "$HERE/plasma/top-panel.js")"
fi
echo "Done. Log out and back in to finish."
