vim.o.wrap = false
vim.o.linebreak = false

vim.o.number = true
vim.o.relativenumber = true

vim.o.signcolumn = "yes"

vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.breakindent = true
vim.o.textwidth = 80

vim.o.colorcolumn = "+1"

vim.o.cursorline = true

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.clipboard = "unnamedplus"

vim.o.backup = false
vim.o.writebackup = false

vim.o.wildignore = "*.o,*.a,*.so,*.swp,__pycache__,node_modules"

vim.o.list = true
vim.o.listchars = "tab:» ,trail:·,nbsp:␣"

vim.o.termguicolors = true

vim.o.scrolloff = 10

vim.o.updatetime = 250

vim.o.confirm = true

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.inccommand = "split"

vim.o.winborder = "rounded"

vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldlevel = 99

vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.INFO] = " ",
      [vim.diagnostic.severity.HINT] = " ",
    },
  },
  virtual_text = { source = "if_many" },
  severity_sort = true,
  float = { source = "if_many" },
})

-- The default 'undodir' is already $XDG_STATE_HOME/nvim/undo.
vim.o.undofile = true

vim.o.statusline = " %f %m%r%=%{&ft}  %l:%c "

vim.api.nvim_create_autocmd({ "TextYankPost", "TextPutPost" }, {
  desc = "Briefly highlight yanked/put text",
  callback = function()
    vim.hl.hl_op()
  end,
})
