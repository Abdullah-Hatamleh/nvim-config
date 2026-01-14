return {
  "jwalton512/vim-blade",
  ft = { "blade", "blade.php" },

  init = function()
    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "blade", "blade.php" },
      callback = function()
        vim.schedule(function()
          vim.bo.commentstring = "{{-- %s --}}"
        end)
      end,
    })
  end,
}
