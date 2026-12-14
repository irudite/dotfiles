vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			workspace = {
				checkThirdParty = false,
				library = vim.api.nvim_get_runtime_file("", true),
			},
			runtime = { version = "LuaJIT" },
			telemetry = { enable = false },
		},
	},
})

vim.lsp.config("clangd", {
	cmd = { "clangd", "--header-insertion=never" },
})

vim.lsp.enable({ "lua_ls", "clangd" })

-- "popup" also shows completionItem/resolve documentation (built in since 0.12).
vim.opt.completeopt = "fuzzy,menuone,noinsert,noselect,popup"

-- Popup as you type. "o" is the LSP omnifunc (set on attach); the rest are
-- words from this buffer, other windows, and listed buffers, 5 each.
vim.opt.autocomplete = true
vim.opt.complete = "o,.^5,w^5,b^5,u^5"
vim.diagnostic.config({ jump = { float = true } })

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
		if client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
		end
	end,
})

local pumMaps = {
	["<Tab>"] = "<C-n>",
	["<S-Tab>"] = "<C-p>",
	["<Down>"] = "<C-n>",
	["<Up>"] = "<C-p>",
	["<CR>"] = "<C-y>",
}
for insertKmap, pumKmap in pairs(pumMaps) do
	vim.keymap.set("i", insertKmap, function()
		return vim.fn.pumvisible() == 1 and pumKmap or insertKmap
	end, { expr = true })
end
