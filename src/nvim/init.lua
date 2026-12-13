local have_lazy = require("bootstrap.lazy")

-- General options
vim.g.mapleader = " "
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.title = true
vim.opt.titlestring = "nvim | %{fnamemodify(getcwd(), ':t')}"

vim.opt.undofile = true
vim.opt.undolevels = 1000

vim.opt.cmdheight = 0
vim.opt.laststatus = 3
vim.opt.showcmd = true
vim.opt.showcmdloc = "statusline"
vim.opt.showmode = false

vim.opt.cursorline = true
vim.opt.number = true
vim.opt.pumborder = "rounded"
vim.opt.winborder = "rounded"
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true
vim.opt.wrap = false

vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.fixendofline = true
vim.opt.endofline = true

vim.opt.mouse = "a"
vim.opt.mousemoveevent = true

vim.cmd.colorscheme("darkport")

require("no_eol")
require("readonly_deps")

-- Keybindings
vim.keymap.set({ "n", "x" }, "<Space>", "<Nop>")
vim.keymap.set({ "n", "v", "i" }, "<ScrollWheelLeft>", "<Nop>")
vim.keymap.set({ "n", "v", "i" }, "<ScrollWheelRight>", "<Nop>")
vim.keymap.set("x", "<D-c>", '"+y', { desc = "Copy to OS clipboard" })
vim.keymap.set("x", "gs", ":silent !sort -V<CR>", { desc = "Natural sort selected lines" })

-- Custom filetype mappings
vim.filetype.add({
  extension = { tac = "python" }, -- Twisted
  pattern = { [".*%.arc.*"] = "json" }, -- arcanist
})

-- Show float when jumping to a diagnostics
vim.diagnostic.config({
  jump = {
    on_jump = function(_, bufnr)
      vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
    end,
  },
})

-- Load plugins
if have_lazy then
  require("lazy").setup({
    spec = { { import = "plugins" } },
    change_detection = { notify = false },
    rocks = { enabled = false },
    ui = { border = "rounded", backdrop = 100 },
  })
end
