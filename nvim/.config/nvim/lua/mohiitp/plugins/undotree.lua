return {
  "mbbill/undotree",
  cmd = "UndotreeToggle",
  keys = {
    {
      "<leader>ut",
      "<cmd>UndotreeToggle<cr>",
      desc = "Toggle Undotree",
    },
  },
  init = function()
    vim.opt.undofile = true
  end,
  config = function()
    vim.g.undotree_SetFocusWhenToggle = 1
  end,
}
