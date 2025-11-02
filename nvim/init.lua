local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system { "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out,                            "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Setup lazy.nvim
require("lazy").setup "plugins"
require "vim-options"
--require("melange").setup()
require("nvim-treesitter.install").prefer_git = true
require("nvim-treesitter.install").compilers = { "clang", "gcc" }
vim.diagnostic.config {
  virtual_text = true, -- inline error messages
  signs = true,        -- keep "E", "W" signs in the gutter
  underline = true,    -- underline the problematic code
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = "rounded",
    source = "always",
    max_width = 100,
    wrap = true,
  },
}
require("tailwind-tools").setup {
  -- Optional: Pass in options to override the defaults
}
require("nvim-ts-autotag").setup
{

  opts = {
    -- Defaults
    enable_close = true,           -- Auto close tags
    enable_rename = true,          -- Auto rename pairs of tags
    enable_close_on_slash = false, -- Auto close on trailing </
  },
}

vim.api.nvim_create_autocmd("FileType", {
  pattern = "htmlangular",
  callback = function()
    vim.bo.filetype = "html"
  end,
})
vim.keymap.set("n", "<leader>ge", function()
  vim.diagnostic.open_float(0, { scope = "line", border = "rounded", max_width = 100 })
end, { desc = "Show diagnostic float" })
vim.opt.termguicolors = true


