return {
  "nvimtools/none-ls.nvim",
  dependencies = {
    "nvimtools/none-ls-extras.nvim",
  },
  config = function()
    local null_ls = require("null-ls")
    null_ls.setup({
      sources = {
        null_ls.builtins.formatting.stylua,
        null_ls.builtins.formatting.yamlfmt,
        null_ls.builtins.code_actions.refactoring,
      }
    })
    vim.api.nvim_create_autocmd({ "BufWritePost" }, {
      desc = "Autoformat on write, insert mode enter or leave",
      callback = function()
        local clients = vim.lsp.get_clients({ bufnr = 0 })
        if #clients > 0 then
          vim.lsp.buf.format({ async = false })
        end
      end,
    })
  end,
}
