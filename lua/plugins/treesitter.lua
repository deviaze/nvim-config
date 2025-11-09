return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  event = { "BufReadPost", "BufNewFile" },
  config = function()
    require("nvim-treesitter.configs").setup {
      ensure_installed = { "lua", "luau", "vim", "bash", "python", "javascript", "html", "css" },
      highlight = { enable = true },
      indent = { enable = true },
      autopairs = { enable = true },
    }
  end,
}

