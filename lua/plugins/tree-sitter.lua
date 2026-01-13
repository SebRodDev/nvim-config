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
      local ts = require("nvim-treesitter")

      ts.setup({
        -- install_dir = vim.fn.stdpath("data") .. "/site",
      })

      ts.install(parsers)

      vim.api.nvim_create_autocmd("FileType", {
        pattern = parsers,
        callback = function()
          -- Highlighting (Neovim core)
          vim.treesitter.start()

          -- Folding (Neovim core)
          vim.wo.foldmethod = "expr"
          vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"

          -- Indentation (nvim-treesitter)
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  },
}

