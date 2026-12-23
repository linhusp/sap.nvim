local M = {}
local opts = {
}

M.setup = function(user_opts)
    opts = vim.tbl_extend('force', opts, user_opts or {})
end

M.load = function(variant)
    vim.o.termguicolors = true

    if vim.g.colors_name then
        vim.cmd('highlight clear')
        vim.cmd('syntax reset')
    end

    vim.o.background = 'dark'

    if variant == nil then
        vim.g.colors_name = 'spore'
    else
        vim.g.colors_name = 'spore-' .. variant
    end

    opts.variant = variant

    local highlights = require('spore.highlights').build(opts)

    for group, hl in pairs(highlights) do
        vim.api.nvim_set_hl(0, group, hl)
    end
end

return M
