local map = vim.keymap.set

-- General
map("n", "<leader>pv", vim.cmd.Ex)
map("n", "<leader>d", vim.cmd.Neogen)
map("n", "<leader>nt", vim.cmd.NERDTreeToggle)
map("n", "<leader>u", vim.cmd.UndotreeToggle)
map("n", "<leader>tbar", vim.cmd.TagbarToggle)
map('t', '<Esc>', '<C-\\><C-n>')
map('n', '<leader>tt', vim.cmd.ToggleTerm)
map('n', 'bn', vim.cmd.bn)
map('n', 'bp', vim.cmd.bp)

-- Commenting Logic (Preserved exactly)
map('n', '<C-c>', function() require('Comment.api').toggle.linewise.current() end)
map('v', '<C-c>', function()
	local esc = vim.api.nvim_replace_termcodes('<esc>', true, false, true)
	vim.api.nvim_feedkeys(esc, 'x', false)
	require('Comment.api').toggle.linewise(vim.fn.visualmode())
end)
