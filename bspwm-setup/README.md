# 🌿 bspwm-setup

![Made for Debian](https://img.shields.io/badge/Made%20for-Debian-A81D33?style=for-the-badge&logo=debian&logoColor=white)

A minimal but functional BSPWM rice script for Debian-based systems.  
Installs all core packages, window manager configs, and themes — ready to go out of the box.

> Part of the [JustAGuy Linux](https://codeberg.org/drewgrif) window manager collection.

![BSPWM Desktop](screenshots/bspwm-desktop_wide.png)

---

## 🚀 Installation

### Quick Install
```bash
git clone https://codeberg.org/justaguylinux/bspwm-setup.git
cd bspwm-setup
chmod +x install.sh
./install.sh
```

### Installation Options

The installer supports the following options:

```bash
./install.sh [OPTIONS]

Options:
  --only-config      Only copy config files (skip packages and external tools)
  --export-packages  Export package lists for different distros and exit
  --help             Show help message
```

**New Features:**
- **Export packages**: Use `--export-packages` to see equivalent package lists for Arch Linux and Fedora
- **Streamlined installation**: Simpler, more reliable installation process
- **Better error handling**: Installation fails fast on errors to prevent partial setups

**Package Installation:** Packages are installed in logical groups (core, UI, file manager, audio, utilities, terminal, fonts) for better organization.

### Distribution-Agnostic Installation

<details>
<summary><strong>⚠️ UNSUPPORTED: Instructions for other distributions (click to expand)</strong></summary>

**IMPORTANT:** These instructions are provided as-is for advanced users. Non-Debian distributions are **NOT officially supported**. Package names and availability may vary. Use at your own risk.

**Arch Linux:**
```bash
# Install dependencies (package names may differ)
sudo pacman -S bspwm sxhkd polybar rofi dunst picom thunar \
  xorg-xbacklight pamixer pavucontrol feh flameshot firefox \
  network-manager-applet xfce4-power-manager ttf-font-awesome

# Copy configuration files
./install.sh --only-config
```

**Fedora:**
```bash
# Install dependencies (package names may differ)
sudo dnf install bspwm sxhkd polybar rofi dunst picom thunar \
  xbacklight pamixer pavucontrol feh flameshot firefox \
  network-manager-applet xfce4-power-manager fontawesome-fonts

# Copy configuration files
./install.sh --only-config
```

**openSUSE:**
```bash
# Install dependencies (package names may differ)
sudo zypper install bspwm sxhkd polybar rofi dunst picom thunar \
  xbacklight pamixer pavucontrol feh flameshot firefox \
  NetworkManager-applet xfce4-power-manager fontawesome-fonts

# Copy configuration files
./install.sh --only-config
```

</details>

### Advanced Usage Examples

```bash
# Export package lists for other distributions
./install.sh --export-packages

# Update only configuration files (useful for non-Debian systems)
./install.sh --only-config
```

**Note:** The script can be run from any location - it automatically detects its directory.

---

## 📦 What It Installs

| Component             | Purpose                          |
|------------------------|----------------------------------|
| `bspwm`               | Tiling window manager            |
| `sxhkd`               | Hotkey daemon                    |
| `picom` `(FT-Labs)`   | Compositor for transparency      |
| `polybar`             | Status bar                       |
| `rofi`                | Application launcher             |
| `dunst`               | Notifications                    |
| `wezterm`             | Terminal emulator (main)         |
| `st`                  | Simple terminal (scratchpad)     |
| `tabbed`              | Embedded tabbing for X apps      |
| `firefox-esr`         | Default web browser              |
| `thunar` + plugins    | File manager                     |
| `nala`                | Better apt frontend              |
| `pipewire`            | Audio handling                   |
| `flameshot`,          | Screenshot tools                 |
| `micro`               | Terminal text editor             |
| `redshift`            | Night light                      |
| `qimgv`               | Lightweight image viewer         |
| `fzf`, etc.           | Utilities & enhancements         |

**Optional during install:**
- `geany` + plugins - Lightweight IDE (installer will prompt)

> 📄 _Need help with Geany? See the full guide at [Software-Geany](https://codeberg.org/justaguylinux/justaguywiki/wiki/Software-Geany)_

---

## 🤔 Why These Dependencies?

**picom (FT-Labs fork)**
- Enhanced animations and blur effects
- Better rounded corners support
- Active development with modern features
- Superior performance compared to standard picom

**st (Simple Terminal) for scratchpad**
- Minimal resource footprint (~2MB RAM)
- Instant launch time
- Perfect for quick access scratchpad use
- Highly customizable via patches

**tabbed (suckless tabbing solution)**
- Universal tabbing interface for X applications
- Works with st, surf, and other embed-capable programs
- Minimal overhead and simple design
- Built from source for optimal system compatibility

**wezterm for main terminal**
- GPU-accelerated rendering
- Built-in multiplexer (tabs, splits)
- Excellent font rendering and ligature support
- Cross-platform configuration in Lua
- Modern features without complexity

**polybar over other status bars**
- Modular design with extensive module support
- Clean, customizable appearance
- Built-in support for bspwm workspaces
- Active community with many examples

**rofi over dmenu**
- Modern, themeable interface
- Multiple modes (drun, window, ssh)
- Better keyboard navigation
- Icon support and more visual options

---

## 🎨 Appearance & Theming

- Minimal theme with custom wallpapers
- Polybar with optimized layout: system info (left), workspaces (center), controls (right)
- Enhanced polybar with multiple font support (Roboto Mono, FontAwesome, Hack Nerd Font)
- Dunst, rofi, and GTK themes preconfigured
- Wallpapers stored in `~/.config/bspwm/wallpaper`
- GTK Theme: [Orchis](https://github.com/vinceliuice/Orchis-theme)
- Icon Theme: [Colloid](https://github.com/vinceliuice/Colloid-icon-theme)

> 💡 _Special thanks to [vinceliuice](https://github.com/vinceliuice) for the excellent GTK and icon themes._

---

## 🔑 Keybindings Overview

| Key Combo              | Action                                |
|------------------------|----------------------------------------|
| `Super + Enter`        | Launch terminal (wezterm)              |
| `Super + Shift + Enter`| Toggle scratchpad terminal             |
| `Super + Space`        | Launch rofi                            |
| `Super + Q`            | Close focused window                   |
| `Super + /`            | Help via keybind viewer                |
| `Super + V`            | Audio mixer (pulsemixer) in scratchpad |
| `Super + T`            | Toggle monocle/tiled layout            |
| `Super + B`            | Launch Firefox                         |
| `Super + Shift + B`    | Launch Firefox (private window)        |
| `Super + F`            | Launch file manager (Thunar)           |
| `Super + E`            | Launch text editor (Geany)             |
| `Super + G`            | Launch GIMP                            |
| `Super + D`            | Launch Discord                         |
| `Super + O`            | Launch OBS                             |
| `Super + Shift + R`    | Restart bspwm                          |
| `Super + 1-9,0`        | Switch to workspace 1-10               |
| `Super + Shift + 1-9,0`| Move window to workspace 1-10          |

Keybindings are configured via:

- `~/.config/sxhkd/sxhkdrc`
- `~/.config/bspwm/scripts/help` (run manually or with `Super + /`)

---

## 📑 Tab Management with bspwm-tabs

This setup includes a lightweight tab management system that brings tabbed window containers to bspwm. Inspired by wezterm's clean aesthetic and i3's tab workflow, it uses the suckless `tabbed` tool with custom styling.

### Creating and Managing Tab Containers

| Key Combo              | Action                                      |
|------------------------|---------------------------------------------|
| `Super + W`            | Create tab container or attach window to tabs |
| `Super + Shift + W`    | Detach window from tab container            |

### Navigation Within Tabs

When a tab container is focused:

| Key Combo              | Action                     |
|------------------------|----------------------------|
| `Alt + Tab`            | Navigate to next tab       |
| `Alt + Shift + Tab`    | Navigate to previous tab   |
| `Alt + 1` through `Alt + 0` | Jump to specific tab (1-10) |

### Moving Tabs Within Container

When a tab container is focused, you can reorder tabs:

| Key Combo              | Action                     |
|------------------------|----------------------------|
| `Alt + Shift + J`      | Move current tab left      |
| `Alt + Shift + K`      | Move current tab right     |

### Other Tab Actions

| Key Combo              | Action                           |
|------------------------|----------------------------------|
| `Alt + Q`              | Close focused tab (not container)|
| `F11`                  | Toggle fullscreen                |
| `Super + Q`            | Close entire tab container       |

### Quick Workflow Example

```bash
1. Open terminal → Super + W → Creates tab container with terminal
2. Open another terminal → Super + W → Automatically adds to existing tab container
3. Navigate tabs with Alt + Tab / Alt + Shift + Tab
4. Reorder tabs with Alt + Shift + J/K
5. Detach a window with Super + Shift + W
```

**Notes:**
- Tab containers are regular bspwm nodes (can be resized, moved, tiled)
- Each desktop can have its own tab container
- Uses Alt (Mod1) for tab-specific controls to avoid conflicts with bspwm Super key bindings
- Custom theming configured in `~/.config/bspwm/tabbed/config.h`

---

## 📂 Configuration Files

```
~/.config/bspwm/
├── bspwmrc                # Main bspwm config
├── sxhkd/
│   └── sxhkdrc            # Keybinding configuration
├── polybar/
│   ├── config.ini
│   └── launch.sh
├── dunst/
│   └── dunstrc
├── rofi/
│   ├── config.rasi
│   └── theme.rasi
├── scripts/
│   ├── changevolume
│   ├── autoresize.sh
│   ├── power
│   ├── scratchpad
│   └── help
├── tabbed/
│   └── (tabbed source and config)
├── wallpaper/
│   └── (wallpaper images)
```

### Terminal Configuration

The setup uses two terminals for different purposes:
- **Main terminal** (`Super + Enter`): Uses wezterm by default
- **Scratchpad terminal** (`Super + Shift + Enter`): Enhanced auto-detection with comprehensive fallback support

#### Scratchpad Terminal Support

The scratchpad system now supports multiple terminal emulators with intelligent fallback:

**Supported terminals:** st, ghostty, alacritty, kitty, wezterm, xfce4-terminal, gnome-terminal, konsole, urxvt

**Priority order:**
1. User-defined via `BSPWM_SCRATCHPAD_TERMINAL` environment variable
2. st (preferred for speed and minimal resource usage)
3. Automatic fallback through available terminals

To customize the scratchpad terminal, set the environment variable in your shell config:
```bash
export BSPWM_SCRATCHPAD_TERMINAL=ghostty  # or any terminal you prefer
```

**Advanced scratchpad usage:**
```bash
# Launch custom applications in scratchpad mode
Super + Shift + Enter    # Default terminal scratchpad
# Or via script: scratchpad pulsemixer, scratchpad htop htop, etc.
```

---

## 🎨 Customization Examples

### Change Polybar Colors

Edit `~/.config/bspwm/polybar/config.ini`:

```ini
[colors]
background = #1e1e2e
foreground = #cdd6f4
primary = #89b4fa
alert = #f38ba8
```

### Add a New Keybinding

Edit `~/.config/bspwm/sxhkd/sxhkdrc`:

```bash
# Launch your favorite application
super + shift + f
    firefox
```

Then reload: `pkill -USR1 -x sxhkd`

### Change Workspace Count

Edit `~/.config/bspwm/bspwmrc`:

```bash
# Change from 10 to 6 workspaces
bspc monitor -d 1 2 3 4 5 6
```

Update keybindings in `sxhkdrc` accordingly.

### Customize Rofi Theme

Edit `~/.config/bspwm/rofi/theme.rasi`:

```css
* {
    bg: #1e1e2e;
    fg: #cdd6f4;
    accent: #89b4fa;
}
```

### Change Wallpaper

```bash
# Add your wallpaper to the wallpaper directory
cp /path/to/your/wallpaper.jpg ~/.config/bspwm/wallpaper/

# Set it in bspwmrc
feh --bg-fill ~/.config/bspwm/wallpaper/wallpaper.jpg
```

### Adjust Window Gaps

Edit `~/.config/bspwm/bspwmrc`:

```bash
bspc config window_gap          12  # Change from default
bspc config border_width        2
```

### Customize Dunst Notifications

Edit `~/.config/bspwm/dunst/dunstrc`:

```ini
[urgency_normal]
background = "#1e1e2e"
foreground = "#cdd6f4"
timeout = 5
```

---

## 📝 License

GPL-2.0 - See [LICENSE](LICENSE) for details.

## ☕ Support

If this setup has been helpful, consider buying me a coffee:

<a href="https://www.buymeacoffee.com/justaguylinux" target="_blank"><img src="https://www.buymeacoffee.com/assets/img/custom_images/orange_img.png" alt="Buy me a coffee" /></a>

## 📺 Watch on YouTube

Want to see how it looks and works?  
🎥 Check out [JustAGuy Linux on YouTube](https://www.youtube.com/@JustAGuyLinux)

