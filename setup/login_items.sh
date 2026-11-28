#!/usr/bin/env bash
# Open these apps at login (System Settings > General > Login Items).
# Apps already in the list are left alone. The first run asks to let the
# terminal control System Events.

LOGIN_ITEMS=(
    /Applications/LaunchBar.app
    /Applications/Slack.app
    /System/Applications/Utilities/Terminal.app
)

existing="$(osascript -e 'tell application "System Events" to get the path of every login item' 2>/dev/null)"

for app in "${LOGIN_ITEMS[@]}"; do
    name="$(basename "$app" .app)"
    if [ ! -d "$app" ]; then
        echo "Skipping $name: $app not found"
    elif [[ ", $existing, " == *", $app, "* || ", $existing, " == *", $app/, "* ]]; then
        echo "Already a login item: $name"
    elif osascript -e "tell application \"System Events\" to make login item at end with properties {path:\"$app\", hidden:false}" >/dev/null; then
        echo "Added login item: $name"
    else
        echo "Could not add $name (allow the terminal to control System Events in Privacy & Security > Automation)" >&2
    fi
done
