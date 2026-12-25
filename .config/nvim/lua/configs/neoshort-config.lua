vim.g.mapleader = " "
vim.g.maplocalleader = ","

local is_windows = vim.fn.has("win32") == 1

-- Shortcuts for fzf-lua actions (files, buffers, live_grep)
vim.keymap.set("n", "F", require('fzf-lua').files, { desc = "Fzf Files" })
vim.keymap.set("n", "B", require('fzf-lua').buffers, { desc = "Fzf Buffers" })
vim.keymap.set("n", "R", require('fzf-lua').live_grep, { desc = "Fzf live_grep" })

-- Shortcuts for commenting upon hitting ctrl + /
vim.keymap.set("n", "<C-_>", "<plug>NERDCommenterToggle<CR>")
vim.keymap.set("v", "<C-_>", "<plug>NERDCommenterToggle<CR>")
-- Some terminals (e.g. on Windows) send <C-/> instead of <C-_>
vim.keymap.set("n", "<C-/>", "<plug>NERDCommenterToggle<CR>")
vim.keymap.set("v", "<C-/>", "<plug>NERDCommenterToggle<CR>")

-- Shortcuts to split panes
vim.keymap.set("n", "<C-w>|", "<cmd>vsplit<CR>")
vim.keymap.set("n", "<C-w>_", "<cmd>split<CR>")

-- Shortcuts to open new tmux session (no tmux on Windows)
if not is_windows then
    vim.keymap.set("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")
end

-- Disable arrow keys in normal mode to learn vim motions
vim.keymap.set("n", "<up>", "<nop>")
vim.keymap.set("n", "<down>", "<nop>")
vim.keymap.set("n", "<left>", "<nop>")
vim.keymap.set("n", "<right>", "<nop>")

-- Shortcuts to set the current file as executable (no chmod on Windows)
if not is_windows then
    vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>")
end

-- Shortcuts to move lines up and down
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Shortcuts to join lines
vim.keymap.set("n", "J", "mzJ`z")

-- Move by screen rows in wrapped lines. With a count (e.g. 5j) move by real
-- lines, so that jumps still match the relative line numbers. The same goes for
-- linewise selections (V).
vim.keymap.set({ "n", "x" }, "j", "v:count == 0 && mode() !=# 'V' ? 'gj' : 'j'", { expr = true, silent = true })
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 && mode() !=# 'V' ? 'gk' : 'k'", { expr = true, silent = true })

-- Scroll half a page of screen rows and keep the cursor in the middle of the screen
local function half_page(motion)
    return function()
        local rows = math.max(1, math.floor(vim.api.nvim_win_get_height(0) / 2))
        vim.cmd("normal! " .. rows .. motion)
        vim.cmd("normal! zz")
    end
end
vim.keymap.set({ "n", "x" }, "<C-d>", half_page("gj"))
vim.keymap.set({ "n", "x" }, "<C-u>", half_page("gk"))

-- Shortcuts to keep the cursor in the middle of the screen when searching and expanding all folded
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Shortcuts to paste without losing the current selection
vim.keymap.set("x", "<leader>p", "\"_dP")

-- Shortcuts to copy to clipboard
vim.keymap.set("n", "<leader>y", "\"+yy")
vim.keymap.set("v", "<leader>y", "\"+yy")

-- Shortcuts to substitute the current word under cursor
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

-- Map the following characters to insert pairs of characters
function CMap(mode, lhs, rhs, opts)
    local options = { noremap = true }
    if opts then
        options = vim.tbl_extend("force", options, opts)
    end
    vim.api.nvim_set_keymap(mode, lhs, rhs, options)
end

-- Automatically close brackets
--CMap('i', '"', '""<left>')
--CMap('i', "'", "''<left>")
--CMap('i', '[', '[]<left>')
--CMap('i', '(', '()<left>')
--CMap('i', '{', '{}<left>')
--CMap('i', '{<CR>', '{<CR>}<ESC>O')
--CMap('i', ';<CR>', '{<CR>};<ESC>O')

-- Shortcuts for the primegen harpoon
local mark = require("harpoon.mark")
local ui = require("harpoon.ui")
vim.keymap.set("n", "<leader>a", mark.add_file)
vim.keymap.set("n", "<C-e>", ui.toggle_quick_menu)

-- Shortcuts to navigate between harpoon files
vim.keymap.set("n", "<C-h>", function() ui.nav_file(1) end)
vim.keymap.set("n", "<C-j>", function() ui.nav_file(2) end)
vim.keymap.set("n", "<C-k>", function() ui.nav_file(3) end)
vim.keymap.set("n", "<C-l>", function() ui.nav_file(4) end)

-- Shortcuts to compile C++ code (for comptetitive programming)
vim.keymap.set("n", "gcc", function() CppCompile() end)

-- Shortcuts to open the file explorer
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- Shortcuts to operate the Obsidian vault (accept / reject notes)
vim.keymap.set("n", "<leader>ok", function() obsidian_move("zettelkasten") end)
vim.keymap.set("n", "<leader>odd", function() obsidian_move("trash") end)

-- Shortcuts to operate the Obsidian vault (open, format, create new note)
vim.keymap.set("n", "<leader>of", function() obsidian_format() end)
vim.keymap.set("n", "<leader>on", ":ObsidianTemplate note<cr> :lua vim.cmd([[1,/^\\S/s/^\\n\\{1,}//]])<cr>")
vim.keymap.set("n", "<leader>oo", ":cd ~/Docs/obsidian/JCU-vault")

-- Shortcuts to open the lazygit terminal
vim.keymap.set("n", "<leader>lg", ":LazyGit<cr>")

-- Shortcuts to toggle NERDTree and Undotree
vim.keymap.set("n", "<leader>e", function() ToggleNERDTree() end)
vim.keymap.set("n", "<leader>fe", function() FindNERDTree() end)
vim.keymap.set("n", "<leader>u", function() ToggleUndotree() end)

-- Shortcuts for undo tree
vim.api.nvim_create_autocmd("FileType", {
    pattern = "undotree",
    callback = function()
        vim.keymap.set("n", "K", "<plug>UndotreeNextState", { buffer = true })
        vim.keymap.set("n", "J", "<plug>UndotreePreviousState", { buffer = true })
    end,
})

-- Shortcuts for quickfix list navigation
vim.keymap.set("n", "<C-n>", "<cmd>cnext<cr>", { silent = true, noremap = true })
vim.keymap.set("n", "<C-b>", "<cmd>cprev<cr>", { silent = true, noremap = true })

-- Shortcuts to operate the diagnostic messages
vim.keymap.set('n', '[d', function() vim.diagnostic.goto_prev() end, opts)
vim.keymap.set('n', ']d', function() vim.diagnostic.goto_next() end, opts)
vim.keymap.set('n', '<leader>do', function() vim.diagnostic.setloclist() end, opts)

-- Diagnostic
vim.keymap.set('n', 'K', function() require('hover').hover({ providers = { 'hover.providers.lsp' } }) end)

vim.keymap.set('n', '<leader>d', function() require('hover').hover({ providers = { 'hover.providers.diagnostic' } }) end)

vim.keymap.set('n', 'gK', function() require('hover').enter() end)

-- Shortcut for loading lsp for all files
vim.keymap.set('n', '<leader>ds', function()
    print("Running workspace diagnostics ...")
    for _, client in ipairs(vim.lsp.get_clients()) do
        require("workspace-diagnostics").populate_workspace_diagnostics(client, 0)
    end
end, { noremap = true })

vim.api.nvim_create_user_command("DiffviewToggle", function()
    for _, win in ipairs(vim.api.nvim_list_wins()) do
        local buf = vim.api.nvim_win_get_buf(win)
        local ft = vim.bo[buf].filetype

        if ft == "DiffviewFiles" or ft == "DiffviewFileHistory" then
            vim.cmd("DiffviewClose")
            return
        end
    end

    vim.cmd("DiffviewOpen")
end, {})
vim.keymap.set("n", "<leader>dv", "<cmd>DiffviewToggle<CR>", { desc = "Toggle Diffview" })
