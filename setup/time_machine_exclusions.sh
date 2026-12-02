#!/usr/bin/env bash
# Keep big, re-downloadable caches and AI model data out of Time Machine.
#
#   setup/time_machine_exclusions.sh            exclude everything in EXCLUDE (sudo)
#   setup/time_machine_exclusions.sh --status   show what is excluded, and sizes
#   setup/time_machine_exclusions.sh --remove   back these paths up again (sudo)
#
# Safe to re-run; run it again after adding a path to EXCLUDE.
#
# These are fixed-path exclusions (tmutil addexclusion -p): they are stored in
# /Library/Preferences/com.apple.TimeMachine.plist (SkipPaths), are listed in
# System Settings > Time Machine > Options, and work for folders that don't
# exist yet, so model stores are covered before a tool is ever installed.
# A folder that is moved or renamed is backed up again under its new path.
#
# Earlier versions set "sticky" exclusions (an xattr on the folder, not shown in
# Settings); running this removes those so only one kind is in use.
#
# ~/Library/Caches is not listed: Time Machine always skips it.
# External drives need nothing here: Time Machine only backs up the startup disk
# unless a drive is added in Settings.

EXCLUDE=(
    # XDG cache. Mostly ~/.cache/huggingface, where ../ai keeps MLX model
    # weights (100+ GB); also uv, codex runtimes, selenium browsers.
    "$HOME/.cache"
    # vLLM + vllm-metal virtualenv; ../ai/mac/install.sh rebuilds it.
    "$HOME/.venv-vllm-metal"
    # Pythons installed by uv.
    "$HOME/.local/share/uv"
    # Model stores of other local-LLM tools, whether or not they are installed.
    "$HOME/.ollama/models"
    "$HOME/.lmstudio/models"
    # Claude desktop app's VM image (~10 GB once its VM features are used).
    "$HOME/Library/Application Support/Claude/vm_bundles"
    # Docker VMs. They also hold container volumes: dump any database that
    # lives only in Docker to a normal folder if it needs backing up.
    "$HOME/Library/Containers/com.docker.docker/Data/vms"
    "$HOME/.orbstack"
    "$HOME/.colima"
    "$HOME/.lima"
    # Xcode build products and simulator / device caches.
    "$HOME/Library/Developer/Xcode/DerivedData"
    "$HOME/Library/Developer/CoreSimulator/Caches"
    "$HOME/Library/Developer/Xcode/iOS DeviceSupport"
    # Backblaze restore app's working files (restores in progress).
    "$HOME/Library/Application Support/BackblazeRestore"
)
# Not listed on purpose: UTM / Parallels VMs (usually real machines with data).

PREFS=/Library/Preferences/com.apple.TimeMachine
STICKY=com.apple.metadata:com_apple_backup_excludeItem

# Paths in SkipPaths, one per line.
skip_paths() { defaults read "$PREFS" SkipPaths 2>/dev/null | sed -n 's/^ *"\(.*\)",\{0,1\}$/\1/p'; }
is_excluded() { skip_paths | grep -Fxq "$1"; }
has_sticky() { xattr -p "$STICKY" "$1" >/dev/null 2>&1; }

mode="${1:-}"
case "$mode" in
    ""|--status|--remove) ;;
    *) echo "usage: $0 [--status|--remove]" >&2; exit 2 ;;
esac

failed=0
for path in "${EXCLUDE[@]}"; do
    name="~${path#"$HOME"}"
    case "$mode" in
        --status)
            if is_excluded "$path"; then state="Excluded:"; else state="BACKED UP:"; fi
            if [ -e "$path" ]; then size="$(du -sh "$path" 2>/dev/null | cut -f1)"; else size="not there yet"; fi
            printf '%-12s %s (%s)\n' "$state" "$name" "$size"
            ;;
        --remove)
            has_sticky "$path" && tmutil removeexclusion "$path"
            if ! is_excluded "$path"; then
                echo "Already backed up:  $name"
            elif sudo tmutil removeexclusion -p "$path"; then
                echo "Backing up again:   $name"
            else
                failed=1
            fi
            ;;
        *)
            if is_excluded "$path"; then
                echo "Already excluded:   $name"
            elif sudo tmutil addexclusion -p "$path" && is_excluded "$path"; then
                echo "Excluded:           $name"
            else
                echo "Could not exclude:  $name" >&2
                failed=1
                continue
            fi
            # Drop the old sticky exclusion; the fixed path now covers it.
            has_sticky "$path" && tmutil removeexclusion "$path"
            ;;
    esac
done
exit $failed
