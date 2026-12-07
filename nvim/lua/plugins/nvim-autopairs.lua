return {
  name = "nvim-autopairs",
  url = "windwp/nvim-autopairs",
  event = "InsertEnter",
  config = function()
    require("nvim-autopairs").setup {}
  end,
}
