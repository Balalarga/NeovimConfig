return {
    {
        'catppuccin/nvim',
        name = 'catppuccin',
        lazy = false,
        priority = 1000, -- load before other plugins so they pick up the final highlights
        config = function()
            vim.cmd.colorscheme('catppuccin-mocha')
        end,
    },
    -- Alternatives: lazy loads them on `:colorscheme rose-pine` / `:colorscheme tokyonight`
    {
        'rose-pine/neovim',
        name = 'rose-pine',
        lazy = true,
        opts = {
            styles = {
                -- transparency = true,
            },
        },
    },
    {
        'folke/tokyonight.nvim',
        lazy = true,
    },
}
