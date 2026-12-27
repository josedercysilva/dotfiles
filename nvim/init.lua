-- Opções
vim.opt.clipboard = "unnamedplus"

-- Lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

-- Plugins
require("lazy").setup({
    {
        "lervag/vimtex",
        lazy = false,
    },
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        opts = {
            ensure_installed = { "c", "lua", "vim", "vimdoc", "query", "verilog" },
            highlight = { enable = true },
            indent = { enable = true },
        },
        config = function(_, opts)
            local status, ts_configs = pcall(require, "nvim-treesitter.configs")
            if status then
                ts_configs.setup(opts)
            else
                require("nvim-treesitter").setup(opts)
            end
        end,
    },
    {
        "neovim/nvim-lspconfig",
        config = function()
            vim.lsp.config.verible = {
                root_dir = vim.fs.root(0, { ".git" }),
            }
            vim.lsp.enable("verible")
        end,
    },
})

-- Diagnósticos
vim.diagnostic.config({
    virtual_text = false,
    signs = false,
    underline = false,
})

-- Terminal (Alt + q)
local last_code_win = nil

local function toggle_code_terminal()
    if vim.bo.buftype == "terminal" then
        if last_code_win
            and vim.api.nvim_win_is_valid(last_code_win)
            and vim.bo[vim.api.nvim_win_get_buf(last_code_win)].buftype ~= "terminal"
        then
            vim.api.nvim_set_current_win(last_code_win)
            return
        end

        for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
            local buf = vim.api.nvim_win_get_buf(win)
            if vim.bo[buf].buftype ~= "terminal" then
                vim.api.nvim_set_current_win(win)
                return
            end
        end
        return
    end

    last_code_win = vim.api.nvim_get_current_win()
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        local buf = vim.api.nvim_win_get_buf(win)
        if vim.bo[buf].buftype == "terminal" then
            vim.api.nvim_set_current_win(win)
            vim.cmd("startinsert")
            return
        end
    end

    vim.cmd("botright 12split | terminal")
    vim.cmd("startinsert")
end

vim.keymap.set({ "n", "i", "t" }, "<A-q>", function()
    vim.cmd("stopinsert")
    vim.schedule(toggle_code_terminal)
end, { desc = "Alternar foco entre código e terminal" })
