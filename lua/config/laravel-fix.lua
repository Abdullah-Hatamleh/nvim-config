-- Disable laravel.nvim views diagnostic BEFORE plugin loads
for _, mod in ipairs({
  "laravel.extensions.diagnostic.views",
  "laravel.extensions.diagnostic.provider",
}) do
  package.preload[mod] = function()
    return {
      enabled = false,
      setup = function() end,
      register = function() end,
      handle = function() end, -- stub handle method
    }
  end
end
