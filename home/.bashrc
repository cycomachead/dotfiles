#! /usr/bin/env bash
# This file is sourced by bash_profile, close to the top.
# Assumes brew is loaded -- brew is installed on every machine using these
# dotfiles, macOS and Linux alike -- so all PATH additions should occur here.

# macOS-only sections are gated on this. Everything else is portable.
IS_MACOS=false
[ "$(uname -s)" = "Darwin" ] && IS_MACOS=true

# Shorthand just for readability.
BREW=$HOMEBREW_PREFIX;

# Lua: mise provides lua 5.1 + luarocks. Projects that need LUA_PATH
# (e.g. OpenResty apps like snapCloud) set it in their own mise.toml.

if $IS_MACOS; then
  # This is odd... https://stackoverflow.com/a/53404317
  export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES

  # NOTE: this *replaces* PATH rather than appending to it, so it must stay
  # macOS-only -- on Linux it would throw away the real system PATH.
  export PATH='/usr/local/bin:/System/Cryptexes/App/usr/bin:/usr/bin:/bin:/usr/sbin:/sbin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/local/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/appleinternal/bin:/Library/Apple/usr/bin:/Library/TeX/texbin:./bin:/Users/michael/.luarocks/bin:/Users/michael/bin:/Users/michael/Library/Python/3.9/bin:/Users/michael/Library/TexShop/bin:/Library/Tex/texbin:/opt/X11/bin'
fi

# Homebrew goes ahead of the system dirs (the PATH above was reset), so its
# bash, git, curl, python, etc. are used instead of Apple's.
export PATH="$BREW/bin:$BREW/sbin:$PATH"

# Brew bin paths already loaded so brew can be loaded.
paths=(
  "./bin"
  "$HOME/bin"
  "/usr/bin"
  "/usr/sbin"
  "/sbin"
  "/bin"
)
if $IS_MACOS; then
  paths+=(
    "/Applications/Visual Studio Code.app/Contents/Resources/app/bin"
    "/Applications/Visual Studio Code - Insiders.app/Contents/Resources/app/bin"
    "/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/appleinternal/bin"
    "/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/bin"
    "/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/local/bin"
    "$HOME/Library/Python/3.9/bin"
    "$HOME/Library/TexShop/bin"
    "/Library/Tex/texbin"
    "/Library/Apple/usr/bin"
    "/opt/X11/bin"
    "/System/Cryptexes/App/usr/bin"
  )
fi
for str in "${paths[@]}"; do
  PATH="$PATH:$str";
done
export PATH

# Homebrew's postgresql@N is keg-only; use the newest one installed.
for pg in $(ls -d "$BREW"/opt/postgresql@*/bin 2>/dev/null | sort -t@ -k2 -n | tail -1); do
  export PATH="$pg:$PATH"
done

if command -v mise > /dev/null 2>&1; then
  eval "$(mise activate bash)"
fi

# Added by LM Studio CLI tool (lms)
export PATH="$PATH:/Users/michael/.lmstudio/bin"
