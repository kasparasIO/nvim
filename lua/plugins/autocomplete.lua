  return {
    {
      "folke/lazydev.nvim",
      ft = "lua",
      opts = {
        library = {
          { path = "${3rd}/luv/library", words = { "vim%.uv" } },
        },
      },
    },
    {
      "saghen/blink.cmp",
      version = '1.*',
      build = 'rustup run nightly cargo build --release',  -- Use nightly just for this build

      opts = {
        sources = {
          default = { "lazydev", "lsp", "path", "buffer" },
          providers = {
            lazydev = {
              name = "LazyDev",
              module = "lazydev.integrations.blink",
              score_offset = 100,
            },
          },
        },
      },
    }

  }


