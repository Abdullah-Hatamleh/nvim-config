return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Neovim's recursive file watcher is very slow on Windows with vendor/ and node_modules/
        ["*"] = {
          capabilities = {
            workspace = { didChangeWatchedFiles = { dynamicRegistration = false } },
          },
        },
        intelephense = {
          settings = {
            intelephense = {
              files = {
                maxSize = 500000,
                -- keeps vendor/ indexed (needed for Laravel completion) but skips noisy folders
                exclude = {
                  "**/.git/**",
                  "**/node_modules/**",
                  "**/storage/**",
                  "**/bootstrap/cache/**",
                  "**/public/build/**",
                  "**/public/hot",
                  "**/.idea/**",
                  "**/vendor/**/{Tests,tests,test,Test,docs,examples}/**",
                },
              },
              telemetry = { enabled = false },
            },
          },
        },
      },
    },
  },
}
