vim.opt.clipboard = "unnamedplus"
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true
vim.opt.cursorline = true

-- Show absolute and relative numbers together, only when enabled.
vim.opt.statuscolumn = "%s%{&number ? v:lnum . ' ' : ''}%{&relativenumber ? v:relnum . ' ' : ''}"
