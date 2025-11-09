vim.diagnostic.config {
  virtual_text = true,  -- show inline error messages
  signs = true,         -- show signs like E, W in the gutter
  underline = true,     -- underline problematic code
  update_in_insert = false,
  severity_sort = true,
}

vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, {
      focusable = false,
      scope = "line",
      border = "rounded",
      source = "always",
      prefix = "",
      suffix = "",
      -- Prefer below the cursor
      header = "",
      severity_sort = true,
    })
  end,
})

