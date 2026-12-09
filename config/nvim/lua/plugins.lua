local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone", "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    -- 1. Vimtex
    { "lervag/vimtex", lazy = false },

    -- { "RRethy/base16-nvim", lazy = false },
    -- 2. Treesitter (downloads and builds parsers automatically)
-- Treesitter
-- Treesitter
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        lazy = false,
        config = function()
            -- Modern nvim-treesitter API (no more .configs module)
            require("nvim-treesitter").setup()
            
            -- If you need to install specific parsers automatically on startup:
            local parsers = { "latex", "bibtex", "lua", "vim", "bash", "markdown" }
            pcall(function()
                require("nvim-treesitter").install(parsers)
            end)

            vim.treesitter.language.register('latex', 'tex')
        end,
    }, 
    -- 3. Snippet Engine & Dependencies
    {
        "L3MON4D3/LuaSnip",
        dependencies = {
            "rafamadriz/friendly-snippets",
            "saadparwaiz1/cmp_luasnip",
        },
        config = function()
            require("luasnip.loaders.from_vscode").lazy_load()
            require("luasnip").filetype_extend("tex", {"latex"})
        end,
    },

    -- 4. Completion Engine
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-path",
            "saadparwaiz1/cmp_luasnip",
        },
        config = function()
            local cmp = require("cmp")
            local ls = require("luasnip")

            cmp.setup({
                snippet = {
                    expand = function(args)
                        ls.lsp_expand(args.body)
                    end,
                },
                mapping = cmp.mapping.preset.insert({
                    ['<C-Space>'] = cmp.mapping.complete(),
                    ['<CR>'] = cmp.mapping.confirm({ select = true }),
                    ['<Tab>'] = cmp.mapping(function(fallback)
                        if ls.expand_or_jumpable() then
                            ls.expand_or_jump()
                        elseif cmp.visible() then
                            cmp.select_next_item()
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                }),
                sources = cmp.config.sources({
                    { name = 'nvim_lsp' },
                    { name = 'luasnip' },
                    { name = 'path' },
                })
            })
        end,
    },
    -- LSP Client Config
    {
        "neovim/nvim-lspconfig",
        lazy = false,
        config = function()
            local capabilities =
                require("cmp_nvim_lsp").default_capabilities()

            -- Enable completion capabilities for all configured servers
            vim.lsp.config("*", {
                capabilities = capabilities,
            })

            vim.lsp.enable("texlab")
            vim.lsp.enable("qmlls")
        end,
    },
})
