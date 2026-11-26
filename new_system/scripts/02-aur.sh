#!/usr/bin/env bash
set -euo pipefail

aur_install() {
  sudo -u "$USER" paru -S --noconfirm --needed "$@"
}

# --- Przeglądarki ---
aur_install \
  brave-bin \
  librewolf-bin \
  zen-browser-bin \
  opera

# --- Edytory / IDE ---
aur_install \
  vscodium-bin \
  jetbrains-toolbox \
  zed-preview-bin

# --- AI / ML ---
# aur_install \
#   koboldcpp-bin \
#   llmfit-bin

# --- Creative ---
aur_install \
  caesium-image-compressor-bin
  # aseprite \
  # friction \
  # pixieditor-bin \
  # krokiet-bin

# --- Gry ---
aur_install \
  heroic-games-launcher-bin \
  # proton-ge-custom-bin \
  # protonplus \
  # minecraft-launcher

# --- Produktywność / Notatki ---
aur_install \
  joplin-bin \
  zotero-bin \
  raindrop
  # novelwriter \
  # superproductivity-bin \

# --- Komunikacja ---
# aur_install \
#   vesktop-bin
  # ferdium-bin \
  # zoom \

# --- System / Tools ---
aur_install \
  megasync-bin \
  cryptomator-bin \
  rustdesk-bin \
  xpipe-bin \
  fsearch \
  lazyworktree-bin \
  yubico-authenticator-bin \
  downgrade \
  filen-desktop-bin \
  chezetc
  # wl-kbptr
  # czkawka-gui-bin \
  # weylus-bin \

# --- KDE extras ---
aur_install \
  kwin-scripts-krohnkite \
  kdotool \
  # xwaylandvideobridge

# --- Dev / Design ---
aur_install \
  penpot-desktop-bin \
  parabolic \
  hoppscotch-bin

# --- Media / Other ---
aur_install \
  streamripper \
  foobar2000
  # bottles \

# --- Fonts ---
aur_install \
  ttf-ms-fonts

# --- Tylko PC ---
if [[ "${IS_PC:-0}" == 1 ]]; then
  aur_install \
    opendeck-bin \
    huiontablet \
    zsa-zapp-git \
    upscayl \
    an-anime-game-launcher-bin \
    anycubicslicernext-bin \
    orca-slicer-bin \
    droidcam \
    v4l2loopback-dc-dkms \
    freefilesync-bin \
    jdownloader2 \
    lmstudio-bin \
    mangojuice-bin \
    visual-studio-code-bin \
    yaak-git \
    vibe-bin \
    openidea-bin
fi
