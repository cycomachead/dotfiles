#!/usr/bin/env bash

# Originally from
# ~/.osx — http://mths.be/osx
# https://github.com/mathiasbynens/dotfiles/blob/main/.macos
#
# Checked against macOS 27 on a Mac Studio (2026-11). Settings that macOS no
# longer reads, or that only apply to laptops, have been removed.

cd "$(dirname "$0")"

# Ask for the administrator password once (reuses a session from a parent script)
source ./sudo_session.sh

###############################################################################
# General UI/UX                                                               #
###############################################################################

./set_hostname.sh

# Always show scrollbars
defaults write NSGlobalDomain AppleShowScrollBars -string "Always"
# Possible values: `WhenScrolling`, `Automatic` and `Always`

# Disable opening and closing window animations
defaults write NSGlobalDomain NSAutomaticWindowAnimationsEnabled -bool false

# Increase window resize speed for Cocoa applications
defaults write NSGlobalDomain NSWindowResizeTime -float 0.001

# Expand save panel by default
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true

# Expand print panel by default
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint -bool true

# Save to disk (not to iCloud) by default
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false

# Automatically quit printer app once the print jobs complete
defaults write com.apple.print.PrintingPrefs "Quit When Finished" -bool true

# Set sidebar icon size to medium
defaults write NSGlobalDomain NSTableViewDefaultSizeMode -int 2


# Disable auto brightness settings
# TODO

# Reveal IP address, hostname, OS version, etc. when clicking the clock
# in the login window
sudo defaults write /Library/Preferences/com.apple.loginwindow AdminHostInfo HostName

defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint2 -bool true


###############################################################################
# Trackpad, mouse, keyboard, Bluetooth accessories, and input                 #
###############################################################################

# Trackpad: tap to click off (press to click), as on the Mac Pro
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool false
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool false
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 0
defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 0

# Trackpad: swipe between pages with three fingers
# defaults write NSGlobalDomain AppleEnableSwipeNavigateWithScrolls -bool true
# defaults -currentHost write NSGlobalDomain com.apple.trackpad.threeFingerHorizSwipeGesture -int 1
# defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadThreeFingerHorizSwipeGesture -int 1

# Enable full keyboard access for all controls
# (e.g. enable Tab in modal dialogs)
defaults write NSGlobalDomain AppleKeyboardUIMode -int 3

###############################################################################
# Screen                                                                      #
###############################################################################

# Require password immediately after sleep or screen saver begins
defaults write com.apple.screensaver askForPassword -int 1
defaults write com.apple.screensaver askForPasswordDelay -int 0

# Save screenshots to the desktop
defaults write com.apple.screencapture location -string "$HOME/Desktop"

# Save screenshots in PNG format (other options: BMP, GIF, JPG, PDF, TIFF)
defaults write com.apple.screencapture type -string "png"

# Disable shadow in screenshots
defaults write com.apple.screencapture disable-shadow -bool true

sudo defaults write /Library/Preferences/com.apple.loginwindow showInputMenu -bool true


###############################################################################
# Energy saving                                                               #
###############################################################################

# Restart automatically on power loss
sudo pmset -a autorestart 1

# Restart automatically if the computer freezes (needs Full Disk Access for
# the terminal on recent macOS; harmless if refused)
sudo systemsetup -setrestartfreeze on 2>/dev/null ||
    echo "Skipped restart-on-freeze (give the terminal Full Disk Access to set it)"

# Sleep the display after 15 minutes; never sleep the machine itself.
# (A Mac Studio has no lid, battery, standby delay or hibernation setting.)
sudo pmset -a displaysleep 15
sudo pmset -a sleep 0

###############################################################################
# TextEdit   (Controls QuickLook Settings too...)                             #
###############################################################################
defaults write com.apple.TextEdit NSFixedPitchFont -string "Source Code Pro Light"
defaults write com.apple.TextEdit NSFixedPitchFontSize -string "24"

###############################################################################
# UA Settings                                                                 #
###############################################################################

# Use scroll gesture with the Ctrl (^) modifier key to zoom
defaults write com.apple.universalaccess closeViewScrollWheelToggle -bool true
defaults write com.apple.universalaccess HIDScrollZoomModifierMask -int 262144

# DO NOT the keyboard focus while zoomed in
defaults write com.apple.universalaccess closeViewZoomFollowsFocus -bool false

# TODO THESE DO NOT WORK.
defaults write com.apple.universalaccess closeViewFarPoint -int 1
defaults write com.apple.universalaccess closeViewHotkeysEnabled -int 1
defaults write com.apple.universalaccess closeViewNearPoint -float 2.246111
defaults write com.apple.universalaccess closeViewPanningMode -int 2
defaults write com.apple.universalaccess closeViewScrollWheelToggle -int 1
defaults write com.apple.universalaccess closeViewSmoothImages -int 1
defaults write com.apple.universalaccess closeViewWindowMode -int 1
defaults write com.apple.universalaccess closeViewZoomFactor -float 1.53
defaults write com.apple.universalaccess closeViewZoomMode -int 0
# Hover Text on; hold Option (not Command) to show it. hoverTextModifier is
# the menu choice in Settings, not a key mask: 1 = Option (read back after
# picking Option in System Settings on macOS 27).
defaults write com.apple.universalaccess hoverTextEnabled -bool true
defaults write com.apple.universalaccess hoverTextModifier -int 1
defaults write com.apple.universalaccess mouseDriverCursorSize -float 2.56

###############################################################################
# Finder                                                                      #
###############################################################################

# Finder: disable window animations and Get Info animations
defaults write com.apple.finder DisableAllAnimations -bool true

# Finder: show hidden files by default
defaults write com.apple.finder AppleShowAllFiles -bool true

# Finder: show all filename extensions
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Finder: show status bar
defaults write com.apple.finder ShowStatusBar -bool true

# Finder: show path bar
defaults write com.apple.finder ShowPathbar -bool true

# Hide the Desktop
defaults write com.apple.finder CreateDesktop -bool false

# Disable the warning when changing a file extension
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false

# Enable spring loading for directories
defaults write NSGlobalDomain com.apple.springing.enabled -bool true

# Remove the spring loading delay for directories
defaults write NSGlobalDomain com.apple.springing.delay -float 0

# Avoid creating .DS_Store files on network volumes
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true

# Disable disk image verification
defaults write com.apple.frameworks.diskimages skip-verify -bool true
defaults write com.apple.frameworks.diskimages skip-verify-locked -bool true
defaults write com.apple.frameworks.diskimages skip-verify-remote -bool true


# Use list view in all Finder windows by default
# Four-letter codes for the other view modes: `icnv`, `clmv`, `Flwv`
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
defaults write com.apple.finder FXPreferredSearchViewStyle -string "Nlsv"
defaults write com.apple.finder SearchRecentsSavedViewStyle -string "Nlsv"

# List view: 18pt text and calculate all sizes.
# The View Options dialog stops at 16pt, but Finder honours larger values.
# The settings are nested dictionaries, which `defaults write` can't reach, so
# export the domain, edit it with PlistBuddy and import it back (going through
# cfprefsd, rather than editing the plist file underneath it).
# StandardViewSettings is what "Use as Defaults" writes; the others are the
# windows that keep their own settings (Computer, Trash, packages, Recents).
finder_plist="$(mktemp -t finder-defaults)"
defaults export com.apple.finder "$finder_plist"
for view in StandardViewSettings ComputerViewSettings TrashViewSettings PackageViewSettings SearchRecentsViewSettings; do
	for list in ListViewSettings ExtendedListViewSettingsV2; do
		for setting in "textSize integer 18" "calculateAllSizes bool true"; do
			set -- $setting
			/usr/libexec/PlistBuddy -c "Set :$view:$list:$1 $3" "$finder_plist" 2>/dev/null ||
				/usr/libexec/PlistBuddy -c "Add :$view:$list:$1 $2 $3" "$finder_plist"
		done
	done
done
defaults import com.apple.finder "$finder_plist"
rm -f "$finder_plist"

# New window location; must specify a full path.
defaults write com.apple.finder NewWindowTarget -string "PfDe"
defaults write com.apple.finder NewWindowTargetPath -string "file://$HOME/Desktop/"

# Change AirDrop Downloads location to Desktop
# TODO -- Currently not possible.

# Enable AirDrop over Ethernet and on unsupported Macs running Lion
defaults write com.apple.NetworkBrowser BrowseAllInterfaces -bool true

# hide tags in finder by default
defaults write com.apple.finder SidebarTagsSctionDisclosedState -int 0

# Show the ~/Library folder
chflags nohidden ~/Library
xattr -d com.apple.FinderInfo ~/Library 2>/dev/null || true

# Show the /Volumes folder
sudo chflags nohidden /Volumes

# Expand the following File Info panes:
# “General”, “Open with”, and “Sharing & Permissions”
defaults write com.apple.finder FXInfoPanesExpanded -dict \
	General -bool true \
	OpenWith -bool true \
	Privileges -bool true

###############################################################################
# Dock and Mission Control                                            #
###############################################################################

# Enable highlight hover effect for the grid view of a stack (Dock)
defaults write com.apple.dock mouse-over-hilite-stack -bool true

# Set the icon size of Dock items to 32 pixels
defaults write com.apple.dock tilesize -int 32

# Enable Magnification
defaults write com.apple.dock magnification -int 1

# Enable spring loading for all Dock items
defaults write com.apple.dock enable-spring-load-actions-on-all-items -bool true

# Show indicator lights for open applications in the Dock
defaults write com.apple.dock show-process-indicators -bool true

# TODO: Add applications to the dock?

# Don’t animate opening applications from the Dock
defaults write com.apple.dock launchanim -bool false

# Speed up Mission Control animations
defaults write com.apple.dock expose-animation-duration -float 0

# Don’t automatically rearrange Spaces based on most recent use
defaults write com.apple.dock mru-spaces -bool false

# Remove the auto-hiding Dock delay
defaults write com.apple.dock autohide-delay -float 0

# Remove the animation when hiding/showing the Dock
defaults write com.apple.dock autohide-time-modifier -float 0

# Automatically hide and show the Dock
defaults write com.apple.dock autohide -bool true

# Make Dock icons of hidden applications translucent
defaults write com.apple.dock showhidden -bool true

###############################################################################
# Safari & WebKit                                                             #
###############################################################################

# Safari is sandboxed; these land in its container's preferences. Quit Safari
# first (this script kills it at the end) or it may save over them.

# No Develop menu / web developer features, but the hidden Debug menu on.
# Newer Safari also keeps WebKitPreferences.developerExtrasEnabled and turns
# "Show features for web developers" back on at launch from it.
defaults write com.apple.Safari IncludeDevelopMenu -bool false
defaults write com.apple.Safari "WebKitPreferences.developerExtrasEnabled" -bool false
defaults write com.apple.Safari WebKitDeveloperExtrasEnabledPreferenceKey -bool false
defaults write com.apple.Safari "com.apple.Safari.ContentPageGroupIdentifier.WebKit2DeveloperExtrasEnabled" -bool false
defaults write com.apple.Safari IncludeInternalDebugMenu -bool true
# Always show the tab bar, the Favorites (bookmarks) bar and the status bar
defaults write com.apple.Safari AlwaysShowTabBar -bool true
defaults write com.apple.Safari ShowFavoritesBar-v2 -bool true
defaults write com.apple.Safari ShowFavoritesBar -bool true
defaults write com.apple.Safari ShowOverlayStatusBar -bool true
# Cmd-1 through Cmd-9 open Favorites, not tabs
defaults write com.apple.Safari Command1Through9SwitchesTabs -bool false
# Don't tint the tab bar with the page's color ("Show color in tab bar" off)
defaults write com.apple.Safari NeverUseBackgroundColorInToolbar -bool true
# Personal prefs: full URL, icons in tabs, downloads to ~/Desktop
defaults write com.apple.Safari ShowFullURLInSmartSearchField -bool true
defaults write com.apple.Safari ShowIconsInTabs -bool true
defaults write com.apple.Safari DownloadsPath -string "$HOME/Desktop"
# Keep the downloads list until cleared by hand; never open "safe" downloads
defaults write com.apple.Safari DownloadsClearingPolicy -int 0
defaults write com.apple.Safari AutoOpenSafeDownloads -bool false
# Reopen last session's windows; blank homepage
defaults write com.apple.Safari AlwaysRestoreSessionAtLaunch -bool true
defaults write com.apple.Safari HomePage -string ""
# Search: no Safari Suggestions, Quick Website Search or Top Hit preloading
defaults write com.apple.Safari UniversalSearchEnabled -bool false
defaults write com.apple.Safari WebsiteSpecificSearchEnabled -bool false
defaults write com.apple.Safari PreloadTopHit -bool false
# Tab highlights each item on a webpage (links too)
defaults write com.apple.Safari "WebKitPreferences.tabFocusesLinks" -bool true
defaults write com.apple.Safari WebKitTabToLinksPreferenceKey -bool true
# (app-preferences/safari.plist is the Mac Pro's full Safari dump, kept for
# reference; importing it would replace all of Safari's current settings.)

###############################################################################
# Terminal                                                                    #
###############################################################################

# Default theme: a copy of macOS's Clear Dark with Source Code Pro 22pt. The
# font is a Homebrew cask that tools.sh installs after this script; relaunch
# Terminal once it's there. Opening the file imports the theme and opens a
# window; skip that if it's already there, so re-runs don't import it again.
# To re-import an edited file, delete the theme in Terminal first.
terminal_theme="Michael Clear Dark"
if ! defaults export com.apple.Terminal - | plutil -extract "Window Settings.$terminal_theme" xml1 -o /dev/null - > /dev/null 2>&1; then
    open -a Terminal "../apps/$terminal_theme.terminal"
    sleep 2 # Wait for Terminal to load the theme
fi
defaults write com.apple.Terminal "Default Window Settings" -string "$terminal_theme"
defaults write com.apple.Terminal "Startup Window Settings" -string "$terminal_theme"
# Also tell the running Terminal, which can otherwise write its old choice back
osascript > /dev/null <<EOT || echo "Could not set the theme in the running Terminal; relaunch it"
tell application "Terminal"
    set default settings to settings set "$terminal_theme"
    set startup settings to settings set "$terminal_theme"
end tell
EOT

###############################################################################
# Time Machine                                                                #
###############################################################################

# Prevent Time Machine from prompting to use new hard drives as backup volume
defaults write com.apple.TimeMachine DoNotOfferNewDisksForBackup -bool true

# Add exclusions

###############################################################################
#      Address Book, Dashboard, iCal, TextEdit, and Disk Utility              #
###############################################################################

# Use plain text mode for new TextEdit documents
defaults write com.apple.TextEdit RichText -int 0

# Open and save files as UTF-8 in TextEdit
defaults write com.apple.TextEdit PlainTextEncoding -int 4
defaults write com.apple.TextEdit PlainTextEncodingForWrite -int 4

###############################################################################
# Menu bar                                                                    #
###############################################################################

## Menu Bar Spacing
defaults -currentHost write -globalDomain NSStatusItemSpacing -int 10
defaults -currentHost write -globalDomain NSStatusItemSelectionPadding -int 10

# To uset:
# defaults -currentHost delete -globalDomain NSStatusItemSpacing
# defaults -currentHost delete -globalDomain NSStatusItemSelectionPadding

# Hide the Spotlight and Siri menu bar items (LaunchBar replaces both)
defaults -currentHost write com.apple.Spotlight MenuItemHidden -int 1
defaults write com.apple.Siri StatusMenuVisible -bool false

###############################################################################
# LaunchBar                                                                   #
###############################################################################

# No Dock icon (it lives in the menu bar). Applies on LaunchBar's next launch.
defaults write at.obdev.LaunchBar ShowDockIcon -bool false

###############################################################################
# Kill affected applications                                                  #
###############################################################################

# Terminal is left running: this script is probably running in it.
for app in "Calendar" "Contacts" "ControlCenter" "Dock" "Finder" "Mail" "Safari" "SystemUIServer"; do
	killall "$app" > /dev/null 2>&1
done
echo "Done. Some of these changes need a logout/restart (Terminal: a relaunch) to take effect."
