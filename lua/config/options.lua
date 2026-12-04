vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.smartindent = true
vim.opt.wrap = false


vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.scrolloff = 4
vim.opt.expandtab = true

vim.opt.hlsearch = true
vim.opt.incsearch = true
-- Use them together
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.termguicolors = true

vim.opt.updatetime = 100

vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "120"

vim.opt.undodir = vim.fn.stdpath 'data' .. '/.undodir'
vim.opt.undofile = true

vim.opt.swapfile = false
vim.opt.backup = false

vim.opt.cursorline = true

-- Global buffer
vim.opt.clipboard = "unnamed"

-- Keep each file's own line endings: CRLF files stay CRLF, LF files stay LF.
-- A ^M shown in a file means it has mixed endings; normalize it with :set ff=dos | w
vim.opt.fileformats = "dos,unix"

-- PowerShell needs its own flags, otherwise :! and system() fail (see :h shell-powershell)
local ps = vim.fn.executable('pwsh') == 1 and 'pwsh'
    or vim.fn.executable('powershell') == 1 and 'powershell'
if ps then
    vim.o.shell = ps
    vim.o.shellcmdflag = [[-NoLogo -NonInteractive -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();$PSDefaultParameterValues['Out-File:Encoding']='utf8';Remove-Alias -Force -ErrorAction SilentlyContinue tee;]]
    vim.o.shellredir = [[2>&1 | %%{ "$_" } | Out-File %s; exit $LastExitCode]]
    vim.o.shellpipe = [[2>&1 | %%{ "$_" } | tee %s; exit $LastExitCode]]
    vim.o.shellquote = ''
    vim.o.shellxquote = ''
end
