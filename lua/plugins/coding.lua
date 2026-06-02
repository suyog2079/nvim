return {
    { 'numToStr/Comment.nvim', config = true },
    { 'tpope/vim-surround' },
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "rafamadriz/friendly-snippets",
        },
        config = function()
            local cmp = require('cmp')
            require('luasnip.loaders.from_vscode').lazy_load()
            -- Updated path to use Neovim standard config path
            require('luasnip.loaders.from_lua').lazy_load({ paths = vim.fn.stdpath("config") .. '/snippets' })

            cmp.setup({
                snippet = { expand = function(args) require('luasnip').lsp_expand(args.body) end },
                mapping = cmp.mapping.preset.insert({
                    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
                    ['<C-f>'] = cmp.mapping.scroll_docs(4),
                    ['<C-o>'] = cmp.mapping.complete(),
                    ['<C-a>'] = cmp.mapping.abort(),
                    ['<CR>'] = cmp.mapping.confirm({ select = true }),
                }),
                sources = cmp.config.sources({ { name = 'nvim_lsp' } }, { { name = 'buffer' } }, { { name = 'luasnip' } })
            })
        end
    }
}
