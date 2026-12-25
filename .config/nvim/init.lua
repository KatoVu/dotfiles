-- Must be set before any plugin creates its mappings
vim.g.mapleader = " "
vim.g.maplocalleader = ","

local is_windows = vim.fn.has('win32') == 1

-- A running psmux server keeps its old PATH, even for new panes. Add the tools
-- that scoop puts outside of its shims folder, so they are found right away.
if is_windows then
    local scoop = vim.env.SCOOP or vim.fn.expand("~/scoop")
    for _, dir in ipairs({
        "apps/perl/current/perl/bin",
        "apps/miktex/current/texmfs/install/miktex/bin/x64",
        "apps/mingw/current/bin",
        "apps/nodejs-lts/current",
        "apps/python/current",
    }) do
        local path = (scoop .. "/" .. dir):gsub("/", "\\")
        local known = (";" .. vim.env.PATH .. ";"):lower():find(";" .. path:lower() .. ";", 1, true)
        if not known and vim.fn.isdirectory(path) == 1 then
            vim.env.PATH = path .. ";" .. vim.env.PATH
        end
    end
end

-- zathura does not exist on Windows, SumatraPDF is the usual replacement
if is_windows then
    vim.g.vimtex_view_method = 'general'
    vim.g.vimtex_view_general_viewer = 'SumatraPDF'
    vim.g.vimtex_view_general_options = '-reuse-instance -forward-search @tex @line @pdf'
else
    vim.g.vimtex_view_method = 'zathura'
end
vim.g.vimtex_compiler_latexmk = {
    -- "aux" is a reserved file name on Windows
    aux_dir = is_windows and "build/auxfiles" or "aux",
    out_dir = "build",
    -- This list replaces the defaults of VimTeX, so repeat them:
    -- synctex is needed to jump to the PDF, nonstopmode to not wait on errors
    options = {
        "-verbose",
        "-file-line-error",
        "-synctex=1",
        "-interaction=nonstopmode",
        "-shell-escape",
    },
}
require('plugins')
require('configs')
require('scripts')
