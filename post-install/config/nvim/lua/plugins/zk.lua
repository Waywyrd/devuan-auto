return {
    {
        "zk-org/zk-nvim",
        name = "zk",
        version = "v0.3.0",

        opts = {
            picker = "select",

            lsp = {
                auto_attach = {
                    enabled = true,
                },
            },
        },

        keys = {
            { "<leader>zn", "<Cmd>ZkNew<CR>", desc = "New note" },
            { "<leader>zz", "<Cmd>ZkNotes<CR>", desc = "Browse notes" },
            { "<leader>zm", "<Cmd>ZkMatch<CR>", desc = "Search notes" },
            { "<leader>zb", "<Cmd>ZkBacklinks<CR>", desc = "Browse backlinks" },
            { "<leader>zt", "<Cmd>ZkTags<CR>", desc = "Browse tags" },
        },
    },
}


