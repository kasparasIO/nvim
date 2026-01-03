return {
  "stevearc/oil.nvim",
  config = function ()
    require("oil").setup{
      keymaps = {
        ["g?"] = { "actions.show_help", mode = "n" },
        ["<CR>"] = "actions.select",
        ["<C-s>"] = { "actions.select", opts = { vertical = true } },
        ["<C-h>"] = { "actions.select", opts = { horizontal = true } },
        ["<C-t>"] = { "actions.select", opts = { tab = true } },
        ["<C-p>"] = "actions.preview",
        ["<leader>fq"] = { "actions.close", mode = "n" },
        ["<C-l>"] = "actions.refresh",
        ["<C-b>"] = { "actions.parent", mode = "n" },
        ["_"] = { "actions.open_cwd", mode = "n" },
        ["`"] = { "actions.cd", mode = "n" },
        ["g~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
        ["gs"] = { "actions.change_sort", mode = "n" },
        ["gx"] = "actions.open_external",
        ["H"] = { "actions.toggle_hidden", mode = "n" },


        ["g\\"] = { "actions.toggle_trash", mode = "n" },   
      },
    }

    vim.keymap.set("n", "<leader>f", "<CMD>Oil<CR>", {desc = "Open [F]ile manager"})
  end
}
