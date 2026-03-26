-- ─  vim: fdm=marker foldlevel=0 foldenable sw=4 ts=4 sts=4 nocursorline
-- ────────────────────────────────────────────────────────────────────────────────────────
-- Neovim Configuration
-- ────────────────────────────────────────────────────────────────────────────────────────

-- Setup package manager {{{

local ensure_packer = function()
  local fn = vim.fn
  local install_path = fn.stdpath('data')..'/site/pack/packer/start/packer.nvim'
  if fn.empty(fn.glob(install_path)) > 0 then
    fn.system({'git', 'clone', '--depth', '1', 'https://github.com/wbthomason/packer.nvim', install_path})
    vim.cmd [[packadd packer.nvim]]
    return true
  end
  return false
end

local packer_bootstrap = ensure_packer()

local packer = require 'packer'

-- }}}
-- packages {{{
packer.startup(function(use)
  use 'wbthomason/packer.nvim'
  -- use '~/.local/share/nvim/site/pack/packer/start/tangerine.nvim'

  use "Olical/fennel.vim"

  -- Plugins from vim.pack.add
  use 'folke/which-key.nvim'
  use 'stevearc/oil.nvim'
  use 'markonm/traces.vim'
  use 'ethanholz/nvim-lastplace'
  use 'nvim-mini/mini.nvim'

  -- Essential plugins
  use 'nvim-lua/plenary.nvim'  -- Lua functions used by many plugins
  use 'nvim-lua/popup.nvim'    -- Popup API implementation for Neovim

  -- Colorscheme
  use "rose-pine/neovim"
  use 'folke/tokyonight.nvim'

  -- LSP, completion, and snippets
  use 'neovim/nvim-lspconfig'  -- LSP configurations
  -- use 'hrsh7th/nvim-cmp'       -- Autocompletion plugin
  use 'hrsh7th/cmp-nvim-lsp'   -- LSP source for nvim-cmp
  use 'hrsh7th/cmp-buffer'     -- Buffer source for nvim-cmp
  use 'hrsh7th/cmp-path'       -- Path source for nvim-cmp
  use 'saadparwaiz1/cmp_luasnip'  -- Snippet source for nvim-cmp
  use 'L3MON4D3/LuaSnip'       -- Snippet engine
  use 'rafamadriz/friendly-snippets'  -- Collection of snippets
  use 'stevearc/conform.nvim'

  -- Treesitter for syntax highlighting
  use 'nvim-treesitter/nvim-treesitter'  -- Treesitter configurations

  -- Version Control
  use 'tpope/vim-fugitive'
  use 'lewis6991/gitsigns.nvim'
  use 'mbbill/undotree'
  use 'TimUntersberger/neogit'

  -- Status line
  use 'nvim-lualine/lualine.nvim'

  -- Fuzzy finder
  use 'nvim-telescope/telescope.nvim'
  use 'nvim-telescope/telescope-fzf-native.nvim'

  -- Commenting
  use 'numToStr/Comment.nvim'

  -- Terminal integration
  use 'voldikss/vim-floaterm'
  use 'akinsho/toggleterm.nvim'

  -- Automatically set up configuration after cloning packer.nvim
  if packer_bootstrap then
    require('packer').sync()
  end
end)

-- }}}
-- file associations {{{

vim.cmd [[
augroup file_associations
  autocmd!
  autocmd BufRead,BufNewFile *.md       setlocal filetype=markdown   syntax =markdown
  autocmd BufRead,BufNewFile *.markdown setlocal filetype=markdown   syntax =markdown
  autocmd BufRead,BufNewFile *.ts       setlocal filetype=typescript syntax =typescript
  autocmd BufRead,BufNewFile *.pgf      setlocal filetype=tex        syntax =tex
  autocmd BufRead,BufNewFile *.tikz     setlocal filetype=tex        syntax =tex
  autocmd BufRead,BufNewFile *.pdf_tex  setlocal filetype=tex        syntax =tex
  autocmd BufRead,BufNewFile .latexmkrc setlocal filetype=perl       syntax =perl

  autocmd BufEnter *.{js,jsx,ts,tsx} :syntax sync fromstart
  autocmd BufLeave *.{js,jsx,ts,tsx} :syntax sync clear
augroup END

autocmd filetype markdown setlocal nonumber norelativenumber
]]

-- }}}

-- lualine {{{

require("lualine").setup({
	options = {
		theme = "catppuccin",
		globalstatus = true,
		component_separators = { left = "|", right = "|" },
	},
	sections = {
		lualine_a = {
			{
				function()
					return "󱐌"
				end,
				separator = { right = " " },
			},
		},
		lualine_b = {
			"filename",
			"diagnostics",
		},
		lualine_c = {
			{
				"branch",
				icon = "",
			},
		},
		lualine_x = { "filetype" },
		lualine_y = {},
		lualine_z = { "progress", "location" },
	},
	inactive_sections = {
		lualine_a = {},
		lualine_b = {},
		lualine_c = { "filename" },
		lualine_x = { "progress", "location" },
		lualine_y = {},
		lualine_z = {},
	},
})
	
-- }}}
