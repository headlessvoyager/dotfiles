# Dotfiles Project Context

This repository is a personal configuration management project (dotfiles) using **Jujutsu (jj)** as the version control system, backed by Git.

## Project Overview

- **Purpose**: To manage and version-control system configuration files (e.g., shell profiles, editor configs, tool settings).
- **Core Technologies**:
  - **Jujutsu (`jj`)**: An experimental version control system that provides a powerful and flexible workflow.
  - **Git**: The underlying storage backend for the repository.
  - **GNU Stow**: Used to symlink configuration files from the repository to their appropriate locations (typically `$XDG_CONFIG_HOME`).

## Management Commands

### Jujutsu Workflow

- **Check Status**: `jj status`
- **View History**: `jj log`
- **Create New Change**: `jj new`
- **Describe Change**: `jj describe -m "description"`
- **Abandon Change**: `jj abandon`

### Git Integration

- **Sync with Git**: `jj git export` (to push changes to the Git backend) and `jj git import` (to pull changes from the Git backend).

### Installation & Symlinking

- **Run Install Script**: `./scripts/install.sh`
- **Configuration**: Managed via `stow-config.json`. Each entry defines a `package` (directory in the repo) and a `target` (installation destination).

## Repository Structure

- `fish/`: Fish shell configuration and functions.
- `ghostty/`: Ghostty terminal configuration.
- `git/`: Git global configuration (`config`, `hv.gitconfig`, `ignore`).
- `helix/`: Helix editor configuration.
- `homebrew/`: Brewfile and lockfile for package management.
- `mise/`: Mise configuration for tool versioning.
- `neovim/`: Neovim configuration (Init files, Lua plugins).
- `scripts/`: Utility scripts, including `install.sh`.
- `ssh/`: SSH client configuration.
- `zed/`: Zed editor settings and keymaps.

## Development Conventions

- **Structure**: Dotfiles are organized into subdirectories at the root, each corresponding to a tool or application.
- **Symlinking**: Use the `./scripts/install.sh` script to apply changes to the system. Ensure any new configuration directories are added to `stow-config.json`.
- **Version Control**: Prefer using `jj` commands over direct `git` commands to maintain the Jujutsu workflow.
