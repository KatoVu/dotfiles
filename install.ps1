# Installs the Neovim setup from this repo on Windows. Safe to re-run.
# Usage: powershell -ExecutionPolicy Bypass -File .\install.ps1
# Add -Latex to also install what VimTeX needs to build and view PDFs.
param([switch]$Latex)

$repoConfig = Join-Path $PSScriptRoot '.config\nvim'
$nvimConfig = Join-Path $env:LOCALAPPDATA 'nvim'
$packerPath = Join-Path $env:LOCALAPPDATA 'nvim-data\site\pack\packer\start\packer.nvim'

if (-not (Get-Command scoop -ErrorAction SilentlyContinue)) {
    throw 'scoop is required, install it from https://scoop.sh'
}

# --- Dependencies -----------------------------------------------------------
# command => scoop package
$packages = [ordered]@{
    'git'         = 'main/git'
    'nvim'        = 'main/neovim'
    'rg'          = 'main/ripgrep'      # live grep
    'fd'          = 'main/fd'           # file search
    'fzf'         = 'main/fzf'          # fzf-lua
    'lazygit'     = 'extras/lazygit'    # lazygit.nvim
    'node'        = 'main/nodejs-lts'   # pyright (through mason)
    'g++'         = 'main/mingw'        # treesitter parsers, C++ shortcut
    'tree-sitter' = 'main/tree-sitter'  # treesitter parsers
}
$buckets = (scoop bucket list).Name
foreach ($bucket in 'extras', 'nerd-fonts') {
    if ($buckets -notcontains $bucket) { scoop bucket add $bucket }
}
foreach ($command in $packages.Keys) {
    if (-not (Get-Command $command -ErrorAction SilentlyContinue)) {
        scoop install $packages[$command]
    }
}
if (-not (Test-Path "$env:USERPROFILE\scoop\apps\JetBrainsMono-NF")) {
    scoop install nerd-fonts/JetBrainsMono-NF
}

# UltiSnips needs Python with pynvim. The Microsoft Store python.exe is only a
# stub, so look for a scoop python instead of testing for the command.
if (-not (Test-Path "$env:USERPROFILE\scoop\apps\python")) {
    scoop install main/python
}
& "$env:USERPROFILE\scoop\apps\python\current\python.exe" -m pip install --quiet --upgrade pynvim

# --- LaTeX (optional) -------------------------------------------------------
if ($Latex) {
    $latexPackages = [ordered]@{
        'pdflatex'   = 'main/miktex'
        'perl'       = 'main/perl'          # latexmk is a Perl script
        'SumatraPDF' = 'extras/sumatrapdf'
    }
    foreach ($command in $latexPackages.Keys) {
        if (-not (Get-Command $command -ErrorAction SilentlyContinue)) {
            scoop install $latexPackages[$command]
        }
    }
    # Download missing LaTeX packages without asking
    initexmf '--set-config-value=[MPM]AutoInstall=1'
    miktex packages update-package-database
    miktex packages install latexmk
}

# --- Link the config --------------------------------------------------------
# A junction needs neither admin rights nor developer mode.
$existing = Get-Item $nvimConfig -Force -ErrorAction SilentlyContinue
if ($existing -and $existing.LinkType) {
    if ($existing.Target -ne $repoConfig) {
        throw "$nvimConfig already links to $($existing.Target)"
    }
} else {
    if ($existing) {
        if (Get-ChildItem $nvimConfig -Force) {
            $backup = "$nvimConfig.bak-$(Get-Date -Format yyyyMMddHHmmss)"
            Move-Item $nvimConfig $backup -ErrorAction Stop
            Write-Host "Existing config moved to $backup"
        } else {
            Remove-Item $nvimConfig -ErrorAction Stop
        }
    }
    New-Item -ItemType Junction -Path $nvimConfig -Target $repoConfig -ErrorAction Stop | Out-Null
}

# --- Plugins ----------------------------------------------------------------
if (-not (Test-Path $packerPath)) {
    git clone --depth 1 https://github.com/wbthomason/packer.nvim $packerPath
}
# Load only the plugin list: the rest of the config needs the plugins installed.
$sync = 'lua vim.defer_fn(function() print([[Timed out]]) vim.cmd([[cquit]]) end, 180000) ' +
    'local ok, err = pcall(require([[packer]]).sync) if not ok then print(err) vim.cmd([[cquit]]) end'
nvim --headless -u "$nvimConfig\lua\plugins.lua" -c 'autocmd User PackerComplete quitall' -c $sync
if ($LASTEXITCODE -ne 0) { throw 'Plugin install failed, see the output above' }

Write-Host "`nDone. Restart the terminal, then run nvim."
