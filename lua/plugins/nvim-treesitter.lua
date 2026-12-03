-- https://github.com/nvim-treesitter/nvim-treesitter
return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local treesitter_modules = {
      "bash",
      "css",
      "dart",
      "dockerfile",
      "go",
      "gomod",
      "gosum",
      "gotmpl",
      "gowork",
      "hcl",
      "helm",
      "html",
      "javascript",
      "json",
      "lua",
      "markdown",
      "nix",
      "python",
      "terraform",
      "toml",
      "typescript",
      "vim",
      "yaml",
    }
    require("nvim-treesitter").install { treesitter_modules }

    -- Enable highlighting
    vim.api.nvim_create_autocmd("FileType", {
      pattern = treesitter_modules,
      callback = function()
        vim.treesitter.start()
      end,
    })
  end,
}
