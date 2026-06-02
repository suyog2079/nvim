return {
	{ "tpope/vim-fugitive" },
	{ "lervag/vimtex",           ft = "tex" },
	{ "danymat/neogen",          config = true },
	{ "akinsho/toggleterm.nvim", version = "*", config = true },
	{ "mbbill/undotree" },
	{ "preservim/nerdtree" },
	{ "preservim/tagbar" },
	{
		"CopilotC-Nvim/CopilotChat.nvim",
		dependencies = { "github/copilot.vim", "nvim-lua/plenary.nvim" },
		build = "make tiktoken",
		opts = {
			model = 'gpt-4o',
			window = { layout = 'vertical', relative = 'cursor', width = 0.5 },
		},
		keys = {
			{ "<leader>ai", "<cmd>CopilotChatToggle<cr>", desc = "Toggle Copilot Chat" },
			-- { "<leader>ae", "<cmd>CopilotChatExplain<cr>", desc = "Explain code" },
			-- { "<leader>af", "<cmd>CopilotChatFix<cr>",     desc = "Fix code" },
		},
	}
}
