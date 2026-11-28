#!/bin/bash

set -e  # Exit on error

echo "Setting up mise and development tools..."

# Run from a shell that predates Homebrew (e.g. right after tools.sh),
# brew isn't on the PATH yet.
if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Install mise
echo "Installing mise..."
brew install mise

# Detect architecture and symlink appropriate config
echo "Detecting architecture..."
ARCH=$(uname -m)

if [[ "$ARCH" == "arm64" ]]; then
    echo "Apple Silicon -- mise-arm.toml"
    CONFIG_FILE="../home/mise-arm.toml"
else
    echo "Intel Mac -- mise-intel.toml"
    CONFIG_FILE="../home/mise-intel.toml"
fi

# Create symlink to .mise.toml
echo "Symlinking configuration..."
ln -sf "$(cd "$(dirname "$0")" && pwd)/$CONFIG_FILE" "$HOME/.mise.toml"

# Install all tools from config
echo "Installing development tools..."
mise install

echo "Install complete!"

# Versions come from the ~/.mise.toml linked above; a `mise use -g` here
# would only duplicate them in ~/.config/mise/config.toml (and warn).

# home/.bashrc already activates mise; only add it to a .bashrc that doesn't.
if ! grep -q 'mise activate' ~/.bashrc 2>/dev/null; then
    echo 'eval "$(mise activate bash)"' >> ~/.bashrc
fi
