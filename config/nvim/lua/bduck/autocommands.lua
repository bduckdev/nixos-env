-- Auto reload external changes
vim.opt.autoread = true
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
	group = vim.api.nvim_create_augroup("AutoReloadExternalChanges", { clear = true }),
	callback = function()
		if vim.fn.getcmdwintype() == "" then
			vim.cmd("checktime")
		end
	end,
	desc = "Reload externally modified files",
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "markdown", "text", "gitcommit" },
	callback = function()
		-- Wrapping
		vim.opt_local.wrap = true
		vim.opt_local.linebreak = true
		vim.opt_local.breakindent = true
		vim.opt_local.textwidth = 0
		vim.opt_local.formatoptions:remove("t")

		-- Appearance
		vim.opt_local.colorcolumn = ""
		vim.opt_local.conceallevel = 2
		vim.opt_local.concealcursor = ""
		vim.opt_local.spell = true
		--vim.opt_local.breakindentopt = "shift:2"
	end,
})
