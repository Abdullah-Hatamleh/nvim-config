-- Extend LazyVim's treesitter setup
require("nvim-treesitter.configs").setup({
  ensure_installed = {
    "blade", -- your extra parser
  },
})
