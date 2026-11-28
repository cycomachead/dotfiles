#!/usr/bin/env bash

# Fetch the installers Homebrew can't provide (Blackmagic, Canon PRO-1100, ...)
# into ~/dev/installers. The list lives in installers.txt, one per line:
#
#   direct | Name | https://.../file.dmg     downloaded here
#   page   | Name | https://.../support      needs a click-through; opened for you
#
# Safe to re-run: files already downloaded are skipped.

DIR="${INSTALLERS_DIR:-$HOME/dev/installers}"
LIST="${INSTALLERS_LIST:-$(dirname "$0")/installers.txt}"

trim() { printf '%s' "$1" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//'; }

mkdir -p "$DIR"
pages=()
while IFS='|' read -r kind name url; do
    kind="$(trim "$kind")"; name="$(trim "$name")"; url="$(trim "$url")"
    case "$kind" in
        ''|'#'*) continue ;;
        direct)
            file="$DIR/$(basename "${url%%\?*}")"
            if [ -f "$file" ]; then
                echo "Have $name"
            else
                echo "Downloading $name"
                if curl -fL --retry 2 --progress-bar -o "$file.part" "$url"; then
                    mv "$file.part" "$file"
                else
                    rm -f "$file.part"
                    echo "FAILED: $name ($url)" >&2
                fi
            fi ;;
        page) pages+=("$name|$url") ;;
        *) echo "installers.txt: unknown kind '$kind' for $name" >&2 ;;
    esac
done < "$LIST"

if [ ${#pages[@]} -gt 0 ]; then
    echo
    echo "These need downloading by hand (save them to $DIR):"
    for entry in "${pages[@]}"; do
        printf '  %-34s %s\n' "${entry%%|*}" "${entry#*|}"
    done
    read -r -p "Open those pages in the browser now? [y/N] " reply
    if [[ "$reply" =~ ^[Yy] ]]; then
        # Open each distinct page once.
        printf '%s\n' "${pages[@]}" | sed 's/^[^|]*|//' | sort -u | while read -r url; do
            open "$url"
        done
    fi
fi

echo "Installers folder: $DIR"
