-- ~/.config/nvim/lua/plugins/treesitter.lua
return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main', 
  lazy = false,
  build = ':TSUpdate',
  config = function()
    local ts = require('nvim-treesitter')
    ts.install({'svelte', 'typescript', 'javascript', 'html', 'css', 'lua', 'query'})
    vim.opt.syntax = 'off'
    vim.api.nvim_create_autocmd('FileType', {
      pattern = {'svelte', 'typescript', 'javascript', 'html', 'css'},
      callback = function(event)
        vim.treesitter.start(event.buf)
      end,
    })
  end
}
