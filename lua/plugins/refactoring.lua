return {
  "ThePrimeagen/refactoring.nvim",
  -- `async.nvim` is only required for Neovim 0.12. If you are using Neovim 0.13, you don't need it
  dependencies = {
    "lewis6991/async.nvim",
  },
  lazy = false,
  keys = {
    { "<leader>re", mode = { "n", "x" }, desc = "Extract Function",
      function() return require("refactoring").extract_func() end, expr = true },
    -- `_` is the default textobject for "current line"
    { "<leader>ree", mode = "n", desc = "Extract Function (line)",
      function() return require("refactoring").extract_func() .. "_" end, expr = true },

    { "<leader>rE", mode = { "n", "x" }, desc = "Extract Function To File",
      function() return require("refactoring").extract_func_to_file() end, expr = true },

    { "<leader>rv", mode = { "n", "x" }, desc = "Extract Variable",
      function() return require("refactoring").extract_var() end, expr = true },
    -- `_` is the default textobject for "current line"
    { "<leader>rvv", mode = "n", desc = "Extract Variable (line)",
      function() return require("refactoring").extract_var() .. "_" end, expr = true },

    { "<leader>ri", mode = { "n", "x" }, desc = "Inline Variable",
      function() return require("refactoring").inline_var() end, expr = true },
    { "<leader>rI", mode = { "n", "x" }, desc = "Inline function",
      function() return require("refactoring").inline_func() end, expr = true },

    { "<leader>rs", mode = { "n", "x" }, desc = "Select refactor",
      function() require("refactoring").select_refactor() end },

    -- `iw` is the builtin textobject for "in word"; use any other or omit it to provide one yourself
    { "<leader>pv", mode = "n", desc = "Debug print var below",
      function() return require("refactoring.debug").print_var { output_location = "below" } .. "iw" end, expr = true },
    { "<leader>pv", mode = "x", desc = "Debug print var below",
      function() return require("refactoring.debug").print_var { output_location = "below" } end, expr = true },

    { "<leader>pV", mode = "n", desc = "Debug print var above",
      function() return require("refactoring.debug").print_var { output_location = "above" } .. "iw" end, expr = true },
    { "<leader>pV", mode = "x", desc = "Debug print var above",
      function() return require("refactoring.debug").print_var { output_location = "above" } end, expr = true },

    { "<leader>pe", mode = { "x", "n" }, desc = "Debug print exp below",
      function() return require("refactoring.debug").print_exp { output_location = "below" } end, expr = true },
    -- `_` is the default textobject for "current line"
    { "<leader>pee", mode = "n", desc = "Debug print exp below",
      function() return require("refactoring.debug").print_exp { output_location = "below" } .. "_" end, expr = true },

    { "<leader>pE", mode = { "x", "n" }, desc = "Debug print exp above",
      function() return require("refactoring.debug").print_exp { output_location = "above" } end, expr = true },
    { "<leader>pEE", mode = "n", desc = "Debug print exp above",
      function() return require("refactoring.debug").print_exp { output_location = "above" } .. "_" end, expr = true },

    { "<leader>pP", mode = "n", desc = "Debug print location",
      function() return require("refactoring.debug").print_loc { output_location = "above" } end, expr = true },
    { "<leader>pp", mode = "n", desc = "Debug print location",
      function() return require("refactoring.debug").print_loc { output_location = "below" } end, expr = true },

    { "<leader>pc", mode = { "x", "n" }, desc = "Debug print clean",
      function() return require("refactoring.debug").cleanup { restore_view = true } end,
      expr = true, remap = true },
    -- `ag` is a custom buffer textobject from `mini.ai` (MiniExtra.gen_ai_spec.buffer()); alternative to the above:
    -- { "<leader>pc", mode = { "x", "n" }, desc = "Debug print clean (buffer)",
    --   function() return require("refactoring.debug").cleanup { restore_view = true } .. "ag" end,
    --   expr = true, remap = true },
  },
}
