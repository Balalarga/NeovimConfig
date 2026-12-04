-- Only the values that differ from cmake-tools defaults (see lua/cmake-tools/const.lua in the plugin)
return {
    "Civitasv/cmake-tools.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim"
    },
    init = function()
        -- Default generator for projects without presets. Unlike -G in cmake_generate_options,
        -- this does not override the generator a CMake preset sets.
        vim.env.CMAKE_GENERATOR = "Ninja"
    end,
    keys = {
        { '<C-b>', '<cmd>CMakeBuild<cr>', desc = 'CMake build' },
        { '<F5>', '<cmd>CMakeRun<cr>', desc = 'CMake run' },
        { '<leader>ar', '<cmd>CMakeRun<cr>', desc = 'CMake run' },
    },
    -- Not lazy: regenerate-on-save and compile_commands for clangd must work before the first key
    lazy = false,
    opts = {
        -- support macro expansion: ${kit}, ${kitGenerator}, ${variant:xx}; relative to cwd
        cmake_build_directory = "Intermediate/${variant:buildType}",
        -- Copy compile_commands.json into the project root after every generate, where clangd
        -- finds it. "soft_link" needs Windows Developer Mode for symlinks, and "lsp" only works
        -- with lspconfig's legacy on_new_config hook, not with vim.lsp.config.
        cmake_compile_commands_options = {
            action = "copy",
        },
        cmake_runner = {
            name = "terminal",
            opts = {
                split_size = 5,
            },
        },
    },
}
