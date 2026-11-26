#!/usr/bin/env bash
set -euo pipefail

pacman_install() {
  pacman -S --noconfirm --needed "$@"
}

# --- Base build tools (needed for AUR fallback + general use) ---
pacman_install \
  base-devel \
  git \
  pkgconf \
  fakeroot \
  pacman-contrib \
  # lld

# --- Terminal / Shell ---
pacman_install \
  atuin \
  eza \
  fd \
  fastfetch \
  zoxide \
  btop \
  htop \
  figlet \
  tree \
  jq \
  ripgrep \
  yt-dlp \
  rsync \
  fdupes \
  inotify-tools \
  pdfgrep \
  7zip \
  kitty \
  wget \
  restic

# --- Edytory ---
pacman_install \
  vim \
  neovim \
  emacs \
  micro \
  meld

# --- Dev tools ---
pacman_install \
  go \
  deno \
  dotnet-sdk \
  typescript \
  npm \
  pnpm \
  github-cli \
  docker \
  docker-compose \
  distrobox \
  qemu-full \
  virt-manager \
  libvirt \
  dbeaver \
  smartmontools \
  ethtool \
  testdisk \
  worktrunk \
  nvm
  # bridge-utils \
  # nm-connection-editor \
  # podman \
  # terraform \


# --- Multimedia / Creative ---
pacman_install \
  obs-studio \
  kdenlive \
  blender \
  gimp \
  inkscape \
  freecad \
  rawtherapee \
  scribus \
  synfigstudio \
  vlc \
  mpv \
  ffmpeg \
  argyllcms \
  sweethome3d \
  audacious \
  elisa \
  f3d
  # audacity \
  # krita \
  # handbrake \

# --- AI / ML ---
# pacman_install \
  # ollama-rocm

# --- Gry ---
pacman_install \
  steam \
  lutris \
  wine \
  winetricks \
  wine-gecko \
  wine-mono
  # prismlauncher \

# --- Biuro / Docs ---
pacman_install \
  libreoffice-fresh \
  onlyoffice-desktopeditors \
  calibre \
  foliate \
  okular \
  pandoc-cli \
  texstudio \
  hunspell-pl \
  hunspell-en_us \
  firefox-developer-edition
  # texlive-full \

# --- KDE Apps ---
pacman_install \
  filelight \
  hardinfo2 \
  kalarm \
  spectacle \
  skanlite

# --- System / Backup / Security ---
pacman_install \
  ufw \
  snapper \
  grub-btrfs \
  timeshift \
  topgrade \
  bleachbit \
  gparted \
  keepassxc \
  xca \
  sbctl \
  wireshark-qt \
  vivaldi \
  resources \
  # lact \
  # headsetcontrol \
  # solaar \
  # keyd \
  # gocryptfs \
  # protonup-qt \

# --- Remote / Transfer ---
pacman_install \
  remmina \
  putty \
  sshfs \
  scrcpy \
  deskflow \
  qbittorrent

# --- Komunikacja ---
pacman_install \
  signal-desktop \
  element-desktop

# --- Misc ---
pacman_install \
  chromium \
  chezmoi \
  anki \
  wofi
  # paru
  # waydroid \

# --- Tylko PC ---
if [[ "${IS_PC:-0}" == 1 ]]; then
  pacman_install \
    starship \
    nushell \
    inxi \
    strace \
    stress-ng \
    tcpdump \
    powertop \
    cpupower \
    perl-image-exiftool \
    python-pipx \
    opencode \
    llama-cpp \
    texlab \
    kdevelop \
    godot \
    gcc-fortran \
    audiotube \
    cava \
    guvcview \
    prusa-slicer \
    mangohud \
    goverlay \
    tailscale \
    syncthing \
    nextcloud-client \
    megacmd \
    filezilla \
    opensnitch \
    kdeconnect \
    torbrowser-launcher \
    telegram-desktop \
    firefox \
    obsidian \
    luanti \
    python-pympress \
    psensor \
    udiskie \
    papirus-icon-theme \
    rocm-opencl-runtime \
    rocm-hip-sdk
fi
