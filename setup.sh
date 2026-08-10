#!/usr/bin/env bash
# Soulytix Studios — Claude Code environment setup script.
#
# Paste into: claude.ai/code -> Environments -> Soulytix Studios -> Setup script
# Runs once when a session container starts, before Claude gets control.
set -euo pipefail

# Setup scripts run as root; sudo is not always installed.
if [ "$(id -u)" -eq 0 ]; then SUDO=""; else SUDO="sudo"; fi

export DEBIAN_FRONTEND=noninteractive

$SUDO apt-get update -qq

$SUDO apt-get install -y --no-install-recommends \
  ffmpeg \
  imagemagick \
  jq \
  curl \
  wget \
  git-lfs \
  unzip \
  ca-certificates \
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
echo "Soulytix Studios environment ready."
