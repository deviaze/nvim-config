return {
  "lopi-py/luau-lsp.nvim",
  opts = {
    platform = {
      type = "standard",
    },
    sourcemap = {
      enabled = false,
    },
    fflags = {
      enable_new_solver = true,
      sync = false,
      override = {
        LuauTableTypeMaximumStringifierLength = "100",
      },
    },
	},
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
}
