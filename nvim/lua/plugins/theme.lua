return {
  name = "solarized-osaka.nvim",
  url = "craftzdog/solarized-osaka.nvim",
  start = true,
  config = function()
    require("solarized-osaka").setup {
      style = "vivid",
      on_highlights = function(hl)
        hl.CursorLine = { bg = "NONE" }
      end,
    }
    vim.cmd.colorscheme("solarized-osaka")
  end,
}
