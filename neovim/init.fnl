;; vim: fdm=marker foldlevel=0 foldenable sw=4 ts=4 sts=4 nocursorline
;; fnl/init.fnl
;; ────────────────────────────────────────────────────────────────────────────────
;; Neovim Configuration in Fennel
;; ────────────────────────────────────────────────────────────────────────────────

(set vim.opt.cmdheight 3)
(set vim.opt.cursorline false)
(set vim.opt.winbar "%=%m %f")

(vim.loader.enable)

(vim.cmd "set clipboard+=unnamedplus")

; editorconfig {{{
(set vim.g.editorconfig true)
(set vim.g.EditorConfig_exclude_patterns #{"fugitive://.*" "scp://.*"})
; }}}
; helper functions {{{

(fn remove-neovim-cmd [oldname]
  (vim.api.nvim_create_user_command oldname "" {})
  (vim.api.nvim_del_user_command oldname))

(fn add-neovim-cmd [name action]
  (vim.api.nvim_create_user_command name action {}))

(fn normal-mode-set [before after]
  (vim.keymap.set :n before after {:noremap true :silent true}))

(fn insert-mode-set [before after]
  (vim.keymap.set :i before after {:noremap true}))

(fn visual-mode-set [before after]
  (vim.keymap.set :v before after {:noremap true}))

(fn bin-exists [cmd]
  (= 1 (vim.fn.executable cmd)))

(fn buffer-remapper [buffer]
  {:normal-mode-set (fn [before after]
                      (vim.api.nvim_buf_set_keymap buffer :n before after
                                                   {:noremap true :silent true}))
   :local-leader-set (fn [before after]
                       (vim.api.nvim_buf_set_keymap buffer :n
                                                    (.. :<localleader before)
                                                    after
                                                    {:noremap true
                                                     :silent true}))})

(fn get-git-root []
  (let [dot-git-path (vim.fn.finddir :.git ".;")]
    (vim.fn.fnamemodify dot-git-path ":h")))

;; }}}
; imports {{{

(local plugins 
    {
     :cmnt (require :Comment)
     ; :cmp (require :nvim-cmp)
     ; :cmp-buffer (require :cmp-buffer)
     ; :cmp-lsp (require :cmp-nvim-lsp)
     ; :cmp-luasnip (require :cmp-luasnip)
     ; :cmp-path (require :cmp-path)
     :conform (require :conform)
     ; :floaterm (require :floaterm)
     ; :friendly-snippets (require :friendly-snippets)
     :gitsigns (require :gitsigns)
     :lastplace (require :nvim-lastplace)
     :lspconfig (require :lspconfig)
     :lualine (require :lualine)
     :luasnip (require :luasnip)
     :mini (require :mini)
     :neogit (require :neogit)
     :oil (require :oil)
     :plenary (require :plenary)
     :popup (require :popup)
     :rosepine (require :rose-pine)
     :telescope (require :telescope)
     ; :telescope-fzf (require :telescope-fzf)
     :toggleterm (require :toggleterm)
     :treesitter (require :nvim-treesitter)
     :wk (require :which-key)
     })

(local cmnt (require :Comment))
; (local cmp (require :nvim-cmp))
; (local cmp-buffer (require :cmp-buffer))
; (local cmp-lsp (require :cmp-nvim-lsp))
; (local cmp-luasnip (require :cmp-luasnip))
; (local cmp-path (require :cmp-path))
(local conform (require :conform))
; (local floaterm (require :floaterm))
; (local friendly-snippets (require :friendly-snippets))
(local gitsigns (require :gitsigns))
(local lastplace (require :nvim-lastplace))
(local lspconfig (require :lspconfig))
(local lualine (require :lualine))
(local luasnip (require :luasnip))
(local mini (require :mini))
(local neogit (require :neogit))
(local oil (require :oil))
(local plenary (require :plenary))
(local popup (require :popup))
(local rosepine (require :rose-pine))
(local telescope (require :telescope))
; (local telescope-fzf (require :telescope-fzf))
(local toggleterm (require :toggleterm))
(local treesitter (require :nvim-treesitter))
(local wk (require :which-key))

(cmnt.setup {})
(lastplace.setup {})
(neogit.setup {})

(rosepine.setup {:styles {:transparency true}})
(vim.cmd "colorscheme rose-pine")

;; oil.nvim setup
(oil.setup
  {:keymaps
    { "<BS>" "actions.parent" }
  })

;; gitsigns.nvim setup
(gitsigns.setup {:signs {:add {:text "│"}
                         :change {:text "│"}
                         :delete {:text "│"}
                         :topdelete {:text "│"}
                         :changedelete {:text "│"}}
                 :numhl false
                 :linehl false
                 :yadm {:enable true}})

; }}}
; file associations {{{

; (vim.cmd [[
; augroup file_associations
;   autocmd!
;   autocmd BufRead,BufNewFile *.md       setlocal filetype=markdown   syntax =markdown
;   autocmd BufRead,BufNewFile *.markdown setlocal filetype=markdown   syntax =markdown
;   autocmd BufRead,BufNewFile *.ts       setlocal filetype=typescript syntax =typescript
;   autocmd BufRead,BufNewFile *.pgf      setlocal filetype=tex        syntax =tex
;   autocmd BufRead,BufNewFile *.tikz     setlocal filetype=tex        syntax =tex
;   autocmd BufRead,BufNewFile *.pdf_tex  setlocal filetype=tex        syntax =tex
;   autocmd BufRead,BufNewFile .latexmkrc setlocal filetype=perl       syntax =perl
;   ; autocmd BufEnter *.{js,jsx,ts,tsx} :syntax sync fromstart
;   ; autocmd BufLeave *.{js,jsx,ts,tsx} :syntax sync clear
; augroup END
; autocmd filetype markdown setlocal nonumber norelativenumber
; ]])

; }}}
; syntax highlighting {{{
(local syntax-group
       (vim.api.nvim_create_augroup :SyntaxFromStart {:clear true}))

; (vim.api.nvim_create_autocmd
;   #{"BufEnter" "BufLeave"}
;   {:pattern "*.{js,jsx,ts,tsx}"
;    :command "syntax sync fromstart"
;    :group syntax-group})

; (vim.api.nvim_create_autocmd #{"BufRead" "BufNewFile"}
;   {:pattern "*.fnl"
;    :callback (fn [] (vim.cmd "set filetype=fennel"))})

(vim.cmd "hi Folded guifg=none guibg=none ctermfg=none ctermbg=none")
; }}}
; key mapping {{{
(insert-mode-set :jj :<Esc>)
(normal-mode-set ";" ":")
(normal-mode-set :<C-d> :<C-d>zz)
(normal-mode-set :<C-u> :<C-u>zz)
(normal-mode-set :<leader>/ ":%s/")
(normal-mode-set :Q "@q")
(normal-mode-set :U :<C-R>)
(normal-mode-set "+" :<c-a>)
(normal-mode-set "-" :<c-x>)
(normal-mode-set :<BS> ":Oil<cr>")
(visual-mode-set :J ":m '>+1<CR>gv=gv")
(visual-mode-set :K ":m '<-2<CR>gv=gv")
(visual-mode-set :Q ":normal @q")
; }}}
; bookmarks {{{

(when (bin-exists :brew)
  (add-neovim-cmd :Brew "edit $HOMEBREW_BUNDLE_FILE"))

(when (bin-exists :zsh)
  (add-neovim-cmd :Shell "edit $ZDOTDIR/.zshrc")
  (add-neovim-cmd :Env "edit $ZDOTDIR/.zshenv"))

(when (and (not (bin-exists :zsh)) (bin-exists :bash))
  (add-neovim-cmd :Shell "edit $HOME/.bashrc")
  (add-neovim-cmd :Env "edit $HOME/.profile"))

(add-neovim-cmd :Yadm "edit $XDG_CONFIG_HOME/yadm/bootstrap")
(when (bin-exists :yadm)
  (remove-neovim-cmd :Yadm))

; }}}
; aliases {{{

;; LSP-related commands
(add-neovim-cmd :Definition (fn [] (vim.lsp.buf.definition)))
(add-neovim-cmd :Declaration (fn [] (vim.lsp.buf.declaration)))
(add-neovim-cmd :TypeDefinitions ":Telescope lsp_type_definitions")
(add-neovim-cmd :References ":Telescope lsp_references theme=dropdown")
(add-neovim-cmd :Implementations
                ":Telescope lsp_implementations theme=dropdown")
(add-neovim-cmd :H (fn [] (vim.lsp.buf.signature_help)))
(add-neovim-cmd :DocumentSymbols
                ":Telescope lsp_document_symbols theme=dropdown")
(add-neovim-cmd :WorkspaceSymbols
                ":Telescope lsp_workspace_symbols theme=dropdown")
(add-neovim-cmd :DynamicSymbols
                ":Telescope lsp_dynamic_workspace_symbols theme=dropdown")
(add-neovim-cmd :Rg ":Telescope live_grep theme=dropdown")
(add-neovim-cmd :Rename (fn [] (vim.lsp.buf.rename)))

;; Misc / external plugin commands
(add-neovim-cmd :Cd "cd %:p:h")
(add-neovim-cmd :Source ":!source %")

;; Git / project commands
(add-neovim-cmd :CdGitRoot
                (fn [] (vim.api.nvim_set_current_dir (get-git-root))))

(when (bin-exists :rtx)
  (add-neovim-cmd :Rtx
                  (fn []
                    (vim.api.nvim_set_current_dir (get-git-root))
                    (vim.api.nvim_command ":e .rtx.toml"))))

(add-neovim-cmd :Dotenv
                (fn []
                  (vim.api.nvim_set_current_dir (get-git-root))
                  (vim.api.nvim_command ":sp .env")))

(when (bin-exists :direnv)
  (add-neovim-cmd :Envrc
                  (fn []
                    (vim.api.nvim_set_current_dir (get-git-root))
                    (vim.api.nvim_command ":sp .envrc"))))

;; Floaterm commands
(when (bin-exists :k9s) (add-neovim-cmd :K9s "FloatermNew --autoclose=0 k9s"))
(when (bin-exists :mprocs)
  (add-neovim-cmd :Mprocs "FloatermNew --autoclose=0 mprocs"))
(when (bin-exists :kubectx)
  (add-neovim-cmd :Kubectx "FloatermNew --autoclose=0 kubectx"))
(when (bin-exists :kubens)
  (add-neovim-cmd :Kubens "FloatermNew --autoclose=0 kubens"))
(when (bin-exists :lazygit)
  (add-neovim-cmd :Lgit "FloatermNew --autoclose=0 lazygit"))

;}}}


;; ────────────────────────────────────────────────────────────────────────────────
;; This loads the legacy config
(vim.cmd "lua require('init')")
