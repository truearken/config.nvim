vim.o.nu = true
vim.o.relativenumber = true
vim.o.winborder = "rounded"

vim.o.showmode = false

vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

vim.o.smartindent = true

vim.o.wrap = false

vim.o.swapfile = false
vim.o.backup = false
vim.o.undofile = true
vim.o.undodir = os.getenv("HOME") .. "/.vim/undodir"

vim.o.hlsearch = false
vim.o.incsearch = true
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.termguicolors = true

vim.o.scrolloff = 8
vim.o.signcolumn = "yes"

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.colorcolumn = "100"
vim.o.updatetime = 50

vim.g.netrw_browse_split = 0
vim.g.netrw_winsize = 25
vim.g.netrw_hide = 0

vim.diagnostic.config({
	virtual_text = true,
	float = {
		focusable = false,
		style = "minimal",
		source = true,
		header = "",
		prefix = "",
	},
})
