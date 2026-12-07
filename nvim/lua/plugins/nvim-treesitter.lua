local parsers = {
  "lua",
  "javascript",
  "typescript",
  "python",
  "go",
  "gomod",
  "gosum",
  "gowork",
  "gotmpl",
  "sql",
  "make",
  "dockerfile",
  "yaml",
  "graphql",
  "terraform",
  "proto",
  "html",
}

return {
  name = "nvim-treesitter",
  url = "nvim-treesitter/nvim-treesitter",
  start = true,
  config = function()
    local ts = require("nvim-treesitter")
    ts.setup()
    -- Async, no-op for parsers that are already installed.
    ts.install(parsers)

    -- On the main branch, highlighting is opt-in per buffer.
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}
