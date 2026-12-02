#!/usr/bin/env bash
# Keep big, re-downloadable caches and AI model data out of Time Machine.
#
#   setup/time_machine_exclusions.sh            exclude everything in EXCLUDE
#   setup/time_machine_exclusions.sh --status   show what is excluded, and sizes
#   setup/time_machine_exclusions.sh --remove   back these paths up again
#
# Safe to re-run; run it again after adding a path or installing a new tool.
#
# These are "sticky" exclusions: an extended attribute on the directory itself,
# so no sudo is needed and the exclusion follows a move or rename. It is lost
# if the directory is deleted and re-created, and a path that doesn't exist yet
# can't be marked: both are fixed by running this again. Sticky exclusions are
# not shown in System Settings > Time Machine > Options; use --status.
#
# ~/Library/Caches is not listed: Time Machine always skips it.

EXCLUDE=(
    # XDG cache. Mostly ~/.cache/huggingface, where ../ai keeps MLX model
    # weights (100+ GB); also uv, codex runtimes, selenium browsers.
    "$HOME/.cache"
    # vLLM + vllm-metal virtualenv; ../ai/mac/install.sh rebuilds it.
    "$HOME/.venv-vllm-metal"
    # Pythons installed by uv.
    "$HOME/.local/share/uv"
    # Model stores of other local-LLM tools, when they are installed.
    "$HOME/.ollama/models"
    "$HOME/.lmstudio/models"
)

ATTR=com.apple.metadata:com_apple_backup_excludeItem

# Read the attribute rather than `tmutil isexcluded`, which hung for minutes
# on ~/.cache here.
is_excluded() { xattr -p "$ATTR" "$1" >/dev/null 2>&1; }

mode="${1:-}"
case "$mode" in
    ""|--status|--remove) ;;
    *) echo "usage: $0 [--status|--remove]" >&2; exit 2 ;;
esac

# Created up front so a new Mac is covered before the first model download.
[ -n "$mode" ] || mkdir -p "$HOME/.cache"

failed=0
for path in "${EXCLUDE[@]}"; do
    name="~${path#"$HOME"}"
    if [ ! -e "$path" ]; then
        echo "Not there yet:      $name"
        continue
    fi
    case "$mode" in
        --status)
            if is_excluded "$path"; then state="Excluded:"; else state="BACKED UP:"; fi
            printf '%-19s %s (%s)\n' "$state" "$name" "$(du -sh "$path" 2>/dev/null | cut -f1)"
            ;;
        --remove)
            if ! is_excluded "$path"; then
                echo "Already backed up:  $name"
            elif tmutil removeexclusion "$path"; then
                echo "Backing up again:   $name"
            else
                failed=1
            fi
            ;;
        *)
            if is_excluded "$path"; then
                echo "Already excluded:   $name"
            elif tmutil addexclusion "$path" && is_excluded "$path"; then
                echo "Excluded:           $name"
            else
                echo "Could not exclude:  $name" >&2
                failed=1
            fi
            ;;
    esac
done
exit $failed
