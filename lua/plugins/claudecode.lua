-- Claude Code IDE integration: the `claude` CLI connects to this nvim over WebSocket (same
-- protocol as the official VS Code extension), sees the current file and selection, and opens
-- its edits as diffs here. https://github.com/coder/claudecode.nvim
return {
    {
        -- Terminal window for Claude. snacks asks not to be lazy-loaded; with empty opts
        -- none of its other modules are switched on.
        'folke/snacks.nvim',
        lazy = false,
        priority = 1000,
        opts = {},
    },
    {
        'coder/claudecode.nvim',
        dependencies = { 'folke/snacks.nvim' },
        config = true,
        -- Command stubs so :ClaudeCode* works before any key below is pressed
        cmd = {
            'ClaudeCode',
            'ClaudeCodeFocus',
            'ClaudeCodeSelectModel',
            'ClaudeCodeAdd',
            'ClaudeCodeSend',
            'ClaudeCodeTreeAdd',
            'ClaudeCodeStatus',
            'ClaudeCodeStart',
            'ClaudeCodeStop',
            'ClaudeCodeOpen',
            'ClaudeCodeClose',
            'ClaudeCodeDiffAccept',
            'ClaudeCodeDiffDeny',
            'ClaudeCodeCloseAllDiffs',
        },
        keys = {
            { '<leader>ac', '<cmd>ClaudeCode<cr>', desc = 'Toggle Claude' },
            { '<leader>af', '<cmd>ClaudeCodeFocus<cr>', desc = 'Focus Claude' },
            -- <leader>ar is CMakeRun (cmake_tools.lua), so resume lives on <leader>aR
            { '<leader>aR', '<cmd>ClaudeCode --resume<cr>', desc = 'Resume Claude session' },
            { '<leader>aC', '<cmd>ClaudeCode --continue<cr>', desc = 'Continue last Claude session' },
            { '<leader>am', '<cmd>ClaudeCodeSelectModel<cr>', desc = 'Select Claude model' },
            { '<leader>ab', '<cmd>ClaudeCodeAdd %<cr>', desc = 'Add current buffer to Claude' },
            { '<leader>as', '<cmd>ClaudeCodeSend<cr>', mode = 'v', desc = 'Send selection to Claude' },
            { '<leader>as', '<cmd>ClaudeCodeTreeAdd<cr>', desc = 'Add file to Claude', ft = { 'oil', 'netrw' } },
            -- Diffs proposed by Claude
            { '<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>', desc = 'Accept Claude diff' },
            { '<leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>', desc = 'Deny Claude diff' },
        },
    },
}
