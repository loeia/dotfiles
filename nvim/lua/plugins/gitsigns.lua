local signs = {
  add = { text = "┃" },
  change = { text = "┃" },
  delete = { text = "_" },
  topdelete = { text = "‾" },
  changedelete = { text = "~" },
  untracked = { text = "┆" },
}

return {
  name = "gitsigns.nvim",
  url = "lewis6991/gitsigns.nvim",
  event = "BufReadPre",
  config = function()
    require("gitsigns").setup {
      signs = signs,
      signs_staged = signs,
    }
  end,
}
