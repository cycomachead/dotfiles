# Set computer name (as done via System Preferences → Sharing)
CURRENT="$(scutil --get ComputerName)"
read -r -p "Hostname [$CURRENT, Enter to keep]: " NEW_HOSTNAME
[ -z "$NEW_HOSTNAME" ] && exit 0
SAFE_HOSTNAME=${NEW_HOSTNAME// /-}
sudo scutil --set ComputerName "${NEW_HOSTNAME}"
sudo scutil --set HostName "${NEW_HOSTNAME}"
sudo scutil --set LocalHostName "${SAFE_HOSTNAME}"
sudo defaults write /Library/Preferences/SystemConfiguration/com.apple.smb.server NetBIOSName -string "${SAFE_HOSTNAME}"