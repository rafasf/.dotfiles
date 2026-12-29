local gh = function(repo)
  return "https://github.com/" .. repo
end

-- Post-install/update hooks (what lazy.nvim called `build`).
vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("pack-build", { clear = true }),
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if kind ~= "install" and kind ~= "update" then
      return
    end

    if name == "nvim-treesitter" then
      if not ev.data.active then
        vim.cmd.packadd(name)
      end
      vim.cmd("TSUpdate")
    elseif name == "markdown-preview.nvim" then
      vim.system({ "mise", "exec", "--", "npm", "install" }, { cwd = ev.data.path .. "/app" })
    end
  end,
})

-- Dependencies come before the plugins that need them.
vim.pack.add({
  { src = gh("catppuccin/nvim"), name = "catppuccin" },
  gh("folke/snacks.nvim"),
  gh("folke/which-key.nvim"),
  { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
  { src = gh("nvim-treesitter/nvim-treesitter-textobjects"), version = "main" },
  gh("lewis6991/gitsigns.nvim"),
  gh("stevearc/oil.nvim"),
  gh("stevearc/conform.nvim"),
  gh("windwp/nvim-autopairs"),
  gh("folke/lazydev.nvim"),
  { src = gh("saghen/blink.cmp"), version = vim.version.range("^1") },
  gh("neovim/nvim-lspconfig"),
  gh("williamboman/mason.nvim"),
  gh("williamboman/mason-lspconfig.nvim"),
  gh("WhoIsSethDaniel/mason-tool-installer.nvim"),
  gh("iamcco/markdown-preview.nvim"),
})

for _, module in ipairs({
  "colorscheme",
  "snacks",
  "which-key",
  "nvim-treesitter",
  "nvim-treesitter-textobjects",
  "gitsigns",
  "oil",
  "conform",
  "nvim-autopairs",
  "blink",
  "lsp",
  "markdown-preview",
}) do
  require("plugin." .. module)
end
