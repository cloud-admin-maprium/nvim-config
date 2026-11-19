return {
  "mason-org/mason-lspconfig.nvim",
  event = "VeryLazy",
  dependencies = { "mason-org/mason.nvim" },
  opts = {
    automatic_enable = false,
    ensure_installed = {
      "clangd",
      "zls",
      "pyright",
      "ruff",
    },
  },
}
