-- disable netrw (use nvim-tree instead)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.nu = true -- shows the line number column

vim.opt.tabstop = 4 -- number of spaces per tab
vim.opt.softtabstop = 0 -- number of spaces per tab during editing
vim.opt.shiftwidth = 0 -- number of spaces to use for auto indent
vim.opt.expandtab = true -- insert spaces instead of tabs

vim.opt.autoindent = true -- match indentation to preceding line
vim.opt.smartindent = true -- extra rules to govern the above

vim.opt.wrap = false -- text wrapping

vim.opt.swapfile = false -- do not write a swapfile for buffer
vim.opt.backup = false -- do not backup buffer

vim.opt.hlsearch = true -- highlight all search matches
vim.opt.incsearch = true -- search while typing the query
vim.opt.ignorecase = true -- case-insensitive search...
vim.opt.smartcase = true -- ...unless the query contains a capital letter

vim.opt.termguicolors = true -- enables 24-bit color

vim.opt.scrolloff = 8 -- lines between screen top/bottom and cursor
vim.opt.signcolumn = "yes" -- column for signs (breakpoint/error/warning)
vim.opt.colorcolumn = "81" -- draw column at 80 characters

vim.opt.splitright = true -- open vertical splits to the right
vim.opt.splitbelow = true -- open horizontal splits below

vim.opt.isfname:append("@-@") -- allow @ in file names

vim.opt.timeout = true -- allow key presses to timeout
vim.opt.timeoutlen = 1000 -- pressed keys timeout after 1000 ms

vim.opt.cmdheight = 0 -- hide the command line

vim.opt.list = true -- enable showing hidden characters
vim.opt.listchars = {
	tab = "▸  ", -- show triangle for tab character
	leadmultispace = "┊   ", -- indent guides, resized per buffer below
}

local function update_indent_guides()
	local width = vim.fn.shiftwidth()
	vim.opt_local.listchars:append({ leadmultispace = "┊" .. string.rep(" ", width - 1) })
end
vim.api.nvim_create_autocmd("BufWinEnter", { callback = update_indent_guides })
vim.api.nvim_create_autocmd("OptionSet", {
	pattern = { "shiftwidth", "tabstop" },
	callback = update_indent_guides,
})

vim.opt.winborder = "rounded" -- default to rounded window borders
vim.opt.pumborder = "rounded" -- rounded border for the completion menu
