return {
  {
    name = "noice.nvim",
    url = "folke/noice.nvim",
    event = "UIEnter",
    requires = { "nui.nvim" },
    config = function()
      require("noice").setup {
        views = {
          cmdline_popup = {
            position = {
              row = "30%",
              col = "50%",
            },
          },
        },
      }
    end,
  },
  {
    name = "nui.nvim",
    url = "MunifTanjim/nui.nvim",
  },
}
