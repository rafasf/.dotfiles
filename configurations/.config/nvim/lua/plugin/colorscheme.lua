require("catppuccin").setup({
  flavour = "frappe", -- latte, frappe, macchiato, mocha
  background = {
    light = "latte",
    dark = "frappe",
  },
  transparent_background = true,
})
vim.cmd.colorscheme("catppuccin")
