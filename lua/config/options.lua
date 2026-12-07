-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Share the system clipboard
vim.opt.clipboard = "unnamedplus"

-- PHP: use intelephense (better for Laravel than phpactor); must be set before the php extra loads
vim.g.lazyvim_php_lsp = "intelephense"

-- XAMPP's php isn't on PATH; add it so laravel.nvim / artisan / phpcs can find it
if vim.fn.executable("php") == 0 and vim.fn.isdirectory("C:/xampp/php") == 1 then
  vim.env.PATH = "C:/xampp/php;" .. vim.env.PATH
end
