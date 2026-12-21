-- Everforest color scheme (default): Dark Hard
return {
    {
        "neanias/everforest-nvim",
        version = false,
        lazy = false,
        priority = 1000, -- load before all other start plugins
        config = function()
            vim.o.background = "dark"
            require("everforest").setup({
                background = "hard",
            })
            vim.cmd.colorscheme("everforest")
        end,
    },
}
