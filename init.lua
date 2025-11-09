-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- optionally enable 24-bit colour
vim.opt.termguicolors = true

require("config.lazy")
require("config.indent")
require("config.diagnostics")
require("catppuccin").setup {
  flavour = "mocha",
  auto_integrations = true,
  no_italic = true,
}
vim.cmd.colorscheme "catppuccin"

vim.lsp.config("luau-lsp", {
  settings = {
    ["luau-lsp"] = {
      completion = {
        imports = {
          enabled = true,
        }
      }
    }
  }
})

vim.opt.updatetime = 1000 -- default is 4000ms, way too slow
-- allow loading configs from .nvim.lua files; needed for
-- seal project-wide config
vim.opt.exrc = true
vim.opt.secure = false

vim.keymap.set("n", "<C-s>", ":w<CR>", { desc = "Save file" })
vim.keymap.set("i", "<C-s>", "<Esc>:w<CR>a", { desc = "Save file in insert mode" })

vim.api.nvim_create_autocmd({ "InsertLeave", "BufLeave" }, {
  pattern = "*",
  command = "silent! write",
})

