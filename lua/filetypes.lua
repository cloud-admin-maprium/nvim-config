vim.filetype.add {
  extension = {
    tofu = "opentofu",
    tofuvars = "opentofu-vars",
  },
}

vim.treesitter.language.register("terraform", { "opentofu", "opentofu-vars" })
