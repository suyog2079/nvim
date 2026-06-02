return {
	{
		'nvim-telescope/telescope.nvim',
		branch = 'master',
		dependencies = { 'nvim-lua/plenary.nvim', 'nvim-telescope/telescope-ui-select.nvim' },
		config = function()
			local builtin = require('telescope.builtin')

			vim.keymap.set('n', '<leader>sf', builtin.fd, {})
			vim.keymap.set('n', '<leader>sg', builtin.git_files, {})
			vim.keymap.set('n', '<leader>b', builtin.buffers, {})
			vim.keymap.set('n', '<leader>/', function()
				builtin.grep_string({ search = vim.fn.input("Grep >") })
			end)

			require("telescope").setup({
				extensions = { ["ui-select"] = { require("telescope.themes").get_dropdown {} } },
				pickers = {
					colorscheme = { enable_preview = true },
					find_files = { previewer = true },
					git_files = { previewer = true },
				}
			})
			require("telescope").load_extension("ui-select")
		end
	}
}
