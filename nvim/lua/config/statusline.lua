local mode_names = {
	n = "NORMAL", i = "INSERT", v = "VISUAL", V = "V-LINE", ["\22"] = "V-BLOCK",
	c = "COMMAND", R = "REPLACE", s = "SELECT", S = "S-LINE", t = "TERMINAL",
}

local function refresh_git_branch(buf)
	local dir = vim.fs.dirname(vim.api.nvim_buf_get_name(buf))
	if dir == nil or vim.fn.isdirectory(dir) == 0 then
		vim.b[buf].git_branch = nil
		return
	end
	vim.system({ "git", "branch", "--show-current" }, { cwd = dir, text = true }, function(out)
		vim.schedule(function()
			if not vim.api.nvim_buf_is_valid(buf) then
				return
			end
			vim.b[buf].git_branch = out.code == 0 and vim.trim(out.stdout) or nil
			vim.cmd.redrawstatus()
		end)
	end)
end

local function section(text)
	return (text and text ~= "") and (" " .. text .. " ") or ""
end

local file_section = " %<%{fnamemodify(expand('%'), ':~:.')}%m%r "

function _G.statusline()
	local win = vim.g.statusline_winid
	if win ~= vim.api.nvim_get_current_win() then
		return file_section
	end
	local buf = vim.api.nvim_win_get_buf(win)
	local mode = mode_names[vim.fn.mode():sub(1, 1)] or vim.fn.mode()
	local branch = vim.b[buf].git_branch and (" " .. vim.b[buf].git_branch) or ""
	return table.concat({
		"%#StatusLineMode#", section(mode), "%*",
		section(branch),
		file_section,
		section(vim.diagnostic.status(buf)),
		"%=",
		section(vim.ui.progress_status()),
		section(vim.bo[buf].fileencoding),
		section(vim.bo[buf].fileformat),
		section(vim.bo[buf].filetype),
		" %p%% %l:%c ",
	})
end

vim.opt.statusline = "%!v:lua.statusline()"
vim.api.nvim_set_hl(0, "StatusLineMode", { link = "CurSearch" })

vim.api.nvim_create_autocmd({ "BufEnter", "FocusGained", "DirChanged" }, {
	callback = function(ev)
		refresh_git_branch(ev.buf)
	end,
})
vim.api.nvim_create_autocmd({ "DiagnosticChanged", "Progress", "ModeChanged" }, {
	command = "redrawstatus",
})
