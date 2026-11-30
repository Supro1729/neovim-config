-- Leader keys must be set before lazy.nvim loads.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Editor options
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.wrap = false
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.confirm = true
vim.opt.updatetime = 250
vim.opt.timeoutlen = 400
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.undofile = true
vim.opt.clipboard = "unnamedplus"

-- Keymaps
local map = vim.keymap.set
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })
map("n", "<leader>ut", "<cmd>Theme<cr>", { desc = "Choose colorscheme" })

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local out = vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    error("Failed to install lazy.nvim:\n" .. out)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Install and configure themes, then expose a small theme picker.
require("lazy").setup({
  spec = {
    {
      "catppuccin/nvim",
      name = "catppuccin",
      lazy = false,
      priority = 1000,
      opts = { flavour = "mocha" },
    },
    {
      "ellisonleao/gruvbox.nvim",
      lazy = false,
      priority = 1000,
      opts = { contrast = "hard" },
    },
    {
      "shaunsingh/nord.nvim",
      lazy = false,
      priority = 1000,
    },
    {
      "folke/tokyonight.nvim",
      lazy = false,
      priority = 1000,
      opts = { style = "night" },
    },
    {
      "rebelot/kanagawa.nvim",
      lazy = false,
      priority = 1000,
      opts = { theme = "wave" },
    },
    {
      "rose-pine/neovim",
      name = "rose-pine",
      lazy = false,
      priority = 1000,
      opts = { variant = "moon" },
    },
    {
      "sainnhe/everforest",
      lazy = false,
      priority = 1000,
      init = function()
        vim.g.everforest_background = "hard"
        vim.g.everforest_enable_italic = 1
      end,
    },
    {
      "nvim-lualine/lualine.nvim",
      dependencies = { "nvim-tree/nvim-web-devicons" },
      opts = {
        options = {
          theme = "auto",
          globalstatus = true,
          section_separators = "",
          component_separators = "|",
        },
      },
    },
  },
  install = { colorscheme = { "catppuccin" } },
  checker = { enabled = true },
})

local themes = {
  ["Catppuccin Mocha"] = "catppuccin",
  ["Gruvbox Hard"] = "gruvbox",
  ["Nord"] = "nord",
  ["TokyoNight"] = "tokyonight-night",
  ["Kanagawa Wave"] = "kanagawa",
  ["Rosé Pine Moon"] = "rose-pine-moon",
  ["Everforest Hard"] = "everforest",
}

vim.api.nvim_create_user_command("Theme", function()
  local names = vim.tbl_keys(themes)
  table.sort(names)

  vim.ui.select(names, { prompt = "Choose a colorscheme:" }, function(choice)
    if choice then
      vim.cmd.colorscheme(themes[choice])
    end
  end)
end, {})

-- Default theme
vim.cmd.colorscheme("catppuccin")
