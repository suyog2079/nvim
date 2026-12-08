return {
	{
		"nvim-treesitter/nvim-treesitter",
		version = false,                       -- Use the latest code instead of a specific release
		build = ":TSUpdate",
		event = { "BufReadPost", "BufNewFile" }, -- Lazy load on file open
		config = function()
			local status, configs = pcall(require, "nvim-treesitter.configs")
			if not status then return end

			configs.setup({
				ensure_installed = {
					"markdown", "javascript", "typescript", "python", "cpp",
					"fortran", "c", "lua", "vim", "vimdoc", "query", "verilog"
				},

				sync_install = false,
				auto_install = true,

				highlight = {
					enable = true,
					disable = { "latex" },
					additional_vim_regex_highlighting = { "latex", "markdown" },
				},

				indent = { enable = true },
			})
		end,
	},
}
