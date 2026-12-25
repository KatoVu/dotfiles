-- packer.nvim is unmaintained and still calls this function, removed in Neovim 0.13
vim.tbl_islist = vim.tbl_islist or vim.islist

-- packer splits "owner/name" on "\\", but on Windows the separator depends on the
-- shell Neovim was started from. Take the last path component in either case.
if vim.fn.has("win32") == 1 then
    require("packer.util").get_plugin_short_name = function(plugin)
        local path = vim.fn.expand(plugin[1])
        return plugin.as or path:match("([^/\\]+)[/\\]*$"), path
    end
end

return require('packer').startup(function(use)
    -- Packer can manage itself
    use { 'wbthomason/packer.nvim' }

    -- Better hover ui
    use { 'lewis6991/hover.nvim' }

    -- Vim lua support
    use { 'nvim-lua/plenary.nvim' }

    -- Vim theme
    use { 'ellisonleao/gruvbox.nvim' }

    use {
        'nvim-telescope/telescope.nvim', tag = '0.1.2',
        requires = { { 'nvim-lua/plenary.nvim' } }
    }
    -- Show vim lsp
    use { 'j-hui/fidget.nvim', config = function() require('fidget').setup() end }

    -- Ui-select
    use { 'nvim-telescope/telescope-ui-select.nvim' }

    -- Text based search
    use { 'BurntSushi/ripgrep' }

    -- The primeagen harpoon
    use {
        'ThePrimeagen/harpoon',
        requires = { { 'nvim-lua/plenary.nvim' } }
    }

    -- Auto commenter
    use { 'preservim/nerdcommenter' }

    -- Syntax highlighting
    use {
        'nvim-treesitter/nvim-treesitter',
        -- The command does not exist yet on a first install, an error here hangs packer
        run = function() pcall(vim.cmd, 'TSUpdate') end
    }

    -- Treesitter context function wrap
    use("nvim-treesitter/nvim-treesitter-context");

    -- Undotree
    use { 'mbbill/undotree' }

    -- Web development
    use { 'mattn/emmet-vim' }
    use { 'sirver/ultisnips' }

    -- Latex development
    use { 'lervag/vimtex' }
    use { 'ckunte/latex-snippets-vim', tag = '*' }

    -- web dev icons
    use { 'nvim-tree/nvim-web-devicons' }

    -- Obsidian integration plugin
    use { 'epwalsh/obsidian.nvim', tag = '*', requires = { 'nvim-lua/plenary.nvim' } }

    -- fzf replacement for telescope
    use { "ibhagwan/fzf-lua", requires = { "nvim-tree/nvim-web-devicons" } }

    use({
        'VonHeikemen/lsp-zero.nvim',
        branch = 'v4.x',
        requires = {
            -- LSP Support
            { "neovim/nvim-lspconfig" },
            { "williamboman/mason.nvim" },
            { "williamboman/mason-lspconfig.nvim" },

            -- Auto completion
            { 'hrsh7th/nvim-cmp' },
            { 'hrsh7th/cmp-buffer' },
            { 'hrsh7th/cmp-path' },
            { 'saadparwaiz1/cmp_luasnip' },
            { 'hrsh7th/cmp-nvim-lsp' },
            { 'hrsh7th/cmp-nvim-lua' },

            -- Snippets
            { 'L3MON4D3/LuaSnip' },
            { 'rafamadriz/friendly-snippets' },

        }
    })

    -- Start screen with session management
    use { 'mhinz/vim-startify' }

    -- Lazygit integration
    use({
        "kdheepak/lazygit.nvim",
        requires = { "nvim-lua/plenary.nvim" }
    })

    use { 'preservim/nerdtree' }

    use { 'ryanoasis/vim-devicons' }

    use { "artemave/workspace-diagnostics.nvim" }

    -- AI features
    --use({ 'github/copilot.vim' })

    -- Avante for AI chats
    -- Required plugins
    --use 'MunifTanjim/nui.nvim'
    --use 'MeanderingProgrammer/render-markdown.nvim'

    ---- Optional dependencies
    --use 'HakonHarnes/img-clip.nvim'
    --use 'zbirenbaum/copilot.lua'
    --use 'stevearc/dressing.nvim'
    --use 'folke/snacks.nvim'

    ---- Avante.nvim with build process
    --use {
    --'yetone/avante.nvim',
    --branch = 'main',
    --run = 'make',
    --config = function() require('avante').setup() end
    --}

    -- Dart lsp
    use { 'dart-lang/dart-vim-plugin' }
    use { 'natebosch/vim-lsc' }
    use { 'natebosch/vim-lsc-dart' }

    -- Packer
    use { "sindrets/diffview.nvim" }
end)
