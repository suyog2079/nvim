return {
	{ 'folke/tokyonight.nvim',               lazy = false, priority = 1000, config = function() vim.cmd.colorscheme 'tokyonight-moon' end },
	{ 'lukas-reineke/indent-blankline.nvim', main = "ibl", opts = {} },
	{ 'ryanoasis/vim-devicons' },
	{
		"vim-airline/vim-airline",
		dependencies = { "vim-airline/vim-airline-themes" },
		init = function()
			vim.g["airline#extensions#tabline#enabled"] = 1
			vim.g["airline#extensions#tabline#buffer_idx_mode"] = 1
			vim.g["airline_powerline_fonts"] = 1
			vim.g["airline#extensions#tabline#formatter"] = 'unique_tail'
			vim.g["airline_theme"] = 'dark'
		end
	},
	{ 'morhetz/gruvbox' },
	{ 'catppuccin/nvim',            name = "catppuccin" },
	{ 'projekt0n/github-nvim-theme' },
}
