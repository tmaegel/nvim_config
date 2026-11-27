-- https://github.com/github/copilot.vim
return {
  "github/copilot.vim",
  config = function()
    vim.g.copilot_enabled = false
    vim.g.copilot_no_tab_map = true
    vim.g.copilot_assume_mapped = true

    vim.keymap.set("i", "<M-Enter>", 'copilot#Accept("\\<CR>")', {
      expr = true,
      replace_keycodes = false,
      desc = "Accept Copilot suggestion",
    })
  end,
}
