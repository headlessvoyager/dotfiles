-- :fennel:1758683835
vim.opt.cmdheight = 3
vim.opt.cursorline = false
vim.opt.winbar = "%=%m %f"
vim.loader.enable()
vim.cmd("set clipboard+=unnamedplus")
vim.g.editorconfig = true
local function _1_()
  return {["fugitive://.*"] = "scp://.*"}
end
vim.g.EditorConfig_exclude_patterns = _1_
local function remove_neovim_cmd(oldname)
  vim.api.nvim_create_user_command(oldname, "", {})
  return vim.api.nvim_del_user_command(oldname)
end
local function add_neovim_cmd(name, action)
  return vim.api.nvim_create_user_command(name, action, {})
end
local function normal_mode_set(before, after)
  return vim.keymap.set("n", before, after, {noremap = true, silent = true})
end
local function insert_mode_set(before, after)
  return vim.keymap.set("i", before, after, {noremap = true})
end
local function visual_mode_set(before, after)
  return vim.keymap.set("v", before, after, {noremap = true})
end
local function bin_exists(cmd)
  return (1 == vim.fn.executable(cmd))
end
local function buffer_remapper(buffer)
  local function _2_(before, after)
    return vim.api.nvim_buf_set_keymap(buffer, "n", before, after, {noremap = true, silent = true})
  end
  local function _3_(before, after)
    return vim.api.nvim_buf_set_keymap(buffer, "n", ("<localleader" .. before), after, {noremap = true, silent = true})
  end
  return {["normal-mode-set"] = _2_, ["local-leader-set"] = _3_}
end
local function get_git_root()
  local dot_git_path = vim.fn.finddir(".git", ".;")
  return vim.fn.fnamemodify(dot_git_path, ":h")
end
local plugins = {cmnt = require("Comment"), conform = require("conform"), gitsigns = require("gitsigns"), lastplace = require("nvim-lastplace"), lspconfig = require("lspconfig"), lualine = require("lualine"), luasnip = require("luasnip"), mini = require("mini"), neogit = require("neogit"), oil = require("oil"), plenary = require("plenary"), popup = require("popup"), rosepine = require("rose-pine"), telescope = require("telescope"), toggleterm = require("toggleterm"), treesitter = require("nvim-treesitter"), wk = require("which-key")}
local cmnt = require("Comment")
local conform = require("conform")
local gitsigns = require("gitsigns")
local lastplace = require("nvim-lastplace")
local lspconfig = require("lspconfig")
local lualine = require("lualine")
local luasnip = require("luasnip")
local mini = require("mini")
local neogit = require("neogit")
local oil = require("oil")
local plenary = require("plenary")
local popup = require("popup")
local rosepine = require("rose-pine")
local telescope = require("telescope")
local toggleterm = require("toggleterm")
local treesitter = require("nvim-treesitter")
local wk = require("which-key")
cmnt.setup({})
lastplace.setup({})
neogit.setup({})
rosepine.setup({styles = {transparency = true}})
vim.cmd("colorscheme rose-pine")
oil.setup({keymaps = {["<BS>"] = "actions.parent"}})
gitsigns.setup({signs = {add = {text = "\226\148\130"}, change = {text = "\226\148\130"}, delete = {text = "\226\148\130"}, topdelete = {text = "\226\148\130"}, changedelete = {text = "\226\148\130"}}, yadm = {enable = true}, linehl = false, numhl = false})
local syntax_group = vim.api.nvim_create_augroup("SyntaxFromStart", {clear = true})
vim.cmd("hi Folded guifg=none guibg=none ctermfg=none ctermbg=none")
insert_mode_set("jj", "<Esc>")
normal_mode_set(";", ":")
normal_mode_set("<C-d>", "<C-d>zz")
normal_mode_set("<C-u>", "<C-u>zz")
normal_mode_set("<leader>/", ":%s/")
normal_mode_set("Q", "@q")
normal_mode_set("U", "<C-R>")
normal_mode_set("+", "<c-a>")
normal_mode_set("-", "<c-x>")
normal_mode_set("<BS>", ":Oil<cr>")
visual_mode_set("J", ":m '>+1<CR>gv=gv")
visual_mode_set("K", ":m '<-2<CR>gv=gv")
visual_mode_set("Q", ":normal @q")
if bin_exists("brew") then
  add_neovim_cmd("Brew", "edit $HOMEBREW_BUNDLE_FILE")
else
end
if bin_exists("zsh") then
  add_neovim_cmd("Shell", "edit $ZDOTDIR/.zshrc")
  add_neovim_cmd("Env", "edit $ZDOTDIR/.zshenv")
else
end
if (not bin_exists("zsh") and bin_exists("bash")) then
  add_neovim_cmd("Shell", "edit $HOME/.bashrc")
  add_neovim_cmd("Env", "edit $HOME/.profile")
else
end
add_neovim_cmd("Yadm", "edit $XDG_CONFIG_HOME/yadm/bootstrap")
if bin_exists("yadm") then
  remove_neovim_cmd("Yadm")
else
end
local function _8_()
  return vim.lsp.buf.definition()
end
add_neovim_cmd("Definition", _8_)
local function _9_()
  return vim.lsp.buf.declaration()
end
add_neovim_cmd("Declaration", _9_)
add_neovim_cmd("TypeDefinitions", ":Telescope lsp_type_definitions")
add_neovim_cmd("References", ":Telescope lsp_references theme=dropdown")
add_neovim_cmd("Implementations", ":Telescope lsp_implementations theme=dropdown")
local function _10_()
  return vim.lsp.buf.signature_help()
end
add_neovim_cmd("H", _10_)
add_neovim_cmd("DocumentSymbols", ":Telescope lsp_document_symbols theme=dropdown")
add_neovim_cmd("WorkspaceSymbols", ":Telescope lsp_workspace_symbols theme=dropdown")
add_neovim_cmd("DynamicSymbols", ":Telescope lsp_dynamic_workspace_symbols theme=dropdown")
add_neovim_cmd("Rg", ":Telescope live_grep theme=dropdown")
local function _11_()
  return vim.lsp.buf.rename()
end
add_neovim_cmd("Rename", _11_)
add_neovim_cmd("Cd", "cd %:p:h")
add_neovim_cmd("Source", ":!source %")
local function _12_()
  return vim.api.nvim_set_current_dir(get_git_root())
end
add_neovim_cmd("CdGitRoot", _12_)
if bin_exists("rtx") then
  local function _13_()
    vim.api.nvim_set_current_dir(get_git_root())
    return vim.api.nvim_command(":e .rtx.toml")
  end
  add_neovim_cmd("Rtx", _13_)
else
end
local function _15_()
  vim.api.nvim_set_current_dir(get_git_root())
  return vim.api.nvim_command(":sp .env")
end
add_neovim_cmd("Dotenv", _15_)
if bin_exists("direnv") then
  local function _16_()
    vim.api.nvim_set_current_dir(get_git_root())
    return vim.api.nvim_command(":sp .envrc")
  end
  add_neovim_cmd("Envrc", _16_)
else
end
if bin_exists("k9s") then
  add_neovim_cmd("K9s", "FloatermNew --autoclose=0 k9s")
else
end
if bin_exists("mprocs") then
  add_neovim_cmd("Mprocs", "FloatermNew --autoclose=0 mprocs")
else
end
if bin_exists("kubectx") then
  add_neovim_cmd("Kubectx", "FloatermNew --autoclose=0 kubectx")
else
end
if bin_exists("kubens") then
  add_neovim_cmd("Kubens", "FloatermNew --autoclose=0 kubens")
else
end
if bin_exists("lazygit") then
  add_neovim_cmd("Lgit", "FloatermNew --autoclose=0 lazygit")
else
end
return vim.cmd("lua require('init')")