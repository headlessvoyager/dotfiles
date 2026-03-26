#!/bin/bash

export HOMEBREW_BUNDLE_FILE="$XDG_CONFIG_HOME/homebrew/Brewfile"

brew update
brew upgrade

brew bundle --cleanup
brew bundle

brew cleanup
brew cleanup -s

unset HOMEBREW_BUNDLE_FILE
