#!/usr/bin/env bash
# Set the Finder sidebar Favorites, in this order. Favorites that aren't listed
# are kept and end up after the last one listed, so nothing gets removed.
#
# The work is done by finder_sidebar.c, which uses the deprecated but still
# working LSSharedFileList API. (Swift crashes on that API's sentinel values.)

FAVORITES=(
    /Applications
    "$HOME/Desktop"
    "$HOME/Documents"
    "$HOME/Downloads"
    "$HOME/Library"
    "$HOME"
    "$HOME/Movies"
    "$HOME/Music"
    "$HOME/Pictures"
    "$HOME/dev"
    "$HOME/Dropbox/Projects"
    "$HOME/dev/cs88"
    "$HOME/Dropbox/Projects/snap/snapCloud"
    "$HOME/Dropbox/Projects/seamless-learning"
)

if ! command -v clang >/dev/null; then
    echo "clang not found; install the Command Line Tools: xcode-select --install" >&2
    exit 1
fi

BIN="$(mktemp -d)/finder_sidebar"
trap 'rm -rf "$(dirname "$BIN")"' EXIT
clang -O -o "$BIN" "$(dirname "$0")/finder_sidebar.c" -framework CoreServices || exit 1
"$BIN" "${FAVORITES[@]}"
