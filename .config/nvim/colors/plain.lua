-- Plain terminal look: the terminal's own background and text color, with
-- color only for comments, strings, constants, keywords and functions.
vim.cmd("highlight clear")
vim.g.colors_name = "plain"

-- { gui color, terminal color }
local c = {
    gray   = { "#808080", 8 },
    dim    = { "#5a5a5a", 8 },
    line   = { "#1e1e1e", 0 },
    select = { "#3a3a3a", 8 },
    white  = { "#f2f2f2", 15 },
    black  = { "#0c0c0c", 0 },
    green  = { "#8fb573", 2 },
    yellow = { "#d7ba7d", 3 },
    blue   = { "#7aa6da", 4 },
    cyan   = { "#70b5b5", 6 },
    red    = { "#e06c6c", 1 },
}

local function hi(groups, fg, bg, attrs)
    local spec = attrs or {}
    if fg then spec.fg, spec.ctermfg = fg[1], fg[2] end
    if bg then spec.bg, spec.ctermbg = bg[1], bg[2] end
    for group in groups:gmatch("%S+") do
        vim.api.nvim_set_hl(0, group, spec)
    end
end

-- Everything uses the terminal's colors unless listed below
hi("Normal NormalNC NormalFloat SignColumn FoldColumn EndOfBuffer MsgArea StatusLineNC TabLine TabLineFill WinBar WinBarNC")
hi("Identifier Operator Delimiter Special PreProc Type @variable @punctuation @constructor")

-- Syntax
hi("Comment", c.gray)
hi("String Character", c.green)
hi("Number Boolean Float Constant", c.yellow)
hi("Statement Keyword Conditional Repeat Exception Label Include Define StorageClass Structure", c.blue)
hi("Function", c.cyan)
hi("Title", c.white, nil, { bold = true })
hi("Todo", c.yellow, nil, { bold = true })
hi("Error ErrorMsg", c.red)
hi("Underlined", c.blue, nil, { underline = true })

-- Interface
hi("LineNr NonText Whitespace SpecialKey Conceal", c.dim)
hi("CursorLineNr", c.white, nil, { bold = true })
hi("CursorLine ColorColumn TreesitterContext", nil, c.line)
hi("Visual PmenuSel QuickFixLine", nil, c.select)
hi("Pmenu PmenuSbar", nil, c.line)
hi("PmenuThumb", nil, c.dim)
hi("Search", c.black, c.yellow)
hi("IncSearch CurSearch", c.black, c.white)
hi("MatchParen", c.white, c.select, { bold = true })
hi("WinSeparator FloatBorder Folded", c.dim)
hi("StatusLine TabLineSel", nil, nil, { bold = true, reverse = true })
hi("Directory MoreMsg Question", c.blue)
hi("WarningMsg", c.yellow)

-- Messages from language servers
hi("DiagnosticError", c.red)
hi("DiagnosticWarn", c.yellow)
hi("DiagnosticInfo DiagnosticHint", c.gray)

-- Diffs
hi("Added", c.green)
hi("Changed", c.blue)
hi("Removed", c.red)
