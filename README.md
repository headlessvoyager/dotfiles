# Dotfiles

> There's no place like ~/

My dotfiles are organized into folders named after their respective applications (i.e. neovim, git, etc). Dotfiles are those often hidden configuration files that live in your system. They can be essential tools for software developers, enabling customized setups and workflows.

## Tool Management Overview

This table provides a consolidated view of all tools and configurations managed within this repository, along with their primary management method.

| Tool                    | Type                      | Purpose                                                    | Managed By             |
| :---------------------- | :------------------------ | :--------------------------------------------------------- | :--------------------- |
| Bun                     | JavaScript Runtime        | Fast all-in-one JS toolkit.                                | Mise                   |
| Fish                    | Shell                     | Interactive command-line shell.                            | Installed Directly     |
| GNU Stow                | Symlinking Tool           | Manages symbolic links for dotfiles.                       | Core Tool              |
| Ghostty                 | Terminal Emulator         | Modern and fast terminal emulator.                         | Homebrew (Application) |
| Git                     | Version Control           | Manages source code and configuration history.             |                        |
| Gradle                  | Build Automation Tool     | Build automation tool for Java-based projects.             | Mise                   |
| Helix                   | Text Editor               | Modern, collaborative text editor.                         | Mise                   |
| Homebrew                | Package Manager           | Installs and manages software packages on macOS.           | Core Tool              |
| Jujutsu (jj)            | Version Control           | Manages repository history and changes.                    | Core VCS               |
| Julia                   | Programming Language      | High-level, high-performance dynamic programming language. | Mise                   |
| Mise                    | Tool Version Manager      | Manages multiple versions of development tools.            | Core Tool              |
| Neovim                  | Text Editor               | Highly extensible text editor (Vim fork).                  | Homebrew CLI           |
| Node.js                 | JavaScript Runtime        | JavaScript runtime environment.                            | Mise                   |
| OpenCode                | Code Editor               | IDE for Windows, macOS and Linux.                          | Homebrew CLI           |
| Prettier                | Code Formatter            | Opinionated code formatter.                                | npm package (Mise)     |
| Python                  | Programming Language      | General-purpose programming language.                      | Mise                   |
| SSH                     | Remote Access Protocol    | Securely connects to remote systems.                       | Homebrew (Application) |
| Zed                     | Text Editor               | A high-performance, multiplayer code editor.               | Mise                   |
| Zig                     | Programming Language      | General-purpose programming language.                      | Mise                   |
| alt-tab                 | Application               | Enhances macOS alt-tab functionality.                      | Homebrew (Application) |
| ant                     | Build Automation Tool     | Build automation tool (Java).                              | Homebrew CLI           |
| appcleaner              | Application               | Uninstaller for macOS applications.                        | Homebrew (Application) |
| aria2                   | Download Utility          | High-speed download utility.                               | Homebrew CLI           |
| auth0                   | CLI Tool                  | Auth0 CLI for managing authentication.                     | Homebrew CLI           |
| beardedspice            | Application               | Control media playback in macOS.                           | Homebrew (Application) |
| blender                 | Application               | 3D creation suite.                                         | Homebrew (Application) |
| burp-suite              | Application               | Web vulnerability scanner.                                 | Homebrew (Application) |
| caffeine                | Application               | Prevents Mac from sleeping.                                | Homebrew (Application) |
| charles                 | Application               | Web debugging proxy.                                       | Homebrew (Application) |
| claude-code             | Application               | Claude AI for code.                                        | Homebrew (Application) |
| coreutils               | Core Utilities            | GNU core utilities.                                        | Homebrew CLI           |
| cubicsdr                | Application               | SDR application.                                           | Homebrew (Application) |
| cyberduck               | Application               | FTP, SFTP, WebDAV, S3 browser.                             | Homebrew (Application) |
| discord                 | Application               | Communication platform.                                    | Homebrew (Application) |
| dropbox                 | Application               | Cloud storage service.                                     | Homebrew (Application) |
| epic-games              | Application               | Epic Games Store launcher.                                 | Homebrew (Application) |
| fd                      | File Search Utility       | A simple, fast, and user-friendly alternative to `find`.   | Homebrew CLI           |
| fzf                     | Command-line fuzzy finder | Interactive Unix filter for command-line use.              | Homebrew CLI           |
| gh                      | GitHub CLI                | Command-line interface for GitHub.                         | Homebrew CLI           |
| gnu-sed                 | Stream Editor             | GNU stream editor.                                         | Homebrew CLI           |
| gnupg                   | Encryption/Signing Tool   | GNU Privacy Guard for encryption and signing.              | Homebrew CLI           |
| gpg-suite-no-mail       | Application               | GPG Suite without mail support.                            | Homebrew (Application) |
| gqrx                    | Application               | SDR receiver software.                                     | Homebrew (Application) |
| grep                    | Text Searching Utility    | Text searching utility.                                    | Homebrew CLI           |
| hackrf                  | SDR Platform              | Software Defined Radio platform.                           | Homebrew CLI           |
| hiddenbar               | Application               | Hides menu bar items.                                      | Homebrew (Application) |
| hopenpgp-tools          | PGP Tools                 | HopenPGP tools.                                            | Homebrew CLI           |
| ical-buddy              | Calendar Utility          | Calendar integration utility.                              | Homebrew CLI           |
| inkscape                | Application               | Vector graphics editor.                                    | Homebrew (Application) |
| itsycal                 | Application               | macOS calendar menu bar app.                               | Homebrew (Application) |
| jq                      | JSON Processor            | Lightweight and flexible command-line JSON processor.      | Homebrew CLI           |
| karabiner-elements      | Application               | Powerful key remapper for macOS.                           | Homebrew (Application) |
| keka                    | Application               | File archiver.                                             | Homebrew (Application) |
| kubectx                 | Kubernetes Tool           | Switch between contexts (Kubernetes).                      | Homebrew CLI           |
| libbladerf              | Library                   | BladeRF library.                                           | Homebrew CLI           |
| librtlsdr               | Library                   | RTL-SDR library.                                           | Homebrew CLI           |
| lua-language-server     | Language Server           | Language server for Lua.                                   | Homebrew CLI           |
| make                    | Build Automation          | Automates build and installation tasks via Makefile.       |                        |
| minikube                | Kubernetes Tool           | Run Kubernetes locally.                                    | Homebrew CLI           |
| monitorcontrol          | Application               | Control Mac display settings.                              | Homebrew (Application) |
| mpv                     | Media Player              | Media player.                                              | Homebrew CLI           |
| nmap                    | Network Scanner           | Network scanner.                                           | Homebrew CLI           |
| npm                     | Package Manager           | Node Package Manager for JavaScript.                       | Managed by Node.js     |
| obsidian                | Application               | Knowledge base and note-taking app.                        | Homebrew (Application) |
| openemu                 | Application               | Game emulation frontend.                                   | Homebrew (Application) |
| openscad                | Application               | 3D CAD modeler.                                            | Homebrew (Application) |
| pinentry-mac            | PIN Entry Program         | PIN entry program for GnuPG on macOS.                      | Homebrew CLI           |
| portaudio               | Audio I/O Library         | Cross-platform audio I/O library.                          | Homebrew CLI           |
| proxychains-ng          | Network Proxy Utility     | Network proxy utility.                                     | Homebrew CLI           |
| rancher                 | Application               | Kubernetes management platform.                            | Homebrew (Application) |
| raycast                 | Application               | Productivity tool for macOS.                               | Homebrew (Application) |
| react-native-debugger   | Application               | Debugger for React Native applications.                    | Homebrew (Application) |
| rectangle               | Application               | Window management utility.                                 | Homebrew (Application) |
| ripgrep                 | Code Search Utility       | Extremely fast line-oriented search utility.               | Homebrew CLI           |
| rtl-sdr                 | SDR Driver Library        | RTL-SDR dongle drivers.                                    | Homebrew CLI           |
| signal                  | Application               | Secure messaging app.                                      | Homebrew (Application) |
| skim                    | Application               | PDF reader and annotation tool.                            | Homebrew (Application) |
| soapyrtlsdr             | SDR Support               | SoapySDR support for RTL-SDR.                              | Homebrew CLI           |
| spotify                 | Application               | Music streaming service.                                   | Homebrew (Application) |
| spotifyd                | Spotify Daemon            | Spotify daemon.                                            | Homebrew CLI           |
| steam                   | Application               | Digital distribution platform for games.                   | Homebrew (Application) |
| syncthing               | File Synchronization      | Continuous file synchronization.                           | Homebrew CLI           |
| tailscale-app           | Application               | Mesh VPN client.                                           | Homebrew (Application) |
| temurin                 | Application               | OpenJDK distribution.                                      | Homebrew (Application) |
| transmission            | Application               | BitTorrent client.                                         | Homebrew (Application) |
| trash                   | File Utility              | Move files to trash.                                       | Homebrew CLI           |
| tree                    | Directory Listing Utility | Directory listing utility.                                 | Homebrew CLI           |
| ubersicht               | Application               | Run dashboards and widgets on your desktop.                | Homebrew (Application) |
| ultimaker-cura          | Application               | 3D printing slicer.                                        | Homebrew (Application) |
| utm                     | Application               | Virtual machine manager.                                   | Homebrew (Application) |
| visual-studio-code      | Application               | Code editor by Microsoft.                                  | Homebrew (Application) |
| vlc                     | Application               | Cross-platform multimedia player.                          | Homebrew (Application) |
| volk                    | Math Library              | Vector optimized math libraries.                           | Homebrew CLI           |
| wget                    | File Downloader           | File downloader.                                           | Homebrew CLI           |
| whatsapp                | Application               | Messaging app.                                             | Homebrew (Application) |
| wireshark-app           | Application               | Network protocol analyzer.                                 | Homebrew (Application) |
| xdg-ninja               | Compliance Tool           | Ensures XDG Base Directory Specification compliance.       | Homebrew CLI           |
| xquartz                 | Application               | X Window System server for macOS.                          | Homebrew (Application) |
| ykman                   | YubiKey Manager           | YubiKey manager.                                           | Homebrew CLI           |
| yubikey-personalization | YubiKey Tool              | YubiKey personalization tool.                              | Homebrew CLI           |
| zellij                  | Terminal Multiplexer      | Terminal multiplexer.                                      | Homebrew CLI           |
| zen                     | Application               | Minimalist text editor.                                    | Homebrew (Application) |
| zoxide                  | Directory Navigation      | Smarter `cd` command.                                      | Homebrew CLI           |
| zstd                    | Compression Algorithm     | Fast lossless compression algorithm.                       | Homebrew CLI           |

## Fonts

- Hack
- ia writer quattro
- Iosevka
- Iosevka Nerd Font
- Jetbrains Mono

## GNU Stow - My dotfile manager

GNU Stow creates symbolic links to dotfiles, pointing the true config files to the dotfiles in their respective folders. To symlink these files to your home directory, you have to run the following command on any of the folders you want to symlink with your home directory.

## Version control

This repo is managed by the jiujitsu version control system.
It's not pushed to any remote repository.
Commits are made in the conventional commit format.
