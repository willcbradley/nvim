return {
    {
        "nvim-telescope/telescope.nvim",

        dependencies = {
            "nvim-lua/plenary.nvim",
        },

        config = function()
            local telescope = require("telescope")
            telescope.setup()

            local builtin = require("telescope.builtin")
            local keymap = vim.keymap.set

            -- Find files
            keymap("n", "<leader>ff", builtin.find_files,
                { desc = "Find files" })

            -- Search text across project
            keymap("n", "<leader>fg", builtin.live_grep,
                { desc = "Live grep" })

            -- Search open buffers
            keymap("n", "<leader>fb", builtin.buffers,
                { desc = "Find buffers" })

            -- Search Neovim help
            keymap("n", "<leader>fh", builtin.help_tags,
                { desc = "Find help" })
        end,
    },
}

