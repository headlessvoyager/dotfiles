set fish_greeting

set -x XDG_LOCAL_HOME "$HOME/.local"
set -x XDG_DATA_HOME "$XDG_LOCAL_HOME/share"
set -x XDG_CONFIG_HOME "$HOME/.config"
set -x XDG_CACHE_HOME "$HOME/.cache"
set -x XDG_BIN_HOME "$XDG_LOCAL_HOME/bin"

# PATH - Add in priority order (high-priority paths first)
fish_add_path $XDG_BIN_HOME
fish_add_path $HOME/.spicetify
fish_add_path $HOME/programs/google-cloud-sdk/bin
fish_add_path $HOME/radioconda/bin
fish_add_path $HOME/.rd/bin

fish_add_path /opt/homebrew/opt/coreutils/libexec/gnubin
fish_add_path /Applications/Ghostty.app/Contents/MacOS
fish_add_path /Applications/Wireshark.app/Contents/MacOS

# Standard paths (usually already there, but being explicit)
fish_add_path /usr/local/bin
fish_add_path /opt/X11/bin
fish_add_path /opt/pmk/env/global/bin
fish_add_path /usr/local/MacGPG2/bin

fish_add_path /opt/homebrew/bin

# Conda
if command -v conda >/dev/null 2>&1
    set -l conda_setup ("$HOME/radioconda/bin/conda" shell.fish hook 2>/dev/null)
    if test $status -eq 0
        eval $conda_setup
    else
        test -f "$HOME/radioconda/etc/profile.d/conda.fish" && source "$HOME/radioconda/etc/profile.d/conda.fish"
    end
    set -e conda_setup
    conda deactivate 2>/dev/null
end

# GPG & SSH
if command -v gpg >/dev/null 2>&1
    set -x GPG_TTY (tty)
    set -x SSH_AUTH_SOCK (gpgconf --list-dirs agent-ssh-socket)
end

# Mise & Zoxide
if command -v mise >/dev/null 2>&1
    mise activate fish | source
    # eval (zoxide init fish)
end

# Nodenv
if command -v nodenv >/dev/null 2>&1
    nodenv init - --no-rehash fish | source
end

fish_config theme choose "Rosé Pine Dawn"

if status is-interactive
    abbr --add g 'git'
end
