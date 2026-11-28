# Source this (don't run it) to type the sudo password once for a whole setup
# run, so pkg installers can't sit at a hidden Password: prompt overnight.
#
#   source "$(dirname "$0")/sudo_session.sh"
#
# The password is checked, then kept in the login Keychain for the life of
# the sourcing script and deleted when it exits. sudo (here and in child bash
# scripts) and Homebrew fetch it through SUDO_ASKPASS: Homebrew adds -A to
# every sudo it runs when SUDO_ASKPASS is set.
#
# Scripts started from one that already sourced this reuse its session.

if [ -z "${SUDO_ASKPASS:-}" ]; then
    _sudo_session_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    export DOTFILES_SUDO_ITEM="dotfiles-setup-sudo-$$"

    while true; do
        read -r -s -p "Password for sudo (asked once for this run): " _sudo_pw
        echo
        printf '%s\n' "$_sudo_pw" | command sudo -S -v 2>/dev/null && break
        echo "Sorry, try again."
    done
    # -w on the command line is briefly visible to `ps`; fine on a
    # single-user Mac, and it's never written to disk in plain text.
    security add-generic-password -U -a "$USER" -s "$DOTFILES_SUDO_ITEM" \
        -w "$_sudo_pw" >/dev/null
    unset _sudo_pw

    export SUDO_ASKPASS="$_sudo_session_dir/sudo_askpass.sh"
    _sudo_session_end() {
        security delete-generic-password -a "$USER" -s "$DOTFILES_SUDO_ITEM" \
            >/dev/null 2>&1
    }
    trap _sudo_session_end EXIT

    # Plain `sudo` in this script and in bash scripts it runs uses it too.
    sudo() { command sudo -A "$@"; }
    export -f sudo
fi
