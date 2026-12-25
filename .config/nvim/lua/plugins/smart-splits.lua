return {
  {
    -- Seamless C-h/j/k/l navigation and M-h/j/k/l resizing across nvim splits and Rex panes.
    -- Keymaps live in config/keymaps.lua so they win over LazyVim's <A-j>/<A-k> move-line defaults.
    "mrjones2014/smart-splits.nvim",
    -- Not lazy: config/keymaps.lua requires it at startup anyway.
    lazy = false,
    -- smart-splits v3 ships no multiplexer support; the backend drives Rex through its CLI.
    dependencies = {
      { "rawnly/smart-splits-backend-rex", commit = "66b483d6b04adddc0dc6341adb81396c64e8f1d5" },
    },
    opts = {
      mux = { backend = "smart-splits-backend-rex" },
    },
  },
  {
    "folke/snacks.nvim",
    opts = {
      terminal = {
        win = {
          -- LazyVim's terminal nav keys only move within nvim; drop them so the global
          -- smart-splits terminal-mode maps can continue into Rex panes.
          keys = { nav_h = false, nav_j = false, nav_k = false, nav_l = false },
        },
      },
    },
  },
}
