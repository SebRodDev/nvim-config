local parsers = {
  "lua",
  "javascript",
  "python",
  "c",
  "cpp",
  "vim",
  "vimdoc",
  "html",
  "css",
  "tsx",
  "bash",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = parsers,
        auto_install = true,

        highlight = {
          enable = true,
        },

        indent = {
          enable = true,
        },
      })
    end,
  },
}

