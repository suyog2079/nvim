return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
			"hrsh7th/cmp-nvim-lsp",
			"chrisgrieser/nvim-lsp-endhints",
		},
		config = function()
			require('mason').setup()
			require('mason-lspconfig').setup({
				ensure_installed = { 'lua_ls', 'clangd', 'ts_ls', 'pyright', 'rust_analyzer', 'ltex', 'neocmake', 'markdown_oxide' }
			})

			local capabilities = require('cmp_nvim_lsp').default_capabilities()

			vim.lsp.config("*", { capabilities = capabilities })

			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						diagnostics = { globals = { 'vim' } }
					}
				}
			})

			local servers = { 'lua_ls', 'clangd', 'neocmake', 'ltex', 'rust_analyzer', 'ts_ls', 'markdown_oxide', 'pyright' }
			for _, server in ipairs(servers) do
				vim.lsp.enable(server)
			end

			require("lsp-endhints").setup({
				icons = { type = "󰜁 ", parameter = "󰏪 ", offspec = " ", unknown = " " },
				autoEnableHints = true
			})

			vim.api.nvim_create_autocmd('LspAttach', {
				callback = function(ev)
					local opts = { buffer = ev.buf }
					vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
					vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
					vim.keymap.set('n', '?', vim.lsp.buf.hover, opts)
					vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
					vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
					vim.keymap.set('n', '<leader>wa', vim.lsp.buf.add_workspace_folder, opts)
					vim.keymap.set('n', '<leader>wr', vim.lsp.buf.remove_workspace_folder, opts)
					vim.keymap.set('n', '<leader>wl', function() print(vim.inspect(vim.lsp.buf.list_workspace_folders())) end, opts)
					vim.keymap.set('n', '<leader>D', vim.lsp.buf.type_definition, opts)
					vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
					vim.keymap.set({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, opts)
					vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
					vim.keymap.set('n', '<leader>f', function() vim.lsp.buf.format { async = true } end, opts)
				end,
			})

			local diag_win, diag_buf
			local function close_diag_win()
				if diag_win and vim.api.nvim_win_is_valid(diag_win) then vim.api.nvim_win_close(diag_win, true) end
				diag_win, diag_buf = nil, nil
			end

			local function show_diagnostics_top_right()
				close_diag_win()
				local diagnostics = vim.diagnostic.get(0, { lnum = vim.fn.line('.') - 1 })
				if vim.tbl_isempty(diagnostics) then return end
				diag_buf = vim.api.nvim_create_buf(false, true)
				local lines, highlights, seen = {}, {}, {}
				for _, d in ipairs(diagnostics) do
					local key = d.severity .. d.message
					if not seen[key] then
						seen[key] = true
						local prefix = ({ [1] = "Error: ", [2] = "Warning: ", [3] = "Info: ", [4] = "Hint: " })[d.severity] or ""
						local msg_lines = vim.split(d.message, "\n", { trimempty = true })
						for i, m in ipairs(msg_lines) do
							table.insert(lines, (i == 1 and prefix or "    ") .. m)
							table.insert(highlights, {
								group = ({ [1] = "DiagnosticError", [2] = "DiagnosticWarn", [3] = "DiagnosticInfo", [4] = "DiagnosticHint" })[d.severity],
								line = #lines - 1, col = 0, len = #lines[#lines]
							})
						end
					end
				end
				vim.api.nvim_buf_set_lines(diag_buf, 0, -1, false, lines)
				for _, h in ipairs(highlights) do vim.api.nvim_buf_add_highlight(diag_buf, -1, h.group, h.line, h.col, h.len) end
				diag_win = vim.api.nvim_open_win(diag_buf, false, {
					relative = "editor", anchor = "NE", width = 60, height = #lines, row = 1, col = vim.o.columns - 1, style = "minimal", border = "rounded", focusable = false,
				})
			end

			vim.api.nvim_create_autocmd("CursorHold", { callback = show_diagnostics_top_right })
			vim.api.nvim_create_autocmd({ "CursorMoved", "BufLeave", "InsertEnter" }, { callback = close_diag_win })
		end
	}
}
