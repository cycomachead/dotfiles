# Homebrew and tools.
which -s brew
if [[ $? != 0 ]] ; then
    # Install Homebrew
    echo "Installing homebrew";
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    brew update
fi

# A fresh Apple silicon install isn't on the PATH of this shell yet.
if ! which -s brew && [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

brew doctor

brew install bash
brew install bash-completion2
brew install git
brew install asdf

## Get essential apps setup ASAP
export HOMEBREW_CASK_OPTS="--no-quarantine"

brew install 1password
open -a 1password
brew install launchbar
brew install python3
brew install slack
brew install visual-studio-code@insiders
brew install zoom
brew install fantastical


open -a launchbar
# Use the Brewfile in the root of the repo.
BREW_PREFIX=`brew --prefix`

# Switch to using brew-installed bash as default shell
"$(dirname "$0")/login_shell.sh"

python3 -m pip install --upgrade pip

# Pip for default python
# sudo easy_install pip
pip3 install virtualenv

# Setup Ruby
# TODO: Setup asdf

# gem install jekyll bundler

# sudo gem update --system

# Install everything from a Brewfile; defaults to the Mac Pro's.
# Regenerate one for this machine with brew/update.sh
brew bundle install --file="${BREWFILE:-$(dirname "$0")/../brew/Brewfile.Yosemite-Pro}"

brew cleanup
