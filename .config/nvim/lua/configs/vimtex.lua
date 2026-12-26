vim.g.vimtex_view_method = "zathura"
vim.o.foldmethod = "expr"
vim.o.foldexpr="vimtex#fold#level(v:lnum)"
vim.o.foldtext="vimtex#fold#text()"
vim.o.foldlevel=2

-- Wrap long lines and move by screen row (<C-d>/<C-u> already scroll by screen row natively)
vim.api.nvim_create_autocmd("FileType", {
    pattern = "tex",
    callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
        vim.keymap.set({ "n", "x" }, "j", "gj", { buffer = true })
        vim.keymap.set({ "n", "x" }, "k", "gk", { buffer = true })
    end,
})
