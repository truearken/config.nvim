require("arken.set")
require("arken.remap")
require("arken.lazy")

local autogrp = vim.api.nvim_create_augroup
local arken_group = autogrp("arken", {})

local autocmd = vim.api.nvim_create_autocmd
local yank_group = autogrp("HighlightYank", {})

autocmd("TextYankPost", {
	group = yank_group,
	pattern = "*",
	callback = function()
		vim.hl.on_yank()
	end,
})

autocmd("LspAttach", {
	group = arken_group,
	callback = function(event)
		local map = function(keys, func, mode)
			mode = mode or "n"
			vim.keymap.set(mode, keys, func, { buffer = event.buf })
		end

		local builtin = require("telescope.builtin")
		map("<leader>ds", builtin.lsp_document_symbols)
		map("<leader>ws", builtin.lsp_dynamic_workspace_symbols)
		map("<C-k>", vim.lsp.buf.signature_help, { "i" })
	end,
})

-- open help vertically
autocmd("FileType", {
	group = arken_group,
	pattern = "help",
	callback = function()
		vim.cmd("wincmd L")
	end,
})
