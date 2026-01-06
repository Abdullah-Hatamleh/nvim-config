return {
  "nvim-treesitter/nvim-treesitter",
  opts = function(_, opts)
    -- Add blade parser to ensure_installed
    vim.list_extend(opts.ensure_installed, { "blade" })
  end,
}
