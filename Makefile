# Variables
STOW := stow
XDG_CONFIG_HOME ?= $(HOME)/.config
DOTFILES_DIR := $(shell pwd)

# Targets
.PHONY: all help clean fish ghostty git helix homebrew mise neovim ssh zed

all: fish ghostty git helix homebrew mise neovim ssh zed

help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "Targets:"
	@echo "  all       Install all dotfiles"
	@echo "  clean     Remove all symlinks"
	@echo "  fish      Install fish config"
	@echo "  ghostty   Install ghostty config"
	@echo "  git       Install git config"
	@echo "  helix     Install helix config"
	@echo "  homebrew  Install homebrew config"
	@echo "  mise      Install mise config and trust config"
	@echo "  neovim    Install neovim config (to nvim/)"
	@echo "  ssh       Install ssh config"
	@echo "  zed       Install zed config"

# Helper functions
define stow_cmd
	@echo "Stowing $(1)..."
	@mkdir -p $(XDG_CONFIG_HOME)/$(2)
	$(STOW) -t $(XDG_CONFIG_HOME)/$(2) $(1)
endef

define unstow_cmd
	@echo "Unstowing $(1)..."
	$(STOW) -D -t $(XDG_CONFIG_HOME)/$(2) $(1)
endef

# Package rules
fish:
	$(call stow_cmd,fish,fish)

ghostty:
	$(call stow_cmd,ghostty,ghostty)

git:
	$(call stow_cmd,git,git)

helix:
	$(call stow_cmd,helix,helix)

homebrew:
	$(call stow_cmd,homebrew,homebrew)

mise:
	$(call stow_cmd,mise,mise)
	mise trust $(DOTFILES_DIR)/mise/config.toml

neovim:
	$(call stow_cmd,neovim,nvim)

ssh:
	$(call stow_cmd,ssh,ssh)

zed:
	$(call stow_cmd,zed,zed)

# Clean rule
clean:
	$(call unstow_cmd,fish,fish)
	$(call unstow_cmd,ghostty,ghostty)
	$(call unstow_cmd,git,git)
	$(call unstow_cmd,helix,helix)
	$(call unstow_cmd,homebrew,homebrew)
	$(call unstow_cmd,mise,mise)
	$(call unstow_cmd,neovim,nvim)
	$(call unstow_cmd,ssh,ssh)
	$(call unstow_cmd,zed,zed)
