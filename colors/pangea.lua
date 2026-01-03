local colors_name = "pangea"
vim.g.colors_name = colors_name
local lush = require "lush"
local hsluv = lush.hsluv
local util = require "zenbones.util"
local bg = vim.o.background

local palette = util.palette_extend({
  bg = hsluv "#0A0A0A",
  fg = hsluv "#e5e7eb",
  rose = hsluv "#fb4934",
  leaf = hsluv "#b8bb26",
  wood = hsluv "#fabd2f",
  water = hsluv "#83a598",
  blossom = hsluv "#d3869b",
  sky = hsluv "#83c07c",
}, bg)


local generator = require "zenbones.specs"
local base_specs = generator.generate(palette, bg, generator.get_global_config(colors_name, bg))

-- Optionally customize specific highlight groups
local specs = lush.extends({ base_specs }).with(function()
  return {
  }
end)
lush(specs)
require("zenbones.term").apply_colors(palette)
