#!/usr/bin/env bash
# Homebrew and tools.

# Casks with installers (mactex, Microsoft, Adobe, ...) need sudo, and
# `brew bundle` hides their password prompt, so a run can sit there for hours.
# Ask once up front; Homebrew then gets the password through SUDO_ASKPASS.
source "$(dirname "$0")/sudo_session.sh"

# Put Homebrew first on the PATH (a fresh install isn't on it at all yet),
# so its bash, git, python, etc. win over Apple's.
if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

if ! which -s brew; then
    echo "Installing homebrew"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
else
    brew update
fi

brew doctor

brew install bash bash-completion@2 git

## Get essential apps setup ASAP
export HOMEBREW_CASK_OPTS="--no-quarantine"

brew install 1password
open -a 1password
brew install launchbar python3 slack visual-studio-code@insiders zoom fantastical
open -a launchbar

# Switch to using brew-installed bash as default shell
"$(dirname "$0")/login_shell.sh"

# Python itself comes from mise (mise.sh); uv (in the Brewfile) makes venvs.

# Homebrew ignores third-party taps until they're trusted. Trust only the
# formulae the Brewfile uses (and their dependencies), not the whole taps.
brew tap heroku/brew
brew tap openresty/brew
brew trust --formula \
    heroku/brew/heroku \
    openresty/brew/openresty \
    openresty/brew/openresty-openssl3

# Install everything from a Brewfile; defaults to the Mac Pro's.
# Regenerate one for this machine with brew/update.sh
# --verbose so each install's output (and any prompt) is visible.
brew bundle install --verbose --file="${BREWFILE:-$(dirname "$0")/../brew/Brewfile.Yosemite-Pro}"

brew cleanup
