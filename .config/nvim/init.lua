-- Set before anything loads: VimTeX reads it as soon as a .tex file is detected
vim.g.maplocalleader = ","
vim.g.vimtex_view_method = 'zathura'
vim.g.vimtex_compiler_latexmk = {
    aux_dir = "aux",
    out_dir = "build",
    options = {
        "-shell-escape",
        "-synctex=1",
        "-interaction=nonstopmode",
        "-file-line-error",
        "-verbose",
    },
}
require('plugins')
require('configs')
require('scripts')
