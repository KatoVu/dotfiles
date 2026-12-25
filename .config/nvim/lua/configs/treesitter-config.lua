require('nvim-treesitter').setup {
  -- A list of parser names, or "all" (the five listed parsers should always be installed)
  ensure_installed = { "python", "typescript", "lua", "vim", "vimdoc", "cpp" },

  -- Install parsers synchronously (only applied to `ensure_installed`)
  sync_install = false,

  -- Automatically install missing parsers when entering buffer
  -- Recommendation: set to false if you don't have `tree-sitter` CLI installed locally
  auto_install = true,

  -- List of parsers to ignore installing (for "all")
  ignore_install = { "javascript" },

  ---- If you need to change the installation directory of the parsers (see -> Advanced Setup)
  -- parser_install_dir = "/some/path/to/store/parsers", -- Remember to run vim.opt.runtimepath:append("/some/path/to/store/parsers")!

  highlight = {
    enable = true,
    additional_vim_regex_highlighting = false,
  },
}

-- The rewritten nvim-treesitter (main branch) ignores the options above:
-- parsers are installed explicitly and highlighting is started per buffer.
-- Needs the tree-sitter CLI and a C compiler.
-- On Windows the CLI defaults to MSVC, use gcc when that is not available.
if vim.fn.has("win32") == 1 and not vim.env.CC
    and vim.fn.executable("cl") == 0 and vim.fn.executable("gcc") == 1 then
  vim.env.CC = "gcc"
end
local ok, treesitter = pcall(require, 'nvim-treesitter')
if ok and treesitter.install then
  if vim.fn.executable('tree-sitter') == 1 then
    treesitter.install({ "python", "typescript", "lua", "vim", "vimdoc", "cpp" })
  end
  vim.api.nvim_create_autocmd('FileType', {
    callback = function(args)
      pcall(vim.treesitter.start, args.buf)
    end,
  })
end
