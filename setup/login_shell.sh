#!/usr/bin/env bash

# Make Homebrew's (current) bash the login shell, replacing the bash 3.2 or
# zsh that macOS ships. Safe to re-run.

if ! command -v brew > /dev/null; then
    echo "Homebrew is not installed (or not on PATH); run tools.sh first." >&2
    exit 1
fi

BREW_BASH="$(brew --prefix)/bin/bash"
if [ ! -x "$BREW_BASH" ]; then
    brew install bash
fi

# chsh only accepts shells listed in /etc/shells.
if ! grep -qxF "$BREW_BASH" /etc/shells; then
    echo "$BREW_BASH" | sudo tee -a /etc/shells > /dev/null
fi

current="$(dscl . -read "/Users/$USER" UserShell | awk '{print $2}')"
if [ "$current" = "$BREW_BASH" ]; then
    echo "Login shell is already $BREW_BASH"
else
    echo "Changing login shell from $current to $BREW_BASH"
    chsh -s "$BREW_BASH"
fi
