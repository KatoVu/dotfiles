local vault_root = vim.fs.normalize("~/Docs/obsidian/JCU-vault")

local function code_to_path(line)
    -- Check if line has a location specified
    local code = line:match("- %s*(.*)")
    if code:gsub("%s+", "") == "" then
        print("No location found in the line.")
        return
    end

    -- Find the folder that contains the course code
    local folder_path = vim.fs.find(function(name)
        return name:find(code, 1, true) ~= nil
    end, { path = vault_root .. "/notes/JCU courses", type = "directory", limit = 1 })[1]
    if not folder_path then
        print("No folder with matching pattern found for: " .. code)
        return
    end

    -- remove anything before and including notes
    folder_path = folder_path:gsub(".*notes/", "")
    print(folder_path)

    -- change everything after - into the new folder path in vim
    local new_line = line:gsub("- %s*(.*)", "- " .. folder_path)
    print(new_line)

    -- replace current line with the new line
    vim.api.nvim_set_current_line(new_line)

    return true
end

local function title_to_name(line)
    -- Extract the name from auto-generated title
    local _, name = line:match("# (%d%d%d%d%-%d%d%-%d%d)_(.*)")
    if not name then
        print("No valid name found in the line.")
        return
    end

    -- Replace that whole title with only the name and keep the #
    local new_title = "# " .. name
    vim.api.nvim_set_current_line(new_title)

    return true
end

-- Move the current note into another folder of the vault and close it
function obsidian_move(folder)
    local source = vim.api.nvim_buf_get_name(0)
    local target = vault_root .. "/" .. folder .. "/" .. vim.fs.basename(source)
    if vim.uv.fs_stat(target) then
        vim.notify("Note already exists: " .. target, vim.log.levels.ERROR)
        return
    end
    if vim.fn.rename(source, target) ~= 0 then
        vim.notify("Could not move note to " .. target, vim.log.levels.ERROR)
        return
    end
    vim.cmd("bdelete")
end

function obsidian_format()
    -- Get current cursor position: (row, col)
    local row, _ = unpack(vim.api.nvim_win_get_cursor(0))
    local line = vim.fn.getline('.')

    print(row)

    if row > 1 then
        -- check if the line above the cursor in vim has the pattern "location:"
        local line_above = vim.api.nvim_buf_get_lines(0, row - 2, row - 1, false)[1]
        print(line_above)
        if line_above:match("location:") then
            if code_to_path(line) then
                return
            end
            return
        end
    end

    title_to_name(line)
end
