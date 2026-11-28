#!/usr/bin/env bash

# Copy the useful parts of the old Mac Pro home folder onto a new Mac, then
# re-run the dotfiles setup scripts.
#
# The Mac Pro kept its home folder on the "Michael" RAID volume, so with the
# drives attached the source is /Volumes/Michael/Users/michael.
#
#   ./setup/migrate_from_mac_pro.sh               # dry run: show what would copy
#   ./setup/migrate_from_mac_pro.sh --go          # copy, then offer each setup step
#   ./setup/migrate_from_mac_pro.sh --go --copy-only
#   ./setup/migrate_from_mac_pro.sh --setup-only
#
# Override the locations with SRC=... and DEST=... if needed.
#
# Nothing at the destination is ever deleted. Files that exist on both sides
# are only replaced when the Mac Pro copy is newer, and credentials (.ssh,
# .aws, ...) are never replaced at all. Safe to re-run after an interruption.
#
# Written for the stock macOS tools (bash 3.2, openrsync) so it works before
# Homebrew is installed.

set -euo pipefail

# The whole script is one { ... } block, so bash reads all of it before
# running any of it. Editing the file (e.g. `git pull` in the setup step)
# while it runs then can't make it execute half-lines.
{

SRC="${SRC:-/Volumes/Michael/Users/michael}"
# The Mac Pro's system (Data) volume; only used for the settings backup.
SYS_SRC="${SYS_SRC:-/Volumes/Macintosh HD - Data}"
DEST="${DEST:-$HOME}"
DOTFILES_URL="https://github.com/cycomachead/dotfiles.git"

# Big folders: merged into the same place under $DEST.
COPY_DIRS=(Downloads Dropbox dev)

# Credentials and tool config: copied only where the new Mac has nothing yet.
KEEP_EXISTING=(.ssh .aws .config .netrc)

# App data copied whole, and only when this Mac has none yet (so the app must
# not have been set up here first). 1Password: accounts and vaults, so it
# opens to the lock screen instead of a fresh sign-in.
APP_DATA=(
    "Library/Group Containers/2BUA8C4S2C.com.1password"
    "Library/Application Support/1Password"
)

# Old preferences are archived here for reference, never applied.
BACKUP_DIR="dev/mac-pro-backup"

# Where installers that Homebrew can't provide get downloaded.
INSTALLERS_DIR="dev/installers"

# Skipped everywhere. node_modules were built for Intel; reinstall per project.
EXCLUDES=(.DS_Store .Trash .dropbox.cache node_modules)

# Setup scripts offered after the copy, in order. All run from setup/.
SETUP_STEPS=(link_home_files.sh tools.sh mise.sh osx.sh dock.sh finder_sidebar.sh login_items.sh installers.sh)

GO=false
DO_COPY=true
DO_SETUP=true
for arg in "$@"; do
    case "$arg" in
        --go) GO=true ;;
        --copy-only) DO_SETUP=false ;;
        --setup-only) DO_COPY=false ;;
        -h|--help) sed -n '3,22p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
        *) echo "Unknown option: $arg" >&2; exit 2 ;;
    esac
done

SCRIPT_REPO="$(cd "$(dirname "$0")/.." && pwd)"
DOTFILES="$DEST/dev/dotfiles"

say()  { printf '\n==> %s\n' "$*"; }
warn() { printf 'WARNING: %s\n' "$*" >&2; }

RSYNC=(rsync -a)
$GO || RSYNC+=(-n -v)
for pattern in "${EXCLUDES[@]}"; do
    RSYNC+=(--exclude "$pattern")
done

# run CMD...: execute for real with --go, otherwise just print it.
run() {
    if $GO; then
        "$@"
    else
        echo "would run: $*"
    fi
}

confirm() {
    local reply
    read -r -p "$1 [y/N] " reply
    [[ "$reply" =~ ^[Yy] ]]
}

###############################################################################
# Copy                                                                        #
###############################################################################

copy_dirs() {
    local dir extra
    for dir in "${COPY_DIRS[@]}"; do
        if [ ! -d "$SRC/$dir" ]; then
            warn "$SRC/$dir not found, skipping"
            continue
        fi
        extra=()
        # The dotfiles repo is handled separately so a fresh clone on this Mac
        # is never overwritten by the Mac Pro's older checkout.
        [ "$dir" = dev ] && extra=(--exclude /dotfiles)
        say "Copying $dir"
        run mkdir -p "$DEST/$dir"
        "${RSYNC[@]}" -u ${extra[@]+"${extra[@]}"} "$SRC/$dir/" "$DEST/$dir/"
    done
}

copy_dotfiles_repo() {
    [ -d "$SRC/dev/dotfiles" ] || return 0
    # Keep the Mac Pro checkout alongside: it may hold unpushed commits.
    say "Copying Mac Pro dotfiles checkout to dev/dotfiles.mac-pro (for reference)"
    run mkdir -p "$DEST/dev/dotfiles.mac-pro"
    $GO && "${RSYNC[@]}" -u "$SRC/dev/dotfiles/" "$DEST/dev/dotfiles.mac-pro/"

    if [ -d "$DOTFILES" ]; then
        return 0
    fi
    say "Installing dotfiles at $DOTFILES"
    if [ "$SCRIPT_REPO" != "$DOTFILES" ] && [ -d "$SCRIPT_REPO/.git" ]; then
        run rsync -a "$SCRIPT_REPO/" "$DOTFILES/"
    else
        run git clone "$DOTFILES_URL" "$DOTFILES"
    fi
}

copy_keep_existing() {
    local item
    for item in "${KEEP_EXISTING[@]}"; do
        [ -e "$SRC/$item" ] || continue
        say "Copying $item (existing files on this Mac are kept)"
        if [ -d "$SRC/$item" ]; then
            run mkdir -p "$DEST/$item"
            "${RSYNC[@]}" --ignore-existing --exclude config.for-new-mac \
                "$SRC/$item/" "$DEST/$item/"
        else
            "${RSYNC[@]}" --ignore-existing "$SRC/$item" "$DEST/"
        fi
    done
    if $GO && [ -d "$DEST/.ssh" ]; then
        chmod 700 "$DEST/.ssh"
        find "$DEST/.ssh" -type f ! -name '*.pub' ! -name 'known_hosts*' \
            ! -name config ! -name 'authorized_keys*' -exec chmod 600 {} +
    fi
}

# ~/.ssh/config: prefer the merged config (laptop + Mac Pro) that was left
# next to the Mac Pro's own as config.for-new-mac.
install_ssh_config() {
    local merged="$SRC/.ssh/config.for-new-mac" mine="$DEST/.ssh/config"
    [ -f "$merged" ] || return 0
    say "Installing merged ssh config"
    if [ ! -f "$mine" ] || cmp -s "$mine" "$SRC/.ssh/config" || cmp -s "$mine" "$merged"; then
        run cp -p "$merged" "$mine"
        run chmod 600 "$mine"
    else
        run cp -p "$merged" "$mine.merged"
        warn "$mine already exists and differs; merged version saved as config.merged"
    fi
    # Keys the config names that didn't come across (they live on the laptop).
    local key
    sed -n 's/^[[:space:]]*IdentityFile[[:space:]]*~\/\(.*\)$/\1/p' "$merged" | sort -u |
    while read -r key; do
        [ -f "$SRC/$key" ] || [ -f "$DEST/$key" ] ||
            warn "ssh config uses ~/$key, which is not on the Mac Pro; copy it from the laptop"
    done
}

copy_app_data() {
    local item
    # All or nothing: half of an app's data is worse than none.
    for item in "${APP_DATA[@]}"; do
        if [ -e "$DEST/$item" ]; then
            say "Skipping app data: $item already exists on this Mac"
            return 0
        fi
    done
    for item in "${APP_DATA[@]}"; do
        [ -d "$SRC/$item" ] || continue
        say "Copying $item"
        # macOS guards ~/Library/Group Containers: this needs Full Disk Access
        # for the terminal, so a refusal is reported, not fatal.
        run mkdir -p "$(dirname "$DEST/$item")"
        if $GO && ! rsync -a "$SRC/$item/" "$DEST/$item/"; then
            warn "Could not copy $item (give the terminal Full Disk Access and re-run)"
        fi
    done
}

# Keep the old preferences as an archive without applying any of them.
backup_settings() {
    local out="$DEST/$BACKUP_DIR"
    say "Archiving Mac Pro preferences to $BACKUP_DIR"
    run mkdir -p "$out"
    if [ -d "$SRC/Library/Preferences" ] && [ ! -f "$out/user-preferences.tgz" ]; then
        run tar -czf "$out/user-preferences.tgz" -C "$SRC/Library" Preferences
    fi
    if [ -d "$SYS_SRC/Library/Preferences" ] && [ ! -f "$out/system-preferences.tgz" ]; then
        run tar -czf "$out/system-preferences.tgz" -C "$SYS_SRC/Library" Preferences
    fi
    if $GO && [ -d "$SYS_SRC/Applications" ]; then
        ls "$SYS_SRC/Applications" > "$out/applications.txt"
    fi
}

copy_bash_history() {
    local old="$SRC/.bash_history" new="$DEST/.bash_history"
    [ -f "$old" ] || return 0
    say "Copying .bash_history"
    if [ ! -f "$new" ]; then
        run cp -p "$old" "$new"
    elif [ -f "$new.pre-mac-pro" ]; then
        echo "Already merged (found $new.pre-mac-pro), skipping"
    elif $GO; then
        # Older history first, so this Mac's recent commands stay at the end.
        cp -p "$new" "$new.pre-mac-pro"
        cat "$old" "$new.pre-mac-pro" > "$new"
        chmod 600 "$new"
        echo "Merged; previous file saved as $new.pre-mac-pro"
    else
        echo "would merge $old into $new"
    fi
}

copy_claude() {
    [ -d "$SRC/.claude" ] || return 0
    say "Copying .claude"
    run mkdir -p "$DEST/.claude"
    "${RSYNC[@]}" -u "$SRC/.claude/" "$DEST/.claude/"

    if [ -f "$SRC/.claude.json" ]; then
        if [ -f "$DEST/.claude.json" ]; then
            run cp -p "$SRC/.claude.json" "$DEST/.claude.json.mac-pro"
            echo ".claude.json already exists here; Mac Pro copy saved as .claude.json.mac-pro"
        else
            run cp -p "$SRC/.claude.json" "$DEST/.claude.json"
        fi
    fi

    # Claude Code files sessions under the project's path with every
    # non-alphanumeric character turned into "-". Re-file the Mac Pro sessions
    # under the new home path so they show up for the same projects here.
    local old_key new_key dir target
    old_key="$(printf '%s' "$SRC" | sed 's/[^A-Za-z0-9]/-/g')"
    new_key="$(printf '%s' "$DEST" | sed 's/[^A-Za-z0-9]/-/g')"
    [ "$old_key" = "$new_key" ] && return 0
    for dir in "$DEST/.claude/projects/$old_key"*; do
        [ -d "$dir" ] || continue
        target="$DEST/.claude/projects/$new_key${dir#"$DEST/.claude/projects/$old_key"}"
        if [ -e "$target" ]; then
            # Re-run: fold the fresh copy into the re-filed folder.
            run rsync -a -u "$dir/" "$target/"
            run rm -rf "$dir"
        else
            run mv "$dir" "$target"
        fi
    done
}

do_copy() {
    if [ ! -d "$SRC" ]; then
        echo "Source not found: $SRC" >&2
        echo "Attach the Mac Pro drives, or set SRC=/path/to/old/home" >&2
        exit 1
    fi
    if [ "$(cd "$SRC" && pwd -P)" = "$(cd "$DEST" && pwd -P)" ]; then
        echo "Source and destination are the same folder: $SRC" >&2
        exit 1
    fi
    if pgrep -xq 1Password; then
        warn "1Password is running. Quit it so its data can be put in place."
        if $GO && ! confirm "Continue anyway?"; then
            exit 1
        fi
    fi
    if pgrep -xq Dropbox; then
        warn "Dropbox is running. Quit it first so it doesn't sync mid-copy."
        if $GO && ! confirm "Continue anyway?"; then
            exit 1
        fi
    fi

    copy_dirs
    copy_dotfiles_repo
    copy_keep_existing
    install_ssh_config
    copy_app_data
    copy_bash_history
    copy_claude
    backup_settings
    run mkdir -p "$DEST/$INSTALLERS_DIR"
}

###############################################################################
# Setup                                                                       #
###############################################################################

do_setup() {
    if [ ! -d "$DOTFILES" ]; then
        echo "No dotfiles at $DOTFILES; run the copy step first." >&2
        exit 1
    fi

    say "Updating dotfiles"
    if ! git -C "$DOTFILES" pull --ff-only; then
        warn "Could not fast-forward $DOTFILES; using it as it is."
    fi

    # One sudo password for every step (tools.sh's installers, osx.sh, ...).
    source "$DOTFILES/setup/sudo_session.sh"

    local step
    for step in "${SETUP_STEPS[@]}"; do
        if [ ! -f "$DOTFILES/setup/$step" ]; then
            warn "setup/$step not found, skipping"
            continue
        fi
        # tools.sh may have just installed Homebrew; put it first on the PATH
        # the later steps inherit.
        if [ -x /opt/homebrew/bin/brew ]; then
            eval "$(/opt/homebrew/bin/brew shellenv)"
        fi
        if confirm "Run setup/$step?"; then
            # HOME is passed through so a DEST override applies here too.
            (cd "$DOTFILES/setup" && HOME="$DEST" bash "./$step") \
                || warn "setup/$step exited with an error"
        fi
    done
}

###############################################################################

echo "From: $SRC"
echo "To:   $DEST"
$GO || echo "DRY RUN: nothing will be changed. Re-run with --go to copy."

if $DO_COPY; then
    do_copy
fi

if $DO_SETUP; then
    if $GO; then
        do_setup
    else
        say "Setup steps that --go would offer: ${SETUP_STEPS[*]}"
    fi
fi

say "Done."
exit
}
