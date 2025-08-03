#!/usr/bin/env bash

set -euo pipefail

echo "🔧 Updating system..."
sudo pacman -Syu --noconfirm

echo "📦 Installing pacman packages..."
sudo pacman -S --noconfirm \
  vim \
  bind \
  golang \
  python-cfn-lint \
  tmux \
  zsh \
  discord

echo "📦 Installing yay packages..."
yay -S --noconfirm \
  zsh-autosuggestions \
  zsh-syntax-highlighting \
  zsh-z \
  zsh-completions \
  dbeaver \
  aws-cli \
  terraform \
  terragrunt \
  just \
  aws-session-manager-plugin \
  sops \
  steam \
  minecraft-launcher \
  slack-desktop \
  brave-bin \
  ani-cli

echo "✅ All packages installed!"
