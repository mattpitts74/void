#!/usr/bin/env bash
set -euo pipefail

ONLY_CONFIG=false
EXPORT_PACKAGES=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --only-config)
      ONLY_CONFIG=true
      shift
      ;;
    --export-packages)
      EXPORT_PACKAGES=true
      shift
      ;;
    --help|-h)
      cat <<'USAGE'
Usage: ./install-bspwm.sh [OPTIONS]
  --only-config      Skip package installation and only copy configuration files
  --export-packages  Print the xbps-install command for the configured package groups
  --help             Show this help text
USAGE
      exit 0
      ;;
    *)
      echo "Unknown option: $1"
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SETUP_DIR="$SCRIPT_DIR/bspwm-setup"

if [[ ! -d "$SETUP_DIR" ]]; then
  echo "Missing bspwm-setup directory at $SETUP_DIR"
  exit 1
fi

TARGET_USER=${TARGET_USER:-${SUDO_USER:-$(logname 2>/dev/null || echo root)}}
USER_HOME=$(getent passwd "$TARGET_USER" | cut -d: -f6 || true)

if [[ -z "$USER_HOME" || ! -d "$USER_HOME" ]]; then
  echo "Cannot determine home directory for user '$TARGET_USER'."
  exit 1
fi

LOG_FILE="$USER_HOME/bspwm-install.log"

touch "$LOG_FILE"
chown "$TARGET_USER":"$TARGET_USER" "$LOG_FILE" 2>/dev/null || true
exec > >(tee -a "$LOG_FILE") 2>&1

info() {
  printf '==> %s\n' "$*"
}

die() {
  printf 'ERROR: %s\n' "$*" >&2
  exit 1
}

info "Target user: $TARGET_USER ($USER_HOME)"

if [[ $EUID -ne 0 ]]; then
  die "This script must be run as root (sudo ./install-bspwm.sh)."
fi

if [[ "$ONLY_CONFIG" == false && ! -x "$(command -v xbps-install 2>/dev/null || true)" ]]; then
  die "xbps-install is required; run this on Void Linux."
fi

PACKAGES_CORE=(
  xorg-server
  xorg-apps
  xorg-xinit
  xbacklight
  xbindkeys
  xvkbd
  xf86-input-libinput
  bspwm
  sxhkd
  xdotool
  libnotify
  picom
  nitrogen
)

PACKAGES_UI=(
  rofi
  polybar
  dunst
  feh
  lxappearance
  network-manager-applet
  lxpolkit
  xfce4-notifyd
)

PACKAGES_FILE_MANAGER=(
  thunar
  thunar-archive-plugin
  thunar-volman
  gvfs
  gvfs-smb
  dialog
  mtools
  smbclient
  cifs-utils
  fd
  unzip
  xdg-user-dirs
)

PACKAGES_AUDIO=(
  pipewire
  pipewire-pulse
  pipewire-alsa
  pavucontrol
  pulsemixer
  pamixer
)

PACKAGES_UTILITIES=(
  avahi
  acpi
  acpid
  xfce4-power-manager
  flameshot
  qimgv
  micro
  xdg-user-dirs-gtk
  firefox
  NetworkManager
  polkit
)

PACKAGES_TERMINAL=(
  suckless-tools
)

PACKAGES_FONTS=(
  ttf-font-awesome
  terminus-font
  nerd-fonts-jetbrains-mono
  nerd-fonts-liberation
  noto-fonts
)

PACKAGES_BUILD=(
  base-devel
  cmake
  meson
  ninja
  curl
  pkgconf
  git
  wget
)

ALL_PACKAGES=(
  "${PACKAGES_CORE[@]}"
  "${PACKAGES_UI[@]}"
  "${PACKAGES_FILE_MANAGER[@]}"
  "${PACKAGES_AUDIO[@]}"
  "${PACKAGES_UTILITIES[@]}"
  "${PACKAGES_TERMINAL[@]}"
  "${PACKAGES_FONTS[@]}"
  "${PACKAGES_BUILD[@]}"
)

export_packages() {
  echo "xbps-install -Syu"
  printf "xbps-install -y %s\n" "${ALL_PACKAGES[*]}"
  echo
  echo "Note: Review the array definitions in install-bspwm.sh to adjust packages for your setup."
}

if [[ "$EXPORT_PACKAGES" == true ]]; then
  export_packages
  exit 0
fi

CONFIG_DIR="$USER_HOME/.config/bspwm"

backup_existing_config() {
  if [[ -d "$CONFIG_DIR" ]]; then
    printf 'Found existing BSPWM config at %s.\n' "$CONFIG_DIR"
    read -rp "Backup old config to ${CONFIG_DIR}.bak.<timestamp>? (y/N) " response
    if [[ $response =~ ^[Yy]$ ]]; then
      mv "$CONFIG_DIR" "${CONFIG_DIR}.bak.$(date +%s)"
      info "Backed up existing config"
    else
      read -rp "Overwrite without backup? (y/N) " over
      if [[ $over =~ ^[Yy]$ ]]; then
        rm -rf "$CONFIG_DIR"
      else
        die "Aborting to avoid overwriting $CONFIG_DIR"
      fi
    fi
  fi
}

copy_config() {
  mkdir -p "$CONFIG_DIR"

  cp "$SETUP_DIR/bspwmrc" "$CONFIG_DIR/" || die "Failed to copy bspwmrc"
  cp "$SETUP_DIR/sxhkd/sxhkdrc" "$CONFIG_DIR/sxhkdrc" || die "Failed to copy sxhkdrc"

  for subdir in dunst fonts picom polybar rofi scripts sxhkd tabbed wallpaper; do
    src="$SETUP_DIR/$subdir"
    if [[ -d "$src" ]]; then
      cp -r "$src" "$CONFIG_DIR/" || die "Failed to copy $subdir"
    else
      info "Skipping $subdir (directory missing)"
    fi
  done

  find "$CONFIG_DIR" -type d -exec chmod 755 {} +
  chmod +x "$CONFIG_DIR/bspwmrc" 2>/dev/null || true
  find "$CONFIG_DIR/scripts" -type f -exec chmod +x {} + 2>/dev/null || true
  chown -R "$TARGET_USER":"$TARGET_USER" "$CONFIG_DIR"
}

write_xinitrc() {
  XINITRC="$USER_HOME/.xinitrc"
  if [[ -f "$XINITRC" ]]; then
    mv "$XINITRC" "${XINITRC}.bak.$(date +%s)"
  fi
  cat <<'XINIT' > "$XINITRC"
#!/usr/bin/env sh

exec bspwm
XINIT

  chmod +x "$XINITRC"
  chown "$TARGET_USER":"$TARGET_USER" "$XINITRC"
}

ensure_screenshots() {
  mkdir -p "$USER_HOME/Screenshots"
  chown "$TARGET_USER":"$TARGET_USER" "$USER_HOME/Screenshots"
}

maybe_update_user_dirs() {
  if command -v xdg-user-dirs-update >/dev/null 2>&1; then
    su - "$TARGET_USER" -c "xdg-user-dirs-update"
  fi
}

enable_service() {
  local svc=$1
  if [[ -d "/etc/sv/$svc" ]]; then
    mkdir -p /var/service
    ln -sf "/etc/sv/$svc" "/var/service/$svc"
  else
    info "Runit service /etc/sv/$svc not found, skipping enable"
  fi
}

if [[ "$ONLY_CONFIG" == false ]]; then
  info "Synchronizing xbps repositories and installing packages"
  xbps-install -Syu

  info "Installing core packages"
  xbps-install -y "${PACKAGES_CORE[@]}"

  info "Installing UI components"
  xbps-install -y "${PACKAGES_UI[@]}"

  info "Installing file manager tooling"
  xbps-install -y "${PACKAGES_FILE_MANAGER[@]}"

  info "Installing audio tooling"
  xbps-install -y "${PACKAGES_AUDIO[@]}"

  info "Installing utilities and Firefox"
  xbps-install -y "${PACKAGES_UTILITIES[@]}"

  info "Installing terminal helpers"
  xbps-install -y "${PACKAGES_TERMINAL[@]}"

  info "Installing fonts"
  xbps-install -y "${PACKAGES_FONTS[@]}"

  info "Installing build and helper tools"
  xbps-install -y "${PACKAGES_BUILD[@]}"

  if ! xbps-install -y exa >/dev/null 2>&1; then
    info "exa unavailable; trying eza"
    xbps-install -y eza || info "exa/eza not available, continuing without it"
  fi

  enable_service dbus
  enable_service avahi-daemon
  enable_service acpid
  enable_service NetworkManager
fi

backup_existing_config
copy_config
write_xinitrc
ensure_screenshots
maybe_update_user_dirs

info "Installation complete for $TARGET_USER"
info "Next steps:"
info "  - log out and choose bspwm in your display manager or run 'startx'"
info "  - adjust $CONFIG_DIR/{bspwmrc,sxhkdrc} to match your workflow"
