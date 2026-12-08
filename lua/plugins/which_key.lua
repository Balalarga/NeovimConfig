-- Popup with the keys that can follow the prefix already typed. https://github.com/folke/which-key.nvim
return {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = {
        -- Names for the prefixes; the keys under them take their text from each mapping's desc
        spec = {
            -- <leader>ar is CMakeRun (cmake_tools.lua), the rest is Claude (claudecode.lua)
            { '<leader>a', group = 'Claude / CMake run', mode = { 'n', 'v' } },
            { '<leader>c', group = 'Code' },
            { '<leader>d', group = 'Document' },
            { '<leader>f', group = 'Find' },
            { '<leader>l', group = 'LazyGit' },
            { '<leader>n', group = 'Next' },
            { '<leader>t', group = 'Terminal' },
            { '<leader>w', group = 'Workspace' },
        },
    },
    keys = {
        {
            '<leader>?',
            function()
                require('which-key').show({ global = false })
            end,
            desc = 'Buffer-local keymaps (which-key)',
        },
    },
}
