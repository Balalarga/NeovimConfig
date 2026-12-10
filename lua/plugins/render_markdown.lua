-- Renders markdown in the buffer itself: headings, tables, code blocks, checkboxes, links.
-- The line under the cursor shows the raw text, so the file stays editable.
-- https://github.com/MeanderingProgrammer/render-markdown.nvim
return {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = {
        'nvim-treesitter/nvim-treesitter', -- markdown and markdown_inline parsers (treesitter.lua)
        'nvim-tree/nvim-web-devicons',
    },
    ft = { 'markdown' },
    keys = {
        { '<leader>m', '<cmd>RenderMarkdown toggle<cr>', desc = 'Toggle markdown rendering', ft = 'markdown' },
    },
    opts = {},
}
