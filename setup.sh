#!/usr/bin/env bash
# Soulytix Studios — Claude Code environment setup script.
#
# Paste into: claude.ai/code -> Environments -> Soulytix Studios -> Setup script
# Runs once when a session container starts, before Claude gets control.
set -euo pipefail

# Setup scripts run as root; sudo is not always installed.
if [ "$(id -u)" -eq 0 ]; then SUDO=""; else SUDO="sudo"; fi

export DEBIAN_FRONTEND=noninteractive

# Refresh the index and install in one shell invocation so the index cannot go
# stale between the two. --no-install-recommends keeps ffmpeg's VA-API/VDPAU
# hardware-acceleration stack (libva*, mesa-*-drivers, i965-va-driver, libcaca0)
# out entirely: this is a headless CPU-only container with no GPU to accelerate
# with, and those recommends 404 when the mirror pool rotates versions.
$SUDO apt-get update -qq -o Acquire::Retries=5 && \
$SUDO apt-get install -y --no-install-recommends --fix-missing \
  -o Acquire::Retries=5 \
  ffmpeg \
  imagemagick \
  jq \
  curl \
  wget \
  git-lfs \
  unzip \
  ca-certificates \
  nodejs \
  npm \
  python3 \
  python3-pip \
  python3-venv \
  fonts-dejavu-core \
  fonts-liberation \
  fonts-noto-color-emoji

# Media tooling used by the reel pipeline.
python3 -m pip install --quiet --no-cache-dir --break-system-packages \
  yt-dlp

git lfs install --skip-repo

$SUDO rm -rf /var/lib/apt/lists/*

ffmpeg -version | head -1
ffprobe -version | head -1
node --version
npm --version
echo "Soulytix Studios environment ready."
