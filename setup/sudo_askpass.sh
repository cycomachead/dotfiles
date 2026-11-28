#!/bin/sh
# SUDO_ASKPASS helper for sudo_session.sh: hands sudo the password that the
# setup run stored in the login Keychain.
exec security find-generic-password -a "$USER" -s "$DOTFILES_SUDO_ITEM" -w
