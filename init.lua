-- ==========================================
-- Basic Neovim configuration
-- ==========================================

-- Leader key
-- Space is our prefix for custom shortcuts.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- General settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"

-- Indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- Appearance
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true

-- Behaviour
vim.opt.wrap = false
vim.opt.scrolloff = 8
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.undofile = true

-- Avoid BG Color Error
vim.g.termfeatures = {
    osc52 = false,
}

-- Wrap Shortcut
vim.keymap.set("n", "<M-z>", function()
    vim.wo.wrap = not vim.wo.wrap
    vim.wo.linebreak = vim.wo.wrap
end, {
    desc = "Toggle word wrapping",
})
vim.opt.breakindent = true

-- ==========================================
-- Keybindings
-- ==========================================

local keymap = vim.keymap.set

-- Save
keymap("n", "<C-s>", "<cmd>write<CR>", { desc = "Save file" })
keymap("i", "<C-s>", "<Esc><cmd>write<CR>", { desc = "Save file" })

-- Quit
keymap("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit window" })

-- Clear search
keymap("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlighting" })

-- File explorer
keymap("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Toggle file explorer" })

-- File navigation
keymap("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", { desc = "Next file" })
keymap("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous file" })

-- Close file
keymap("n", "<leader>x", "<cmd>bdelete<CR>", { desc = "Close current file" })

-- Search
keymap("n", "<leader>f", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
keymap("n", "<leader>g", "<cmd>Telescope live_grep<CR>", { desc = "Search project" })

-- Terminal
keymap("n", "<C-t>", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal" })
keymap("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

-- Window navigation
keymap("n", "<C-h>", "<C-w>h", { desc = "Move left" })
keymap("n", "<C-j>", "<C-w>j", { desc = "Move down" })
keymap("n", "<C-k>", "<C-w>k", { desc = "Move up" })
keymap("n", "<C-l>", "<C-w>l", { desc = "Move right" })

-- ==========================================
-- Plugin Manager: lazy.nvim
-- ==========================================

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        "https://github.com/folke/lazy.nvim.git",
        lazypath,
    })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    spec = {
        { import = "plugins" },
    },
})
