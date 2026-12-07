return {
  -- Prefer Laravel Pint (vendor/bin/pint) when the project has it, else php-cs-fixer
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        php = { "pint", "php_cs_fixer", stop_after_first = true },
      },
    },
  },
}
