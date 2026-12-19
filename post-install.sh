#!/usr/bin/env bash
set -euo pipefail

killall Dock

mise plugin add uv

mise use --global node@latest
mise use --global python@latest
mise use --global go@latest
mise use --global dotnet@latest

# These casks ship system extensions or otherwise require /Applications.
# Override the user's HOMEBREW_CASK_OPTS (which targets $HOME/Applications).
brew install --cask --appdir=/Applications \
  1password \
  adguard \
  lulu \
  oversight

# Docker CLI plugins from Homebrew, and Colima as a login service.
mkdir -p ~/.docker/cli-plugins
ln -sfn "$(brew --prefix)/opt/docker-compose/bin/docker-compose" ~/.docker/cli-plugins/docker-compose
ln -sfn "$(brew --prefix)/opt/docker-buildx/bin/docker-buildx" ~/.docker/cli-plugins/docker-buildx
brew services start colima

starship preset gruvbox-rainbow -o ~/.config/starship.toml

cat <<'EOF'

+Manual App Store installs (mas automation is unreliable on modern macOS):
  - Keka
  - WireGuard
  - Unsplash Wallpapers
-----
+Install vmware fusion
-----
+Setup wireguard tunnels
-----


EOF
