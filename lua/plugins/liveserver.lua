return {
	"barrett-ruth/live-server.nvim",
	build = "npm install -g live-server",
	cmd = {"LiveServerStart","LiveServerStop"},
	config = function()
		vim.g_server = {}
	end,
	keys = 
	{
		{
		"<leader>ls",
		"<cmd>LiveServerStart<cr>",
		desc = "Start Live Server"
		},
		{
		"<leader>lx",
		"<cmd>LiveServerStop<cr>",
		desc = "Stop Live Server"
		},
	},
}
