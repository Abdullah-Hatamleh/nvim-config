return {
  "numToStr/Comment.nvim",
  opts = function(_, opts)
    -- Disable treesitter-based comments for Blade
    opts.pre_hook = function(ctx)
      local ft = vim.bo.filetype
      if ft == "blade" or ft == "blade.php" then
        return
      end
    end
  end,
}
