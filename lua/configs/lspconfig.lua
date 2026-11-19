local python_env = require "python_env"

require("nvchad.configs.lspconfig").defaults()

vim.lsp.log.set_level "WARN"

vim.lsp.config("clangd", {
  cmd = { "clangd", "--background-index", "--clang-tidy" },
})

vim.lsp.config("tofu_ls", {
  cmd = { "tofu-ls", "serve", "--log-file=/dev/null" },
  root_markers = { ".terraform", ".git", ".tofu" },
})

vim.lsp.config("pyright", {
  before_init = function(_, config)
    config.settings = vim.tbl_deep_extend("force", config.settings or {}, {
      python = { pythonPath = python_env.interpreter(config.root_dir) },
    })
  end,
})

vim.lsp.enable { "clangd", "tofu_ls", "zls", "pyright", "ruff" }
