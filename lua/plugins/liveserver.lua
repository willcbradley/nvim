return {
    {
        "barrettruth/live-server.nvim",
        cmd = {
            "LiveServerStart",
            "LiveServerStop",
            "LiveServerToggle",
        },

        init = function()
            vim.g.live_server = {
                port = 5500,
                browser = false,
            }
        end,

        keys = {
            {
                "<M-l><M-o>",
                function()
                    -- Get the current file and its directory
                    local file = vim.fn.expand("%:p")
                    local dir = vim.fn.expand("%:p:h")

                    if file == "" or vim.fn.filereadable(file) == 0 then
                        vim.notify(
                            "No valid file is currently open",
                            vim.log.levels.ERROR
                        )
                        return
                    end

                    -- Start the server in the current file's directory
                    vim.cmd(
                        "LiveServerStart " .. vim.fn.fnameescape(dir)
                    )

                    -- Get the filename relative to the server root
                    local relative_file = vim.fn.fnamemodify(file, ":t")

                    -- Open the current HTML file in the browser
                    vim.defer_fn(function()
                        local url = "http://127.0.0.1:5500/" ..
                            vim.uri_encode(relative_file)

                        vim.ui.open(url)
                    end, 1500)
                end,
                desc = "Start Live Server on current file",
                mode = "n",
            },

            {
                "<M-l><M-p>",
                "<cmd>LiveServerStop<CR>",
                desc = "Stop Live Server",
                mode = "n",
            },
        },
    },
}

