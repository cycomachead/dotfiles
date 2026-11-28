#! /usr/bin/env bash

# symlink all .* files in home/ to the actual home folder.
# symlinks allow keeping the content in git without having to manually sync.
# Because there are a few settings files (mise-*), skip over files
# that don't start with a dot.
# This must be setup inside $HOME or else the script fails.
dotfiles='dev/dotfiles/home';

function symlink {
    echo "Linking $1"
    f=$(basename "$1");
    # Keep a real file that is already there; an old symlink is just replaced.
    if [ -e "$f" ] && [ ! -L "$f" ]; then
        mv "$f" "$f.pre-dotfiles";
    fi
    rm -f "$f";
    ln -s "$1" "$f";
}

pushd "$HOME" > /dev/null;
echo "Linking files in $dotfiles";
# `.[!.]*` and not `.*`: on the stock macOS bash, `.*` also matches `.` and
# `..`, which listed (and then tried to link) the whole repo.
for file in "$dotfiles"/.[!.]*
do
    [ -e "$file" ] || continue;
    symlink "$file";
done
popd > /dev/null;
