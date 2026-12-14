-- Hooks must be registered before vim.pack.add() so they fire on first install.
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "nvim-treesitter" and kind == "update" then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

local gh = function(repo)
	return "https://github.com/" .. repo
end

vim.pack.add({
	gh("ellisonleao/gruvbox.nvim"),
	{ src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
	gh("neovim/nvim-lspconfig"),
	gh("mason-org/mason.nvim"),
	gh("nvim-lua/plenary.nvim"),
	gh("nvim-telescope/telescope.nvim"),
	gh("nvim-tree/nvim-web-devicons"),
	{ src = gh("nvim-tree/nvim-tree.lua"), version = vim.version.range("*") },
	gh("windwp/nvim-autopairs"),
	gh("folke/which-key.nvim"),
})

require("config.plugins.colorscheme")
require("config.plugins.treesitter")
require("config.plugins.mason")
require("config.plugins.telescope")
require("config.plugins.nvim_tree")
require("config.plugins.autopairs")
require("config.plugins.which_key")
