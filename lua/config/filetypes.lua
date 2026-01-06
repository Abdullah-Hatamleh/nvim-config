-- Filetype detection for Blade files
vim.filetype.add({
  pattern = {
    [".*%.blade%.php"] = "blade",
  },
})
