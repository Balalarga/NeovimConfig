return {
    'stevearc/oil.nvim',
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {
        view_options = {
            natural_order = true,
            case_insensitive = true,
        },
    },
    keys = {
        { '<A-1>', '<cmd>Oil<CR>', desc = 'Open parent directory (Oil)' },
    },
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    -- Not lazy: oil has to replace netrw when nvim opens a directory
    lazy = false,
}
