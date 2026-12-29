require("which-key").setup({
  delay = 300,
  spec = {
    { "<leader>c", group = "code" },
    { "<leader>g", group = "git" },
    { "<leader>s", group = "search" },
    { "<leader>u", group = "toggle" },
  },
})
