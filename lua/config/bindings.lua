vim.g.mapleader = ' '
vim.g.maplocalleader = ' '


vim.keymap.set({ 'i', 'v' }, '<C-c>', '<esc>')
vim.keymap.set('n', '<C-c>', '<cmd>:q<cr>')

vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv")
vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv")

vim.keymap.set('', '<S-l>', '$')
vim.keymap.set('', '<S-h>', '_')

vim.keymap.set({ 'n', 'v' }, '<C-d>', '<C-d>zz', { desc = 'Center cursor after moving down half-page' })
vim.keymap.set({ 'n', 'v' }, '<C-u>', '<C-u>zz', { desc = 'Center cursor after moving up half-page' })

vim.keymap.set({ 'x' }, 'p', 'pgvy', { desc = 'Disable replace after put' })
vim.keymap.set('n', '<C-f>', ':%s/\\<<c-r><c-w>\\>/<c-r><c-w>/gI<left><left><left>', { desc = 'Replace word in file' })
-- In visual mode ':' already inserts the '<,'> range, so replace only inside the selection
vim.keymap.set('x', '<C-f>', ':s/\\<<c-r><c-w>\\>/<c-r><c-w>/gI<left><left><left>', { desc = 'Replace word in selection' })

--vim.keymap.set({ 'n', 'v' }, '<A-j>', '3<C-e>3j', { desc = 'Move cursor down with screen' })
--vim.keymap.set({ 'n', 'v' }, '<A-k>', '3<C-y>3k', { desc = 'Move cursor up with screen' })

vim.keymap.set('n', '<Up>', '<cmd>:winc +<cr>')
vim.keymap.set('n', '<Down>', '<cmd>:winc -<cr>')
vim.keymap.set('n', '<Left>', '<cmd>:winc <<cr>')
vim.keymap.set('n', '<Right>', '<cmd>:winc ><cr>')

vim.keymap.set({ '' }, '<leader>h', '<cmd>:set hlsearch!<cr>', { desc = 'Toggle search highlighting' })
vim.keymap.set({ '' }, '*', '<cmd>:set hlsearch<cr>*')
vim.keymap.set({ '' }, '#', '<cmd>:set hlsearch<cr>#')
vim.keymap.set({ 'n', 'x' }, 'n', 'nzz', { desc = 'Next match, centered' })
vim.keymap.set({ 'n', 'x' }, 'N', 'Nzz', { desc = 'Previous match, centered' })


-- Diagnostic keymaps ([d / ]d are Neovim 0.11 defaults)
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show diagnostic [E]rror messages' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })


-- Neovim 0.11 default LSP maps (grr, grn, gra, gri, grt) start with 'gr', which makes the
-- custom 'gr' (Telescope references) wait 'timeoutlen'. Rename / code action live on
-- <leader>r and <leader>ca instead.
for _, lhs in ipairs({ 'grr', 'grn', 'gri', 'grt' }) do
    pcall(vim.keymap.del, 'n', lhs)
end
pcall(vim.keymap.del, { 'n', 'x' }, 'gra')

vim.keymap.set('t', '<C-c>', '<C-\\><C-n>')

vim.keymap.set('n', '<leader>x', ':.lua<CR>', { desc = 'Run current line as Lua' })
vim.keymap.set('v', '<leader>x', ':lua<CR>', { desc = 'Run selection as Lua' })
