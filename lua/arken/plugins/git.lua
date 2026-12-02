return {
	"tpope/vim-fugitive",
	config = function()
		vim.keymap.set("n", "<leader>gl", "<cmd>diffget //2<CR>")
		vim.keymap.set("n", "<leader>gr", "<cmd>diffget //3<CR>")
	end,
}
