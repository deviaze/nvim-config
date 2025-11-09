require("luau-lsp").setup {
  platform = {
    type = "standard",
  },
  types = {
    definition_files = { "./.seal/typedefs/globals.d.luau" },
    documentation_files = { "./.seal/typedefs/docs.json" },
  },
  fflags = {
    enable_new_solver = true,
    sync = false,
  }
}

