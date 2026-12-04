-- TODO(cmake-tools#412): WORKAROUND, remove once the issue is fixed upstream.
-- https://github.com/Civitasv/cmake-tools.nvim/issues/412
--
-- cmake-tools' own `action = "lsp"` mode needs lspconfig's legacy on_new_config hook and calls
-- `:LspRestart <client id>`. Neither works here: vim.lsp.config (0.11) has no on_new_config,
-- 0.11's :LspRestart takes server names, and 0.12 drops :LspRestart for the built-in :lsp.
-- Until that is fixed this file does the plugin's job itself:
--   * clangd's cmd is a function that adds --compile-commands-dir=<active build dir> on each start;
--   * after a successful generate, clangd is restarted if the build directory changed.
-- When #412 is fixed: delete everything marked WORKAROUND, set
-- `cmake_compile_commands_options.action = "lsp"` and add the clangd hook from the
-- plugin's docs/howto.md (in its vim.lsp.config form, if the docs give one).

-- WORKAROUND: build directory the running clangd was started with (nil: none)
local clangd_db_dir

-- WORKAROUND: active build directory, if it holds a compile_commands.json
local function active_db_dir()
    local ok, cmake = pcall(require, 'cmake-tools')
    if not ok then
        return nil
    end
    local config = cmake.get_config()
    if not (config and config:has_build_directory()) then
        return nil
    end
    local dir = config:build_directory_path()
    if vim.uv.fs_stat(dir .. '/compile_commands.json') then
        return dir
    end
end

-- WORKAROUND: start clangd with the active build directory's compile_commands.json.
-- Without one, clangd keeps its own lookup (compile_commands.json in parent directories or build/).
vim.lsp.config('clangd', {
    cmd = function(dispatchers, config)
        local cmd = { 'clangd' } -- nvim-lspconfig's default clangd cmd
        clangd_db_dir = active_db_dir()
        if clangd_db_dir then
            table.insert(cmd, '--compile-commands-dir=' .. clangd_db_dir)
        end
        return vim.lsp.rpc.start(cmd, dispatchers, {
            cwd = config.cmd_cwd,
            env = config.cmd_env,
            detached = config.detached,
        })
    end,
})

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
    -- Not lazy: regenerate-on-save and the clangd build directory must work before the first key
    lazy = false,
    opts = {
        -- support macro expansion: ${kit}, ${kitGenerator}, ${variant:xx}; relative to cwd
        cmake_build_directory = "Intermediate/${variant:buildType}",
        -- WORKAROUND: no copy or soft link, clangd reads compile_commands.json from the build
        -- directory (see the top of this file). Becomes "lsp" once #412 is fixed.
        cmake_compile_commands_options = {
            action = "none",
        },
        cmake_runner = {
            name = "terminal",
            opts = {
                split_size = 5,
            },
        },
    },
    config = function(_, opts)
        local cmake = require('cmake-tools')
        cmake.setup(opts)

        -- WORKAROUND: cmake-tools calls configure_compile_commands() after every successful
        -- generate; it is where its "lsp" action would restart clangd. A new compile_commands.json
        -- in the same directory needs no restart, clangd reloads a changed database by itself.
        cmake.configure_compile_commands = function()
            if #vim.lsp.get_clients({ name = 'clangd' }) == 0 or active_db_dir() == clangd_db_dir then
                return
            end
            vim.cmd(vim.fn.exists(':lsp') == 2 and 'lsp restart clangd' or 'LspRestart clangd')
        end
    end,
}
