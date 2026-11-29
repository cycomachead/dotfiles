# Safari settings (macOS 27 / Safari 27)

Every Safari preference key found in Safari's own frameworks, grouped by what it does.
Safari is sandboxed, so these live in
`~/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari.plist`.
`defaults write com.apple.Safari <key> ...` still reaches that file. Quit Safari first, or it may save over the change.

- **Studio**: value on the Mac Studio (2026-11-28). **Mac Pro**: value on the old Mac Pro. Blank = not set (Safari's default).
- A description marked *(inferred)* is a guess from the key's name; Apple doesn't document these. The rest are known keys, most of them matching a control in Safari's settings. I haven't tested each one here.
- Keys starting with `Debug` are Apple's internal switches. Many are only read with the Debug menu on, or only in internal builds.
- Some short key names can't be read from Safari's Swift code this way, so a few keys may be missing.
- `apps/safari-identifiers.txt` is the raw list of all ~6,000 camelCase names pulled from Safari's frameworks (with `dyld_info -section __TEXT __cstring`), for searching beyond this file.
- `setup/osx.sh` sets the ones marked in its Safari section; `apps/safari.plist` is the Mac Pro's full dump.

## Windows, tabs and the tab bar

| Key | What it does | Studio | Mac Pro |
|---|---|---|---|
| `AlwaysShowTabBar` | Show the tab bar even with one tab open. | `true` | `true` |
| `ShowStandaloneTabBar` | Tab layout: true = Separate (tab bar below the address bar), false = Compact. |  |  |
| `EnableNarrowTabs` | Narrower tabs in the Separate layout. *(inferred)* | `true` | `false` |
| `ShowIconsInTabs` | Show website icons in tabs. | `true` |  |
| `NeverUseBackgroundColorInToolbar` | true = "Show color in tab bar" off. | `true` | `true` |
| `NeverUseDarkColorInLightModeToolbar` | Never tint the toolbar dark while in Light Mode. *(inferred)* |  |  |
| `NeverUseLightColorInDarkModeToolbar` | Never tint the toolbar light while in Dark Mode. *(inferred)* |  |  |
| `Command1Through9SwitchesTabs` | Cmd-1..9 switch tabs (true) or open Favorites (false). | `false` | `false` |
| `OpenNewTabsInFront` | Make new tabs active when opened (Cmd-click opens in front). |  |  |
| `CloseTabsAutomatically` | Close tabs after a day/week/month (0 = manually). |  |  |
| `AlwaysRestoreSessionAtLaunch` | Reopen last session's windows at launch. | `true` | `true` |
| `OpenPrivateWindowWhenNotRestoringSessionAtLaunch` | "Safari opens with: A new private window". |  | `false` |
| `ShowSidebarInNewWindows` | Open new windows with the sidebar showing. |  | `false` |
| `ShowSidebarInTopSites` | Sidebar visibility on the Start Page. *(inferred)* | `false` | `false` |
| `PrefersReadingListSidebarVisible` | Sidebar opens on Reading List rather than bookmarks. *(inferred)* |  |  |
| `AutoTabClusteringEnabled` | Automatically group related tabs. *(inferred)* |  |  |
| `AutoTabClusteringImmediateModeEnabled` | Group tabs as soon as they open rather than in batches. *(inferred)* |  |  |
| `AutoTabClusteringCoalescingInterval` | Seconds to wait before grouping new tabs. *(inferred)* |  |  |
| `AutoTabClusteringMaxCoalescingInterval` | Longest wait before grouping new tabs. *(inferred)* |  |  |
| `AutoTabClusteringCoalescingTabThreshold` | Number of new tabs that triggers grouping. *(inferred)* |  |  |
| `EnablePageClusteringExperiment` | Experimental page clustering. *(inferred)* |  |  |
| `EnableNonSemanticTabClusterFromNoises` | Experimental tab grouping heuristic. *(inferred)* |  |  |
| `EnableClusteringSync` | Sync tab groupings over iCloud. *(inferred)* |  |  |

## Toolbar, address bar and bars

| Key | What it does | Studio | Mac Pro |
|---|---|---|---|
| `ShowFullURLInSmartSearchField` | Show the full website address. | `true` | `true` |
| `ShowFavoritesBar-v2` | Show the Favorites (bookmarks) bar. | `true` | `true` |
| `ShowFavoritesBar` | Older name for the Favorites bar setting. | `true` |  |
| `ShowIconsInFavoritesBar` | Website icons on Favorites bar items. *(inferred)* |  |  |
| `ShowFavoritesUnderSmartSearchField` | Show Favorites when you click the address field. |  |  |
| `ShowOverlayStatusBar` | Show the status bar (link URL on hover). | `true` |  |
| `ShowStatusBar` | Older name for the status bar setting. |  |  |
| `ShowStatusBarInFullScreen` | Keep the status bar in full screen. *(inferred)* |  |  |
| `AutoShowToolbarInFullScreen` | Always show the toolbar in full screen. |  |  |
| `HideToolbarTrackerCount` | Hide the tracker count in the Privacy Report toolbar button. *(inferred)* |  |  |
| `OrderedToolbarItemIdentifiers` | The toolbar's items, as customized (View > Customize Toolbar). |  |  |
| `UserRemovedToolbarItemIdentifiers` | Toolbar items you removed. |  |  |
| `EnableMenuBarExtra` | A Safari menu bar extra (status item). *(inferred)* |  |  |

## Start Page

Each Start Page section toggle in the Start Page's customize menu.

| Key | What it does | Studio | Mac Pro |
|---|---|---|---|
| `ShowStartPageFavorites` | Favorites. |  |  |
| `ShowStartPageFrequentlyVisitedSites` | Frequently Visited. |  |  |
| `HideFrequentlyVisitedSites` | Older switch for Frequently Visited. *(inferred)* |  |  |
| `ShowStartPagePrivacyReport` | Privacy Report. |  |  |
| `ShowStartPageSiriSuggestions` | Siri Suggestions. |  |  |
| `ShowStartPageSuggestions` | Suggestions. |  |  |
| `ShowStartPageReadingList` | Reading List. |  |  |
| `ShowStartPageRecentlyClosedTabs` | Recently Closed Tabs. |  |  |
| `ShowStartPageCloudTabs` | iCloud Tabs. |  |  |
| `ShowStartPageHighlights` | Shared with You / Highlights. |  |  |
| `ShowStartPageResumeBrowsing` | Resume browsing (pick up recent pages). *(inferred)* |  |  |
| `ShowStartPageTabGroupFavorites` | Tab Group Favorites. |  |  |
| `ShowStartPageBackgroundImage` | Background image. |  |  |
| `ShowBackgroundImageInFavorites` | Background image behind the Favorites popover. *(inferred)* | `false` | `false` |
| `ShowCloudTabsInFavorites` | iCloud Tabs in the Favorites popover. *(inferred)* |  |  |
| `ShowHighlightsInFavorites` | Highlights in the Favorites popover. *(inferred)* |  |  |
| `ShowPrivacyReportInFavorites` | Privacy Report in the Favorites popover. *(inferred)* |  |  |
| `ShowReadingListInFavorites` | Reading List in the Favorites popover. *(inferred)* |  |  |
| `ShowPrivacyReport` | Privacy Report anywhere it appears. *(inferred)* |  |  |
| `ShowRecentlyClosedTabsPreferenceKey` | Recently Closed Tabs section. *(inferred)* |  |  |
| `ShowTabGroupFavoritesPreferenceKey` | Tab Group Favorites section. *(inferred)* |  |  |
| `ShowSiriSuggestionsPreference` | Siri Suggestions section. *(inferred)* |  |  |
| `StartPageSections` | Order and visibility of the sections. | `<bytes>` | `<bytes>` |
| `CustomizeStartPage` | Start Page customization state. *(inferred)* |  |  |
| `HomePage` | Homepage URL ("" = blank). | `''` | `''` |
| `NewTabPageLastModified` | Internal timestamp. | `<datetime>` | `<datetime>` |

## Search

| Key | What it does | Studio | Mac Pro |
|---|---|---|---|
| `UniversalSearchEnabled` | Safari Suggestions in the address bar. |  |  |
| `SuppressSearchSuggestions` | Turn off search engine suggestions. |  |  |
| `WebsiteSpecificSearchEnabled` | Quick Website Search. |  |  |
| `PreloadTopHit` | Preload Top Hit in the background. |  |  |
| `ShowFavorites` | Show Favorites in the address bar's suggestion list. *(inferred)* |  |  |
| `PrivateSearchEngineUsesNormalSearchEngineToggle` | Private windows use the same search engine as normal ones. |  |  |
| `RecentWebSearches` | Your recent searches. | `<list>` | `<list>` |
| `UsesSearchTermsFromFragment` | Read search terms from a URL's #fragment. *(inferred)* |  |  |
| `EnableCompletionListRedesignKey` | Newer suggestion list design. *(inferred)* |  |  |
| `EnableCompletionListInSafariHistoryUtility` | Suggestion list in the history utility. *(inferred)* |  |  |
| `IncludeCompletionListImagesInAccessibility` | Expose suggestion images to VoiceOver. *(inferred)* |  |  |
| `SearchProviderIdentifierMigratedToSystemPreference` | The search engine now comes from a system-wide setting. | `true` | `true` |

## Downloads

| Key | What it does | Studio | Mac Pro |
|---|---|---|---|
| `DownloadsPath` | Where downloads are saved. | `'/Users/michael/Desktop'` |  |
| `AlwaysPromptForDownloadFolder` | Ask where to save each download. |  |  |
| `DownloadsClearingPolicy` | Remove download list items: 0 = manually, 1 = when Safari quits, 2 = after one day. |  |  |
| `AutoOpenSafeDownloads` | Open "safe" files (PDFs, images, zips) after downloading. | `false` | `false` |
| `ShowSaveWebpageWithMetadataUI` | Extra options in the Save As dialog. *(inferred)* |  |  |

## AutoFill and passwords

| Key | What it does | Studio | Mac Pro |
|---|---|---|---|
| `AutoFillFromAddressBook` | AutoFill: info from your contacts. | `false` | `true` |
| `AutoFillPasswords` | AutoFill: user names and passwords. | `false` | `true` |
| `AutoFillPasswordsInSafari` | Newer name for the password AutoFill setting. *(inferred)* |  |  |
| `AutoFillCreditCardData` | AutoFill: credit cards. | `false` |  |
| `AutoFillMiscellaneousForms` | AutoFill: other forms. | `false` | `true` |
| `AutoFillFromiCloudKeychain` | Fill from iCloud Keychain. *(inferred)* |  |  |
| `EnableAutomaticStrongPasswords` | Suggest strong passwords for new accounts. *(inferred)* |  |  |
| `AutomaticPasswords` | Automatic strong password state. *(inferred)* |  |  |
| `AutomaticPasswordChange` | Automatic password upgrades on supported sites. *(inferred)* |  |  |
| `AllowAutomaticPasskeyUpgrades` | Let sites upgrade an account to a passkey automatically. *(inferred)* |  |  |
| `PreferredCredentialProviderForSaving` | Password manager new passwords are saved to. *(inferred)* |  |  |
| `ShowServiceNamesInPasswords` | Show service names in the password list. *(inferred)* |  |  |
| `EnableCrossFrameAutoFill` | AutoFill across frames on a page. *(inferred)* |  |  |
| `EnableKeychainCardsInWallet` | Use Wallet cards for card AutoFill. *(inferred)* |  |  |
| `DisableKeychainCloudSync` | Stop syncing saved passwords. *(inferred)* |  |  |
| `AutoFillAuthentication` | Require Touch ID or a password before AutoFill. *(inferred)* |  |  |
| `AllowInsecureInput` | Allow typing in insecure password fields. *(inferred)* |  |  |
| `DebugAllowCreditCardAutoFillOnInsecureSites` | Debug: card AutoFill on http:// pages. *(inferred)* |  |  |
| `DebugSkipCreditCardValidation` | Debug: skip card number validation. *(inferred)* |  |  |
| `DebugAutoFillConsoleLoggingEnabled` | Debug: log AutoFill decisions to the console. *(inferred)* |  |  |
| `DebugGeneratedPasswordsExpirationTimeInMinutes` | Debug: how long unused generated passwords are kept. *(inferred)* |  |  |
| `DebugPasswordManagerRecentlyDeletedRecoveryWindowInMinutes` | Debug: how long Recently Deleted passwords are kept. *(inferred)* |  |  |
| `DebugOverridePasswordGenerationIsDisallowedByRequirements` | Debug: generate passwords even if site rules forbid it. *(inferred)* |  |  |
| `DebugOverrideOneTimeCodeFillingMechanism` | Debug: how one-time codes are filled. *(inferred)* |  |  |
| `DebugUseReducedLockoutGracePeriod` | Debug: shorter lock-out after failed unlocks. *(inferred)* |  |  |
| `EnablePasswordManagerDemoMode` | Demo mode for the password manager. *(inferred)* |  |  |
| `EnablePasswordsFuzzySearch` | Fuzzy search in the password list. *(inferred)* |  |  |
| `EnablePasswordsFuzzySearchSubstringShouldMatchLexicon` | Fuzzy search tuning. *(inferred)* |  |  |
| `EnablePasswordsEvaluationsCaching` | Cache password strength checks. *(inferred)* |  |  |
| `ShowPasswordBreachNotificationsInStartPage` | Breached-password warnings on the Start Page. *(inferred)* |  |  |

## Privacy and security

| Key | What it does | Studio | Mac Pro |
|---|---|---|---|
| `BlockStoragePolicy` | Cookie blocking (older key): 1 = block from third parties. |  | `1` |
| `WebKitPreferences.storageBlockingPolicy` | Cookie and storage blocking policy. |  | `0` |
| `WebKitStorageBlockingPolicy` | Older name for the cookie blocking policy. |  |  |
| `WebKit2StorageBlockingPolicy` | Older name for the cookie blocking policy. |  |  |
| `EnableEnhancedPrivacyInPrivateBrowsing` | Advanced Tracking and Fingerprinting Protection in private windows. |  |  |
| `EnableEnhancedPrivacyInRegularBrowsing` | The same protection in all windows. |  |  |
| `PrivateBrowsingRequiresAuthentication` | Require Touch ID or a password to view locked private windows. | `true` |  |
| `UseHTTPSOnly` | Only load sites over HTTPS. *(inferred)* |  |  |
| `WebKitPreferences.privateClickMeasurementEnabled` | Allow privacy-preserving ad measurement. |  |  |
| `WebKitPreferences.applePayCapabilityDisclosureAllowed` | Allow sites to check if Apple Pay is set up. |  |  |
| `WebKitPreferences.applePayEnabled` | Apple Pay on websites. | `true` | `true` |
| `WebKitPreferences.shouldAllowUserInstalledFonts` | Let sites use fonts you installed (false = system fonts only, blocks fingerprinting). |  | `false` |
| `WebKitPreferences.iceCandidateFilteringEnabled` | Hide local IP addresses from WebRTC. *(inferred)* |  |  |
| `WebKitPreferences.enumeratingAllNetworkInterfacesEnabled` | Let WebRTC see every network interface. *(inferred)* |  |  |
| `WebKitPreferences.mediaCaptureRequiresSecureConnection` | Camera/mic only on HTTPS pages. *(inferred)* |  |  |
| `LocalFileRestrictionsEnabled` | Restrict what file:// pages can load. *(inferred)* | `true` | `true` |
| `DebugRemoveAllPermissionsOnSafariLaunch` | Debug: forget every site permission at each launch. *(inferred)* |  |  |
| `DebugDisablePrivacyReport` | Debug: turn off the Privacy Report. *(inferred)* |  |  |

## Page content and reading

| Key | What it does | Studio | Mac Pro |
|---|---|---|---|
| `WebKitPreferences.javaScriptEnabled` | Enable JavaScript. |  |  |
| `WebKitJavaScriptEnabled` | Older name for the JavaScript setting. |  |  |
| `WebKit2JavaScriptEnabled` | Older name for the JavaScript setting. |  |  |
| `WebKitPreferences.javaScriptCanOpenWindowsAutomatically` | Allow pop-up windows without a click. | `true` | `true` |
| `WebKit2JavaScriptCanOpenWindowsAutomatically` | Older name for the pop-up setting. |  |  |
| `WebKitPreferences.loadsImagesAutomatically` | Load images. |  |  |
| `WebKit2LoadsImagesAutomatically` | Older name for the image setting. |  |  |
| `WebKitPreferences.minimumFontSize` | Never use font sizes smaller than this. |  |  |
| `WebKit2DefaultFontSize` | Default font size. |  |  |
| `WebKit2DefaultFixedFontSize` | Default monospace font size. |  |  |
| `WebKit2StandardFontFamily` | Default font. |  |  |
| `WebKit2FixedFontFamily` | Default monospace font. |  |  |
| `WebKitPreferences.defaultTextEncodingName` | Default text encoding. |  |  |
| `WebKitPreferences.tabFocusesLinks` | Tab highlights each item on a page (links too). | `true` | `true` |
| `WebKitTabToLinksPreferenceKey` | Older name for the Tab-key setting. |  |  |
| `WebKitPreferences.shouldPrintBackgrounds` | Print backgrounds. |  |  |
| `WebKitPreferences.showsToolTipOverTruncatedText` | Tooltip with the full text when text is cut off. *(inferred)* |  |  |
| `WebKitPreferences.textAreasAreResizable` | Let text areas be resized. |  |  |
| `WebKitPreferences.telephoneNumberDetectionIsEnabled` | Make phone numbers clickable. |  |  |
| `WebKitPreferences.backspaceKeyNavigationEnabled` | Delete key goes back a page. |  |  |
| `WebKitPreferences.authorAndUserStylesEnabled` | Allow site and user style sheets. *(inferred)* |  |  |
| `WebKitPreferences.editableLinkBehavior` | How links behave in editable areas. *(inferred)* |  |  |
| `WebKitPreferences.serviceControlsEnabled` | Services controls on images and selections. *(inferred)* |  |  |
| `WebKitPreferences.pdfPluginEnabled` | Show PDFs in Safari rather than downloading them. |  |  |
| `WebKitPreferences.fullScreenEnabled` | Allow sites to go full screen. |  |  |
| `WebKitPreferences.notificationsEnabled` | Allow sites to ask to send notifications. |  |  |
| `WebKitPreferences.pushAPIEnabled` | Web Push. *(inferred)* | `true` | `true` |
| `WebKitRespectStandardStyleKeyEquivalents` | Cmd-B/I/U on pages act as bold/italic/underline. *(inferred)* | `true` | `true` |
| `ShowAllItemsInReadingList` | Reading List: all items (false = unread only). |  |  |
| `DebugAlwaysLoadReadingListArchives` | Debug: always open the saved offline copy. *(inferred)* |  |  |
| `DebugReaderGlyphDisplayDuration` | Debug: Reader button animation timing. *(inferred)* |  |  |
| `EnableTranslationAlert` | Offer to translate pages. *(inferred)* |  |  |
| `EnableOnDeviceSummarization` | On-device page summaries. *(inferred)* |  |  |
| `EnableHighlights` | Highlights (key facts about a page). *(inferred)* |  |  |
| `EnableSaveForLater` | Save for Later. *(inferred)* |  |  |
| `EnableBrowsingAssistantHint` | Hints from the browsing assistant. *(inferred)* |  |  |
| `AutomaticSummoningEnabled` | Let the assistant open itself. *(inferred)* |  |  |

## Media and autoplay

| Key | What it does | Studio | Mac Pro |
|---|---|---|---|
| `AutoplayPreference` | Default autoplay policy for websites. *(inferred)* |  |  |
| `AutoplayAnimatedImages` | Play animated images (GIFs) automatically. *(inferred)* |  |  |
| `WebKitPreferences.requiresUserGestureForAudioPlayback` | Audio only plays after a click. *(inferred)* |  |  |
| `WebKitPreferences.requiresUserGestureForVideoPlayback` | Video only plays after a click. *(inferred)* |  |  |
| `WebKitPreferences.invisibleMediaAutoplayNotPermitted` | Hidden media can't autoplay. *(inferred)* | `true` | `true` |
| `WebKitPreferences.allowsInlineMediaPlayback` | Play video in the page, not full screen. *(inferred)* |  |  |
| `WebKitPreferences.inlineMediaPlaybackRequiresPlaysInlineAttribute` | Inline video only when the page asks for it. *(inferred)* |  |  |
| `WebKitPreferences.allowsPictureInPictureMediaPlayback` | Allow Picture in Picture. | `true` | `true` |
| `WebKitPreferences.mediaSourceEnabled` | Media Source Extensions (adaptive streaming). *(inferred)* |  |  |
| `WebKitPreferences.managedMediaSourceLowThreshold` | Streaming buffer tuning. *(inferred)* |  |  |
| `WebKitPreferences.managedMediaSourceHighThreshold` | Streaming buffer tuning. *(inferred)* |  |  |
| `WebKitPreferences.legacyEncryptedMediaAPIEnabled` | Old DRM API for some video sites. *(inferred)* |  |  |
| `WebKitPreferences.mediaDevicesEnabled` | Camera and microphone APIs. *(inferred)* |  |  |
| `WebKitPreferences.peerConnectionEnabled` | WebRTC (video calls). *(inferred)* |  |  |
| `WebKitPreferences.webAudioEnabled` | Web Audio. *(inferred)* |  |  |
| `WebKitPreferences.avFoundationEnabled` | Use AVFoundation for media. *(inferred)* |  |  |
| `WebKitPreferences.mockCaptureDevicesEnabled` | Testing: fake camera and microphone. *(inferred)* |  |  |

## Extensions

| Key | What it does | Studio | Mac Pro |
|---|---|---|---|
| `ExtensionsEnabled` | Allow extensions. | `true` | `true` |
| `AllowInPrivateBrowsing` | Extensions in private windows. *(inferred)* |  |  |
| `SkipLoadingEnabledWebExtensionsAtLaunch` | Launch without web extensions (troubleshooting). *(inferred)* | `false` | `false` |
| `SkipLoadingEnabledContentBlockersAtLaunch` | Launch without content blockers (troubleshooting). *(inferred)* | `true` | `true` |
| `SkipLoadingEnabledAppExtensionsAtLaunch` | Launch without app extensions (troubleshooting). *(inferred)* | `true` | `true` |
| `DebugAllowAppExtensionsWithoutDeveloperCertificates` | Debug: allow unsigned app extensions. *(inferred)* |  |  |
| `DebugTimeIntervalForUnsignedExtensionsSetting` | Debug: how long "Allow unsigned extensions" stays on. *(inferred)* |  |  |
| `DebugStubUnsupportedWebExtensionAPIs` | Debug: make unsupported extension APIs no-ops. *(inferred)* |  |  |
| `DebugUseNonPersistentExtensionStorage` | Debug: extension storage is cleared at quit. *(inferred)* |  |  |
| `DebugResetWebExtensionsState` | Debug: reset all extension state. *(inferred)* |  |  |
| `DebugExtensionSiteAccessTimeoutInterval` | Debug: site access timeout. *(inferred)* |  |  |
| `DebugExtensionTemporarySiteAccessTimeInterval` | Debug: how long "Allow for one day" lasts. *(inferred)* |  |  |
| `DebugIgnoreExtensionAlarmRoundingRules` | Debug: exact timing for extension alarms. *(inferred)* |  |  |
| `DebugDelayForNonPersistentBackgroundPageBeforeUnloading` | Debug: idle time before a background page unloads. *(inferred)* |  |  |
| `ExtensionsDiscovery` | Extension suggestions. *(inferred)* |  |  |
| `EnableExtraDiscoveredExtensionsForAutomationTesting` | Testing only. *(inferred)* |  |  |

## Alerts and warnings

| Key | What it does | Studio | Mac Pro |
|---|---|---|---|
| `DebugSuppressAlertUnfinishedDownloadsKey` | Don't warn about unfinished downloads when quitting or closing. *(inferred)* |  |  |
| `DebugSuppressAlertHasUnsubmittedFormTextKey` | Don't warn about unsent text in forms when closing a tab. *(inferred)* |  |  |
| `DebugSuppressAlertDownloadedFileNotCreatedKey` | Don't warn when a downloaded file can't be created. *(inferred)* |  |  |
| `DebugSuppressAlerts` | Turn off all of the above alerts (testing). *(inferred)* |  |  |
| `EnableSafariOnboarding` | Onboarding screens. *(inferred)* |  |  |
| `ForceShowOnboardingCard` | Testing: always show the onboarding card. *(inferred)* |  |  |

## Developer and Debug menus

| Key | What it does | Studio | Mac Pro |
|---|---|---|---|
| `IncludeDevelopMenu` | Show the Develop menu. | `false` |  |
| `WebKitPreferences.developerExtrasEnabled` | Web Inspector; newer Safari turns the Develop menu back on from this. | `false` |  |
| `WebKitDeveloperExtrasEnabledPreferenceKey` | Older name for the Web Inspector setting. | `false` |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2DeveloperExtrasEnabled` | Older name for the Web Inspector setting. | `false` |  |
| `DeveloperMenuVisibility` | Develop menu visibility, newer style. *(inferred)* |  |  |
| `ShowDevelopMenu` | Alternate key for the Develop menu. *(inferred)* |  |  |
| `IncludeInternalDebugMenu` | Show the hidden Debug menu. | `true` |  |
| `ShowDebugMenu` | Alternate key for the Debug menu. *(inferred)* |  |  |
| `IncludeInternalToolbarButtons` | Extra internal toolbar buttons. *(inferred)* |  |  |
| `AllowJavaScriptFromAppleEvents` | Develop > Allow JavaScript from Apple Events. |  |  |
| `AllowRemoteAutomation` | Develop > Allow Remote Automation (safaridriver). |  |  |
| `WebKitPreferences.logsPageMessagesToSystemConsoleEnabled` | Copy page console messages to the Console app. *(inferred)* |  |  |
| `WebKitPreferences.webSecurityEnabled` | False = Develop > Disable Cross-Origin Restrictions. *(inferred)* |  |  |
| `WebKitPreferences.allowFileAccessFromFileURLs` | Disable Local File Restrictions. *(inferred)* |  |  |
| `WebKitPreferences.universalAccessFromFileURLsAllowed` | Disable Local File Restrictions. *(inferred)* |  |  |
| `WebKit2AllowFileAccessFromFileURLs` | Older name for local file access. *(inferred)* |  |  |
| `WebKit2AllowUniversalAccessFromFileURLs` | Older name for local file access. *(inferred)* |  |  |
| `WebKitPreferences.usesPageCache` | Back/forward cache (Develop > Disable Caches). *(inferred)* |  | `true` |
| `WebKitDiskCacheSpeculativeValidationDisabled` | Turn off speculative cache revalidation. *(inferred)* |  |  |
| `WebKitPreferences.needsSiteSpecificQuirks` | Site-specific fixes (Develop > Disable Site-specific Hacks). *(inferred)* |  |  |
| `WebKitPreferences.resourceUsageOverlayVisible` | CPU/memory overlay on pages. *(inferred)* |  |  |
| `WebKitPreferences.compositingBordersVisible` | Outline composited layers. *(inferred)* |  |  |
| `WebKitPreferences.compositingRepaintCountersVisible` | Show repaint counters. *(inferred)* |  |  |
| `WebKitPreferences.tiledScrollingIndicatorVisible` | Show tiled-scrolling indicator. *(inferred)* |  |  |
| `WebKitPreferences.visibleDebugOverlayRegions` | Show debug regions (touch, wheel handlers). *(inferred)* |  |  |
| `WebKitPreferences.viewGestureDebuggingEnabled` | Debug swipe gestures. *(inferred)* |  |  |
| `WebKitPreferences.legacyLineLayoutVisualCoverageEnabled` | Highlight text using old layout code. *(inferred)* |  |  |
| `WebKitPreferences.diagnosticLoggingEnabled` | Diagnostic logging. *(inferred)* |  |  |
| `DebugJSJITDisabledKey` | Turn off the JavaScript JIT. *(inferred)* |  |  |
| `InternalDebugSiteIsolationEnabled` | Site isolation (each site in its own process). *(inferred)* |  |  |
| `DebugShowProcessIDsForPerTabWebProcesses` | Show each tab's process ID. *(inferred)* |  |  |
| `DebugShowProcessStateForPerTabWebProcesses` | Show each tab's process state. *(inferred)* |  |  |
| `DebugShowTabTitleDebugContentAsPrefix` | Prefix tab titles with debug info. *(inferred)* |  |  |
| `DebugDisablePerTabWebProcesses` | Share web processes between tabs. *(inferred)* |  |  |
| `DebugReloadPageWhenWebProcessCrashes` | Reload pages automatically after a crash. *(inferred)* |  |  |
| `DebugWebProcessSuspensionDelay` | Delay before background tabs are suspended. *(inferred)* |  |  |
| `DebugDisableSuspendWebProcessesAggressivelyOnMemoryPressure` | Don't suspend tabs under memory pressure. *(inferred)* |  |  |
| `DebugHTTPProxy` | HTTP proxy for Safari only. *(inferred)* |  |  |
| `DebugHTTPSProxy` | HTTPS proxy for Safari only. *(inferred)* |  |  |
| `WebKit2HTTPProxy` | Older name for the HTTP proxy. *(inferred)* |  |  |
| `WebKit2HTTPSProxy` | Older name for the HTTPS proxy. *(inferred)* |  |  |
| `DebugAcceptInsecureCertificatesInTests` | Testing: accept bad certificates. *(inferred)* |  |  |
| `DebugCanAlwaysEnableSettingInSecurePreferencesModule` | Testing: unlock locked settings. *(inferred)* |  |  |
| `EnableLeakAuditor` | Memory leak checks. *(inferred)* |  |  |
| `DebugStressTestLoadInterval` | Stress-test page loading interval. *(inferred)* |  |  |
| `WebKitPreferences.mainContentUserGestureOverrideEnabled` | Testing: treat page actions as user clicks. *(inferred)* |  |  |

## Rendering and performance

Normally left at defaults.

| Key | What it does | Studio | Mac Pro |
|---|---|---|---|
| `WebKitPreferences.acceleratedCompositingEnabled` | GPU compositing. *(inferred)* |  |  |
| `WebKitPreferences.acceleratedDrawingEnabled` | GPU drawing. *(inferred)* |  |  |
| `WebKitPreferences.canvasUsesAcceleratedDrawing` | GPU canvas. *(inferred)* |  |  |
| `WebKitPreferences.webGLEnabled` | WebGL. |  |  |
| `WebKitWebGLEnabled` | Older name for WebGL. |  |  |
| `WebKit2WebGLEnabled` | Older name for WebGL. |  |  |
| `WebKitPreferences.aggressiveTileRetentionEnabled` | Keep more rendered tiles in memory. *(inferred)* |  |  |
| `WebKitPreferences.useGiantTiles` | Larger render tiles. *(inferred)* |  |  |
| `WebKitPreferences.suppressesIncrementalRendering` | Don't draw pages until fully loaded. *(inferred)* |  |  |
| `WebKitPreferences.domTimersThrottlingEnabled` | Throttle page timers. *(inferred)* |  |  |
| `WebKitPreferences.hiddenPageDOMTimerThrottlingEnabled` | Throttle timers in background tabs. *(inferred)* |  |  |
| `WebKitPreferences.hiddenPageDOMTimerThrottlingAutoIncreases` | Throttle background tabs more over time. *(inferred)* | `true` | `true` |
| `WebKitPreferences.pageVisibilityBasedProcessSuppressionEnabled` | App Nap for hidden pages. *(inferred)* |  |  |
| `WebKitPreferences.accessibilityIsolatedTreeEnabled` | Accessibility performance mode. *(inferred)* |  |  |
| `WebKitPreferences.localFileContentSniffingEnabled` | Guess file types for local files. *(inferred)* |  |  |
| `PreventUserIdleSystemSleep` | Keep the Mac awake (e.g. while media plays). *(inferred)* |  |  |
| `AutomaticTerminationDeferralInterval` | Delay before macOS may quit Safari when idle. *(inferred)* |  |  |
| `DebugSampledPageTopColorEnabled` | Sample the page top to color the toolbar. *(inferred)* |  |  |
| `DebugHostLayersInSafari` | Render web content layers in Safari's process. *(inferred)* |  |  |
| `DebugDisableTiledFullScreenScalingMode` | Full screen scaling. *(inferred)* |  |  |
| `DebugDisableVisualEffectViewInRoundedWindows` | Turn off blur in rounded windows. *(inferred)* |  |  |
| `DebugDisableGlassViewWidthAnimationWorkaround` | UI animation workaround. *(inferred)* |  |  |
| `DebugDisableUnifiedBarInSeparateLayout` | UI layout switch. *(inferred)* |  |  |
| `DebugDisableStartPageWallpaper` | No Start Page wallpaper. *(inferred)* |  |  |
| `DebugColorStartPageViews` | Color Start Page views (layout debugging). *(inferred)* |  |  |
| `DebugColorStartPageShadows` | Color Start Page shadows (layout debugging). *(inferred)* |  |  |
| `DebugShowUnifiedTabBarLayoutDebugViews` | Tab bar layout debugging. *(inferred)* |  |  |
| `DebugMeasureStartPageImageLoadingTime` | Log Start Page image timing. *(inferred)* |  |  |

## iCloud and sync

| Key | What it does | Studio | Mac Pro |
|---|---|---|---|
| `EnableCloudSync` | Sync Safari data over iCloud. *(inferred)* |  |  |
| `EnableSafariProfileNewTabAndWindowBehaviorSyncing` | Sync each profile's new tab/window setting. *(inferred)* |  |  |
| `DebugForceUsingCachedCloudTabs` | Debug: use cached iCloud Tabs. *(inferred)* |  |  |
| `DebugForbidCloudKitBookmarksMigration` | Debug: block a bookmarks migration. *(inferred)* |  |  |
| `AutomaticBookmarksBackup` | Back up bookmarks automatically. *(inferred)* |  |  |
| `DefaultProfile` | Profile new windows open in. *(inferred)* |  |  |
| `EnableManagedWebsiteSettings` | Settings from configuration profiles (MDM). *(inferred)* |  |  |

## Other keys

Found in Safari's code but too specialized to describe. Most are Apple tests and experiments.

| Key | Studio | Mac Pro |
|---|---|---|
| `AutoFillQuirks` |  |  |
| `AutoFillWantsAllFields` |  |  |
| `AutoFilleDrivenByUIProcessEnabled` |  |  |
| `AutoTabClusteringImmediateModeMigrated` | `4` |  |
| `AutomaticPasswordChangeDeveloperModeEnabled` |  |  |
| `AutomaticPasswordChangeDomainQuirks` |  |  |
| `AutomaticPasswordChangeDomainRegexQuirks` |  |  |
| `AutomaticPasswordsJS` |  |  |
| `AutoplayPreferenceDomain` |  |  |
| `AutoplayPreferenceValue` |  |  |
| `BlockedByContentBlockerErrorPage` |  |  |
| `DebugAllowPeekStateOnAutoSummon` |  |  |
| `DebugAlwaysShowUniversalSearchResults` |  |  |
| `DebugAutoplayWhitelistConfigurationUpdateInterval` |  |  |
| `DebugCollapseAllClustersAfterOnboarding` |  |  |
| `DebugDisableRefreshControl` |  |  |
| `DebugDisableWebKitTextExtraction` |  |  |
| `DebugEnabledShowURLsInURLAutocompleteDebugChannel` |  |  |
| `DebugHideTrivialUIForScreenWatcher` |  |  |
| `DebugKeepOtherClustersOpenOnAutoSummon` |  |  |
| `DebugLabelPreviousSearchesInCompletionList` |  |  |
| `DebugScribbleRequiresVisualSimilarity` |  |  |
| `DebugSidecarTouchLiftDelay` |  |  |
| `DebugSidecarTouchLiftGroupShadow` |  |  |
| `DebugSidecarTouchLiftGrowth` |  |  |
| `DebugSidecarTouchLiftItemShadow` |  |  |
| `DebugSkipValidatingSearchResultForSearchUI` |  |  |
| `DebugStreamlinedCompletionList` |  |  |
| `DebugUserAgentQuirksConfigurationUpdateInterval` |  |  |
| `DebugWatchdogInterval` |  |  |
| `EnablePegasusResponseFuzzing` |  |  |
| `ForceRebuildUnread` |  |  |
| `HideHighlightsEmptyItemViewPreferenceKey` |  |  |
| `HideNotifyMeWhenReportAConcern` |  |  |
| `HideNotifyMeWhenSuggestions` |  |  |
| `IncludeHostNameInTabFeatureText` |  |  |
| `MobileDeviceRemoteXPCEnabled` | `true` |  |
| `OpenAdvancedSettingsForWorkerID` |  |  |
| `SetDefaultBrowser` |  |  |
| `ShowBackgroundImageThumbnailSize` |  |  |
| `ShowDevelopMenuCheckBox` |  |  |
| `ShowRemotelyEnabledBannerOnNextLoad` |  |  |
| `ShowScribbleCustomerFeedbackFlow` |  |  |
| `ShowStatusBarDisabled` |  |  |
| `ShowStatusBarEnabled` |  |  |
| `UseAPAlternateBehavior` |  |  |
| `WebKitLocalStorageDatabasePathPreferenceKey` |  |  |
| `WebKitMediaCacheDirectory` |  |  |
| `WebKitMediaKeysStorageDirectory` |  |  |
| `WebKitPreferences.needsStorageAccessFromFileURLsQuirk` | `false` | `false` |
| `WebKitPreferences.shouldSuppressKeyboardInputDuringProvisionalNavigation` | `true` | `true` |

## More possible keys (unverified)

Every other name in Safari's code that looks like a setting. Many turn out to be UI element names, internal
dictionary keys or values rather than defaults keys, so writing them may do nothing. This is the list to mine
for new settings to try. A key is worth testing if it reads like a setting: `defaults write`, relaunch, and look.

| Name | Notes | Studio | Mac Pro |
|---|---|---|---|
| `ASCredentialProviderExtensionShowsConfigurationUI` |  |  |  |
| `AXDraggingDestinationDropAllowed` |  |  |  |
| `AXHideSelectedScribbleElement` |  |  |  |
| `AXSafariDidFinishShowingModalDialog` |  |  |  |
| `AXSafariDidShowModalDialog` |  |  |  |
| `AXSafariOpenedLinkPolicy` |  |  |  |
| `AXScrollToVisible` |  |  |  |
| `AllowedCharacters` |  |  |  |
| `AllowedDomains` |  |  |  |
| `AlwaysOff` |  |  |  |
| `AlwaysOn` |  |  |  |
| `AppCanShowSiriSuggestionsBlacklist` |  |  |  |
| `AppleKeyboardUIMode` | System-wide Tab-key navigation setting that Safari also reads. |  |  |
| `AppleNoRedisplayAppearancePreferenceChanged` |  |  |  |
| `AutoDiagnostics` |  |  |  |
| `AutoFill` |  |  |  |
| `AutoFillAuthenticationSheet` |  |  |  |
| `AutoFillBootstrapper.js` |  |  |  |
| `AutoFillButtonType` |  |  |  |
| `AutoFillCaptionTableCellView` |  |  |  |
| `AutoFillCorrections.db` |  |  |  |
| `AutoFillFormType` |  |  |  |
| `AutoFillFormTypeConfidence` |  |  |  |
| `AutoFillToolbarIdentifier` |  |  |  |
| `AutoFillableLogin` |  |  |  |
| `AutoFillableLoginForm` |  |  |  |
| `AutoFillableStandard` |  |  |  |
| `AutoFillableStandardForm` |  |  |  |
| `AutoFilled` |  |  |  |
| `AutoFilledThenCleared` |  |  |  |
| `AutoFilledThenModified` |  |  |  |
| `AutoPlay` |  |  |  |
| `AutocompleteTokens` |  |  |  |
| `AutocompletedTypedScheme` |  |  |  |
| `AutomaticPassword.js` |  |  |  |
| `AutomaticPasswordChange-CLI` |  |  |  |
| `AutomaticallyMenuItem` |  |  |  |
| `AutomationWindowUnifiedFieldCapLeft` |  |  |  |
| `AutomationWindowUnifiedFieldCapRight` |  |  |  |
| `AutomationWindowUnifiedFieldStretch` |  |  |  |
| `BackForwardMenuSizeLimit` | *(inferred)* Number of pages listed in the Back/Forward button menus. |  |  |
| `BlockedBannerHighlights.db` |  |  |  |
| `BrowserBundlePageController.ForceCrashWebProcessFromSafari` |  |  |  |
| `BrowserBundlePageController.SetShouldDownloadNextPage` |  |  |  |
| `BypassAuthWhenInPasswordManagerTestMode` |  |  |  |
| `CameraPreference` |  |  |  |
| `ClearBrowsingDataLastIntervalUsed` |  |  | `'all history'` |
| `CloseOtherTabsContextMenuItem` |  |  |  |
| `CloseSidebar` |  |  |  |
| `CloseSidebarSubtest` |  |  |  |
| `CloseTabBarItemButton` |  |  |  |
| `CloseTabContextMenuItem` |  |  |  |
| `CloseTabMenuItem` |  |  |  |
| `CloseTabOverview` |  |  |  |
| `CloseTabRequest` |  |  |  |
| `CloseTabsContextMenuItem` |  |  |  |
| `CloseTabsToLeftContextMenuItem` |  |  |  |
| `CloseTabsToRightContextMenuItem` |  |  |  |
| `CloseWebInspectorMenuItem` |  |  |  |
| `ClosedTabOrWindowPersistentStates` |  |  |  |
| `ClosedTabOrWindowPersistentStatesVersion` |  |  |  |
| `ClusteringAutoModeEnabledTimestamp` |  |  |  |
| `CompletionListInSafariHistoryUtilityUsesNetworkedSearchSuggestions` |  |  |  |
| `ContentBlockersPreference` |  |  |  |
| `ControlIsDisabled` |  |  |  |
| `ControlIsVerticalWritingMode` |  |  |  |
| `ControlMaxLength` |  |  |  |
| `ControlMinLength` |  |  |  |
| `CookiePolicy` | *(inferred)* Cookie acceptance policy. |  |  |
| `CredentialExchangeEnabled` |  |  |  |
| `CredentialUserVisibleName` |  |  |  |
| `DebugDisablePerTabButtonLayoutEngine` |  |  |  |
| `DebugIgnoreLastNotificationDateAndFiveDayGracePeriodForRecentlyDeletedNotifications` |  |  |  |
| `DebugNotificationsPlaySoundByDefault` |  |  |  |
| `DebugSidecarTouchContextMenuDelay` |  |  |  |
| `DebugTabLoss` |  |  |  |
| `DebugUtilities` |  |  |  |
| `DebugWatchdog` |  |  |  |
| `DelayUntilPrivateBrowsingIsLocked` | *(inferred)* Time before an unused private window locks. |  |  |
| `DidShowICloudPrivateRelayPromptInPrivateBrowsingKey` |  |  |  |
| `DidShowTurnOnLockedPrivateBrowsingPrompt` |  |  |  |
| `DidTransferEnabledState` |  |  |  |
| `DisableCrossOriginRestrictionsToolbarIdentifier` |  |  |  |
| `DisabledAfterVersionNumber` |  |  |  |
| `DisabledBeforeVersionNumber` |  |  |  |
| `DisabledLocales` |  |  |  |
| `DisabledSafariVersions` |  |  |  |
| `DisplayMode` |  |  |  |
| `DomainsToNeverSetUp` | *(inferred)* Sites you told not to offer passkey/password setup. |  |  |
| `DownloadEntryShouldUseRequestURLAsOriginURLIfNecessaryKey` |  |  |  |
| `DownloadsClearingPolicy` | Remove download list items: 0 = manually, 1 = when Safari quits, 2 = after one day. | `0` | `0` |
| `DownloadsClearingPolicyDidChange` |  |  |  |
| `DownloadsPreferenceIdentifier` |  |  |  |
| `EmbeddingAvailabilityTimeout` |  |  |  |
| `EnableDevelopMenuButtonServiceViewController` |  |  |  |
| `EnabledByUserGesture` |  |  |  |
| `EnabledModificationDate` |  |  |  |
| `ExtensionEnabledIdentifier` |  |  |  |
| `ExtensionWasEnabledRemotely` |  |  |  |
| `FavoritesBarHidden` | *(inferred)* Older switch that hides the Favorites bar. |  |  |
| `FeatureTextMaxWordCount` | *(inferred)* Length limit for page summaries/highlights. |  |  |
| `ForYouSitePreference` |  |  |  |
| `ForceHTMLMIMEType` |  |  |  |
| `FormUsesRelAsync` |  |  |  |
| `FrequentlyVisitedSitesSkipAgePenalty` |  |  |  |
| `FrequentlyVisitedSitesSkipInconsistentVisitsPenalty` |  |  |  |
| `FrequentlyVisitedSitesSkipNumberOfHistoryItemsThresholding` |  |  |  |
| `FrequentlyVisitedSitesSkipURLQuirksPenalty` |  |  |  |
| `GeolocationPreference` |  |  |  |
| `HideButton` |  |  |  |
| `HideDistractingItemsButton` |  |  |  |
| `HideMyEmail` |  |  |  |
| `HideMyEmailAutoFillCellView` |  |  |  |
| `HideMyEmailCreationAutoFillCellView` |  |  |  |
| `HideReaderViewButton` |  |  |  |
| `HideStartPageRecentlyClosedTabsEmptyItemView` |  |  | `true` |
| `HideSuggestionsEmptyItemView` |  |  | `false` |
| `HistoryAgeInDaysLimit` | Remove history items after this many days (Settings > General). |  | `365000` |
| `HistoryModificationIdleDelayBeforeSyncAttemptKey` |  |  |  |
| `HistoryRemovalIdleDelayBeforeSyncAttempt` |  |  |  |
| `IdentifierOfExtensionWithOverridePageForNewTabs` | Extension that supplies the new-tab page. |  |  |
| `IdentifierOfExtensionWithOverridePageForNewWindows` | Extension that supplies the new-window page. |  |  |
| `IncludeInternalToolbarButtons` |  |  |  |
| `IsEnabled` |  |  |  |
| `IsEnabledInPrivateBrowsing` |  |  |  |
| `IsShowingReader` |  |  |  |
| `IsVisible` |  |  |  |
| `LSMinimumSystemVersion` |  |  |  |
| `LastMinimumFontSize` |  |  |  |
| `LockdownModePreference` | *(inferred)* Per-site Lockdown Mode exception. |  |  |
| `LowFrequencyBucketFetchTimeout` |  |  |  |
| `MacOSPerSitePreferencesPageZoom` | *(inferred)* Default page zoom. |  |  |
| `MapOfHostnamesToZoomPreferences` | Per-site page zoom levels. |  |  |
| `MaxContextLengthForEmbedding` |  |  |  |
| `MaxTabsToOpenWithoutConfirmation` |  |  |  |
| `MaximumDistance` |  |  |  |
| `MaximumNumberOfPersistedClosedTabOrWindowStates` |  |  |  |
| `MaximumRampIdentifier` |  |  |  |
| `MaximumRequestLimitCharacterCount` |  |  |  |
| `MicrophonePreference` |  |  |  |
| `MinimumActiveTopicChildTabWidth` |  |  |  |
| `MinimumClusterSize` |  |  |  |
| `MinimumDelayBetweenSessions` |  |  |  |
| `MinimumDistance` |  |  |  |
| `MinimumFeatureTextLengthForEmbedding` |  |  |  |
| `MinimumFeatureTextWordCountForEmbedding` |  |  |  |
| `MultipleDeviceFetchChangesThrottlingPolicy` |  |  |  |
| `MultipleDeviceSaveChangesThrottlingPolicy` |  |  |  |
| `NSQuitAlwaysKeepsWindows` |  |  |  |
| `NSSharingServiceParametersSafariIsInReaderMode` |  |  |  |
| `NeverMenuItem` |  |  |  |
| `NeverPromptAgain` |  |  |  |
| `NeverPrompted` |  |  |  |
| `NewTabBehavior` |  |  |  |
| `NewTabsBehavior` |  |  |  |
| `NewWindowBehavior` |  |  |  |
| `NewWindowBehaviorOpenTabs` |  |  |  |
| `NewWindowsBehavior` |  |  |  |
| `NotificationsPreference` |  |  |  |
| `NotifyMeWhenPreference` |  |  |  |
| `OfflineSearchDisabled` |  |  |  |
| `OfflineSearchRemoteDisablement` |  |  |  |
| `OpenApplications` |  |  |  |
| `OpenCloseSidebarTest` |  |  |  |
| `OpenDownloadMenuItem` |  |  |  |
| `OpenFormatMenu` |  |  |  |
| `OpenInBrowserButton` |  |  |  |
| `OpenInNewTab` |  |  |  |
| `OpenInNewWindowMenuItem` |  |  |  |
| `OpenInTabGroupMenuItem` |  |  |  |
| `OpenInTabGroupSubmenu` |  |  |  |
| `OpenNewTab` |  |  |  |
| `OpenPageWithMenuItem` |  |  |  |
| `OpenPageWithMenuItemSubmenu` |  |  |  |
| `OpenSearch` |  |  |  |
| `OpenSearchDescriptionDocumentURL` |  |  |  |
| `OpenSearchDescriptionSearchURLTemplate` |  |  |  |
| `OpenSearchDescriptionURLString` |  |  |  |
| `OpenSearchDescriptionURLTemplateForSuggestionsInJSON` |  |  |  |
| `OpenSearchDescriptionURLTemplateForSuggestionsInXML` |  |  |  |
| `OpenSearchDescriptions` |  |  |  |
| `OpenShareSheet` |  |  |  |
| `OpenSidebar` |  |  |  |
| `OpenSidebarSubtest` |  |  |  |
| `OpenSoftwareUpdateSettingsButton` |  |  |  |
| `OpenTabOverview` |  |  |  |
| `OpenWithSimulatorButton` |  |  |  |
| `OpenedFromLink` |  |  |  |
| `OpenedNewTab` |  |  |  |
| `OpenedPerSitePopover` |  |  |  |
| `OverrideHTTPProxy` |  |  |  |
| `OverrideHTTPSProxy` |  |  |  |
| `PMAutomaticPasswordChangeDebugForceFeatureEnabled` |  |  |  |
| `PMAutomaticPasswordChangeDebugLogAutoFilledData` |  |  |  |
| `PMAutomaticPasswordChangeDebugSiteShouldEnableHardMode` |  |  |  |
| `PMAutomaticPasswordChangeDebugSiteShouldEnableObstacle` |  |  |  |
| `PMAutomaticPasswordChangeDebugSiteShouldRequestOneTimeCode` |  |  |  |
| `PMAutomaticPasswordChangeIgnoreNotificationPolicy` |  |  |  |
| `PMAutomaticPasswordChangeShouldAdvanceManually` |  |  |  |
| `PMAutomaticPasswordChangeShouldAlwaysRecommend` |  |  |  |
| `PMAutomaticPasswordChangeShowVerboseErrors` |  |  |  |
| `PMAutomaticPasswordChangeUsesElementActionClassifier` |  |  |  |
| `PMHidePasswordsSettingsInSafari` |  |  |  |
| `PageLoadTestResourceDelay` |  |  |  |
| `PageLoadTestServerMessagingEnabled` |  |  |  |
| `PageLoadTestShouldTakeScreenshots` |  |  |  |
| `ParsecEnabledPreferenceDidChange` |  |  |  |
| `PasswordAllowedCharacters` |  |  |  |
| `PasswordConsecutiveCharacterLimit` |  |  |  |
| `PasswordMaxLength` |  |  |  |
| `PasswordMinLength` |  |  |  |
| `PasswordRepeatedCharacterLimit` |  |  |  |
| `PasswordSavingBehavior` |  |  |  |
| `PasswordSharingDisabled` |  |  |  |
| `PerBookmarkShowTitle` |  |  |  |
| `PerSitePreferences` |  |  |  |
| `PerSitePreferencesAutoplay` |  |  |  |
| `PerSitePreferencesCamera` |  |  |  |
| `PerSitePreferencesContentBlockers` |  |  |  |
| `PerSitePreferencesDownloads` |  |  |  |
| `PerSitePreferencesGeolocation` |  |  |  |
| `PerSitePreferencesLockdownMode` |  |  |  |
| `PerSitePreferencesMicrophone` |  |  |  |
| `PerSitePreferencesOpenApplications` |  |  |  |
| `PerSitePreferencesProfile` |  |  |  |
| `PerSitePreferencesRequestDesktopSite` |  |  |  |
| `PerSitePreferencesStoreKeyForYou` |  |  |  |
| `PerSitePreferencesStoreKeyScreenCapture` |  |  |  |
| `PerSitePreferencesUseReader` |  |  |  |
| `PerSiteZoomPreferences` |  |  |  |
| `PerformanceLoggingEnabled` |  |  |  |
| `PopUpWindowPreferenceIdentifier` |  |  |  |
| `PreferencesPopoverPopUpItemViewController` |  |  |  |
| `PreferredLabels` |  |  |  |
| `PreferredLabelsForUniqueIDOfPerson` |  |  |  |
| `PreferredLanguages` |  |  |  |
| `PrivateSearchEngineUsesNormalSearchEngineToggle` |  |  | `true` |
| `ProfilePreference` |  |  |  |
| `ReaderEnabledBundlePageController.DidCreateReaderPage` |  |  |  |
| `ReaderPreference` |  |  |  |
| `ReaderViewInSeparateProcessEnabled` |  |  |  |
| `ReadingListFetcherBundlePageController.SetShouldFetchWebArchives` |  |  |  |
| `RequestDesktopSitePreference` |  |  |  |
| `ResumeBrowsingHiddenClusters` |  |  |  |
| `SFBookmarksHideDebugMenu` |  |  |  |
| `Safari.MagicExtensions.CreationPolicy` |  |  |  |
| `SafariCore.WBSAutomaticPasswordChangeAllowListEntryObject` |  |  |  |
| `SafariDebugMenu` |  |  |  |
| `SafariNeverSavedCreditCardNumberSuffixes` |  |  |  |
| `SafariOnboardingEnableCloudSync` |  |  |  |
| `SafariShared.MRTabOrderPreferenceProvider` |  |  |  |
| `SaveChangesBeforeTerminationTimeout` |  |  |  |
| `ScreenCapturePreference` |  |  |  |
| `ScribbleOverrideFPS` |  |  |  |
| `SecondPassHdbscanEnabled` |  |  |  |
| `SecurePreferences` |  |  |  |
| `SessionHistoryEntryShouldOpenExternalURLsPolicyKey` |  |  |  |
| `ShouldAcceptAuthenticationChallengeKey` |  |  |  |
| `ShouldBatchSaveRecords` |  |  |  |
| `ShouldCaptureAudioInUIProcess` |  |  |  |
| `ShouldOmitFromUI` |  |  |  |
| `ShouldPerformAutomatedPageLoadTest` |  |  |  |
| `ShouldRefillBagWhenEmptyInternalOnly` |  |  |  |
| `ShouldRememberPasswordKey` |  |  |  |
| `ShouldUseLongLivedOperationsToSaveRecords` |  |  |  |
| `ShowCertificate` |  |  |  |
| `ShowDownloadInFinderMenuItem` |  |  |  |
| `ShowDownloadsToolbarIdentifier` |  |  |  |
| `ShowFoldersOnTopMenuItem` |  |  |  |
| `ShowIconOnly` |  |  |  |
| `ShowIconsAndText` |  |  |  |
| `ShowIconsOnly` |  |  |  |
| `ShowJavaScriptConsoleMenuItem` |  |  |  |
| `ShowPageResourcesMenuItem` |  |  |  |
| `ShowPageSourceMenuItem` |  |  |  |
| `ShowPasswordBreachNotificationsInStartPage` |  |  |  |
| `ShowPerSitePreferencesMenuItem` |  |  |  |
| `ShowReaderViewButton` |  |  |  |
| `ShowTextOnly` |  |  |  |
| `ShowTitle` |  |  |  |
| `ShowWebInspectorMenuItem` |  |  |  |
| `ShowWebInspectorToolbarIdentifier` |  |  |  |
| `ShowingReader` |  |  |  |
| `ShowingTranslation` |  |  |  |
| `ShowsConfigurationUI` |  |  |  |
| `SidebarBookmarksCompactViewModePreference` |  |  |  |
| `SidebarBookmarksHierarchyViewPreference` |  |  |  |
| `SidebarBookmarksSortByPreference` |  |  |  |
| `SidebarBookmarksSortByPreferenceV2` |  |  |  |
| `SingleDeviceFetchChangesThrottlingPolicy` |  |  |  |
| `SingleDeviceSaveChangesThrottlingPolicy` |  |  |  |
| `SitesAllowedToAutoplay` |  |  |  |
| `SitesAllowedToUseAutoplayQuirks` |  |  |  |
| `SkipLanguageCheckingForEmbedding` |  |  |  |
| `SoftwareUpdateAwarenessReminderInterval` |  |  |  |
| `SoftwareUpdateAwarenessUseMockDataForAutomationTesting` |  |  |  |
| `StartPageBackgroundManagerLuminanceThreshold` |  |  |  |
| `StatusBarHidden` |  |  |  |
| `SuddenTerminationDisabler` |  |  |  |
| `SyncCircleSizeRetrievalThrottlingPolicy` |  |  |  |
| `TabBarHidden` |  |  |  |
| `TabClusteringPolicy` |  |  |  |
| `TabCreationPolicy` |  |  |  |
| `TimeIntervalForCompletionListUpdatesToSettle` |  |  |  |
| `TimeIntervalMenu` |  |  |  |
| `UIShouldReflectCommittedURLInsteadOfCurrentURL` |  |  |  |
| `UniversalSearchEnabled` |  | `false` | `false` |
| `UseDefaultValue` |  |  |  |
| `UserAgentMenuItem` |  |  |  |
| `UserAgentMenuItemSubmenu` |  |  |  |
| `UserAgentQuirks` |  |  |  |
| `UserAgentQuirksConfigurationUpdateDate` |  | `<datetime>` | `<datetime>` |
| `UserAgents` |  |  |  |
| `UserAssignedDeviceName` |  |  |  |
| `UserDefaults` |  |  |  |
| `UserDefinedContentBlocker` |  |  |  |
| `UserDefinedContentBlockers.db` |  |  |  |
| `UserDidExplicitlyRequestOfflineArchiveKey` |  |  |  |
| `UserDidNotWantAutoplay` |  |  |  |
| `UserHandle` |  |  |  |
| `UserHasUsedNonVirtualCardPreference` |  |  | `true` |
| `UserInfo` |  |  |  |
| `UserInteraction` |  |  |  |
| `UserInterface` |  |  |  |
| `UserMayNotWantAutoplay` |  |  |  |
| `UserMayWantAutoplay` |  |  |  |
| `UserMediaCapture` |  |  |  |
| `UserMediaPermissions` |  |  |  |
| `UserMediaPermissions.plist` |  |  |  |
| `UserNameKey` |  |  |  |
| `UserNotificationPermissions` |  |  |  |
| `UserNotificationPermissions.plist` |  |  |  |
| `UserNotifications` |  |  |  |
| `UserRegions` |  |  |  |
| `UserStyleSheetEnabled` |  | `false` | `false` |
| `UserStyleSheetLocationURLString` |  |  |  |
| `UserTrackingDetection` |  |  |  |
| `UsernameElement` |  |  |  |
| `UsernameElementUniqueID` |  |  |  |
| `UsesGeneratedPassword` |  |  |  |
| `UsesManateeContainerKey` |  |  |  |
| `VisibleContentRectHeight` |  |  |  |
| `VisibleContentRectLeft` |  |  |  |
| `VisibleContentRectTop` |  |  |  |
| `VisibleContentRectWidth` |  |  |  |
| `WBSActionsMenuRedesignEnabled` |  |  |  |
| `WBSAllowBookmarkGroups` |  |  |  |
| `WBSAutoFillInternalFeedbackUIEnabled` |  |  |  |
| `WBSAutomaticPasswordChangeCustomDebugWebsitesList` |  |  |  |
| `WBSAutomaticPasswordChangeDisableIsOnAllowedDomainCheck` |  |  |  |
| `WBSAutoplayPreferenceManagerDidUpdateAutoplayPreference` |  |  |  |
| `WBSBookmarkCyclerEnabled` |  |  |  |
| `WBSCloudExtensionSyncEnabled` |  |  |  |
| `WBSCloudHistoryIgnoreThrottlingPolicy` |  |  |  |
| `WBSDateLastForceFetchedCloudTabs` |  |  |  |
| `WBSDebugAutoFillConsoleLoggingEnabled` |  |  |  |
| `WBSDebugAutomaticPasswordChangesAutoFillMode` |  |  |  |
| `WBSDebugBypassMagicExtensionSafetyGuardrails` |  |  |  |
| `WBSDebugCloudExtensionAssociatedAppIdentifierMap` |  |  |  |
| `WBSDebugCloudExtensionAssociatedExtensionIdentifierMap` |  |  |  |
| `WBSDebugCloudKitBookmarkMigrationDeviceEligibilityUpdateInterval` |  |  |  |
| `WBSDebugCloudKitBookmarkMigrationGraceInterval` |  |  |  |
| `WBSDebugCloudKitBookmarkMigrationMaximumAgeOfCloudTabDevicesUpdate` |  |  |  |
| `WBSDebugCloudKitBookmarkMigrationTimescale` |  |  |  |
| `WBSDebugCrowdsourcedAutoFillCorrectionsMode` |  |  |  |
| `WBSDebugDisableAgentTimeouts` |  |  |  |
| `WBSDebugDisableResultFiltering` |  |  |  |
| `WBSDebugDisableSupervisorAgent` |  |  |  |
| `WBSDebugFloodgateProjectToken` |  |  |  |
| `WBSDebugForceEnableNotifyMeWhen` |  |  |  |
| `WBSDebugForceFetchCloudTabsOnce` |  |  |  |
| `WBSDebugIgnoreBuiltInAgentInstructions` |  |  |  |
| `WBSDebugIgnoreCardsFromKeychain` |  |  |  |
| `WBSDebugIgnoreCardsFromWallet` |  |  |  |
| `WBSDebugIgnoredSiriSuggestedSitesPruningTimeIntervalOverride` |  |  |  |
| `WBSDebugLogFullAgentToolOutput` |  |  |  |
| `WBSDebugNotifyMeWhenJitterEnabled` |  |  |  |
| `WBSDebugNotifyMeWhenUpdateVersion` |  |  |  |
| `WBSDebugNotifyMeWhenVeryFrequentPollingEnabled` |  |  |  |
| `WBSDebugOverrideAgentModelConfiguration` |  |  |  |
| `WBSDebugOverrideAgentModelIdentifier` |  |  |  |
| `WBSDebugOverrideAgentSamplingStrategy` |  |  |  |
| `WBSDebugOverrideAgentTemperature` |  |  |  |
| `WBSDebugOverrideAgentThoughtBudget` |  |  |  |
| `WBSDebugPruneInactiveCloudExtensionDevicesTimeInterval` |  |  |  |
| `WBSDebugSaveAgentMetrics` |  |  |  |
| `WBSDebugSaveCurrentCloudExtensionDeviceTimeInterval` |  |  |  |
| `WBSDebugShowMagicExtensionsAgentSettings` |  |  |  |
| `WBSDebugShowTabAncestryInTabTitlePreferenceKey` |  |  |  |
| `WBSDebugSimulateSlowFetchOfWalletCardDetails` |  |  |  |
| `WBSDebugTabsDatabaseType` |  |  |  |
| `WBSDebugTimeIntervalBeforeAssumingCloudExtensionDeviceHasBecomeInactive` |  |  |  |
| `WBSDebugUseCloudKitContainerSandboxEnvironment` |  |  |  |
| `WBSDisable2024StartPageOverride` |  |  |  |
| `WBSDisableTrial` |  |  |  |
| `WBSEnable2024CloudTabs` |  |  |  |
| `WBSEnable2024PrivacyReport` |  |  |  |
| `WBSEnable2024ReadingList` |  |  |  |
| `WBSEnableCloudKitBookmarkDebugUtilities` |  |  |  |
| `WBSEnableCloudSettingsSync` |  |  |  |
| `WBSEnableGraphicIconsInCompletionList` |  |  |  |
| `WBSEnablePerSiteSettingsSync` |  |  |  |
| `WBSEnablePersonalizedGoogleSuggestions` |  |  |  |
| `WBSEnableRecentSearchesStartPageModuleAtTopOfStartPage` |  |  |  |
| `WBSEnableSafariProfileCloudHistorySyncing` |  |  |  |
| `WBSEnableSaveForLaterDebugging` |  |  |  |
| `WBSExtensionCyclerEnabled` |  |  |  |
| `WBSForceCloudKitBookmarkMigrationEligibility` |  |  |  |
| `WBSForceHighDPIScaleForRequests` |  |  |  |
| `WBSGeolocationPreferenceManager.mm` |  |  |  |
| `WBSLastTimeManageExtensionSheetWasViewedPreferenceKey` |  |  |  |
| `WBSMagicExtensionsDatabaseDirectoryOverridePathKey` |  |  |  |
| `WBSNewBlankTabPositionAppliesToAllBlankTabsPreferenceKey` |  |  |  |
| `WBSNewBlankTabPositionDelayPreferenceKey` |  |  |  |
| `WBSNewTabPositionAppliesToSpawnedTabsPreferenceKey` |  |  |  |
| `WBSNewTabPositionPreferenceKey` |  |  |  |
| `WBSOfflineSearchRemoteDisablementDefaultConfig` |  |  |  |
| `WBSPasswordsAppBackgroundNetworkingEnabled` |  |  |  |
| `WBSPathToMockedMagicExtensionUserDefaultsKey` |  |  |  |
| `WBSResumeBrowsingClusterManagerShouldUpdateClusters` |  |  |  |
| `WBSSearchRelevanceOverrideDefaults` |  |  |  |
| `WBSShouldDisplayRecentSearchesInStartPage` |  |  |  |
| `WBSSuppressCloudKitBookmarkMigrationForCyclerTest` |  |  |  |
| `WBSTabCyclerEnabled` |  |  |  |
| `WBSTabOrderManagerSuppressRelatingNewBlankTabsPreferenceKey` |  |  |  |
| `WBSTranslationDebugAlwaysShowConsentAlertSettingsKey` |  |  |  |
| `WBSTranslationDebugDelayLanguageDetectionSettingsKey` |  |  |  |
| `WBSTranslationEnableContinuedTranslationSettingsKey` |  |  |  |
| `WBSTranslationEnabledSettingsKey` |  |  |  |
| `WBSTranslationForceOnlineTranslationSettingsKey` |  |  |  |
| `WBSTranslationHideInternalTapToRadarActionSettingsKey` |  |  |  |
| `WBSTranslationHideMessageInUnifiedFieldSettingsKey` |  |  |  |
| `WBSTranslationLowErrorAlertThresholdSettingsKey` |  |  |  |
| `WBSTranslationUseTranslationAPIsSettingsKey` |  |  |  |
| `WebAppShowColorInTitleBar` |  |  |  |
| `WebAppShowNavigationControls` |  |  |  |
| `WebGLPreference` |  |  |  |
| `WebKit` |  |  |  |
| `WebKit2Callbacks` |  |  |  |
| `WebKitCache` |  |  |  |
| `WebKitExperimental` |  |  |  |
| `WebKitInternal` |  |  |  |
| `WebsiteSpecificSearchEnabled` |  | `false` | `false` |
| `WindowUnifiedSidebarMode` |  |  |  |
| `WorldLeakCheckingPolicy` |  |  |  |
| `ZoomPreference` |  |  |  |
| `ZoomPreferenceVersion` |  |  |  |
| `abTestingEnabled` |  |  |  |
| `accountTypesToSkipForSetup` |  |  | `<list>` |
| `allowShowingPasswordDetailIfLocalAuthenticationNotConfigured` |  |  |  |
| `alwaysEnabled` |  |  |  |
| `appExtensionsForPerSitePreferencesDidChange` |  |  |  |
| `attachMode` |  |  |  |
| `autoFillMode` |  |  |  |
| `axIsEnabled` |  |  |  |
| `backgroundColorInTabBarEnabled` |  |  |  |
| `bestF1Thresholds` |  |  |  |
| `bookmarkClusteringEnabled` |  |  |  |
| `canTranslateToAnyPreferredLocale` |  |  |  |
| `characterThresholdForAnywhereInTitleOrURL` |  |  |  |
| `characterThresholdForStartOfTitle` |  |  |  |
| `characterThresholdForStartOfTitleWord` |  |  |  |
| `characterThresholdForStartOfTitleWordMatchLongEnoughForTopHit` |  |  |  |
| `characterThresholdForStartOfURL` |  |  |  |
| `characterThresholdForStartOfURLPathComponent` |  |  |  |
| `clusteringMode` |  |  |  |
| `com.apple.MobileSafari.ForYou.DidToggleShowMore` |  |  |  |
| `com.apple.MobileSafari.Tabs.AutomaticTabClosingIntervalPreference` |  |  |  |
| `com.apple.MobileSafari.Tabs.AutomaticTabClosingIntervalPreferenceFromFirstTimeExperiencePrompt` |  |  |  |
| `com.apple.Passwords.DidSelectNotNowForUsePasswordsApp` |  |  |  |
| `com.apple.Passwords.DidSelectUsePasswordsApp` |  |  |  |
| `com.apple.Passwords.Notifications.ICloudKeychainSyncEnabled` |  |  |  |
| `com.apple.Safari.AutoFill.DidUseCreditCardEscapeHatch` |  |  |  |
| `com.apple.Safari.Autofill.PasswordGeneration.ShowedPrompt` |  |  |  |
| `com.apple.Safari.Autofill.PasswordManagement.ReportUseOfSuggestedUsernameInPrompt` |  |  |  |
| `com.apple.Safari.BrowserChoice.didShowBrowserChoice` |  |  |  |
| `com.apple.Safari.Clustering.AutoModeDisabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2AVFoundationEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2AcceleratedCompositingEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2AcceleratedDrawingEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2AggressiveTileRetentionEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2AllowFileAccessFromFileURLs` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2AllowUniversalAccessFromFileURLs` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2AllowsInlineMediaPlayback` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2AllowsPictureInPictureMediaPlayback` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2ApplePayCapabilityDisclosureAllowed` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2ApplePayEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2AuthorAndUserStylesEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2BackspaceKeyNavigationEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2CanvasUsesAcceleratedDrawing` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2CompositingBordersVisible` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2CompositingRepaintCountersVisible` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2DOMTimersThrottlingEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2DiagnosticLoggingEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2EditableLinkBehavior` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2EnumeratingAllNetworkInterfacesEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2FullScreenEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2HiddenPageDOMTimerThrottlingAutoIncreases` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2HiddenPageDOMTimerThrottlingEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2ICECandidateFilteringEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2JavaScriptEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2LegacyEncryptedMediaAPIEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2LegacyLineLayoutVisualCoverageEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2LocalFileContentSniffingEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2LogsPageMessagesToSystemConsoleEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2MainContentUserGestureOverrideEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2ManagedMediaSourceHighThreshold` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2ManagedMediaSourceLowThreshold` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2MediaDevicesEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2MediaSourceEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2MinimumFontSize` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2MockCaptureDevicesEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2NotificationsEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2PDFPluginEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2PageVisibilityBasedProcessSuppressionEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2PeerConnectionEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2PrivateClickMeasurementEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2PushAPIEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2ResourceUsageOverlayVisible` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2ServiceControlsEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2ShouldAllowUserInstalledFonts` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2ShouldPrintBackgrounds` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2ShouldSuppressTextInputFromEditingDuringProvisionalNavigation` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2ShowsToolTipOverTruncatedText` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2StorageBlockingPolicy` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2SuppressesIncrementalRendering` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2TelephoneNumberParsingEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2TiledScrollingIndicatorVisible` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2UseGiantTiles` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2UsesPageCache` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2ViewGestureDebuggingEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2VisibleDebugOverlayRegions` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2WebAudioEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2WebGLEnabled` |  |  |  |
| `com.apple.Safari.ContentPageGroupIdentifier.WebKit2WebSecurityEnabled` |  |  |  |
| `com.apple.Safari.Extensions.NewTabOverridePageReport` |  |  |  |
| `com.apple.Safari.History.HistorySizeAndAgeLimit` |  |  |  |
| `com.apple.Safari.NewTabBehavior` |  |  |  |
| `com.apple.Safari.NewWindowBehavior` |  |  |  |
| `com.apple.Safari.PerSitePreferences` |  |  |  |
| `com.apple.Safari.Preferences.OverlayStatusBar` |  |  |  |
| `com.apple.Safari.Preferences.ReportAdvancedPrivacyProtectionStatus` |  |  |  |
| `com.apple.Safari.Preferences.ShowStandaloneTabBar` |  |  |  |
| `com.apple.Safari.Preferences.SiteIsolationEnabled` |  |  |  |
| `com.apple.Safari.SafeBrowsing.ShowedWarning` |  |  |  |
| `com.apple.Safari.Scribble.didEnableScribble` |  |  |  |
| `com.apple.Safari.Scribble.didHideMoreItems` |  |  |  |
| `com.apple.Safari.SetPrivateBrowsingEnabled` |  |  |  |
| `com.apple.Safari.Sidebar.FolderOnTopModePreference` |  |  |  |
| `com.apple.Safari.SmartBrowsingAssistant.didEnableTheaterMode` |  |  |  |
| `com.apple.Safari.SmartBrowsingAssistant.didShowEntityCard` |  |  |  |
| `com.apple.Safari.SmartBrowsingAssistant.didShowSparkle` |  |  |  |
| `com.apple.Safari.SmartBrowsingAssistant.didShowSummaryCard` |  |  |  |
| `com.apple.Safari.SmartBrowsingAssistant.didTogglePIPFromTheaterMode` |  |  |  |
| `com.apple.Safari.TrackingPolicy` |  |  |  |
| `com.apple.Safari.UserPreferencesOnLaunch` |  |  |  |
| `com.apple.Safari.UserWasShownPromotion` |  |  |  |
| `com.apple.Safari.WebApp.Settings.General.SetShowNavigationControls` |  |  |  |
| `com.apple.Safari.WebApp.Settings.General.SetShowTitleBarColor` |  |  |  |
| `com.apple.SafariServices.ContentBlockerEnabledStateDidChangeInPrivateBrowsing` |  |  |  |
| `com.apple.SafariShared.WBSHistorySessionIntervalCache` |  |  |  |
| `com.apple.SafariShared.WBSPerSitePreferencesSQLiteStore` |  |  |  |
| `com.apple.WebDriver.SecurePreferencesUpdated` |  |  |  |
| `confirmPasswordFieldMaxLength` |  |  |  |
| `confirmPasswordFieldMinLength` |  |  |  |
| `defaultMaximumDistance` |  |  |  |
| `defaultThresholds` |  |  |  |
| `developMenuEnabled` |  |  |  |
| `displayMode` |  |  |  |
| `doNotAllow` |  |  |  |
| `doesPageUseSearchEngineOptimizationMetadata` |  |  |  |
| `domainWithModifiedContentBlockersPreference` |  |  |  |
| `domainWithModifiedLockdownModePreference` |  |  |  |
| `domainWithModifiedReaderPreference` |  |  |  |
| `experimentalFeaturesEnabled` |  |  |  |
| `explicitAutoFillMode` |  |  |  |
| `extensionsEnabledSetting` |  |  |  |
| `findBannerBehaviorDidChange` |  |  |  |
| `hasExtensionThatCanOverrideNewTabPage` |  |  |  |
| `iCloudKeychainEnabledOverride` |  |  |  |
| `iPadMiniGen7` |  |  |  |
| `iPhone16ProMax` |  |  |  |
| `iconsInTabsEnabled` |  |  |  |
| `javaScriptEnabled` |  |  |  |
| `javascriptEnabledSetting` |  |  |  |
| `keyboardInputSourceOverlayVisible` |  |  |  |
| `lastVisitedTimeInterval` |  |  |  |
| `listContainsDisabledBrowser` |  |  |  |
| `lockdownModeEnabled` |  |  |  |
| `lowPowerModeEnabled` |  |  |  |
| `matchingWordsInTitleThreshold` |  |  |  |
| `maxVisibleHeightPercentage` |  |  |  |
| `minimumTimeIntervalBetweenOperations` |  |  |  |
| `modelElementEnabled` |  |  |  |
| `modelsToOverride` |  |  |  |
| `newMode` |  |  |  |
| `newTabBehavior` |  |  |  |
| `newWindowBehavior` |  |  |  |
| `noVisibleChange` |  |  |  |
| `noVisibleChangeExpected` |  |  |  |
| `numberOfDisabledAppExtensions` |  |  |  |
| `numberOfDisabledContentBlockers` |  |  |  |
| `numberOfDisabledExtensions` |  |  |  |
| `numberOfDisabledWebExtensions` |  |  |  |
| `numberOfEnabledAppExtensions` |  |  |  |
| `numberOfEnabledContentBlockers` |  |  |  |
| `numberOfEnabledExtensions` |  |  |  |
| `numberOfEnabledWebExtensions` |  |  |  |
| `numberOfPreferredLocales` |  |  |  |
| `pageHide` |  |  |  |
| `pageLoadWatchdogTimeout` |  |  |  |
| `passwordFieldMaxLength` |  |  |  |
| `passwordFieldMinLength` |  |  |  |
| `perSiteAutomaticReaderActivationPreferenceDidChange` |  |  |  |
| `perSiteContentBlockersPreferenceDidChange` |  |  |  |
| `perSiteLockdownModePreferenceDidChange` |  |  |  |
| `perSiteZoomPreferenceModifiedDomains` |  |  |  |
| `percentageThresholdForAnywhereInTitle` |  |  |  |
| `percentageThresholdForAnywhereInURL` |  |  |  |
| `preferShowingUserName` |  |  |  |
| `privateRelayEnabled` |  |  |  |
| `rateLimited` |  |  |  |
| `readerOperationMode` |  |  |  |
| `readerViewInSeparateProcessEnabled` |  |  |  |
| `readerWillBecomeVisible` |  |  |  |
| `refreshControlVisibleHeight` |  |  |  |
| `requestUsedNonEmptyAllowList` |  |  |  |
| `resultsLimit` |  |  |  |
| `safariRestoreOnLaunchEnabled` |  |  |  |
| `safariUseLegacySidecarModificationPath` |  |  |  |
| `safeBrowsingEnabled` |  |  |  |
| `savePolicy` |  |  |  |
| `secondPassHdbscanEnabled` |  |  |  |
| `sectionEnabled` |  |  |  |
| `showTabHoverPreviewWithoutDelay` |  |  |  |
| `siteSpecificSearchEnabled` |  |  |  |
| `snapshottedAllowedHighLevelDomains` |  |  |  |
| `softLimitWarningShown` |  |  |  |
| `switchControlEnabled` |  |  |  |
| `systemTALEnabled` |  |  |  |
| `tabsShowOnlyIcons` |  |  |  |
| `trackingPolicy` |  |  |  |
| `unifiedFieldCompletionControllerHandledEscKeyWhenCompletionUIWasNotVisible` |  |  |  |
| `unifiedFieldCompletionListDidHide` |  |  |  |
| `unifiedFieldCompletionListDidShow` |  |  |  |
| `unifiedFieldCompletionListFailedToShowStartPageDueToBeingOnStartPage` |  |  |  |
| `unifiedFieldCompletionWindowDidHide` |  |  |  |
| `userTriedSelectingDisabledBrowser` |  |  |  |
| `userVisibleURLString` |  |  |  |
| `viewControllerIsHidden` |  |  |  |
| `vmTestMode` |  |  |  |
| `voiceOverEnabled` |  |  |  |
| `webExtensionsForPerSitePreferencesDidChange` |  |  |  |
| `webXREnabled` |  |  |  |
| `webXRGamepadsModuleEnabled` |  |  |  |
| `webXRHandInputModuleEnabled` |  |  |  |
| `websiteShouldStartWithReaderEnabled` |  |  |  |

## Internal state (don't set)

Timestamps, migration flags, counters and saved window positions Safari writes for itself.

`AdvancedPreferences`, `AutoFillPreferences`, `AutoplayPolicyWhitelistConfigurationUpdateDate`, `AutoplayQuirksWhitelistConfigurationUpdateDate`, `BookmarkFeatureTextBackfillCompletedForAltDSID`, `BrowsingAssistantConsentState`, `CFBundleVersion`, `CachedExtensionOnboardingIconDownloadTime`, `CloudTabsOnStartPageConsent`, `ClusteringDailyOrganizeActionsCount`, `ClusteringLastDailyReportTime`, `Date`, `DateOfLastSessionStateDataCleanup`, `DeveloperPreferences`, `DidClearLegacySpotlightMetadataCaches`, `DidGrantSearchProviderAccessToWebNavigationExtensions`, `DidMigrateAppExtensionPermissions`, `DidMigrateDefaultsToSandboxSecureDefaults`, `DidMigrateDeviceIdentifier com.apple.Safari.WBSDeviceIdentifierManager.com.apple.Safari.Bookmarks`, `DidMigrateDeviceIdentifier com.apple.Safari.WBSDeviceIdentifierManager.com.apple.Safari.DeviceUtilities`, `DidMigrateDeviceIdentifier com.apple.Safari.WBSDeviceIdentifierManager.com.apple.Safari.TabGroups`, `DidMigrateDownloadFolderToSandbox`, `DidMigrateLastSessionPlist`, `DidMigrateNewBookmarkSheetToReadingListDefault`, `DidMigrateResourcesToSandbox`, `DidMigrateSecureDefaultsToUserDefaults`, `DidMigrateStartPageDefaultSidebarVisibility`, `DidMigrateToCoreSpotlightBasedHistorySearch`, `DidMigrateToMoreRestrictiveFileURLPolicy`, `DidMigrateWebDriverAllowRemoteAutomation`, `DidMigrateWebExtensionSQLiteStorageToWebKit`, `DidReportHistorySettings`, `DidShowWhatsNewInSafari27`, `DidUpdateCoreSpotlightBookmarksDataOnUpgrade`, `ExtensionsPreferences`, `GeneralPreferences`, `IIO_LaunchInfo`, `LastCloudHistoryConfigurationUpdateTime`, `LastKnownStartPageBackgroundImageName`, `LastOSVersionSafariWasLaunchedOn`, `LastOpenedSubPaneInWebsitesPrefPane`, `LastSandboxFileExtensionMaintenanceDate`, `LastSharedLinksMessageTraceTime`, `LastUsageRetentionSettingsSnapshotTime`, `Locale`, `MagicExtensionsLastDailyReportTime`, `MinimumWidths`, `NSPreferencesContentSize`, `NSPreferencesSelectedIndex`, `NSWindow Frame BrowserWindowFrame`, `NSWindow Frame NSSpellCheckerSpellingPanel`, `NSWindow Frame NSSpellCheckerSubstitutionsPanel2`, `NSWindow Frame Preferences`, `NewestLaunchedSafariVersion`, `NotifyMeWhenLastDailyReportTime`, `OpenWindows`, `PasswordsPreferences`, `PreferencesModulesMinimumWidths`, `PrivacyPreferences`, `PrivacyReportStartPageData`, `PrivacyReportStartPageNumberOfTrackers`, `ProfilesPreferences`, `ResumeBrowsingLastDailyReportTime`, `SafariProfilesLastActiveProfileUUIDString`, `SafariVersionForExperimentalFeatures`, `SearchPreferences`, `SearchString`, `SecurityPreferences`, `SuccessfulLaunchTimestamp`, `TabsPreferences`, `URLs`, `WBSBookmarksClusterTimestamp`, `WBSCloudKitStartPageSectionOrder`, `WBSDateOfLastPruningOfInactiveCloudExtensionDevices`, `WBSDateOfLastSaveOfCurrentCloudExtensionDevice`, `WBSDidApplyStartPageSectionPositionHealForRdar177455102`, `WBSOfflineSearchDisablementKey`, `WBSOfflineSearchSuggestionsModelGoogleWasDefaultSearchEngineKey`, `WBSOfflineSearchSuggestionsModelLastUpdateDateKey`, `WBSOfflineSearchSuggestionsModelLastUsedLocaleIdentifierKey`, `WBSOnboardingStatesDefaultsKeyV0.2`, `WBSPasswordWarningTopFraudTargetsLastUpdate`, `WBSPerSiteSettingSyncInitialSyncCompletedKey`, `WBSPeriodicSyncSuccessesCount`, `WBSPrivacyProxyAvailabilityAccountType`, `WBSPrivacyProxyAvailabilityActiveOnDefaultNetwork`, `WBSPrivacyProxyAvailabilityServiceStatus`, `WBSPrivacyProxyAvailabilitySubscriberTier`, `WBSPrivacyProxyAvailabilitySubscriberTierUnavailableInUserCountry`, `WBSPrivacyProxyAvailabilityTraffic`, `WBSProfilesWithSpecifiedStartPageBackgroundImage`, `WBSRemoteAutoFillQuirksLastUpdateTime`, `WBSSpotlightBookmarksMigratedToStableIdentifiers`, `WBSSpotlightHistoryMigratedToStableIdentifiers`, `WebFeatureFlagSettings`, `WebsitesPreferences`, `com.apple.MobileAsset.SafariBackgroundImage.UpdateDate`, `com.apple.WebPrivacy.ResourceMonitorURLsVersion`, `com.apple.WebPrivacy.TrackingResourceRequestContentBlockerVersion`, `customizationSyncServerToken`, `familySharingTipAcknowledgementDate`, `generalSharingTipAcknowledgementDate`, `groupIdentifiersToDeleteAllItemsFrom`, `groupIdentifiersToMoveContributedCredentialsBackToPersonalKeychainFrom`, `lastPasswordWarningManagerUpdate`, `lastPasswordWarningManagerUpdateHasNewWarnings`, `lastPasswordWarningManagerUpdateHashes`, `mostSeenKnownTrackerDomain`, `numberOfFirstParties`, `numberOfTrackers`, `ratioOfTrackedFirstPartiesToAllVisited`, `settingsSyncAccountDSIDHash`
