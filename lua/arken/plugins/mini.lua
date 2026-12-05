return {
	"echasnovski/mini.nvim",
	config = function()
		require("mini.icons").setup()
		MiniIcons.mock_nvim_web_devicons()
		require("mini.diff").setup()

		local statusline = require("mini.statusline")
		statusline.setup()
		statusline.section_git = function()
			return "%{FugitiveStatusline()}"
		end
		statusline.section_diff = function()
			return ""
		end
	end,
}
