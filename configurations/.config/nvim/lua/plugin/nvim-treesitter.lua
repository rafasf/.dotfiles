local parsers = {
  "json",
  "javascript",
  "typescript",
  "tsx",
  "yaml",
  "html",
  "css",
  "markdown",
  "markdown_inline",
  "bash",
  "lua",
  "dockerfile",
  "gitignore",
  "make",
}

-- Filetypes, not parser names: `tsx` and `markdown_inline` are not filetypes.
-- Neovim maps filetype -> parser itself (e.g. typescriptreact -> tsx, sh -> bash).
local filetypes = {
  "json",
  "javascript",
  "typescript",
  "typescriptreact",
  "yaml",
  "html",
  "css",
  "markdown",
  "sh",
  "bash",
  "lua",
  "dockerfile",
  "gitignore",
  "make",
}

-- No-op for parsers that are already installed; async otherwise.
require("nvim-treesitter").install(parsers)

vim.api.nvim_create_autocmd("FileType", {
  pattern = filetypes,
  callback = function(ev)
    -- Fails until the parser has finished installing (first run only).
    if not pcall(vim.treesitter.start, ev.buf) then
      return
    end

    -- nvim-treesitter's indentexpr only works where an indents query exists.
    local lang = vim.treesitter.language.get_lang(ev.match)
    if lang and vim.treesitter.query.get(lang, "indents") then
      vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
