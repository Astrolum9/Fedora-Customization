# Fedora Customization

My purple Fedora KDE Plasma desktop.

![Desktop](screenshots/desktop.png)

## Konsole

![Konsole](screenshots/konsole.png)

## App menu

![App menu](screenshots/app-menu.png)

## What I use

| Part | Setup |
|---|---|
| System | Fedora 45, KDE Plasma 6.8 on Wayland |
| Colors | Breeze Dark with a purple accent (`#aa00ff`) |
| Dock | [Krema](https://github.com/isac322/krema), with the zoom wave slowed down a bit |
| Icons | AstroMix: [Papirus](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme) with violet folders and a few custom icons |
| Font | Adwaita Sans, and JetBrainsMono Nerd Font in Konsole |
| Window effects | Desktop Cube, Wobbly Windows, Magic Lamp |
| Browser | LibreWolf |
| Terminal | Konsole with the Neon Purple colors, a two-line prompt and fastfetch |

## Install

Made for Fedora KDE with Plasma 6. The script saves your old settings to
`~/.config/fedora-customization-backup-<date>` first, but read it before you run it.

1. Install the dock and fastfetch:

   ```bash
   sudo dnf copr enable isac322/krema
   sudo dnf install krema fastfetch git
   ```

2. Install [JetBrainsMono Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases) into `~/.local/share/fonts`.

3. Run the script as your normal user:

   ```bash
   git clone https://github.com/Astrolum9/Fedora-Customization.git
   cd Fedora-Customization
   ./install.sh              # everything except the top bar
   ./install.sh --top-panel  # also adds the top bar as a new panel
   ./install.sh --librewolf  # also makes LibreWolf the default browser
   ```

4. Log out and back in.

You can use both options together. `--top-panel` doesn't remove your old panels. Right-click them to remove the ones you don't want.
The dock has my pinned apps, so apps you don't have installed won't work until you change them.

## Shortcuts

- `Meta`: app menu
- `Meta + C`: desktop cube
- `Meta + W`: all windows and workspaces

## What's in here

| Folder | Contents |
|---|---|
| `krema/` | Dock settings |
| `konsole/` | Konsole profile and colors |
| `bash/` | Prompt |
| `fastfetch/` | System info at startup |
| `icons/` | Custom icons and the script that builds the icon theme |
| `plasma/` | Top bar layout |
| `applications/` | YouTube launcher for LibreWolf |

## Credits

- [Papirus](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme) (GPL-3.0): the base icon theme. The Monitor, Spectacle and Dolphin icons are recolored from it.
- [Tela Circle](https://github.com/vinceliuice/Tela-circle-icon-theme): the ChatGPT icon, downloaded by `install.sh`.
- [Krema](https://github.com/isac322/krema): the dock.

The wallpaper isn't included because it isn't mine. App names and logos belong to their owners.

## License

[GPL-3.0](LICENSE)
