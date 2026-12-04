local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)


require('lazy').setup({
    spec = {
        { import = "plugins" },
    },
    -- Updates are installed by the autocmd below, the checker would only fetch twice
    checker = {
        enabled = false,
    },
    defaults = {
        lazy = false,
        version = false, -- always use the latest git commit
    },
    change_detection = {
        notify = false,
    }
})

-- Auto-update plugins in the background, at most once a day, after startup.
-- lazy-lock.json is tracked in git: roll a bad update back with :Lazy restore
-- after checking out the previous lockfile.
vim.api.nvim_create_autocmd('User', {
    pattern = 'VeryLazy',
    once = true,
    callback = function()
        local stamp = vim.fn.stdpath('state') .. '/lazy-autoupdate'
        local last = vim.fn.filereadable(stamp) == 1 and tonumber(vim.fn.readfile(stamp)[1]) or 0
        if os.time() - (last or 0) < 24 * 60 * 60 then
            return
        end
        vim.fn.writefile({ tostring(os.time()) }, stamp)
        require('lazy').update({ show = false })
    end,
})
