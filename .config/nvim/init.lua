local is_windows = vim.fn.has('win32') == 1

-- zathura does not exist on Windows, SumatraPDF is the usual replacement
if is_windows then
    vim.g.vimtex_view_method = 'general'
    vim.g.vimtex_view_general_viewer = 'SumatraPDF'
    vim.g.vimtex_view_general_options = '-reuse-instance -forward-search @tex @line @pdf'
else
    vim.g.vimtex_view_method = 'zathura'
end
vim.g.vimtex_compiler_latexmk = {
    aux_dir = "aux",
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
