return {
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
        },
        config = function()
            local capabilities =
                require("cmp_nvim_lsp").default_capabilities()

            vim.lsp.config("html", {
                capabilities = capabilities,
            })

            vim.lsp.config("cssls", {
                capabilities = capabilities,
            })

            -- Emmet
            vim.lsp.config("emmet_language_server", {
                capabilities = capabilities,
                init_options = {
                    showSuggestionsAsSnippets = true,
                },
            })

            vim.lsp.enable({
                "html",
                "cssls",
                "emmet_language_server",
            })
        end,
    },

    {
        "hrsh7th/nvim-cmp",
        config = function()
            local cmp = require("cmp")

            cmp.setup({
                snippet = {
                    expand = function(args)
                        vim.snippet.expand(args.body)
                    end,
                },

                completion = {
                    autocomplete = { cmp.TriggerEvent.TextChanged },
                },

                mapping = {
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<C-n>"] = cmp.mapping.select_next_item(),
                    ["<C-p>"] = cmp.mapping.select_prev_item(),
                    ["<CR>"] = cmp.mapping.confirm({
                        select = true,
                    }),
                },

                sources = {
                    { name = "nvim_lsp" },
                },
            })
        end,
    },
    {
        "echasnovski/mini.pairs",
        config = function()
            require("mini.pairs").setup()
        end,
    },
}
