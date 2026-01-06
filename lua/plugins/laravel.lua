return {
  "adalessa/laravel.nvim",

  -- ✅ do NOT eager-load
  lazy = true,

  -- ✅ only load inside a Laravel project
  cond = function()
    return vim.fn.filereadable("artisan") == 1
  end,

  dependencies = {
    "MunifTanjim/nui.nvim",
    "nvim-lua/plenary.nvim",
    "nvim-neotest/nvim-nio",
  },

  cmd = { "Laravel" },

  keys = {
    {
      "<leader>ol",
      function()
        Laravel.pickers.laravel()
      end,
      desc = "Laravel: Open Laravel Picker",
    },
    {
      "<c-g>",
      function()
        Laravel.commands.run("view:finder")
      end,
      desc = "Laravel: Open View Finder",
    },
    {
      "<leader>oa",
      function()
        Laravel.pickers.artisan()
      end,
      desc = "Laravel: Open Artisan Picker",
    },
    {
      "<leader>ot",
      function()
        Laravel.commands.run("actions")
      end,
      desc = "Laravel: Open Actions Picker",
    },
    {
      "<leader>or",
      function()
        Laravel.pickers.routes()
      end,
      desc = "Laravel: Open Routes Picker",
    },
    {
      "<leader>oh",
      function()
        Laravel.run("artisan docs")
      end,
      desc = "Laravel: Open Documentation",
    },
    {
      "<leader>om",
      function()
        Laravel.pickers.make()
      end,
      desc = "Laravel: Open Make Picker",
    },
    {
      "<leader>oc",
      function()
        Laravel.pickers.commands()
      end,
      desc = "Laravel: Open Commands Picker",
    },
    {
      "<leader>oo",
      function()
        Laravel.pickers.resources()
      end,
      desc = "Laravel: Open Resources Picker",
    },
    {
      "<leader>op",
      function()
        Laravel.commands.run("command_center")
      end,
      desc = "Laravel: Open Command Center",
    },
    {
      "gf",
      function()
        local ok, res = pcall(function()
          if Laravel.app("gf").cursorOnResource() then
            return "<cmd>lua Laravel.commands.run('gf')<cr>"
          end
        end)
        if not ok or not res then
          return "gf"
        end
        return res
      end,
      expr = true,
      noremap = true,
    },
  },

  opts = {
    diagnostics = {
      enabled = false, -- 🔇 fully disables the crashing diagnostics
    },
    features = {
      pickers = {
        provider = "snacks",
      },
    },
  },
}
