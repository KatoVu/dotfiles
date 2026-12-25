-- Enable word wrap for Markdown files
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true       -- enable line wrapping
    vim.opt_local.linebreak = true  -- break at word boundaries
  end,
})

-- vim-devicons still uses some icons that were removed in Nerd Fonts v3.
-- It keeps values that are already set, so provide the current ones here.
vim.g.WebDevIconsUnicodeDecorateFileNodesExtensionSymbols = {
  pem = "\u{f084}",
  cs = "\u{e7b2}",
  r = "\u{f25d}",
  rproj = "\u{f25d}",
  tex = "\u{e69b}",
  sol = "\u{e8a6}",
  vue = "\u{e8dc}",
}
vim.g.WebDevIconsUnicodeDecorateFileNodesExactSymbols = {
  ["robots.txt"] = "\u{f06a9}",
}
